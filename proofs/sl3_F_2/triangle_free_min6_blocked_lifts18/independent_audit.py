"""Exact symbolic lift flags/blocks and independently evaluated336 controls.

This audits the new formulas, without rerunning the completed lift cover.
No encoder model/checker or solver is used.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SOURCE_SHA='6c70276d03c6e64fb67ee2d52ac923952984dddb1cc0fa831231aa01b7908fd1'
INPUT_SHA='b354ae84c27d68ccb2840d0f9a530a9eb1af5e9b747c00a58bbb4194a3a222ff'


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()


def combine(rows,x):
    out=0
    for i,v in enumerate(rows):
        if x>>i&1:out^=v
    return out


def main():
    start=time.monotonic()
    assert sha(HERE/'input.json')==INPUT_SHA
    inp=json.loads((HERE/'input.json').read_text())
    path=ROOT/inp['source_path'];assert sha(path)==SOURCE_SHA==inp['source_sha256']
    for p,digest in inp['dependency_sha256'].items():assert sha(ROOT/p)==digest
    spec=importlib.util.spec_from_file_location('FrozenBlockedLifts',path)
    Q=importlib.util.module_from_spec(spec);spec.loader.exec_module(Q)
    original=Q.CNF

    class Trace(Q.cc.CNF):
        def __init__(self):
            super().__init__();self.events=[];self.defs={};self.covered=set();self.orders=[];self.gates=[]
        def record(self,op,z,args,before):
            self.events.append((op,z,args));self.defs[z]=(op,args)
            self.covered.update(range(before,len(self.clauses)))
        def AND(self,x,y):
            before=len(self.clauses);z=super().AND(x,y);self.record('AND',z,(x,y),before);return z
        def XOR(self,x,y):
            before=len(self.clauses);z=super().XOR(x,y);self.record('XOR',z,(x,y),before);return z
        def exactly(self,bits,k):
            before=len(self.clauses);z=self.var()
            for mask in range(32):
                self.clauses.append([-v if mask>>i&1 else v for i,v in enumerate(bits)]
                                    +[z if mask.bit_count()==k else -z])
            self.record('EQ',z,(tuple(bits),k),before);return z
        def lex_le(self,a,b):
            before=len(self.clauses);super().lex_le(a,b)
            self.orders.append((tuple(a),tuple(b)))
            self.covered.update(range(before,len(self.clauses)))

    # Full seven-bit numerical comparator truth audit, once for the shared
    # helper: unique full truth gates make the intended model necessary.
    cmp=Trace();left=[cmp.var() for _ in range(7)];right=[cmp.var() for _ in range(7)]
    cmp.lex_le(list(reversed(left)),list(reversed(right)))
    cmp.clauses.append([cmp.XOR(a,b) for a,b in zip(left,right)])
    for a,b in product(range(128),repeat=2):
        model={v:bool(x>>i&1) for row,x in ((left,a),(right,b)) for i,v in enumerate(row)}
        def lit(v):return model[abs(v)]==(v>0)
        for op,z,args in cmp.events:
            model[z]=(lit(args[0]) and lit(args[1])) if op=='AND' else (lit(args[0])!=lit(args[1]))
        sat=all(any(lit(v) for v in c) for c in cmp.clauses)
        assert sat==(a<b)
    checks=Counter(comparator_assignments=16384)
    Q.CNF=Trace
    try:
        for typ in (0,1):
            e,F,meta=Q.build(typ,True)
            rec=inp['queries'][typ]
            for k in ('variables','clauses','cnf_sha256'):assert meta[k]==rec[k]
            assert F==[[1+7*t+i for i in range(7)] for t in range(5)]
            truth=36;assert e.gates==[('TRUE',truth)]
            assert e.orders==[(tuple(reversed(a)),tuple(reversed(b))) for a,b in zip(F,F[1:])]
            G=Q.RES[typ]['generator_rows']
            assert len(G)==7
            residual=[combine(G,x) for x in range(128)]
            rw=[x.bit_count() for x in residual]
            assert len(set(residual))==128 and min(rw[1:])==4 and all(w%2==0 for w in rw)
            columns=[sum((g>>j&1)<<i for i,g in enumerate(G)) for j in range(12)]
            assert len(set(columns))==12 and 0 not in columns
            cache={v:frozenset({v}) for row in F for v in row}
            cache[truth]=frozenset({0})
            def linear(v):
                if v<0:return linear(-v)^frozenset({0})
                if v not in cache:
                    op,args=e.defs[v];assert op=='XOR'
                    cache[v]=linear(args[0])^linear(args[1])
                return cache[v]
            def evaluated_message(bits):
                assert len(bits)==5
                message=None
                for t,v in enumerate(bits):
                    S=linear(v);assert 0 not in S and all(x in F[t] for x in S)
                    x=sum(1<<F[t].index(z) for z in S)
                    if message is None:message=x
                    else:assert x==message
                assert message
                return message
            flags=[-truth]*256;flags[1]=truth
            eqs={}
            for op,z,args in e.events:
                if op!='EQ':continue
                bits,k=args;x=evaluated_message(bits)
                assert (x,k) not in eqs;eqs[x,k]=z
                assert rw[x] in (4,6)
                if rw[x]==4:
                    assert k in (2,4);flags[2*x+(k==4)]=z
                else:
                    assert k==0;flags[2*x]=z
                checks['exact_weight_six_flags']+=1
            expect={(x,k) for x in range(1,128) if rw[x]==4 for k in (2,4)}
            expect|={(x,0) for x in range(1,128) if rw[x]==6}
            assert set(eqs)==expect
            ungated=[c for i,c in enumerate(e.clauses) if i not in e.covered]
            pos=0
            assert ungated[pos]==[truth];pos+=1
            assert ungated[pos:pos+5]==F;pos+=5
            for t in range(4):
                clause=ungated[pos];pos+=1
                assert len(clause)==7
                assert [linear(v) for v in clause]==[{F[t][i],F[t+1][i]} for i in range(7)]
            forbidden=[]
            while pos<len(ungated) and len(ungated[pos])==5:
                clause=ungated[pos];pos+=1
                x=evaluated_message([abs(v) for v in clause])
                mask=sum((v<0)<<i for i,v in enumerate(clause))
                forbidden.append((x,mask))
            expected=[(x,mask) for x in range(1,128) if rw[x]==4 for mask in range(32)
                      if mask.bit_count() not in (2,3,4)]
            assert Counter(forbidden)==Counter(expected)
            checks['exact_minimum_six_pattern_clauses']+=len(forbidden)
            triangle=[]
            while pos<len(ungated) and len(ungated[pos])==3:
                triangle.append(ungated[pos]);pos+=1
            expected_triangles=[]
            for a in range(1,256):
                for b in range(a+1,256):
                    c=a^b
                    if c>b and all(flags[x]!=-truth for x in (a,b,c)):
                        expected_triangles.append([-flags[x] for x in (a,b,c)])
            assert triangle==expected_triangles
            checks['complete_six_triple_clauses']+=len(triangle)
            odd=ungated[pos];pos+=1
            assert len(odd)==7
            assert [linear(v) for v in odd]==[{F[t][i] for t in range(5)} for i in range(7)]
            cases=[r for r in Q.LIFTS if r['residual_type']==typ]
            assert len(cases)==168 and len({tuple(r['ordered_forms']) for r in cases})==168
            blocks=ungated[pos:]
            expected_blocks=[[-F[t][i] if r['ordered_forms'][t]>>i&1 else F[t][i]
                              for t in range(5) for i in range(7)] for r in cases]
            assert blocks==expected_blocks
            checks['exact_raw_blocking_clauses']+=len(blocks)
            before=meta['clauses_before_blocks'];assert e.clauses[before:]==blocks
            unblocked=e.clauses[:before]
            for j,r in enumerate(cases):
                values=r['ordered_forms']
                model={F[t][i]:bool(values[t]>>i&1) for t in range(5) for i in range(7)}
                model[truth]=True
                def lit(v):return model[abs(v)]==(v>0)
                for op,z,args in e.events:
                    if op=='AND':value=lit(args[0]) and lit(args[1])
                    elif op=='XOR':value=lit(args[0])!=lit(args[1])
                    else:
                        assert op=='EQ';value=sum(lit(v) for v in args[0])==args[1]
                    model[z]=value
                assert set(model)==set(range(1,e.n+1))
                assert all(any(lit(v) for v in c) for c in unblocked)
                assert [i for i,c in enumerate(blocks) if not any(lit(v) for v in c)]==[j]
                # Direct flag semantics for these new formula controls;
                # this does not repeat the complete finite lift enumeration.
                for z,f in enumerate(flags):
                    x,bit=divmod(z,2)
                    count=sum((v&x).bit_count()%2 for v in values)
                    weight=rw[x]+(6-count if bit else count)
                    assert lit(f)==(weight==6)
                checks['listed_unblocked_controls']+=1
                checks['blocked_only_own_clause_controls']+=1
                checks['control_clause_checks']+=len(unblocked)+len(e.clauses)
                checks['control_flag_evaluations']+=256
            ce,cf,cm=Q.build(typ,False,0)
            for k in ('variables','clauses','cnf_sha256'):assert cm[k]==inp['positive_controls'][typ][k]
            assert cf==F
            assert ce.clauses[:before]==unblocked
            assert ce.clauses[before:]==[[F[t][i] if cases[0]['ordered_forms'][t]>>i&1 else -F[t][i]]
                                        for t in range(5) for i in range(7)]
            checks['blocked_query_hashes']+=1;checks['positive_control_hashes']+=1
    finally:Q.CNF=original
    report={'status':'PASS','source_sha256':SOURCE_SHA,'input_sha256':INPUT_SHA,
            'independent_verifier_sha256':sha(Path(__file__)),'checks':dict(checks),
            'raw_lift_bits':35,'physical_coordinate_normalization':False,
            'large_lift_cover_reenumerated':False,'solver_calls':0,
            'negative_completeness_results_pending':True,'no_global_rank_claim':True,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()

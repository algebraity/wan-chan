"""Solver-free full encoder, code-orientation and control-clause audit."""
import gc
import hashlib
import importlib.util
import itertools
import json
from pathlib import Path
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
SOURCE=ROOT/'.work/analytic/triangle_free_code_gl8_query.py'
spec=importlib.util.spec_from_file_location('audited_gl8_query',SOURCE)
Q=importlib.util.module_from_spec(spec)
spec.loader.exec_module(Q)
spec=importlib.util.spec_from_file_location('independent_trace',HERE.parent/'orbit14_two_tight_rank_obstruction/independent_audit.py')
A=importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)


ORIGINAL=Q.cc.CNF


class Traced(ORIGINAL):
    def __init__(self):
        super().__init__()
        self.events=[]
        self.definitions={}

    def var(self):
        v=super().var()
        self.events.append(('free',v))
        return v

    def AND(self,x,y):
        z=super().AND(x,y)
        self.events.append(('and',z,x,y))
        self.definitions[z]=('and',x,y)
        return z

    def XOR(self,x,y):
        z=super().XOR(x,y)
        self.events.append(('xor',z,x,y))
        self.definitions[z]=('xor',x,y)
        return z

    def at_least(self,lits,k):
        start=self.n
        z=super().at_least(lits,k)
        self.events.append(('counter',start,self.n,tuple(lits),k))
        return z


def polynomial_function(enc,raw_ids):
    raw={v:1<<i for i,v in enumerate(raw_ids)}
    memo={v:frozenset({bit}) for v,bit in raw.items()}
    def poly(lit):
        if lit<0:
            return poly(-lit)^frozenset({0})
        if lit in memo:
            return memo[lit]
        kind,a,b=enc.definitions[lit]
        x,y=poly(a),poly(b)
        if kind=='xor':
            result=x^y
        else:
            result=set()
            for left in x:
                for right in y:
                    term=left|right
                    if term in result:
                        result.remove(term)
                    else:
                        result.add(term)
            result=frozenset(result)
        memo[lit]=result
        return result
    return poly,raw


def actual_audit(index,frozen):
    enc,g,meta=Q.build(index)
    assert meta==frozen
    assert Q.cnf_sha(enc)==frozen['cnf_sha256']
    assert meta['base_variables_without_lex']==224368
    assert meta['base_clauses_without_lex']==664101
    assert min(sum(g,[]))==224369 and max(sum(g,[]))==224432
    assert meta['whole_term_lex_omitted'] and meta['packets_before_gl8']==0
    assert Q.cc.CNF.lex_le is Traced.lex_le
    poly,bits=polynomial_function(enc,[*range(1,433),*sum(g,[])])
    # Independent expansion of all512 cubic tensor equations in the stable
    # raw factors. The generic coefficient section precedes every floor.
    for i,j,k in itertools.product(range(8),repeat=3):
        cell=64*i+8*j+k
        position=3456+123*cell+122
        unit=enc.clauses[position]
        assert len(unit)==1
        literal=unit[0]
        expected=frozenset(bits[24*t+i+1]|bits[24*t+8+j+1]|bits[24*t+16+k+1]
                           for t in range(18))
        assert poly(abs(literal))==expected
        assert (literal>0)==bool(A.TAU[i][j][k])
    start=meta['base_clauses_without_lex']
    columns=meta['canonical_first_columns']
    coupling_polys={}
    for t,column in enumerate(columns):
        for i in range(8):
            # Each XOR chain has popcount(column)-1 equivalence gates.
            start+=4*(column.bit_count()-1)
            clauses=enc.clauses[start:start+2]
            raw_a=24*t+i+1
            assert len(clauses)==2 and clauses[0][0]==-raw_a
            value=clauses[0][1]
            assert clauses==[[-raw_a,value],[raw_a,-value]]
            expected=frozenset(bits[g[j][i]] for j in range(8) if column>>j&1)
            assert poly(value)==expected
            coupling_polys[raw_a]=expected
            start+=2
    # Every branch clause is exactly Mx != y, with no input-basis fixing.
    expected_rank4={x for x in range(1,256) if A.rank(A.contraction(x))==4}
    assert {q['x'] for q in Q.RANK4}==expected_rank4 and len(expected_rank4)==49
    lows={x for x in range(1,256) if Q.apply(meta['canonical_first_code_rows'],x).bit_count()==6}
    assert len(lows)==meta['A6']
    branch_count=0
    for rec in Q.RANK4:
        x=rec['x']
        start+=4*8*(x.bit_count()-1)
        for low in sorted(lows):
            clause=enc.clauses[start]
            assert len(clause)==8
            for j,literal in enumerate(clause):
                expected=frozenset(bits[g[j][i]] for i in range(8) if x>>i&1)
                assert poly(abs(literal))==expected
                assert (literal<0)==bool(low>>j&1)
            start+=1
            branch_count+=1
    assert start==len(enc.clauses)
    assert branch_count==49*meta['A6']
    result=dict(code_index=index,variables=enc.n,clauses=len(enc.clauses),
                cnf_sha256=Q.cnf_sha(enc),tensor_polynomials=512,
                code_coupling_polynomials=144,branch_forbidden_inputs=branch_count,
                all64_orientation_bits_free=True,all288_opposite_bits_free=True,
                no_term_order_clauses=True)
    del poly,enc
    gc.collect()
    return result


def intended_model(enc,raw):
    model=[False]*(enc.n+1)
    def value(lit):
        return model[lit] if lit>0 else not model[-lit]
    for event in enc.events:
        kind=event[0]
        if kind=='free':
            v=event[1]
            model[v]=bool(raw.get(v,True))
        elif kind=='and':
            _,v,a,b=event
            model[v]=value(a) and value(b)
        elif kind=='xor':
            _,v,a,b=event
            model[v]=value(a)!=value(b)
        else:
            _,start,end,lits,k=event
            v=start
            count=0
            for i,lit in enumerate(lits,1):
                count+=value(lit)
                for j in range(1,min(i,k)+1):
                    v+=1
                    model[v]=count>=j
            if k>len(lits):
                v+=1
                model[v]=False
            assert v==end
    assert all(model[v]==bool(b) for v,b in raw.items())
    assert all(any(value(lit) for lit in row) for row in enc.clauses)
    return model


def control_audit(index,frozen):
    enc,g,meta,raw=Q.positive_control(index)
    assert meta==frozen and Q.cnf_sha(enc)==frozen['cnf_sha256']
    assert len(raw)==496 and not meta['branch_rank4_weight7'] and meta['packets_before_gl8']==0
    model=intended_model(enc,raw)
    _,terms=Q.decode(model,g)
    assert terms==meta['control_terms']
    assert all(a==q for q,(a,b,c) in zip(meta['canonical_first_columns'],terms))
    assert all(b==c for a,b,c in terms)
    target=meta['control_target']
    for i,j,k in itertools.product(range(8),repeat=3):
        assert target[i][j][k]==sum(((a>>i)&1)*((b>>j)&1)*((c>>k)&1) for a,b,c in terms)%2
    for mode in range(3):
        for x in range(1,256):
            matrix=Q.cc.contract(target,mode,x)
            assert A.rank([sum(bit<<i for i,bit in enumerate(row)) for row in matrix])>0
    result=dict(code_index=index,variables=enc.n,clauses=len(enc.clauses),
                cnf_sha256=Q.cnf_sha(enc),all_clauses_checked=True,
                full_tensor_cells_checked=512,control_raw_values=496,
                actual_branch_and_packets_omitted=True)
    del enc,model
    gc.collect()
    return result


def main():
    started=time.time()
    data=json.loads((HERE/'input.json').read_text())
    assert hashlib.sha256(SOURCE.read_bytes()).hexdigest()==data['encoder_sha256']
    for path,digest in data['dependencies_sha256'].items():
        assert hashlib.sha256((ROOT/path).read_bytes()).hexdigest()==digest
    Q.cc.CNF=Traced
    try:
        actual=[actual_audit(i,m) for i,m in enumerate(data['actual_cases'])]
        controls=[control_audit(i,m) for i,m in enumerate(data['synthetic_controls'])]
        # Allocation test only: a caller packet occupies a fresh suffix above
        # the original actual generic maximum. No solver is invoked.
        packet={'variables':225135,'clauses':[[-225134,1],[225134,-1]]}
        enc,g,meta=Q.build(0,packets=[packet])
        assert min(sum(g,[]))==225136 and meta['packets_before_gl8']==1
        assert enc.clauses[664101:664103]==packet['clauses']
        del enc
    finally:
        Q.cc.CNF=ORIGINAL
    out=dict(status='PASS',scope='Two complete conditional canonical-code full-tensor orientation queries; Lean and solver outcomes pending',
             encoder_sha256=data['encoder_sha256'],input_sha256=hashlib.sha256((HERE/'input.json').read_bytes()).hexdigest(),
             actual_cases=actual,synthetic_controls=controls,packet_suffix_allocation_checked=True,
             dependencies_checked=len(data['dependencies_sha256']),seconds=time.time()-started,
             no_solver_launched=True,no_global_rank_claim=True)
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out))


if __name__=='__main__':
    main()

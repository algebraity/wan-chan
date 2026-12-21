"""Static-domain and row-certificate replay for both one-exception cases."""
from pathlib import Path
from itertools import product
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
EXPECTED='571473038a3318d807fc3d96260583097c97fa1567eeb8bf89b766febf00a67d'
core=HERE.parent/'code19_tight_domain_obstruction18/independent_audit.py'
spec=importlib.util.spec_from_file_location('IndependentArrayCore',core)
C=importlib.util.module_from_spec(spec);spec.loader.exec_module(C)


def xor(values):
    out=0
    for v in values:out^=v
    return out


def main():
    start=time.monotonic()
    assert C.sha(HERE/'data.json')==EXPECTED
    d=json.loads((HERE/'data.json').read_text())
    code=HERE.parent/'triangle_free_min6_equivalence18/data.json'
    points=HERE.parent/'triangle_free_code_point_cover18/data.json'
    assert C.sha(code)==d['source_code_sha256'] and C.sha(points)==d['codepoint_cover_sha256']
    q=d['code_columns'];assert q==json.loads(code.read_text())['canonical_codes'][0]['factor_columns']
    p=xor(q);assert p==d['parity_covector']==62
    Y={y for y in range(1,256) if sum(C.dot(a,y) for a in q)==6}
    assert Y==set(d['weight6_inputs']) and len(Y)==19
    assert {r['exceptional_input'] for r in d['cases']}=={1,6}
    reports=[]
    for case in d['cases']:
        u=case['exceptional_input'];wb=case['parity_kernel_basis']
        W={y for y in range(256) if not C.dot(p,y)}
        assert C.rank(wb)==7 and C.span(wb)==W
        enlarged=[];variables=[];pairs=0
        for t,rec in enumerate(case['slot_domains']):
            active=sorted(y for y in Y-{u} if C.dot(q[t],y))
            assert active and rec['slot']==t and rec['q']==q[t]
            assert active==rec['retained_active6_inputs']
            H=C.span(active);assert C.span(rec['support_span_basis'])==H
            D={b for b in range(256) if all(not C.dot(b,y) for y in active)}
            assert D==set(rec['domain_elements']) and p in D and len(D) in (4,8)
            reps=rec['quotient_representatives']
            assert len(reps)==(len(D).bit_length()-2)
            assert C.span([p]+reps)==D
            if len(D)==8:enlarged.append(t)
            variables.extend({'slot':t,'quotient_index':j,'representative':r}
                             for j,r in enumerate(reps))
            for b,c in product(D-{0},repeat=2):
                if b==c:continue
                zero_wedge=all(C.dot(b,z)*C.dot(c,w)==C.dot(b,w)*C.dot(c,z)
                               for z,w in product(wb,repeat=2))
                assert zero_wedge==(p in {b,c,b^c})
                pairs+=1
        assert enlarged==case['enlarged_slots']==([0,1,2,3,4,5] if u==1 else [8,9,10,11])
        assert C.rank([q[t] for t in enlarged])==len(enlarged)
        isolators=case['exceptional_q_isolators']
        assert len(isolators)==len(enlarged)
        assert all(C.dot(q[t],h)==(i==j) for i,h in enumerate(isolators) for j,t in enumerate(enlarged))
        assert variables==case['diagonal_variables']
        n=len(variables);assert n==(24 if u==1 else 22)
        columns=[sum(C.dot(q[v['slot']],1<<i)*C.dot(v['representative'],w)<<(7*i+j)
                     for i in range(8) for j,w in enumerate(wb)) for v in variables]
        assert columns==case['diagonal_matrix_columns']
        rows=[sum((g>>i&1)<<j for j,g in enumerate(columns)) for i in range(56)]
        assert rows==case['diagonal_source_rows']
        K=case['diagonal_kernel_vector'];free=case['diagonal_free_index']
        assert K and 0<=K<(1<<n) and 0<=free<n and K>>free&1
        assert all(not C.dot(r,K) for r in rows)
        certs=case['diagonal_row_certificates'];assert len(certs)==n-1
        wanted={(1<<j)^(((K>>j)&1)<<free) for j in range(n) if j!=free}
        assert {c['coefficient_mask'] for c in certs}==wanted
        for cert in certs:
            indices=cert['source_row_indices']
            assert all(0<=i<56 for i in indices)
            assert xor(rows[i] for i in indices)==cert['coefficient_mask'] and cert['rhs']==0
        V=[xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and K>>j&1)
           for t in range(18)]
        assert V==case['forced_quotient_representatives']
        assert all(v not in (0,p) and v in case['slot_domains'][t]['domain_elements'] for t,v in enumerate(V))
        base=[0]*512;switches=[]
        for qt,v in zip(q,V):
            base=C.xor_arrays(base,C.outer(qt,v,v^p))
            switches.append(C.xor_arrays(C.outer(qt,p,v),C.outer(qt,v,p)))
        rhs,labels=C.equations(base);bits=[C.equations(g)[0] for g in switches]
        erows=[sum(bits[t][j]<<t for t in range(18)) for j in range(len(rhs))]
        assert labels==case['epsilon_constraint_labels']
        assert rhs==case['epsilon_source_rhs'] and erows==case['epsilon_source_rows']
        eps=C.replay_certificates(erows,rhs,case['epsilon_row_certificates'])
        assert eps==case['epsilon_assignments']
        tensors=[]
        for mask in eps:
            assert all(C.dot(row,mask)==b for row,b in zip(erows,rhs))
            T=C.xor_arrays(base,*[switches[t] for t in range(18) if mask>>t&1])
            assert not any(C.equations(T)[0]);tensors.append(T)
        assert tensors[0]==tensors[1]
        T=tensors[0]
        encoded=[sum(T[64*i+8*j+k]<<(8*j+k) for j,k in product(range(8),repeat=2)) for i in range(8)]
        assert encoded==case['unique_tensor_rows']
        x=case['rank2_input'];assert x==31
        contraction=[sum((sum(T[64*i+8*j+k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8))
                     for j in range(8)]
        assert contraction==case['rank2_rows']==[0,0,0,0,0,192,160,96]
        rb=case['rank2_row_basis'];assert C.rank(rb)==len(rb)==C.rank(contraction)==2
        assert set(contraction)<=C.span(rb)
        reports.append({'exceptional_input':u,'diagonal_variables':n,'diagonal_row_certificates':n-1,
                        'independent_pair_tests':pairs,'exceptional_full_input_isolators':len(isolators),
                        'epsilon_row_certificates':17,'epsilon_assignments':eps,'rank_two_input':x,
                        'rank_two_rows':contraction})
    report={'status':'PASS','source_data_sha256':EXPECTED,
            'independent_verifier_sha256':C.sha(Path(__file__)),
            'independent_array_core_sha256':C.sha(core),'cases':reports,
            'scope':'selected code19 requires>=2 rank4 low6 inputs',
            'other_families_minimum6_assumed':False,'global_rank18_excluded':False,
            'formal_composition_pending':True,'solver_calls':0,
            'seconds':round(time.monotonic()-start,6)}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))


if __name__=='__main__':main()

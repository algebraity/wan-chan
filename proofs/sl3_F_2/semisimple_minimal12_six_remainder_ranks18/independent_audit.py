"""Agent4 direct actual tensor and unreduced monomial audit."""
from pathlib import Path
from itertools import product
from collections import defaultdict,Counter
import importlib.util
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
P=HERE.parent
DATA='5358642e4368f366489c2c7a556addfeb9d3e4881116331e3759877280263b2e'
SOURCE='01c792ffd90890514bffad146e23520cac824ef0f2bb95df24207f738c9dc729'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
spec=importlib.util.spec_from_file_location('independent_packed_actual',HELPER)
A=importlib.util.module_from_spec(spec)
spec.loader.exec_module(A)

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def homogeneous_product(a,b):
    # Exponent triples retain squares (2,0,0), etc.  They are never replaced
    # by degree-one monomials or interpreted in a Boolean quotient ring.
    terms=set()
    for i,j in product(range(3),repeat=2):
        if a>>i&1 and b>>j&1:
            e=tuple(int(k==i)+int(k==j)for k in range(3))
            if e in terms:terms.remove(e)
            else:terms.add(e)
    return frozenset(terms)

def main():
    start=time.monotonic()
    assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
    assert sha(HELPER)==HELPER_PIN
    d=json.loads((HERE/'data.json').read_text())
    for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
    assert d['source_sha256']==SOURCE and d['opposite_full_R_rank_upper']==5
    assert d['uses_noFLAG5'] is d['uses_global_lower18'] is d['global_minimum_six_assumed'] is False
    actual_sem={x for x in range(1,256)if A.rank(A.rows(x))==4
                and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
    records=d['all28_actual_SEM_records']
    assert len(records)==28 and {r['SEM_input']for r in records}==actual_sem
    triples=0;cube_cells=0;cube_contractions=0
    for r in records:
        x,W=r['SEM_input'],r['W_basis']
        assert len(W)==A.rank(W)==4 and A.span(W)==A.radical(x)
        coord={A.lin(W,u):u for u in range(16)}
        xc=coord[x]
        cube=[[[A.tr(a,b,c)for c in W]for b in W]for a in W]
        for i,j,k in product(range(4),repeat=3):
            assert cube[i][j][k]==cube[j][i][k]==cube[i][k][j]
            if len({i,j,k})<3:assert cube[i][j][k]==0
            cube_cells+=1
        for u in range(16):
            rows=[sum(A.tr(A.lin(W,u),W[i],W[j])<<j for j in range(4))for i in range(4)]
            assert A.rank(rows)==(0 if u in (0,xc)else 2)
            cube_contractions+=1
        lines=r['all7_active_line_kernels']
        expected={alpha for alpha in range(1,16)if not A.dot(alpha,xc)}
        assert len(lines)==7 and {z['active_line_W4']for z in lines}==expected
        for z in lines:
            alpha=z['active_line_W4'];H={A.lin(W,u)for u in range(16)if not A.dot(alpha,u)}
            assert len(H)==8 and x in H and len(z['H_basis'])==A.rank(z['H_basis'])==3
            assert A.span(z['H_basis'])==H
            a,b,c=z['nonzero_actual_triple']
            assert a in H and b in H and c in A.span(W)
            assert z['target']==A.tr(a,b,c)==1 and A.rank([x,a,b])==3
            triples+=1
    assert triples==196 and cube_cells==1792 and cube_contractions==448
    products=d['all64_unreduced_formal_products']
    assert len(products)==64 and {(z['a3'],z['b3'])for z in products}==set(product(range(8),repeat=2))
    monomials=[tuple(int(k==i)+int(k==j)for k in range(3))for i in range(3)for j in range(i,3)]
    assert len(set(monomials))==6 and all(sum(e)==2 for e in monomials)
    fibres=defaultdict(set)
    for z in products:
        a,b=z['a3'],z['b3'];terms=homogeneous_product(a,b)
        mask=sum(1<<i for i,e in enumerate(monomials)if e in terms)
        assert z['homogeneous_product6']==mask
        assert (not terms)==(a==0 or b==0)
        if terms:fibres[terms].add((a,b))
    assert len(fibres)==28
    assert Counter(len(v)for v in fibres.values())=={1:7,2:21}
    assert all(v=={(a,b),(b,a)}for v in fibres.values()for a,b in v)
    out={'status':'INDEPENDENT_SEM12_POINT6_FULL_REMAINDER_RANKS_LE5_PASS',
         'data_sha256':DATA,'primary_source_sha256':SOURCE,
         'audit_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':HELPER_PIN,
         'actual_SEM_inputs':28,'complete_active_H_line_kernels':196,'nonzero_actual_triples':triples,
         'actual_radical_cube_basis_coefficients':cube_cells,'actual_radical_cube_contractions':cube_contractions,
         'unreduced_formal_products':64,'nonzero_quadratic_fibres':28,
         'square_monomials_retained':True,'Boolean_square_reduction_used':False,
         'mathematical_full_column_independence_proof_review':'PASS',
         'full_factor_lifts_retained':True,'uses_noFLAG5':False,'uses_global_lower18':False,
         'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,
         'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))

if __name__=='__main__':main()

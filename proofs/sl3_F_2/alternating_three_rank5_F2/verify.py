"""Binary local rank-five proof; no solver and no external rank table."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import hashlib
import json
import time

HERE=Path(__file__).resolve().parent
PAIRS=list(combinations(range(3),2))
def rank(vs):
    b={}
    for v in vs:
        while v:
            i=v.bit_length()-1
            if i not in b:b[i]=v;break
            v^=b[i]
    return len(b)
def span(vs):
    s={0}
    for v in vs:s|={x^v for x in s}
    return s
def outer(b,c):return sum((c if b>>i&1 else 0)<<(3*i) for i in range(3))
def sigma(m):
    return sum((m>>(3*i+i)&1)<<i for i in range(3)) | sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+k) for k,(i,j) in enumerate(PAIRS))
def xor(xs):
    s=0
    for x in xs:s^=x
    return s
def main():
    start=time.monotonic()
    a=[(1<<(3*i+j))|(1<<(3*j+i)) for i,j in PAIRS]
    assert rank(a)==3 and {m for m in range(512) if sigma(m)==0}==span(a)
    rr=sorted({outer(b,c) for b,c in product(range(1,8),repeat=2)})
    assert len(rr)==49 and all(sigma(m)!=0 for m in rr)
    fibres={q:[m for m in rr if sigma(m)==q] for q in range(1,64)}
    fibres={q:m for q,m in fibres.items() if m}
    assert len(fibres)==28 and Counter(map(len,fibres.values()))==Counter({1:7,2:21})
    factors=[(2,1,6),(5,6,1),(4,2,5),(3,5,2),(7,4,3)]
    generated=[xor(outer(b,c) for q,b,c in factors if q>>i&1) for i in range(3)]
    assert generated==a and rank([outer(b,c) for q,b,c in factors])==5
    cells=0
    for i,j,k in product(range(3),repeat=3):
        lhs=xor((q>>i&1)*(b>>j&1)*(c>>k&1) for q,b,c in factors)
        assert lhs==(a[i]>>(3*j+k)&1)
        cells+=1
    # Diagnostic quadratic planes, independently of the lower-bound argument.
    planes=sorted({tuple(sorted((x,y,x^y))) for x,y in combinations(range(1,64),2)})
    assert len(planes)==651
    hist=Counter();full=[]
    for p in planes:
        mats=[m for m in rr if sigma(m) in p]
        intersection=rank(mats)-rank([sigma(m) for m in mats])
        hist[(len(mats),rank(mats),intersection)]+=1
        if intersection==3:full.append({'quadratic_nonzero_images':list(p),'rank_one_matrices':mats})
    assert len(full)==7 and all(len(v['rank_one_matrices'])==6 and rank(v['rank_one_matrices'])==5 for v in full)
    data={'scope':'ordinary rank exactly5 for the3-dimensional binary alternating matrix space only',
          'alternating_slice_matrices':a,'formal_quadratic_kernel':sorted(span(a)),
          'rank_one_quadratic_fibres':[{'quadratic_coefficients':q,'rank_one_matrices':m} for q,m in sorted(fibres.items())],
          'five_term_factors':factors,'quadratic_plane_diagnostic_histogram':[{'rank_one_count':n,'span_dimension':d,'alternating_intersection_dimension':k,'count':v} for (n,d,k),v in sorted(hist.items())],
          'five_generator_quadratic_plane_diagnostics':full,'local_ordinary_rank':5,'global_sl3_rank_claim':False,'formal_pending':True}
    (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
    report={'status':'PASS','all_matrix_kernel_checks':512,'nonzero_rank_one_matrices':49,'quadratic_images':28,
            'quadratic_fibre_histogram':{'1':7,'2':21},'upper_bound_tensor_cells':cells,'ordinary_rank_lower':5,'ordinary_rank_upper':5,
            'quadratic_plane_diagnostics':651,'formal_pending':True,'solver_calls':0,
            'data_sha256':hashlib.sha256((HERE/'data.json').read_bytes()).hexdigest(),
            'verifier_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),'seconds':round(time.monotonic()-start,6)}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))
if __name__=='__main__':main()

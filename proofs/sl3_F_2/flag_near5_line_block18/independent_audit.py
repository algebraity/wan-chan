"""Independent formal-quadratic and actual-tensor supports; no solver."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
DATA_SHA='097b7f4dd0d7f15ce9e7be3ae1ea5318fa9d2d1d3ddd32ebb690a1f1e5138e8a'
SOURCE_SHA='995f844b0f4962d3cf6e91a6871994c256629384aebebb4e0d9cc99a5320ce6d'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_geometry',GP)
G=importlib.util.module_from_spec(s);s.loader.exec_module(G)

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
MONOMIALS=[(0,0),(0,1),(0,2),(1,1),(1,2),(2,2)]
def polynomial(a,c):
    result=0
    for i,j in product(range(3),repeat=2):
        if (a>>i&1) and (c>>j&1):
            result^=1<<MONOMIALS.index(tuple(sorted((i,j))))
    return result
def matrix(a,c):return sum((a>>i&1)*(c>>j&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def polynomial_matrix(m):
    r=0
    for i,j in product(range(3),repeat=2):
        if m>>(3*i+j)&1:r^=1<<MONOMIALS.index(tuple(sorted((i,j))))
    return r
def unpack_primary_quadratic(q):
    return sum((q>>i&1)<<j for i,j in enumerate([0,3,5,1,2,4]))

def main():
    start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
    d=json.loads((HERE/'data.json').read_text())
    for name,pins in d['dependencies'].items():
        for kind,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:
            assert sha(HERE.parent/name/file)==pins[kind]
    alt=G.span([10,68,160])
    assert {m for m in range(512) if polynomial_matrix(m)==0}==alt
    rank1=[(a,c,matrix(a,c)) for a,c in product(range(1,8),repeat=2)]
    assert all(polynomial(a,c)==polynomial_matrix(m) for a,c,m in rank1)
    fibres=Counter(polynomial(a,c) for a,c,m in rank1)
    assert 0 not in fibres and max(fibres.values())==2
    planes=sorted({tuple(sorted(G.span([a,c]))) for a,c in combinations(range(1,8),2)})
    assert len(planes)==7
    rows=d['shared_line_quadratic_preimage_cover']
    assert len(rows)==49 and {(r['line'],tuple(r['other_plane'])) for r in rows}==set(product(range(1,8),planes))
    scalar_checks=0
    for r in rows:
        alpha,plane=r['line'],set(r['other_plane'])
        image={polynomial(alpha,v) for v in plane}
        assert len(image)==4 and image=={unpack_primary_quadratic(q) for q in r['quadratic_image']}
        preimage=[{'a':a,'c':c,'matrix':m} for a,c,m in rank1 if polynomial(a,c) in image]
        assert preimage==r['all_rankone_preimages']
        for a,c,m in rank1:
            assert (polynomial(a,c) in image)==((a==alpha and c in plane) or (c==alpha and a in plane))
            scalar_checks+=1
        full_span=G.span([p['matrix'] for p in preimage])
        assert len(full_span)<=16 and len(full_span)==1<<r['span_dimension']
    for v in range(1,8):
        images=[]
        for m in alt:
            images.append(sum(G.dot((m>>(3*i))&7,v)<<i for i in range(3)))
        assert len(G.span(images))==4
    physical_flags=[]
    for x in range(1,256):
        mx=G.matrix(x)
        if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):
            physical_flags.append(x)
    assert len(physical_flags)==21 and [r['x'] for r in d['flag_records']]==physical_flags
    b=[G.matrix(1<<i) for i in range(8)]
    contraction_cells=0
    for r in d['flag_records']:
        x=r['x'];mx=G.matrix(x)
        rr=[sum(G.tau(mx,a,c)<<j for j,c in enumerate(b)) for a in b]
        assert len(G.span(rr))==16 and r['slice_rank']==4 and r['restriction_rank_lower']==13
        radical={v for v in range(256) if all(not G.dot(row,v) for row in rr)}
        assert radical==G.span(r['radical_basis']) and len(radical)==16 and x in radical
        contraction_cells+=64
    W,U=[1,2,32,64],[2,32,64]
    assert d['canonical_x']==1 and d['W_basis']==W and d['U_basis']==U
    assert all(G.tau(G.matrix(a),G.matrix(c),G.matrix(e))==0 for a,c,e in product(W,repeat=3))
    slice_matrices=[sum(G.tau(G.matrix(a),G.matrix(c),e)<<(3*i+j)
                        for i,a in enumerate(U) for j,c in enumerate(U)) for e in b]
    assert G.span(slice_matrices)==alt and d['alternating_slice_space_basis']==[10,68,160]
    alternatives=0
    for k in range(6,14):
        pairs=[[p,q] for p,q in product(range(1,4),repeat=2) if p+q<=k-4]
        assert pairs==d['middle_active_rank_pairs'][str(k)]
        remaining=[[p,q] for p,q in pairs if k==6 or (p>=2 and q>=2)]
        assert remaining==d['remaining_after_line_obstruction'][str(k)]
        for p,q in pairs:
            if k>=7 and min(p,q)==1:
                dmax=max(p,q)
                assert (13-k)+dmax-3<=5 and (13-k)+1-3<=4
            alternatives+=1
    assert not d['remaining_after_line_obstruction']['7']
    report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
            'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
            'formal_polynomial_kernel_matrices':512,'formal_rankone_products':49,
            'shared_line_plane_cover':49,'formal_preimage_membership_checks':scalar_checks,
            'actual_FLAG_contraction_cells':contraction_cells,'actual_FLAG_radicals':21,
            'active_rank_alternatives':alternatives,'generic_kernel_argument_reviewed':True,
            'global_min6_premise':False,'solver_calls':0,'formal_pending':True,
            'global_rank19_claim':False,'seconds':time.monotonic()-start}
    (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n')
    print(json.dumps(report,indent=2))

if __name__=='__main__':main()

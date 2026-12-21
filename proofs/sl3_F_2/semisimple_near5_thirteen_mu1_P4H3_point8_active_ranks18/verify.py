"""Own-eight necessary active ranks in the precise P4/H3 form, over F2."""
from pathlib import Path
from itertools import combinations, permutations, product
import argparse, hashlib, importlib.util, json, time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
P = HERE.parent
PINS = {
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json': '1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py': '2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py': '12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
}
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p): return json.loads(p.read_text())
def lin(bs,v):
    out=0
    for i,b in enumerate(bs):
        if v>>i&1: out ^= b
    return out
def rank(vs):
    piv={}
    for v in vs:
        while v:
            k=v.bit_length()-1
            if k in piv: v ^= piv[k]
            else: piv[k]=v; break
    return len(piv)
def basis(vs,initial=()):
    out=list(initial)
    for v in vs:
        if rank(out+[v])>len(out): out.append(v)
    return out
def volume(a,b,c):
    return sum(((a>>p[0]&1)*(b>>p[1]&1)*(c>>p[2]&1)) for p in permutations(range(3)))%2
def pmul(a,b):
    out=set()
    for i,j in product(a,b):
        v=(i[0]+j[0],i[1]+j[1])
        if v in out: out.remove(v)
        else: out.add(v)
    return out
def padd(a,b): return a^b
def det3(m):
    out=set()
    for p in permutations(range(3)):
        z={(0,0)}
        for i in range(3): z=pmul(z,m[i][p[i]])
        out=padd(out,z)
    return out
def form(q): return ({(1,0)} if q&1 else set()) ^ ({(0,1)} if q&2 else set())
def plane_records():
    planes=sorted({tuple(sorted((a,b,a^b))) for a,b in combinations(range(1,8),2)})
    assert len(planes)==7
    records=[]
    for pts in planes:
        bs=basis(pts); assert len(bs)==2
        slices=[[[volume(u,1<<i,1<<j) for j in range(3)] for i in range(3)] for u in bs]
        flat_b=[sum(slices[a][b][c]<<(3*a+c) for a,c in product(range(2),range(3))) for b in range(3)]
        flat_c=[sum(slices[a][b][c]<<(3*a+b) for a,b in product(range(2),range(3))) for c in range(3)]
        assert rank(flat_b)==rank(flat_c)==3
        poly=[[({(1,0)} if slices[0][i][j] else set()) ^ ({(0,1)} if slices[1][i][j] else set()) for j in range(3)] for i in range(3)]
        assert not det3(poly)
        b3=next(u for u in range(1,8) if rank(bs+[u])==3)
        full=bs+[b3]
        dual=[next(q for q in range(1,8) if all(((q&u).bit_count()%2)==(i==j) for j,u in enumerate(full))) for i in range(3)]
        # Four products for volume restricted to this first plane, with its
        # two basis coordinates as the first-factor coordinates.
        terms=[[1,dual[1],dual[2]],[1,dual[2],dual[1]],
               [2,dual[0],dual[2]],[2,dual[2],dual[0]]]
        for a,b,c in product(range(2),range(3),range(3)):
            assert sum(((f>>a&1)*(g>>b&1)*(h>>c&1)) for f,g,h in terms)%2 == slices[a][b][c]
        records.append(dict(quotient_plane_points=list(pts),plane_basis=bs,
            full_quotient_basis=full,dual_basis=dual,two_matrix_slices=slices,
            other_flattening_rows=[flat_b,flat_c],other_flattening_ranks=[3,3],
            ordinary_formal_determinant_monomials=[],explicit_four_product_upper=terms,
            ordinary_rank_exact=4))
    return records
def compute():
    for path,pin in PINS.items(): assert sha(ROOT/path)==pin,path
    helper=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
    spec=importlib.util.spec_from_file_location('own8_actual_array',helper)
    A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
    sem=[x for x in range(1,256) if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)]
    assert len(sem)==28
    planes=plane_records();actual=[];cube_cells=0;plane_cells=0
    for x in sem:
        W=sorted(A.radical(x));assert len(W)==16 and x in W
        bs=basis(W,[x]);assert len(bs)==4
        Q=bs[1:];assert len(Q)==3 and rank([x]+Q)==4
        for a,b,c in product(range(16),repeat=3):
            # bs has x as its first vector; the other coordinates are U.
            assert A.tr(lin(bs,a),lin(bs,b),lin(bs,c))==volume(a>>1,b>>1,c>>1)
            cube_cells+=1
        pr=[]
        for r in planes:
            ps=[lin(Q,u) for u in r['plane_basis']]
            H=[x]+ps
            for a,b,c in product(range(2),range(3),range(3)):
                assert A.tr(ps[a],Q[b],Q[c])==r['two_matrix_slices'][a][b][c]
                plane_cells+=1
            pr.append(dict(quotient_plane_points=r['quotient_plane_points'],
                physical_first_kernel_basis=H,physical_plane_basis=ps,
                ordinary_rank_lower=4))
        actual.append(dict(SEM_input=x,W_basis=bs,quotient_basis=Q,
            W_point_count=16,all7_physical_first_kernel_planes=pr))
    products=[]
    for qs in product(range(1,4),repeat=3):
        z={(0,0)}
        for q in qs:z=pmul(z,form(q))
        assert z
        products.append(dict(linear_form_masks=list(qs),
            unreduced_product_monomials=[list(m) for m in sorted(z)]))
    scalar=[]
    for p,q in product(range(4),repeat=2):
        defect=p+q<=4
        plane_A=p<=1;plane_C=q<=1
        retained=defect and not plane_A and not plane_C
        scalar.append(dict(active_A_radical_rank=p,active_C_radical_rank=q,
            Sylvester_defect_permitted=defect,
            ruled_out_by_first_plane=defect and plane_A,
            ruled_out_by_third_plane=defect and plane_C,
            retained=retained))
    assert [(r['active_A_radical_rank'],r['active_C_radical_rank']) for r in scalar if r['retained']]==[(2,2)]
    return dict(scope='Precise mu1 point7 P4/H3, selected B(x)=8 forces both active opposite radical ranks exactly2 and both full active ranks6. Necessary condition only.',
        field='F2',source_sha256=sha(HERE/'verify.py'),immutable_dependencies=PINS,
        all28_actual_SEM_quotient_cubes=actual,actual_W_cube_coefficients=cube_cells,
        all196_actual_plane_restriction_coefficients=plane_cells,
        all7_abstract_volume_plane_restrictions=planes,
        all27_nonzero_ordinary_formal_products=products,
        complete_active_rank_pair_cover=scalar,selected_point_weight=8,
        selected_K_slots=8,remaining_G_slots=2,compressed_H_products_at_most=1,
        hypothetical_plane_rank_upper=3,actual_plane_rank_lower=4,
        forced_active_radical_ranks=[2,2],forced_full_active_ranks=[6,6],
        precise_full_form_preserves_all_original_factor_lifts=True,
        uses_own4_exclusion=False,uses_new_FLAG_or_SEM_live_closure=False,
        uses_global_optimality=False,uses_global_minimum6=False,
        binary_point_polynomial_reduction=False,solver_calls=0,
        own8_negative_claim=False,global_rank_claim=None,formal_pending=True)
def main():
    start=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args()
    d=compute()
    if args.freeze:
        assert not (HERE/'data.json').exists()
        (HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
    else:assert d==read(HERE/'data.json')
    out=dict(status='P4H3_OWN8_ACTIVE_RANKS_TWO_TWO_PASS',data_sha256=sha(HERE/'data.json'),
        source_sha256=sha(HERE/'verify.py'),actual_SEM_centers=28,actual_quotient_planes=196,
        actual_W_cube_coefficients=d['actual_W_cube_coefficients'],
        actual_plane_coefficients=d['all196_actual_plane_restriction_coefficients'],
        unreduced_nonzero_formal_products=27,active_rank_pairs=16,
        forced_radical_ranks=[2,2],forced_full_ranks=[6,6],
        own8_negative_claim=False,formal_pending=True,seconds=time.monotonic()-start)
    (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()

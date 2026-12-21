"""Complete projected-nine cover with static scalar certificates; no solver."""
from pathlib import Path
from itertools import product, combinations
from collections import Counter
import importlib.util
import json
import time

HERE=Path(__file__).resolve().parent
DATA_SHA='d60e3ef00388f58cc18dcbc6cffe3858121e768928cc564107f2faf15f15f2ed'
spec=importlib.util.spec_from_file_location('OwnedFreeCoordinateProof',HERE.parent/'six_low_rankone_minor_obstruction18/independent_audit.py')
N=importlib.util.module_from_spec(spec);spec.loader.exec_module(N)
F,C=N.F,N.C
spec=importlib.util.spec_from_file_location('OwnedDirectMatrices',HERE.parent/'rank4_segre_geometry_F2/verify.py')
G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G)
ALT=[10,68,160]

def sigma(m):
    return sum((m >> j & 1) << i for i,j in enumerate([0,4,8])) | sum(((m >> a ^ m >> b)&1) << i for i,(a,b) in enumerate([(1,3),(2,6),(5,7)],3))
def lift(q):return sum((q >> i & 1) << j for i,j in enumerate([0,4,8,1,2,5]))
def matrix(a,b):return sum((a >> i & 1)*(b >> j & 1) << (3*i+j) for i,j in product(range(3),repeat=2))
def weight(columns,q):return sum(C.dot(c,q) for c in columns)
def determinant_tensor(a,b,c):return sum((a >> i & 1)*(b >> j & 1)*(c >> k & 1) for i,j,k in product(range(3),repeat=3) if len({i,j,k})==3)%2

def main():
    started=time.monotonic();assert C.sha(HERE/'data.json')==DATA_SHA
    d=json.loads((HERE/'data.json').read_text())
    dep={'near5_profile':HERE.parent/'flag_near5_live_profile18/data.json',
         'paired_floors':HERE.parent/'flag_minimal_live13_pair_weights18/data.json',
         'Alt3_superspaces':HERE.parent/'alternating_three_rankone_superspaces_F2/data.json',
         'Alt3_rank5':HERE.parent/'alternating_three_rank5_F2/data.json'}
    assert d['dependencies']=={k:C.sha(p) for k,p in dep.items()}
    assert d['canonical_FLAG_input']==1 and d['centralizer_basis']==[1,2,32,64] and d['quotient_basis']==[2,32,64]
    W,U=d['centralizer_basis'],d['quotient_basis'];b=[G.matrix(1 << i) for i in range(8)]
    T=[[[G.tau(a,c,e) for e in b] for c in b] for a in b]
    actual=[[[sum((w >> i & 1)*(v >> j & 1)*T[i][j][k] for i,j in product(range(8),repeat=2))%2 for k in range(8)] for v in W] for w in W]
    assert actual==d['actual_two_W_tensor_coefficients']
    assert all(G.tau(G.matrix(a),G.matrix(c),G.matrix(e))==0 for a,c,e in product(W,repeat=3))
    L=d['pairwise_bracket_covectors'];assert L==[4,16,8] and C.rank(L)==3
    for i,j,k in product(range(3),range(3),range(8)):
        value=0
        for (a,c),v in zip([(0,1),(0,2),(1,2)],L):
            if {i,j}=={a,c}:value=v >> k & 1
        assert actual[i+1][j+1][k]==value
    r0,r1=[],[]
    for q in range(1,8):
        for ranks,x in ((r0,F.app(U,q)),(r1,F.app(U,q)^1)):
            rows=[sum((sum((x >> i & 1)*T[i][j][k] for i in range(8))%2) << k for k in range(8)) for j in range(8)]
            ranks.append(C.rank(rows))
    assert r0==d['pair_rank_at_zero_shift']==[4,4,6,4,4,4,6]
    assert r1==d['pair_rank_at_x_shift']==[4,4,6,6,6,6,4]
    GL=d['GL3_basis_images']
    assert GL==[list(h) for h in product(range(1,8),repeat=3) if C.rank(h)==3] and len(GL)==168
    # All seven two-dimensional contractions of the determinant tensor
    #have three rank2 matrices with the same pairwise image intersection.
    for h in range(1,8):
        plane={z for z in range(8) if not C.dot(h,z)};assert len(plane)==4
        images=[]
        for z in plane-{0}:
            rows=[sum(determinant_tensor(1 << i,1 << j,z) << j for j in range(3)) for i in range(3)]
            assert C.rank(rows)==2;images.append(C.span(rows))
        assert all(a&c=={0,h} for a,c in combinations(images,2))
    assert all(determinant_tensor(F.app(H,1 << i),F.app(H,1 << j),F.app(H,1 << k))==determinant_tensor(1 << i,1 << j,1 << k) for H in GL for i,j,k in product(range(3),repeat=3))
    upper4=[(1,2,4),(1,4,2),(2,1,4),(2,4,1)]
    assert all(sum((a >> s & 1)*(c >> i & 1)*(e >> j & 1) for a,c,e in upper4)%2==determinant_tensor(1 << i,1 << j,1 << s) for s,i,j in product(range(2),range(3),range(3)))
    # Independently rebuild the superspace dependency's entire quotient
    #enumeration, rather than trusting positive metadata or orbit counts.
    small=json.loads(dep['Alt3_superspaces'].read_text());points=[]
    for a,c in product(range(1,8),repeat=2):
        m=matrix(a,c);points.append({'left':a,'right':c,'matrix':m,'quadratic_image':sigma(m)})
    assert points==small['all_rankone_matrices'] and len({p['matrix'] for p in points})==49
    assert C.span(ALT)=={m for m in range(512) if sigma(m)==0}
    expected_spaces=[]
    for k in (2,3):
        quotient=sorted({tuple(sorted(C.span(basis))) for basis in combinations(range(1,64),k) if C.rank(basis)==k})
        assert len(quotient)==(651 if k==2 else 1395)
        expected_spaces.extend((3+k,qs) for qs in quotient)
    assert len(small['space_records'])==len(expected_spaces)==2046
    eligible={}
    five_count=six_count=0
    for index,(record,(dim,qs)) in enumerate(zip(small['space_records'],expected_spaces)):
        assert record['dimension']==dim and C.span(record['quotient_basis'])==set(qs)
        inside=[p for p in points if p['quadratic_image'] in qs]
        assert inside==record['nonzero_rankone_matrices']
        matrices=[p['matrix'] for p in inside];rank=C.rank(matrices)
        assert rank==record['rankone_span_dimension'] and record['rankone_spanned']==(rank==dim)
        if rank==dim:
            assert all(a in C.span(matrices) for a in ALT)
            if dim==5:
                assert len(inside)==6;five_count+=1
            else:
                six_count+=1
                if len(inside)>=9:eligible[index]=inside
    assert five_count==7 and six_count==218 and len(eligible)==70
    expected={(index,ids) for index,points_ in eligible.items() for ids in combinations(range(len(points_)),9)}
    records=d['AC_subset_certificates'];keys=[(r['space_index'],tuple(r['rankone_point_indices'])) for r in records]
    assert len(keys)==len(set(keys))==len(expected)==6202 and set(keys)==expected
    counts=Counter();case_reports=[]
    for rec in records:
        subset=[eligible[rec['space_index']][i] for i in rec['rankone_point_indices']]
        a,c=[p['left'] for p in subset],[p['right'] for p in subset];ms=[p['matrix'] for p in subset]
        wa,wc=[weight(a,q) for q in range(1,8)],[weight(c,q) for q in range(1,8)]
        def allowed(w):return [l for l in range(8) if all(w[q-1]+5*C.dot(l,q)>=r0[q-1] and w[q-1]+5*(1-C.dot(l,q))>=r1[q-1] for q in range(1,8))]
        la,lc=allowed(wa),allowed(wc)
        if rec['kind']=='COMMON_LINE_POINT_FLOOR_FAILURE':
            assert rec['failed_mode'] in ('A','C')
            w=wa if rec['failed_mode']=='A' else wc
            assert not allowed(w)
            hints=rec['line_failures'];assert [h['common_line_U_coords'] for h in hints]==list(range(8))
            for hint in hints:
                l,q,bit=hint['common_line_U_coords'],hint['quotient_input'],hint['x_shift']
                assert 1<=q<=7 and bit in (0,1)
                assert w[q-1]+5*(C.dot(l,q)^bit)<(r1[q-1] if bit else r0[q-1])
                counts['point_floor_scalar_certificates']+=1
            counts['point_floor_rejections']+=1
        else:
            assert rec['kind']=='COMPLETE_KERNEL_ORIENTATION_FAILURE' and la==rec['A_common_lines'] and lc==rec['C_common_lines'] and la and lc
            assert C.rank(ms)==6 and C.rank(a)==C.rank(c)==3
            rows=[sum((m >> j & 1) << i for i,m in enumerate(ms)) for j in range(9)]
            rref=rec['pair_map_rref_certificates'];assert len(rref)==6
            K=N.kernel_cover(rows,rref,9,rec['pair_map_free_coordinates'],counts)
            assert K==rec['pair_map_kernel_basis'] and len(K)==3
            b0=[sum((k >> i & 1) << j for j,k in enumerate(K)) for i in range(9)]
            assert all(0<q<8 for q in b0) and C.rank(b0)==3
            failures=rec['orientation_failures'];assert [f['GL3_index'] for f in failures]==list(range(168))
            for fail in failures:
                b=[F.app(GL[fail['GL3_index']],q) for q in b0]
                assert C.rank(b)==3 and all(b)
                ab=[matrix(x,y) for x,y in zip(a,b)];bc=[matrix(x,y) for x,y in zip(b,c)]
                assert fail['failed_pair'] in ('AB','BC') and fail['kind']=='MISSING_ALTERNATING_BASIS'
                target,dual=fail['target'],fail['dual_separator']
                assert target in ALT and 0<dual<512 and C.dot(target,dual)==1
                failed=ab if fail['failed_pair']=='AB' else bc
                assert all(C.dot(m,dual)==0 for m in failed)
                if fail['failed_pair']=='BC':
                    assert all(t in C.span(ab) for t in ALT)
                    counts['AB_complete_restriction_controls']+=1
                assert all(sum((x >> i & 1)*(y >> j & 1)*(z >> k & 1) for x,y,z in zip(a,b,c))%2==0 for i,j,k in product(range(3),repeat=3))
                counts['projected_zero_tensor_cells']+=27
                counts['missing_Alt3_dual_scalar_checks']+=10
                counts['kernel_orientation_failures']+=1
            counts['kernel_cases']+=1
        counts['AC_subset_records']+=1
    assert counts['AC_subset_records']==6202 and counts['point_floor_rejections']==6146
    assert counts['point_floor_scalar_certificates']==49168 and counts['kernel_cases']==56
    assert counts['kernel_orientation_failures']==9408 and counts['AB_complete_restriction_controls']==32
    assert C.sha(HERE/'data.json')==DATA_SHA
    report={'status':'COMPLETE_FLAG_NEAR5_TIGHT4_PROJECTED_NINE_OBSTRUCTION_PASS',
            'data_sha256':DATA_SHA,'source_sha256':C.sha(Path(__file__)),'counts':dict(counts),
            'all_Alt3_dim5_6_superspaces_reconstructed':2046,'rankone_spanned_dim5':7,'rankone_spanned_dim6':218,
            'two_slice_projection_rank4_geometry_cases':7,'GL3_determinant_tensor_cells_checked':4536,
            'two_slice_rank4_upper_cells_checked':18,'full_R9_pair_kernel_solution_cover_checked':True,
            'all_common_W_lines_and_all_third_factor_orientations_covered':True,
            'scope':'Necessary projected obstruction for full binary FLAG profile(5,4,5) only',
            'genuine_C13_restriction_witness_preserved':True,'universal_near5_exclusion_claim':False,
            'formalization_pending':True,'solver_calls':0,'global_rank19_claim':False,'global_interval':[18,19],
            'seconds':time.monotonic()-started}
    (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))

if __name__=='__main__':main()

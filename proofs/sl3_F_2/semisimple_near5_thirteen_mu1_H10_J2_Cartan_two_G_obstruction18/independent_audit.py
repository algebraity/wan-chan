"""Separate complete original-factor Cartan two-G calibration.

Tuple-matrix arithmetic, low pivots, descending physical domain enumeration,
direct four-element-space triples and last-relation-slot affine sections are
independent of the subject implementation. Only documentary aliases are
decoded from its frozen graph metadata; no subject module is imported.
"""
from pathlib import Path
from itertools import product, permutations, combinations
from collections import Counter
import ast
import hashlib
import json
import time
import independent_geometry as G
import independent_provenance as P

H = Path(__file__).resolve().parent
ROOT = H.parents[2]
SUBJECT = {
    'verify.py': '799a367631ebd804f4edda87a254839ec8eb2df33f6549f960877bfa6969369b',
    'data.json': '0bbd56accf5ce485472ad2933478fc7d1442c04387a1db6fa26371e6db2a5bcb',
    'README.md': '4eb121b98e9b2afe00dc8257625db829d1b944e0df4ac1f0db6759fdb0cf369f',
    'verification.json': '7cd321e8fab4267d4e663e0aa89d683caffbd373a82a9dfcaf95a82ad16fbae5',
    'dependency_graph.py': '24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
    'INDEPENDENT_MATHEMATICAL_REVIEW.md': '7ff471c1edd026a27a3e82d62b5c4d6c15dcfac9b02d6deb707ba447dcaf2e4b',
    'PRE_FREEZE_SOURCE_REVIEW.json': '21a54b7a143eee3dc3c0b170e4fd17bdc887468c93afd2e0cdfd13986959ccd2',
}
HELPERS = {
    'independent_geometry.py': '58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
    'independent_provenance.py': 'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
}
ORDINARY = '2591846947fb7ab903fdac16fce95b8f8253462ccd0e95aa260c99a6d23b71d1'


def sha(p):
    h = hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda: f.read(1 << 20), b''):
            h.update(b)
    return h.hexdigest()


def read(p):
    return json.loads(p.read_text())


def minor(rows, p):
    rr, cc = p['row_indices'], p['column_indices']
    assert len(rr) == len(cc) == len(set(rr)) == len(set(cc)) == 4
    small = [sum((rows[i] >> j & 1) << k for k, j in enumerate(cc)) for i in rr]
    assert small == p['literal_square_rows'] and G.rank(small) == 4 and p['determinant_F2'] == 1


def main():
    start = time.monotonic()
    for n, h in {**SUBJECT, **HELPERS}.items():
        assert sha(H/n) == h, n
    d, primary = read(H/'data.json'), read(H/'verification.json')
    assert d['source_sha256'] == primary['source_sha256'] == SUBJECT['verify.py']
    assert primary['data_sha256'] == SUBJECT['data.json'] and d['proof_sha256'] == primary['proof_sha256'] == SUBJECT['README.md']
    assert primary['exact_counts'] == d['exact_counts'] and primary['complete_two_active_G_exclusion']
    ordinary_path = ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    assert sha(ordinary_path) == ORDINARY
    ordinary = read(ordinary_path)
    assert ordinary['frozen_sha256'] == SUBJECT and ordinary['all_frozen_bytes_preserved']
    assert ordinary['status'] == 'UNCHANGED_ORDINARY_COMPLETE_PAYLOAD_JSON_ROUNDTRIP_AND_SEMANTIC_RECEIPT_PASS'
    assert ordinary['exact_counts'] == d['exact_counts']
    stdout_path = ordinary_path.with_name('ordinary_stdout.json')
    old_stdout = read(stdout_path)
    assert {k:v for k,v in primary.items() if k!='seconds'} == {k:v for k,v in old_stdout.items() if k!='seconds'}

    # Parse declared literal pins without importing or evaluating subject code.
    tree = ast.parse((H/'verify.py').read_text())
    seeds = next(ast.literal_eval(n.value) for n in tree.body if isinstance(n, ast.Assign) and any(isinstance(t, ast.Name) and t.id=='PINS' for t in n.targets))
    seeds[str((H/'INDEPENDENT_MATHEMATICAL_REVIEW.md').relative_to(ROOT))] = SUBJECT['INDEPENDENT_MATHEMATICAL_REVIEW.md']
    seeds[str((H/'dependency_graph.py').relative_to(ROOT))] = SUBJECT['dependency_graph.py']
    assert seeds == d['immutable_dependencies'] and len(seeds) == 42
    graph = P.audit(ROOT, seeds, d['declared_dependency_graph'], H/'dependency_graph.py')
    inputs = [
        'semisimple_minimal12_exclusion18',
        'semisimple_near5_thirteen_zero_mu_small_support18',
        'semisimple_near5_thirteen_zero_mu_point8_obstruction18',
        'semisimple_near5_thirteen_zero_mu_point9_obstruction18',
        'semisimple_near5_thirteen_mu1_H9_complete_obstruction18',
    ]
    inherited = {}
    for name in inputs:
        base = ROOT/'proofs/sl3_F_2'/name
        p, q, payload = [read(base/n) for n in ['verification.json','independent_audit.json','data.json']]
        parent = read(ROOT/'results/sl3_F_2'/name/'parent_audit.json')
        assert p['data_sha256'] == seeds[str((base/'data.json').relative_to(ROOT))]
        assert p.get('source_sha256',p.get('verifier_sha256')) == seeds[str((base/'verify.py').relative_to(ROOT))]
        assert q.get('subject_data_sha256',q.get('data_sha256')) == p['data_sha256']
        assert q.get('subject_source_sha256',q.get('primary_source_sha256')) == p.get('source_sha256',p.get('verifier_sha256'))
        assert q.get('audit_source_sha256',q.get('independent_source_sha256')) == seeds[str((base/'independent_audit.py').relative_to(ROOT))]
        assert p['status'].endswith('_PASS') and q['status'].endswith('_PASS')
        assert parent['status'] == 'MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        inherited[name] = payload
    sem, small, h8, h9, mu1 = [inherited[n] for n in inputs]
    assert len(sem['all84_ownSEM_live13_instances']) == 84 and sem['inherited_ordinary_SEM_restriction_lower'] == 12
    assert not sem['ordinary_SEM_restriction_rank13_claim'] and not sem['solver_result_used_as_premise']
    assert 'weights5,6,7 excluded' in small['scope']
    assert h8['complete_precise_zero_mu_otherC8_exclusion'] and h8['precise_zero_mu_other_C_point_lower_bound'] == 9
    assert 'exclude precise zero-mu Cx9' in h9['scope']
    assert mu1['complete_precise_mu1_H9_original_factor_exclusion'] and mu1['precise_mu1_inside_H_lower_bound'] == 10
    assert mu1['selected_own_B_point_lower_bound'] is None
    interface = d['completed_negative_interfaces']
    assert interface['SEM_full_decomposition_radical_live_lower'] == 13 and not interface['SEM_intrinsic_restriction_rank13_claim']
    assert interface['precise_mu1_inside_H_lower_bound'] == interface['precise_zero_mu_other_C_point_lower_bound'] == 10
    assert interface['zero_mu_lower10_exact_completed_components'] == inputs[1:4]
    assert interface['selected_own_B_point_lower_bound'] is None and not interface['constituent_negative_verifiers_executed']
    assert interface['large_support_bridge_is_in_completed_point9_input']

    T = G.actual()
    U, X = G.U, G.X
    W, Nx = G.span(G.W), G.span(G.N)
    assert G.ann([T[X][u] for u in U]) == W
    assert G.span(T[X][u] for u in U) == Nx
    assert d['all512_actual_trace_coefficients'] == [[T[a][b] for b in U] for a in U]
    assert d['literal_matrix_basis'] == [sum(bit << k for k,bit in enumerate(G.mat(u))) for u in U]
    gram = [sum(G.tr(G.mm(G.mat(a),G.mat(b))) << j for j,b in enumerate(U)) for a in U]
    assert d['literal_trace_Gram_rows'] == gram and G.rank(gram) == 8
    sems = {a for a in range(1,256) if G.mm(G.mat(a),G.mat(a)) == G.mat(a)}
    assert len(sems) == 28
    lifts = {c: [v for v in range(255,-1,-1) if T[X][v] == c] for c in Nx}
    assert all(len(v) == 16 for v in lifts.values())
    section = {c: vv[0] for c,vv in lifts.items()}
    for b,c in product(Nx,repeat=2):
        assert len({G.dot(b,v) for v in lifts[c]}) == 1
    omega = lambda b,c:G.dot(b,section[c])
    assert all(omega(b,c)==omega(c,b) and not omega(b,b) for b,c in product(Nx,repeat=2))
    spaces = G.all_spaces()
    declared = {}
    census = Counter()
    for r in d['all127_actual_E2_S6_domains']:
        e = frozenset([0]+r['actual_E2_nonzero_points'])
        assert len(e) == 4 and X in e
        s = frozenset(G.ann(e))
        assert s in spaces and spaces[s][0] == e and G.span(r['actual_original_S6_basis']) == set(s)
        v = min(set(e)-{0,X})
        out = [T[v][w] for w in [1,4,64,128]]
        assert r['actual_small_full_outputs'] == out and r['actual_small_image_rank'] == G.rank(out)
        census[G.rank(out)] += 1
        assert e not in declared
        declared[e] = r
    assert len(declared) == 127 and census == Counter({2:13,3:36,4:78})
    ys = {y for y in sems if y != X and not T[X][y] and X^y in sems}
    assert ys == {128,129,132,192,193,196}
    roles, rindex = {}, {}
    for ri,r in enumerate(d['all6_actual_Cartan_tight_y_new_source_z_roles']):
        y,z = r['actual_tight_y'],r['actual_new_source_z']
        assert y in ys and z == X^y and r['original_source'] == X and y not in roles
        Ny,Nz = [G.span(T[a][u] for u in U) for a in [y,z]]
        Ky,Kz,Q = Nx&Ny,Nx&Nz,Ny&Nz
        assert all(len(k)==4 for k in [Ky,Kz,Q])
        assert G.span(Ky|Kz)==Nx and G.span(Ky|Q)==Ny and G.span(Kz|Q)==Nz
        assert G.rank(Ky|Kz|Q)==6 and G.span(T[y][w] for w in W)==Q
        for n,k in [('Ky',Ky),('Kz',Kz),('Q',Q),('Ny',Ny),('Nz',Nz)]:
            assert G.span(r['full_'+n+'_basis']) == k
        kyseq = [G.combo(r['full_Ky_basis'],w) for w in range(4)]
        kzseq = [G.combo(r['full_Kz_basis'],w) for w in range(4)]
        assert r['full_Ky_inverse_form_table'] == [[omega(b,c) for c in kyseq] for b in kyseq]
        assert r['full_Kz_Ky_orthogonality'] == [[omega(b,c) for c in kyseq] for b in kzseq]
        assert not any(omega(b,c) for b,c in product(Kz,Ky))
        assert G.rank([sum(omega(b,c)<<j for j,c in enumerate(G.greedy(Ky))) for b in G.greedy(Ky)]) == 2
        minor([T[y][u] for u in U],r['actual_y_positive_rank4_minor'])
        minor([T[z][u] for u in U],r['actual_z_positive_rank4_minor'])
        roles[y] = dict(z=z,Ny=Ny,Nz=Nz,Ky=Ky,Kz=Kz,Q=Q)
        rindex[ri] = y
        assert declared[frozenset([0,X,y,z])]['Cartan_two_active_G_target']
    assert set(roles)==ys

    # Complete independent physical BI cover: all direct rank-two triples in
    # four-element Kz, including zero/repeats; no circuit pivot parametrization.
    expected, cys, pweights = {}, {}, Counter()
    for y in sorted(roles,reverse=True):
        rr = roles[y]
        for By in permutations(sorted(rr['Ky']-{0},reverse=True),2):
            Cy = tuple(next(c for c in rr['Ky'] if [omega(b,c) for b in By] == [int(j==i) for j in range(2)]) for i in range(2))
            cys[y,By] = Cy
            for Bz in product(sorted(rr['Kz'],reverse=True),repeat=3):
                if G.rank(Bz) != 2:
                    continue
                B = By+Bz
                rel, = [w for w in range(1,32) if G.combo(B,w)==0]
                assert not rel&3 and G.rank(B)==4
                pivot = max(i for i in range(5) if rel>>i&1)
                others = [i for i in range(5) if i!=pivot]
                duals = [next(v for v in range(255,-1,-1) if [G.dot(B[k],v) for k in others] == [int(k==i) for k in others]) for i in others]
                C = [0]*5
                C[pivot] = 255
                for i,v in zip(others,duals):
                    C[i] = T[X][v] ^ (255 if rel>>i&1 else 0)
                assert tuple(C[:2])==Cy
                key=(y,B,rel)
                assert key not in expected
                expected[key]=tuple(C)
                pweights[rel.bit_count()] += 1
    assert len(expected)==1512 and pweights==Counter({1:648,2:648,3:216})
    odd = [c for c in range(256) if G.dot(c,X)]
    assert odd == d['all128_common_original_full_CI_parameters'] and len(odd)==128
    frames, idx_By, seen_frames = d['all1512_exact_original_BI_and_affine_full_CI_frames'],{},set()
    stream = hashlib.sha256()
    full_lifts, source_equations, essential = 0,0,0
    mx = sum(T[X][u] << (8*i) for i,u in enumerate(U))
    outcache = {(b,c):sum(c << (8*i) for i in range(8) if b>>i&1) for b in Nx for c in range(256)}
    for f in frames:
        y=rindex[f['actual_role_index']]
        B=tuple(f['full_original_BI_columns']);rel=f['original_unique_P_word']
        key=(y,B,rel)
        assert key in expected and key not in seen_frames
        seen_frames.add(key)
        rr=roles[y];By=B[:2];Cy=cys[y,By]
        index=(y,f['ordered_Ky_B_basis_index'])
        assert idx_By.setdefault(index,By)==By
        assert f['original_P_weight']==rel.bit_count()
        assert f['exact_affine_CI_lift_coefficients']==[rel>>i&1 for i in range(5)]
        assert f['all128_common_lift_parameters_shared'] and f['first_odd_parameter']==64
        cp=f['common_C_pivot_slot']
        assert rel>>cp&1 and f['original_independent_slots']==[i for i in range(5) if i!=cp]
        for i,v in zip(f['original_independent_slots'],f['full_source_dual_inputs']):
            assert [G.dot(B[k],v) for k in f['original_independent_slots']]==[int(k==i) for k in f['original_independent_slots']]
        base=expected[key]
        canonical=tuple(c ^ (base[cp]^64 if rel>>i&1 else 0) for i,c in enumerate(base))
        assert list(canonical)==f['exact_full_CI_at_first_odd_parameter']
        pb=[B[i] for i in range(5) if rel>>i&1]
        assert G.rank(pb)==rel.bit_count()-1==f['P_active_B_rank']
        assert G.rank(list(pb)+list(rr['Ny']))==3+rel.bit_count()==f['Ny_plus_P_active_B_rank']
        assert G.span(B[2:])==rr['Kz'] and G.span(list(B[2:])+list(rr['Q']))==rr['Nz']
        for i in range(2):
            assert [omega(b,Cy[i]) for b in B]==[int(k==i) for k in range(5)]
            assert T[X][section[Cy[i]]]==Cy[i]
            essential += 1
        for c in odd:
            C=[a ^ (base[cp]^c if rel>>i&1 else 0) for i,a in enumerate(base)]
            assert C[cp]==c and tuple(C[:2])==Cy
            full=0
            for b,a in zip(B,C):full ^= outcache[b,a]
            assert full==mx
            assert sum(G.dot(a,X)<<i for i,a in enumerate(C))==rel
            assert G.rank(C)==5 and G.rank(C[2:])==3 and G.rank(C+list(rr['Q']))==7
            assert all(not G.dot(C[i],rr['z']) for i in range(2))
            assert [G.dot(C[i],rr['z']) for i in range(2,5)]==[(rel>>i&1)*G.dot(c,rr['z']) for i in range(2,5)]
            assert [G.dot(C[i],y) for i in range(2,5)]==[(rel>>i&1)*(1^G.dot(c,rr['z'])) for i in range(2,5)]
            stream.update(bytes(C));full_lifts += 1;source_equations += 64
    assert seen_frames==set(expected) and len(idx_By)==36 and essential==3024 and full_lifts==193536
    assert stream.hexdigest()==d['all193536_full_lift_families_checked_actual_coefficient_stream_sha256']

    tight_expected = set()
    for y,rr in roles.items():
        for By in permutations(sorted(rr['Ky']-{0},reverse=True),2):
            for Cg in permutations(sorted(rr['Q']-{0},reverse=True),2):tight_expected.add((y,By,Cg))
    tight_seen=set()
    for f in d['all216_exact_tight_y_two_original_G_factor_frames']:
        y=rindex[f['actual_role_index']];rr=roles[y]
        By=tuple(f['same_original_BIy']);Cg=tuple(f['same_original_CGon'])
        key=(y,By,Cg)
        assert key in tight_expected and key not in tight_seen
        tight_seen.add(key)
        assert idx_By[y,f['ordered_Ky_B_basis_index']]==By
        Cy=cys[y,By]
        assert f['same_original_CIy']==list(Cy)
        residual=[T[y][u]^G.combo(Cy,sum(G.dot(b,u)<<i for i,b in enumerate(By))) for u in U]
        assert f['exact_full_tight_y_residual_rows']==residual and G.span(residual)==rr['Q']
        inputs=[next(v for v in range(255,-1,-1) if [G.dot(c,v) for c in Cg]==[int(j==i) for j in range(2)]) for i in range(2)]
        Bg=[sum(G.dot(row,v)<<j for j,row in enumerate(residual)) for v in inputs]
        assert f['same_original_BGon']==Bg and G.span(Bg)==rr['Q']
        for j,u in enumerate(U):
            assert G.combo(Cg,sum(G.dot(b,u)<<i for i,b in enumerate(Bg)))==residual[j]
    assert tight_seen==tight_expected and len(tight_seen)==216

    activities={}
    for iw in range(32):
        for gw in range(8):
            if gw.bit_count()!=2:continue
            av=iw.bit_count()+2;az=(31^iw).bit_count()+2
            code='EXACT_TIGHT_FOUR_ROLE_RETAINED' if min(av,az)>=4 else 'ACTUAL_POINT_RANK4_FLOOR'
            side=(0 if av==4 else 1) if min(av,az)>=4 else None
            activities[iw,gw]=(av,az,code,side)
    assert len(activities)==96
    for a in d['all96_original_I_G_point_activity_words']:
        assert activities.pop((a['original_I_v_word'],a['original_G_v_word']))==(a['A_v'],a['A_v_plus_x'],a['case'],a['tight_point_side'])
    assert not activities
    maps=set()
    for a in d['all30_same_original_reoriented_outside_live_support_maps']:
        iy=tuple(a['old_original_Iy']);gon=tuple(a['old_original_Gon'])
        assert len(iy)==len(gon)==2 and set(iy)<=set(range(5)) and set(gon)<=set(range(15,18))
        iz=[j for j in range(5) if j not in iy];g0,=set(range(15,18))-set(gon)
        assert a['old_original_Iz']==iz and a['old_original_g0']==g0
        assert a['new_same_original_outside_I_prime']==iz+list(gon)
        assert a['new_same_original_selected_live_J_prime']==list(iy)+list(range(5,15))+[g0]
        assert a['source_selected_other_roles']==['oldA','oldB','oldC'] and a['new_kernel_P_support_positions']==[0,1,2]
        assert a['all_original_Iy_other_values_at_z_zero']
        maps.add((iy,gon))
    assert maps==set(product(combinations(range(5),2),combinations(range(15,18),2)))
    counts, cc = {},Counter()
    for pword,hword,d0,mu in product(range(7,0,-1),range(1023,-1,-1),[1,0],[1,0]):
        p,h=pword.bit_count(),hword.bit_count()
        inside=(1023^hword).bit_count()+d0
        cz=p*mu+inside;cy=p*(1-mu)+h+d0
        if inside<10:code=0 if mu else 1;assert mu or cz<10
        elif mu:code=2;assert h<=d0 and cy<=2<4
        else:code=3;assert h<=d0 and cy<=p+2<4+(p-1)
        counts[pword,hword,d0,mu]=[inside,cz,cy,code];cc[code]+=1
    for a in d['all28672_labeled_H_g0_mu_P_count_controls']:
        assert counts.pop(tuple(a[:4]))==a[4:]
    assert not counts and cc==Counter({0:14252,1:14252,2:84,3:84})
    assert d['count_contradiction_census']=={str(k):cc[k] for k in range(4)}

    physical_gl=G.gl3();normalizations={}
    def code9(a):return sum(v<<i for i,v in enumerate(a))
    gl_records={code9(a):(a,b) for a,b in physical_gl}
    for a,b in physical_gl:
        images=[G.coord(G.mm(G.mm(a,G.mat(u)),b)) for u in U]
        normalizations.setdefault(G.combo(images,X),images)
    assert set(normalizations)==sems
    physical_pairs=set();tensor_checks=dual_checks=0;transport_centers=set()
    for t in d['all28_actual_input_inverse_covector_transports']:
        x=t['actual_source'];a,b=gl_records[t['physical_conjugating_matrix']]
        assert code9(b)==t['physical_inverse_matrix']
        images=[G.coord(G.mm(G.mm(a,G.mat(u)),b)) for u in U]
        inverse=[G.coord(G.mm(G.mm(b,G.mat(u)),a)) for u in U]
        inputs=[G.combo(images,v) for v in range(256)];back=[G.combo(inverse,v) for v in range(256)]
        dual=[sum(G.dot(c,inverse[j])<<j for j in range(8)) for c in range(256)]
        assert x==inputs[X] and x in sems and x not in transport_centers;transport_centers.add(x)
        assert inputs==t['full_input_map'] and back==t['full_inverse_input_map'] and dual==t['full_original_covector_map']
        assert all(back[inputs[v]]==v for v in range(256))
        for aa,bb,ccc in product(U,repeat=3):
            assert G.dot(T[G.combo(images,aa)][G.combo(images,bb)],G.combo(images,ccc))==G.dot(T[aa][bb],ccc)
            tensor_checks+=1
        for c,u in product(range(256),U):
            assert G.dot(dual[c],inputs[u])==G.dot(c,u);dual_checks+=1
        bindings=t['all6_actual_tight_new_source_role_bindings'];assert len(bindings)==6
        for r in bindings:
            y0=r['canonical_tight_y_preimage'];y=inputs[y0];z=inputs[roles[y0]['z']]
            assert [r['actual_source'],r['actual_tight_y'],r['actual_new_source_z']]==[x,y,z]
            assert y in sems and z in sems and y^z==x and not T[x][y]
            assert r['same_original_slot_role_map_indices']==list(range(30))
            for name,aa,bb in [('Ky',x,y),('Kz',x,z),('Q',y,z)]:
                image=G.span(T[aa][u] for u in U)&G.span(T[bb][u] for u in U)
                assert image=={dual[c] for c in roles[y0][name]}
            physical_pairs.add((x,y))
    assert transport_centers==sems
    assert physical_pairs=={(x,y) for x,y in product(sems,repeat=2) if x!=y and not T[x][y] and x^y in sems}
    assert len(physical_pairs)==168 and tensor_checks==14336 and dual_checks==57344
    assert {tuple(p) for p in d['all6_original_family_role_permutations']}==set(permutations(range(3)))
    for p in permutations(range(3)):
        for args in product(U,repeat=3):assert G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])==G.dot(T[args[0]][args[1]],args[2])
    assert d['complete_Cartan_J2_two_active_G_original_factor_exclusion'] and d['selected_thirteen_liveness_derived_at_new_source']
    assert d['total_other_point_and_inside_H_prime_kept_distinct'] and d['all_original_zero_repeated_columns_and_full_lifts_retained']
    for k in ['arbitrary_GL4_frame_change_claimed_actual_tensor_symmetry','three_active_G_Cartan_or_whole_H10_exclusion_claim','new_actual_Lean_proof_or_production_admission_claim','extension_field_or_global_rank_claim']:
        assert not d[k]
    for n,h in {**SUBJECT,**HELPERS}.items():assert sha(H/n)==h,n
    assert sha(ordinary_path)==ORDINARY
    out=dict(status='INDEPENDENT_COMPLETE_CARTAN_J2_TWO_ACTIVE_G_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
        audit_source_sha256=sha(__file__), subject_hashes=SUBJECT, helper_hashes=HELPERS,
        ordinary_receipt_sha256=ORDINARY, ordinary_stdout_sha256=sha(stdout_path), dependency_graph=graph,
        actual_matrix_primitive='Separate tuple matrices and low pivots; copied own accepted pure-arithmetic helper',
        all127_physical_E2_S6_domains=True, all6_Cartan_roles_and12_actual_rank4_minors=True,
        complete_direct_Kz_three_column_domain=1512, rank_one_two_three_P_census=dict(pweights),
        independent_last_relation_pivot_and_maximum_dual_inputs=True,
        all193536_full_original_C_lifts_checked=True, literal_full_source_equations_checked=source_equations,
        published_lift_stream_reconstructed=True, all3024_essential_full_C_readouts=True,
        all216_tight_two_G_frames_reconstructed=True, all96_point_activity_words_and_both_label_choices=True,
        all30_whole_original_outside_live_maps=True, all28672_labeled_count_controls=True,
        distinct_inside_H_and_total_other_point_bounds=True,
        all28_full_input_inverse_and_dual_maps=True, physical_ordered_Cartan_role_pairs=168,
        actual_tensor_transport_coefficients=tensor_checks, full_covector_transport_pairings=dual_checks,
        exact_completed_SEM13_mu1_H9_and_zero_mu_lower10_interfaces_checked=True,
        intrinsic_SEM13_or_selected_own_floor_claim=False,
        compiler_solver_subject_negative_or_producer_calls=0, all_frozen_subject_bytes_preserved=True,
        three_active_G_remaining_J2_whole_H10_Lean_admission_and_global_claim=False,
        seconds=time.monotonic()-start)
    dest=H/'independent_verification.json';assert not dest.exists()
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()

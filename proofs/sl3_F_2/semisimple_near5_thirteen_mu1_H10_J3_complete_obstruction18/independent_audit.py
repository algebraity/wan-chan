"""Independent complete same-original J3 composition, no leaf execution.
Actual tuple arithmetic and physical annihilator enumeration are separate
from the primary. Leaf row catalogues are consumed via their complete
authenticated primary/ordinary/peer/restored-root gates, not rerun.
"""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import ast,hashlib,json,time,argparse
import independent_geometry as G
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
PINS={
 'README.md':'67d38ddbd59ccba87473ae74670f695738f76f5fda53667c02993eb1aa01eba0',
 'verify.py':'2fd5f68ca3926c4022d5075ec55f8dca36a945edd76056a5b83f5abedb2bb891',
 'data.json':'e0b368310ab50ea98c6d8cf034241d38f442b8caa4290674a6fadb0208ac0248',
 'verification.json':'6747b8d638627180c71f56bf261d829da7ec6746a955284d2157940d5bd317df',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'835cb43c2de83b3612e9b17871b79b1faae8ae0d67108737c56bf4b99368b848'}
LEAVES=['semisimple_near5_thirteen_mu1_H10_J3_mixed_cross_kernel_obstruction18','semisimple_near5_thirteen_mu1_H10_J3_regular_pair_obstruction18']
ROOT_PINS=['d40884a8b91fdb974ab71fa500026fba9417edd19c281ba863816358a3d3e7c4','6771d572e9b6bec278abf812ecb994b7bab4e17fcd9f9d413be2f7cfbff03c87']
PEER_PINS=['70e271d7c44d1a0721d9ca10e0c3e9fce54399fd3336e4673f5177f6c10cc014','983397636f6aedd02fa4873ddd38364613a165b90b6393aa47e700975b93ec31']
IM='full_input_images';BK='full_inverse_input_images';DU='full_original_covector_images'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def run():
    start=time.monotonic();pinned={}
    def pin(p,h):
        p=Path(p);key=str(p.relative_to(ROOT)) if p.is_absolute() else str(p)
        if key in pinned:assert pinned[key]==h
        else:assert sha(ROOT/key)==h,key;pinned[key]=h
    for f,h in PINS.items():pin(H/f,h)
    d=read(H/'data.json');v=read(H/'verification.json')
    ordinary_path=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json';ordinary=read(ordinary_path)
    assert ordinary['all_frozen_bytes_unchanged'] and ordinary['primary_ordinary_complete'] and ordinary['complete_semantic_receipt_match_except_timing'] and ordinary['frozen_pins']==PINS
    assert {k:w for k,w in v.items() if k!='seconds'}=={k:w for k,w in ordinary['ordinary_complete_result'].items() if k!='seconds'}
    # AST reads the immutable pin table without importing or executing source.
    source=ast.parse((H/'verify.py').read_text());tables={}
    for node in source.body:
        if isinstance(node,ast.Assign):
            for t in node.targets:
                if isinstance(t,ast.Name) and t.id in ['DEPENDENCIES','LEAVES']:tables[t.id]=ast.literal_eval(node.value)
    deps=d['immutable_dependencies'];assert deps==tables['DEPENDENCIES'] and len(deps)==24 and tables['LEAVES']==d['negative_mathematical_predecessors']==LEAVES
    for p,h in deps.items():pin(p,h)
    leaves=[];root_claims=[]
    for k,n in enumerate(LEAVES):
        h=ROOT/'proofs/sl3_F_2'/n;r=ROOT/'results/sl3_F_2'/n
        root=read(r/'parent_audit.json');peer=read(h/'independent_verification.json');p=read(h/'verification.json');o=read(r/'ordinary_replay.json');ld=read(h/'data.json')
        assert sha(r/'parent_audit.json')==ROOT_PINS[k] and sha(h/'independent_verification.json')==PEER_PINS[k]
        assert root['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        assert root['historical_frozen_bytes_and_receipts_preserved'] and root['full_primary_specification_source_helpers_and_peer_read'] and root['full_mathematical_original_factor_scope_review_pass']
        assert root['peer_receipt_filename']=='independent_verification.json' and len(root['runs'])==2 and all(z['complete_semantic_receipt_match'] for z in root['runs'])
        assert {z['source'] for z in root['runs']}=={'verify.py','independent_audit.py'}
        assert len(root['frozen_pins'])==9
        for f,hsh in root['frozen_pins'].items():
            assert deps[str((h/f).relative_to(ROOT))]==hsh;pin(h/f,hsh)
        assert o['all_frozen_bytes_unchanged'] and o['primary_ordinary_complete'] and o['complete_semantic_receipt_match_except_timing']
        assert {key:val for key,val in p.items() if key!='seconds'}=={key:val for key,val in o['ordinary_complete_result'].items() if key!='seconds'}
        assert peer['subject_hashes']==o['frozen_pins'] and peer['subject_bytes_unchanged'] and peer['audit_source_sha256']==sha(h/'independent_audit.py') and peer['independent_geometry_sha256']==sha(h/'independent_geometry.py')
        assert peer['ordinary_replay_sha256']==sha(r/'ordinary_replay.json')
        assert not ld['immutable_dependencies'] and not ld['negative_mathematical_predecessors']
        assert root['formal_pending'] and peer['formal_pending'] and ld['formal_pending'] and not root['production_admitted'] and not peer['production_admitted'] and not ld['production_admitted']
        assert root['certified_interval']==ld['global_certified_interval']==[18,19] and root['global_rank_claim'] is None and peer['global_rank_claim'] is None and ld['global_rank_claim'] is None
        assert not ld['J2_excluded'] and not ld['whole_H10_excluded']
        claim='precise_H10_mixed_J3_excluded' if k==0 else 'all9_regular_regular_J3_excluded';assert root[claim] and ld[claim]
        leaves.append(ld);root_claims.append(dict(leaf=n,parent_sha256=ROOT_PINS[k],peer_sha256=PEER_PINS[k],root_runs=2,original_scope_claim=claim))
    mixed,regular=leaves
    T=G.actual();R={u:[T[u][a] for a in G.U] for u in range(256)};rank={u:G.rank(rr) for u,rr in R.items()}
    spaces=G.all_spaces();seen=set();canonical={};index={};census=Counter()
    for a in d['all127_actual_S6_planes']:
        S=frozenset(G.span(a['full_original_S6_basis']));E=frozenset(G.ann(S))
        assert S in spaces and S not in seen;seen.add(S);assert G.span(a['full_E2_basis'])==set(E)
        z=min(E-{0,G.X});rr=sorted([rank[z],rank[z^G.X]]);out=[T[z][w] for w in [1,4,64,128]];j=G.rank(out)
        assert a['full_E2_basis']==[G.X,z] and a['all4_actual_Wx_full_third_outputs']==out and a['actual_J_rank']==j and a['actual_non_source_point_ranks']==rr
        assert a['S6_index'] not in index;index[a['S6_index']]=a;census['J'+str(j)]+=1
        if j==3:
            kind='mixed' if rr==[4,6] else 'regular_regular';assert rr in [[4,6],[6,6]]
            census[kind]+=1;canonical[E]=(S,G.span(out),kind)
    assert seen==set(spaces) and len(seen)==len(index)==127 and sorted(index)==list(range(127))
    assert dict(census)==d['exact_plane_census']=={'J2':13,'J3':36,'J4':78,'mixed':27,'regular_regular':9}
    ms={frozenset([0,G.X,a['y'],G.X^a['y']]):a for a in mixed['all27_actual_mixed_cross_space_contexts']}
    rs={frozenset(G.span(a['full_E2_basis'])):a for a in regular['all9_canonical_regular_regular_J3_contexts']}
    assert len(ms)==27 and len(rs)==9 and not(set(ms)&set(rs)) and set(ms)|set(rs)==set(canonical)
    bindings=d['all36_canonical_same_original_leaf_bindings'];bound=set()
    for b in bindings:
        E=frozenset(G.span(b['full_E2_basis']));assert E in canonical and E not in bound;bound.add(E)
        S,Q,kind=canonical[E];assert G.span(b['full_original_S6_basis'])==set(S) and G.span(b['all4_actual_Wx_full_third_outputs'])==Q
        assert b['completed_leaf_kind']==kind and b['completed_leaf_name']==LEAVES[0 if kind=='mixed' else 1]
        assert b['arbitrary_original_circuit_words']==list(range(1,32))
        for key,val in index[b['S6_index']].items():assert b[key]==val
        if kind=='mixed':
            m=ms[E];assert m['S6_index']==b['S6_index'] and m['x']==G.X and rank[m['y']]==4 and rank[m['z']]==6 and G.span(m['actual_full_Q3_basis'])==Q
            assert G.rank(m['actual_L6_basis'])==6 and G.span(m['physical_Wy_basis'])==G.ann(R[m['y']])
            assert all(not G.dot(c,w) for c in Q for w in G.span(m['physical_Wy_basis']))
        else:
            r=rs[E];assert r['S6_index']==b['S6_index'] and G.span(r['full_original_S6_basis'])==set(S) and G.span(r['all4_actual_Wx_third_outputs'])==Q and r['actual_non_source_contraction_ranks']==[6,6]
    assert len(bound)==36
    normals=d['all28_full_input_inverse_covector_normalizations']
    assert normals==regular['all28_full_input_inverse_covector_normalizations']==mixed['actual_complete_input_inverse_covector_transport_cover']['all28_actual_source_normalizations']
    sem={x for x in range(1,256) if G.mm(G.mat(x),G.mat(x))==G.mat(x)};assert len(normals)==28 and {n['actual_semisimple_center'] for n in normals}==sem
    maps={tuple(G.coord(G.mm(G.mm(g,G.mat(a)),gi)) for a in G.U) for g,gi in G.gl3()}
    for n in normals:
        im,bk,du=n[IM],n[BK],n[DU];x=n['actual_semisimple_center']
        assert tuple(im) in maps and G.combo(im,x)==G.X and all(G.combo(bk,G.combo(im,v))==v for v in range(256))
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[G.combo(im,a)][G.combo(im,b)],G.combo(im,c))==G.dot(T[a][b],c)
        for c,i in product(range(256),range(8)):assert G.dot(G.combo(du,c),im[i])==G.dot(c,G.U[i])
    assert d['full_trace_transport_coefficients']==14336 and d['full_original_covector_pairings']==57344
    physical={}
    for b in d['all1008_original_physical_J3_plane_bindings']:
        x=b['original_SEM_x'];E=frozenset(G.span(b['full_original_E2_basis']));key=(x,E);assert key not in physical
        physical[key]=b;v=min(E-{0,x});n=normals[b['normalization_index']];im,du=n[IM],n[DU]
        assert n['actual_semisimple_center']==x and b['full_original_E2_basis']==[x,v] and len(E)==4
        S=G.span(b['full_original_S6_basis']);assert len(S)==64 and G.ann(S)==set(E)
        Q=G.span(T[v][w] for w in G.ann(R[x]));assert len(Q)==8 and G.span(b['actual_full_Q3_basis'])==Q
        ce=frozenset(G.combo(im,w) for w in E);cs,cq,kind=canonical[ce]
        assert {G.combo(du,a) for a in S}==set(cs) and {G.combo(du,a) for a in Q}==cq
        assert b['completed_leaf_kind']==kind and b['completed_leaf_name']==LEAVES[0 if kind=='mixed' else 1]
        assert G.span(index[b['canonical_S6_index']]['full_E2_basis'])==set(ce)
    expected={(x,frozenset([0,x,v,v^x])) for x in sem for v in range(1,256) if v!=x and G.rank(T[v][w] for w in G.ann(R[x]))==3}
    assert len(expected)==len(physical)==1008 and set(physical)==expected
    mk={(a['original_SEM_x'],frozenset([0,a['original_SEM_x'],a['original_low_rank4_y'],a['original_rank6_z']])) for a in mixed['actual_complete_input_inverse_covector_transport_cover']['all756_original_mixed_physical_pair_bindings']}
    rk={(a['original_SEM_x'],frozenset([0,a['original_SEM_x'],a['original_v'],a['original_z']])) for a in regular['all252_original_physical_regular_pair_bindings']}
    assert len(mk)==d['mixed_physical_pairs']==756 and len(rk)==d['regular_physical_pairs']==252 and not(mk&rk) and mk|rk==expected
    assert all(physical[k]['completed_leaf_kind']=='mixed' for k in mk) and all(physical[k]['completed_leaf_kind']=='regular_regular' for k in rk)
    iface=dict(I_count=5,H_count=10,G_count=3,source='original_A',selected='original_B',other='original_C',full_AH_rank=6,restricted_BH_Wx_rank=4,all_BH_Wx_nonzero=True,C_H_x=1,C_G_x=0,A_I_x=1,A_H_G_x=0,B_I_Wx_zero=True,original_H_zero_AB_product=True)
    assert d['identical_original_interface']==iface and d['all31_original_circuit_words_retained']==list(range(1,32))
    assert d['all6_original_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for a in product(G.U,repeat=3):assert G.dot(T[a[0]][a[1]],a[2])==G.dot(T[a[p[0]]][a[p[1]]],a[p[2]])
    assert d['whole_family_symmetry_coefficients']==3072
    for k in ['no_negative_leaf_imported_or_executed','all_leaf_primary_ordinary_peer_restored_root_provenance_authenticated','no_source_weight4or5_split','no_selected_own_point_floor_inferred','all_zero_equal_allowed_restrictions_and_invisible_lifts_preserved','complete_precise_H10_J3_excluded','formal_pending']:assert d[k] is True
    for k in ['J2_excluded','J4_prefix_reproved','whole_H10_excluded','whole_mu1_excluded','production_admitted']:assert d[k] is False
    assert d['solver_calls']==0 and d['global_rank_claim'] is None and d['extension_field_rank_claim'] is None and d['global_certified_interval']==[18,19]
    for p,h in pinned.items():assert sha(ROOT/p)==h,p
    return dict(status='INDEPENDENT_COMPLETE_SAME_ORIGINAL_H10_J3_PHYSICAL_TWO_LEAF_COMPOSITION_PASS',subject_hashes=PINS,audit_source_sha256=sha(H/'independent_audit.py'),independent_geometry_sha256=sha(H/'independent_geometry.py'),ordinary_replay_sha256=sha(ordinary_path),authenticated_unique_subject_and_dependency_pins=len(pinned),exact_immutable_dependency_files=24,completed_restored_leaf_interfaces=root_claims,actual_canonical_original_S6_domains=127,actual_complete_J3_partition=dict(mixed=27,regular_regular=9),all36_identical_original_canonical_leaf_bindings=36,actual_source_normalizations=28,full_trace_transport_coefficients=14336,full_covector_pairings=57344,all1008_original_physical_J3_planes=1008,exact_disjoint_physical_mixed_regular_partition=[756,252],all31_original_circuit_words_retained=True,all6_whole_original_family_roles_and3072_actual_symmetry_coefficients_checked=True,full_original_source_selected_other_and_S6_BH4_interfaces_retained=True,complete_precise_H10_J3_excluded=True,J2_or_whole_H10_excluded=False,no_selected_own_point_floor_inferred=True,negative_leaf_verifier_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19],subject_bytes_unchanged=True,seconds=time.monotonic()-start)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();out=run();p=H/'independent_verification.json'
    if a.freeze:assert not p.exists();p.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Separate actual regular-pair and original binary activity interface audit.
No primary, mixed negative, theorem output, compiler or solver is imported.
The local geometry file is an immutable copy of this reviewer's tuple
matrix/low-pivot primitive; its unused mixed-space routines are not called.
"""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,json,time,argparse
import independent_geometry as G
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
PINS={
 'README.md':'1ae20923a2ecd6ec1385ea504693265e107860a92fbbb3e32baa9edb76da97e5',
 'verify.py':'5f44ca5cae067ff1a0a73089c7f4c2db0bc8966121ae816ff56c9cefeb4fe842',
 'data.json':'7ca54dac88617b64ea28d7ecaf37fbd934d7587b7306af7ba7ad051c13c5a2a3',
 'verification.json':'0725d7538327893e339a4c8ea291b4a7f315465a52fe7cc23cc3823436c305c6',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'6ccc13302e54fd3d3e9c3408554c99453ff163fbd908082bf4cc907bdd28eaa2',
}
IM='full_input_images';BK='full_inverse_input_images';DU='full_original_covector_images'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run():
    start=time.monotonic()
    for f,h in PINS.items():assert sha(HERE/f)==h
    data=json.loads((HERE/'data.json').read_text());p=json.loads((HERE/'verification.json').read_text())
    op=ROOT/'results/sl3_F_2'/HERE.name/'ordinary_replay.json';o=json.loads(op.read_text())
    assert o['all_frozen_bytes_unchanged'] and o['primary_ordinary_complete'] and o['complete_semantic_receipt_match_except_timing']
    assert o['frozen_pins']==PINS
    assert {k:v for k,v in p.items() if k!='seconds'}=={k:v for k,v in o['ordinary_complete_result'].items() if k!='seconds'}
    assert not data['immutable_dependencies'] and not data['negative_mathematical_predecessors']
    T=G.actual();R={v:[T[v][u] for u in G.U] for v in range(256)};ranks={v:G.rank(r) for v,r in R.items()}
    assert Counter(ranks[v] for v in range(1,256))=={4:49,6:206}
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert gram==data['actual_trace_Gram_rows'] and G.rank(gram)==8
    assert data['actual_literal_trace_zero_matrix_basis']==[sum(v<<i for i,v in enumerate(G.mat(a))) for a in G.U]
    spaces=G.all_spaces();seen=set();index={};census=Counter();regular={}
    for d in data['all127_canonical_actual_S6_domains']:
        S=frozenset(G.span(d['full_original_S6_basis']));E=G.span(d['full_E2_basis'])
        assert S in spaces and S not in seen and G.ann(S)==E and G.rank(d['full_original_S6_basis'])==6
        seen.add(S);index[d['S6_index']]=d
        v=min(E-{0,G.X});z=v^G.X;out=[T[v][w] for w in [1,4,64,128]];j=G.rank(out);rr=sorted([ranks[v],ranks[z]])
        assert d['full_E2_basis']==[G.X,v] and d['v']==v and d['z']==z and d['all4_actual_Wx_third_outputs']==out and d['actual_J_rank']==j and d['actual_non_source_contraction_ranks']==rr
        census['J'+str(j)]+=1
        if j==3:census['J3_regular_regular' if rr==[6,6] else 'J3_mixed']+=1
        if j==3 and rr==[6,6]:regular[v]=d
    assert seen==set(spaces) and len(index)==len(seen)==127 and sorted(index)==list(range(127))
    assert dict(census)==data['exact_plane_census']=={'J2':13,'J3':36,'J4':78,'J3_regular_regular':9,'J3_mixed':27}
    assert sorted(regular)==[18,24,26,34,40,42,50,56,58]
    selected=data['all9_canonical_regular_regular_J3_contexts'];assert len(selected)==9 and {d['v'] for d in selected}==set(regular)
    for d in selected:
        assert all(d[k]==v for k,v in regular[d['v']].items())
        for role in ['v','z']:
            rr=R[d[role]];assert d['actual_'+role+'_full_contraction_rows']==rr
            G.positive(rr,d['positive_'+role+'_rank6_minor'])
            assert len(d['positive_'+role+'_rank6_minor']['actual_row_indices'])==6
    gl=G.gl3();allmaps={tuple(G.coord(G.mm(G.mm(g,G.mat(a)),gi)) for a in G.U) for g,gi in gl}
    sem={x for x in range(1,256) if G.mm(G.mat(x),G.mat(x))==G.mat(x)}
    normals=data['all28_full_input_inverse_covector_normalizations'];assert len(normals)==28 and {n['actual_semisimple_center'] for n in normals}==sem
    for n in normals:
        x=n['actual_semisimple_center'];im,bk,du=n[IM],n[BK],n[DU]
        assert tuple(im) in allmaps and G.combo(im,x)==G.X and all(G.combo(bk,G.combo(im,v))==v for v in range(256))
        assert {G.combo(im,w) for w in G.ann(R[x])}==G.span(G.W)
        for a,b,c in product(G.U,repeat=3):assert G.dot(T[G.combo(im,a)][G.combo(im,b)],G.combo(im,c))==G.dot(T[a][b],c)
        for c,i in product(range(256),range(8)):assert G.dot(G.combo(du,c),im[i])==G.dot(c,G.U[i])
    assert data['full_trace_transport_coefficients']==14336 and data['full_covector_pairings']==57344
    physical=data['all252_original_physical_regular_pair_bindings'];seen=set();patterns=0
    for d in physical:
        x,v,z=d['original_SEM_x'],d['original_v'],d['original_z'];n=normals[d['normalization_index']]
        canonical=index[d['canonical_S6_index']];im,bk,du=n[IM],n[BK],n[DU]
        assert n['actual_semisimple_center']==x and v==G.combo(bk,canonical['v']) and z==G.combo(bk,canonical['z'])==v^x
        key=(x,tuple(sorted([v,z])));assert key not in seen;seen.add(key)
        S=G.span(d['full_original_S6_basis']);wx=d['full_original_Wx_basis']
        assert G.rank(d['full_original_S6_basis'])==6 and G.ann(S)=={0,x,v,z} and {G.combo(du,a) for a in S}==G.span(canonical['full_original_S6_basis'])
        assert wx==[G.combo(bk,w) for w in [1,4,64,128]] and G.span(wx)==G.ann(R[x])
        out=[T[v][w] for w in wx];assert out==d['all4_original_Wx_third_outputs'] and G.rank(out)==3
        assert {G.combo(du,a) for a in G.span(out)}==G.span(canonical['all4_actual_Wx_third_outputs'])
        for role,t in [('v',v),('z',z)]:
            assert d['original_'+role+'_actual_full_contraction_rows']==R[t] and ranks[t]==6
            G.positive(R[t],d['positive_'+role+'_rank6_minor']);assert len(d['positive_'+role+'_rank6_minor']['actual_row_indices'])==6
        I=[[a for a in range(256) if G.dot(a,x)==1 and G.dot(a,v)==b] for b in range(2)]
        GG=[[a for a in range(256) if G.dot(a,x)==0 and G.dot(a,v)==b] for b in range(2)]
        H=sorted(G.ann([x,v]));assert all(len(c)==64 for c in I+GG) and len(H)==64
        assert I==d['all128_original_I_covectors_by_v_value'] and GG==d['all128_original_G_covectors_by_v_value'] and H==d['all64_original_H_covectors_killing_E']
        for a in range(256):
            ax,av,az=[G.dot(a,t) for t in [x,v,z]]
            assert az==ax^av and av+az==(1 if ax else 2*av);patterns+=1
    expected=set()
    for x in sem:
        wx=G.ann(R[x])
        for v in range(1,256):
            z=v^x
            if v<z and ranks[v]==ranks[z]==6 and G.rank(T[v][w] for w in wx)==3:expected.add((x,(v,z)))
    assert len(seen)==252 and seen==expected and patterns==64512
    pats=data['all256_original_I5_G3_binary_activity_patterns'];keys=set()
    assert len(pats)==256
    for r in pats:
        iv,gv=r['original_I5_values_at_v'],r['original_G3_values_at_v'];assert len(iv)==5 and len(gv)==3 and all(v in [0,1] for v in iv+gv)
        key=tuple(iv+gv);assert key not in keys;keys.add(key)
        av=iv+[0]*10+gv;az=[1^b for b in iv]+[0]*10+gv
        assert av==r['all18_original_A_values_at_v'] and az==r['all18_original_A_values_at_z']
        wv,wz=sum(av),sum(az);assert r['source_activity_at_v']==wv and r['source_activity_at_z']==wz and r['exact_pair_activity']==wv+wz==5+2*sum(gv)<=11
        assert not(wv>=6 and wz>=6) and r['actual_rank6_floor_pair_cannot_both_hold']
    assert keys==set(product([0,1],repeat=8)) and data['original_slot_roles']=={'I':list(range(5)),'H':list(range(5,15)),'G':list(range(15,18))}
    assert data['all6_whole_family_role_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for a in product(G.U,repeat=3):assert G.dot(T[a[0]][a[1]],a[2])==G.dot(T[a[p[0]]][a[p[1]]],a[p[2]])
    assert data['full_mode_symmetry_coefficients']==3072
    for k in ['no_restriction_that_G_is_active_at_v','zero_G_restrictions_retained','same_original_full_factor_and_source_selected_other_roles_preserved','all9_regular_regular_J3_excluded','formal_pending']:assert data[k] is True
    for k in ['mixed_J3_excluded','whole_J3_excluded','J2_excluded','whole_H10_excluded','production_admitted']:assert data[k] is False
    assert data['solver_calls']==0 and data['global_rank_claim'] is None and data['extension_field_rank_claim'] is None and data['global_certified_interval']==[18,19]
    for f,h in PINS.items():assert sha(HERE/f)==h
    return dict(status='INDEPENDENT_REGULAR_PAIR_COMPLETE_ACTUAL_PLANES_AND_ORIGINAL_SOURCE_ACTIVITY_PASS',subject_hashes=PINS,audit_source_sha256=sha(HERE/'independent_audit.py'),independent_geometry_sha256=sha(HERE/'independent_geometry.py'),ordinary_replay_sha256=sha(op),actual_GL3=168,all127_original_S6_planes=127,complete_plane_census=dict(census),canonical_regular_pairs=9,canonical_positive_rank6_minors=18,all28_full_input_inverse_covector_normalizations=28,full_trace_transport_coefficients=14336,full_covector_pairings=57344,complete_physical_regular_pairs=252,physical_positive_rank6_minors=504,all_original_physical_covector_activity_checks=patterns,complete_I5_G3_original_binary_patterns=256,whole_family_role_symmetry_coefficients=3072,mathematical_review_sha256=PINS['INDEPENDENT_MATHEMATICAL_REVIEW.md'],no_mixed_negative_dependency=True,nine_regular_regular_J3_only=True,whole_J3_or_J2_or_H10_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19],subject_bytes_unchanged=True,seconds=time.monotonic()-start)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();r=run();p=HERE/'independent_verification.json'
    if args.freeze:assert not p.exists();p.write_text(json.dumps(r,indent=2)+'\n')
    print(json.dumps(r,indent=2))
if __name__=='__main__':main()

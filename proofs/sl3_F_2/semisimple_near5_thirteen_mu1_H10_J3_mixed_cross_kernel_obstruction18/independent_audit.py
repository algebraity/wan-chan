"""Independent literal matrix, low-pivot row-space and original-column audit.

Imports only the separate tuple-matrix primitive/geometry in this directory.
The primary tagged kernel and quotient bit layout are decoded solely to read
its published row masks; the complete equations are independently generated
using low-pivot D and ten orthogonal L functionals, rather than 96 quotient
coordinate rows. No primary module, solver, compiler or predecessor is run.
"""
from pathlib import Path
from itertools import product, permutations
from collections import Counter
import argparse
import hashlib
import json
import time
import independent_geometry as G

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
PINS={
 'README.md':'f96e58f5bfb42bc323c12131d7afd7b8d362f8e8b64e994c1ffd87b05a4fb5d7',
 'verify.py':'c49d9eb86b7ccf871a97f9dba87966766e278d828ca25410986e16063d3f3a6b',
 'data.json':'639b44e380ab3b3b08ed2eddbaf8833eed8a847f4a1102299a0314f2caa25317',
 'verification.json':'edff4f42168935e5ad0dfa3ffab38d94e86ec5bda1fd5c735a2826eb2127f666',
 'INDEPENDENT_MATHEMATICAL_REVIEW.md':'5d40aa09713eebe5a2bf03a84111def44bcc279ccfc225eb8a817ed0f87d496f',
}
REPS=[130,99,210,33]
IM='full_input_images';BK='full_inverse_input_images';DU='full_original_covector_images'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rows(T,wx,wy):
    return [sum(G.dot(T[a][w],v)<<(4*i+j) for i,w in enumerate(wx) for j,v in enumerate(wy)) for a in G.U]
def kernel_columns(columns):
    """Published-mask codec only: tags identify its six original D words."""
    piv={};out=[]
    for i,v in enumerate(columns):
        tag=1<<i
        while v:
            p=v.bit_length()-1
            if p in piv:v^=piv[p][0];tag^=piv[p][1]
            else:piv[p]=(v,tag);break
        if not v:out.append(tag)
    assert len(out)==len(columns)-G.rank(columns)
    assert all(not G.combo(columns,q) for q in out)
    return out
def rem_codec(v,L):
    for r in L:
        if v>>(r.bit_length()-1)&1:v^=r
    return v
def rref_low(rows):
    p={}
    for v in rows:
        while v:
            k=(v&-v).bit_length()-1
            if k in p:v^=p[k]
            else:p[k]=v;break
    for k in sorted(p,reverse=True):
        for j in p:
            if j<k and p[j]>>k&1:p[j]^=p[k]
    return tuple(p[k] for k in sorted(p))
def independent_rows(bs,ds,nibbles):
    return [sum(nibbles[b][j]<<(4*t) for t,b in enumerate(bs) if q>>t&1) for q in ds for j in range(len(nibbles[1]))]
def nibble_table(functionals):
    return {b:[sum(G.dot(f,G.tensor_product(b,1<<j))<<j for j in range(4)) for f in functionals] for b in range(1,16)}
def check_minor(actual,p):
    ri,ci=p['row_indices'],p['column_indices']
    assert len(ri)==len(ci)==len(set(ri))==len(set(ci))==6
    sq=[sum((actual[i]>>j&1)<<k for k,j in enumerate(ci)) for i in ri]
    assert sq==p['square_rows'] and G.rank(sq)==6 and p['determinant_F2']==1
def geometry(data,T,R,sem,own):
    assert data['actual_literal_matrix_basis']==[sum(b<<(3*i+j) for i in range(3) for j in range(3) for b in [G.mat(v)[3*i+j]]) for v in G.U]
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert gram==data['actual_trace_Gram_rows'] and G.rank(gram)==data['actual_trace_Gram_rank']==8
    allspaces=G.all_spaces();seen=set();census=Counter()
    for d in data['all127_actual_S6_domains']:
        S=frozenset(G.span(d['full_S6_basis']));E=G.span(d['full_E2_basis'])
        assert S in allspaces and S not in seen and G.rank(d['full_S6_basis'])==6 and G.ann(S)==E
        seen.add(S);v=min(E-{0,G.X});assert d['full_E2_basis']==[G.X,v]
        output=[T[v][w] for w in [1,4,64,128]]
        assert output==d['actual_J_outputs'] and G.rank(output)==d['actual_J_rank']
        rr=sorted([G.rank(R[v]),G.rank(R[v^G.X])]);assert rr==d['other_point_ranks']
        census['J'+str(G.rank(output))]+=1
        if G.rank(output)==3 and rr==[6,6]:census['regular_regular_J3']+=1
    assert seen==set(allspaces) and len(seen)==127
    targets={d['y']:d for d in data['all27_actual_mixed_cross_space_contexts']}
    assert len(targets)==27 and set(targets)==set(own)
    for y,d in targets.items():
        o=own[y];wx,wy=d['physical_Wx_basis'],d['physical_Wy_basis']
        assert G.span(wx)==G.span(G.W) and G.span(wy)==G.ann(R[y])
        actual=rows(T,wx,wy);L=d['actual_L6_basis'];ls=G.span(L)
        assert actual==d['all8_actual_cross_first_rows'] and G.rank(actual)==6 and ls==G.span(actual)
        assert G.span(kernel_columns(actual))=={0,G.X,y,G.X^y}
        # Distinct independently completed physical bases give the same space.
        oldw={G.combo(wx,j):j for j in range(16)};oldc={G.combo(wy,j):j for j in range(16)}
        def move(m):return sum(G.dot(m,G.tensor_product(oldw[w],oldc[c]))<<(4*i+j) for i,w in enumerate(o['Wx_basis']) for j,c in enumerate(o['Wy_basis']))
        assert {move(m) for m in ls}==o['L']
        assert G.span(d['actual_full_Q3_basis'])==G.span(T[y][w] for w in G.span(wx))
        assert d['x']==G.X and d['z']==y^G.X and d['k']==o['common_k'] and d['y_type']==o['type_y'] and d['k_type']==o['type_k']
        census[d['y_type']+'_y_'+d['k_type']+'_k']+=1
        check_minor(actual,d['positive_actual_first_rank6_minor'])
        fs=d['all6_L_coordinate_functionals'];assert len(fs)==6 and G.rank(sum(G.dot(f,m)<<i for i,f in enumerate(fs)) for m in L)==6
        # Verify producer quotient coordinates before decoding any row mask.
        assert all(rem_codec(m,L)==0 for m in ls)
        assert all(rem_codec(1<<i,L)^(1<<i) in ls for i in range(16))
        fibers={b:{c for c in range(16) if G.tensor_product(b,c) in ls} for b in range(1,16)}
        r1={G.tensor_product(b,c) for b in fibers for c in fibers[b]-{0}}
        assert r1==set(d['all_actual_rankone_matrices']) and G.span(r1)==G.span(d['actual_rankone_span_basis'])
        assert {b:G.span(v) for b,v in d['all15_actual_middle_fiber_bases']}==fibers
        assert d['all15_middle_multiplicity_caps']==[G.rank(fibers[b])+1 for b in range(1,16)]
        assert {move(m) for m in r1}==o['R1']
        if r1:
            s=d['actual_two_Segre_lines'];b0,c0=s['distinguished_middle_b0'],s['distinguished_third_c0']
            assert r1=={G.tensor_product(b0,c) for c in G.span(s['third_C2_basis'])-{0}}|{G.tensor_product(b,c0) for b in G.span(s['middle_B2_basis'])-{0}}
            eta=d['all3_actual_R3_quotient_functionals']
            assert len(eta)==3 and all(not G.dot(f,r) for f in eta for r in r1)
            assert G.rank(sum(G.dot(f,m)<<i for i,f in enumerate(eta)) for m in L)==3
        else:assert d['actual_two_Segre_lines'] is None and not d['all3_actual_R3_quotient_functionals']
    assert dict(census)==data['exact_actual_plane_type_census']
    assert dict(census)=={'J2':13,'J3':36,'J4':78,'regular_regular_J3':9,'SEM_y_SEM_k':12,'SEM_y_FLAG_k':3,'FLAG_y_SEM_k':6,'FLAG_y_FLAG_k':6}
    return targets
def check_map(T,m,x):
    im,bk,du=m[IM],m[BK],m[DU]
    assert all(len(v)==8 and G.rank(v)==8 for v in [im,bk,du]) and G.combo(im,x)==G.X
    assert all(G.combo(bk,G.combo(im,v))==v for v in range(256))
    for a,b,c in product(G.U,repeat=3):assert G.dot(T[G.combo(im,a)][G.combo(im,b)],G.combo(im,c))==G.dot(T[a][b],c)
    for c,i in product(range(256),range(8)):assert G.dot(G.combo(du,c),im[i])==G.dot(c,G.U[i])
def transports(data,T,R,sem,own,targets):
    r=data['actual_complete_input_inverse_covector_transport_cover'];gl=G.gl3()
    literal_conjugations={tuple(G.coord(G.mm(G.mm(g,G.mat(a)),gi)) for a in G.U) for g,gi in gl}
    normals=r['all28_actual_source_normalizations'];assert len(normals)==28 and {n['actual_semisimple_center'] for n in normals}==sem
    for n in normals:
        assert tuple(n[IM]) in literal_conjugations;check_map(T,n,n['actual_semisimple_center'])
        assert {G.combo(n[IM],v) for v in G.ann(R[n['actual_semisimple_center']])}==G.span(G.W)
    ownautos=G.physical_automorphisms(T)
    stab=r['all12_actual_x_fixing_conjugation_transpose_maps']
    assert len(stab)==12 and {tuple(m[IM]) for m in stab}=={tuple(m['images']) for m in ownautos}
    for m in stab:
        check_map(T,m,G.X)
        g=tuple(m['conjugating_matrix']>>i&1 for i in range(9));gi=tuple(m['conjugating_inverse']>>i&1 for i in range(9))
        assert (g,gi) in gl and G.mm(G.mm(g,G.mat(G.X)),gi)==G.mat(G.X)
        def tr(a):return tuple(a[3*j+i] for i in range(3) for j in range(3))
        assert m[IM]==[G.coord(G.mm(G.mm(g,tr(G.mat(a)) if m['uses_full_matrix_transpose'] else G.mat(a)),gi)) for a in G.U]
    orbits={rep:{G.combo(a['images'],rep) for a in ownautos} for rep in REPS}
    assert [len(orbits[rep]) for rep in REPS]==[12,3,6,6] and set().union(*orbits.values())==set(own)
    for y,o in own.items():
        for a in ownautos:G.transport_cross(o,own[G.combo(a['images'],y)],a['images'],a['back'])
    binds=r['all27_canonical_physical_orbit_bindings'];assert len(binds)==27 and {b['canonical_y'] for b in binds}==set(own)
    for b in binds:
        y,rep=b['canonical_y'],b['representative_y'];a=stab[b['actual_x_fixing_automorphism_index']]
        assert y in orbits[rep] and G.combo(a[IM],y)==rep and G.combo(a[IM],own[y]['common_k'])==own[rep]['common_k']
    composed=r['all336_composed_full_input_inverse_covector_maps'];assert len(composed)==336
    for k,m in enumerate(composed):
        ni,si=m['normalization_index'],m['stabilizer_index'];assert k==12*ni+si
        n,s=normals[ni],stab[si]
        assert m[IM]==[G.combo(s[IM],v) for v in n[IM]] and m[BK]==[G.combo(n[BK],v) for v in s[BK]] and m[DU]==[G.combo(s[DU],v) for v in n[DU]]
        assert m['original_SEM_x']==n['actual_semisimple_center'];check_map(T,m,m['original_SEM_x'])
    full=r['all756_original_mixed_physical_pair_bindings'];seen=set()
    for b in full:
        x,y,rep=b['original_SEM_x'],b['original_low_rank4_y'],b['representative_y'];m=composed[b['composed_full_map_index']]
        assert (x,y) not in seen;seen.add((x,y))
        assert b['original_rank6_z']==x^y and G.combo(m[IM],x)==G.X and G.combo(m[IM],y)==rep
        wx,wy=b['full_original_Wx_basis'],b['full_original_Wy_basis']
        assert wx==[G.combo(m[BK],v) for v in targets[rep]['physical_Wx_basis']] and wy==[G.combo(m[BK],v) for v in targets[rep]['physical_Wy_basis']]
        assert G.span(wx)==G.ann(R[x]) and G.span(wy)==G.ann(R[y])
        rr=rows(T,wx,wy);assert rr==b['all8_original_cross_first_rows'] and G.span(rr)==G.span(targets[rep]['actual_L6_basis'])
        assert G.span(kernel_columns(rr))=={0,x,y,x^y}
    expected={(x,y) for x in sem for y in range(1,256) if G.rank(R[y])==4 and G.rank(R[x^y])==6 and G.rank(T[y][w] for w in G.ann(R[x]))==3}
    assert len(seen)==756 and seen==expected
    expected_counts={'base_trace_coefficients':28*512,'base_full_dual_pairings':28*2048,'stabilizer_trace_coefficients':12*512,'stabilizer_full_dual_pairings':12*2048,'composed_trace_coefficients':336*512,'composed_full_dual_pairings':336*2048}
    for k,v in expected_counts.items():assert r[k]==v
    return dict(actual_GL3=168,source_normalizations=28,physical_automorphisms=12,canonical_context_transports=324,orbit_sizes=[12,3,6,6],composed_maps=336,actual_mixed_physical_pairs=756,**expected_counts)
def models(data,targets,own):
    summaries=[];digest=hashlib.sha256()
    covers=data['all4_actual_representative_middle_list_covers'];assert [c['representative_y'] for c in covers]==REPS
    for cover in covers:
        y=cover['representative_y'];d=targets[y];o=own[y];L=d['actual_L6_basis']
        ortho=G.kernel(L,16);assert len(ortho)==10
        own_nibbles=nibble_table(ortho)
        residuals={b:[rem_codec(G.tensor_product(b,1<<j),L) for j in range(4)] for b in range(1,16)}
        codec_nibbles={b:[sum((residuals[b][j]>>i&1)<<j for j in range(4)) for i in range(16)] for b in range(1,16)}
        oldw={G.combo(d['physical_Wx_basis'],j):j for j in range(16)}
        bmove={b:sum(G.dot(b,oldw[w])<<i for i,w in enumerate(o['Wx_basis'])) for b in range(1,16)}
        expected=set(G.multisets(o['caps']));got=set();bad=0;census=Counter();nrows=0
        for rec in cover['all_original_middle_list_certificates']:
            bs=rec['b'];assert len(bs)==10 and bs==sorted(bs) and all(1<=b<16 for b in bs)
            key=tuple(sorted(bmove[b] for b in bs));assert key in expected and key not in got;got.add(key)
            rb=G.rank(bs)
            if rec['outcome']=='rank_below4':
                u=rec['positive_nonzero_physical_B_kernel'];assert rb<4 and 0<u<16 and all(not G.dot(u,b) for b in bs)
                bad+=1;continue
            assert rb==4
            B=[sum((b>>i&1)<<t for t,b in enumerate(bs)) for i in range(4)]
            lowD=G.kernel(B,10);assert len(lowD)==6 and G.rank(lowD)==6
            eq60=independent_rows(bs,lowD,own_nibbles);p60=rref_low(eq60)
            C=rec['complete_40bit_C_kernel_basis'];cr=rec['complete_C_constraint_rank']
            assert cr==len(p60) and len(C)==G.rank(C)==40-cr and all(0<c<1<<40 for c in C)
            assert all(not G.dot(c,row) for c in C for row in p60)
            # Decode only the producer's row-mask layout; compare it to the
            # independently generated 60-row system before using any mask.
            codecD=kernel_columns(bs);assert len(codecD)==6 and all(not G.combo(bs,q) for q in codecD)
            assert rref_low(codecD)==rref_low(lowD)
            eq96=independent_rows(bs,codecD,codec_nibbles)
            assert rref_low(eq96)==p60
            columns=[sum(residuals[b][j]<<(16*k) for k,q in enumerate(codecD) if q>>t&1) for t,b in enumerate(bs) for j in range(4)]
            w=rec['witness'];kind=rec['outcome']
            if kind=='fixed_nonzero_first_kernel':
                q=w['original_D_word'];assert 0<q<1024 and not G.combo(bs,q)
                tests=[(q,f) for f in d['all6_L_coordinate_functionals']]
            elif kind=='fixed_proper_physical_image':
                f=w['positive_full_matrix_functional'];v=w['positive_actual_L_matrix']
                assert v in G.span(L) and G.dot(f,v)==1 and 0<f<1<<16
                tests=[(q,f) for q in codecD]
            else:
                assert kind=='fixed_D4_image_in_actual_R3'
                qs=w['all4_independent_original_D_words'];assert len(qs)==G.rank(qs)==4 and all(0<q<1024 and not G.combo(bs,q) for q in qs)
                assert len(d['actual_rankone_span_basis'])==3
                tests=[(q,f) for q in qs for f in d['all3_actual_R3_quotient_functionals']]
            masks=rec['positive_original96row_combination_masks'];assert len(masks)==len(tests)==(12 if kind=='fixed_D4_image_in_actual_R3' else 6)
            for mask,(q,f) in zip(masks,tests):
                assert 0<=mask<1<<96
                target=sum(sum(G.dot(f,G.tensor_product(b,1<<j))<<j for j in range(4))<<(4*t) for t,b in enumerate(bs) if q>>t&1)
                assert G.combo(eq96,mask)==target
                for j,column in enumerate(columns):assert G.dot(mask,column)==(target>>j&1)
                digest.update(mask.to_bytes(12,'little'));digest.update(target.to_bytes(5,'little'))
            census[kind]+=1;nrows+=len(tests)
        assert got==expected
        assert len(got)==cover['all_middle_lists'] and bad==cover['rank_deficient_B_lists'] and len(got)-bad==cover['rank_four_B_lists']
        assert dict(census)==cover['positive_certificate_census'] and nrows==cover['positive_row_identities'] and 40*nrows==cover['direct_original_C_column_pairings']
        summaries.append(dict(representative_y=y,complete_middle_multisets=len(got),rank_deficient=bad,rank_four=len(got)-bad,certificate_census=dict(census),positive_row_identities=nrows,original_C_column_pairings=40*nrows))
    assert sum(s['complete_middle_multisets'] for s in summaries)==53768 and sum(s['rank_four'] for s in summaries)==53726
    assert sum(s['positive_row_identities'] for s in summaries)==323184
    return summaries,digest.hexdigest()
def run():
    started=time.monotonic()
    for name,h in PINS.items():assert sha(HERE/name)==h,(name,sha(HERE/name),h)
    data=json.loads((HERE/'data.json').read_text());primary=json.loads((HERE/'verification.json').read_text())
    ordinary_path=ROOT/'results/sl3_F_2'/HERE.name/'ordinary_replay.json';ordinary=json.loads(ordinary_path.read_text())
    assert ordinary['complete_semantic_receipt_match_except_timing'] and ordinary['all_frozen_bytes_unchanged'] and ordinary['primary_ordinary_complete']
    assert ordinary['frozen_pins']==PINS
    assert {k:v for k,v in primary.items() if k!='seconds'}=={k:v for k,v in ordinary['ordinary_complete_result'].items() if k!='seconds'}
    assert not data['geometry_preflight_only'] and not data['immutable_dependencies'] and not data['negative_mathematical_predecessors']
    T,R,sem,own=G.cross_geometry()
    targets=geometry(data,T,R,sem,own)
    tr=transports(data,T,R,sem,own,targets)
    summary,digest=models(data,targets,own)
    assert data['all6_original_family_permutations']==[list(p) for p in permutations(range(3))]
    for p in permutations(range(3)):
        for args in product(G.U,repeat=3):assert G.dot(T[args[0]][args[1]],args[2])==G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])
    assert data['actual_whole_mode_symmetry_coefficients']==3072
    for k in ['all40_original_C_restriction_bits_independent','all_zero_repeated_C_and_invisible_original_lifts_retained','no_independent_A_resampling_or_arbitrary_GL4_tensor_identification','point_weight4_or5_common_radical_bound_and_H9_negatives_unused','original_outside_P_word_not_restricted','local_ten_column_cross_factorization_excluded','precise_H10_mixed_J3_excluded','formal_pending']:assert data[k] is True
    for k in ['regular_regular_J3_excluded','J2_excluded','whole_H10_excluded','production_admitted']:assert data[k] is False
    assert data['solver_calls']==0 and data['global_rank_claim'] is None and data['extension_field_rank_claim'] is None and data['global_certified_interval']==[18,19]
    for name,h in PINS.items():assert sha(HERE/name)==h
    return dict(status='INDEPENDENT_MIXED_J3_COMPLETE_PHYSICAL_GEOMETRY_AND_ORIGINAL40_VARIABLE_CERTIFICATES_PASS',subject_hashes=PINS,audit_source_sha256=sha(HERE/'independent_audit.py'),independent_geometry_sha256=sha(HERE/'independent_geometry.py'),ordinary_replay_sha256=sha(ordinary_path),independent_actual_matrix_arithmetic=True,independent_descending_physical_bases=True,independent_low_pivot_D_and_ten_orthogonal_functionals=True,producer_96row_encoding_decoded_only_after_complete_rowspace_equivalence=True,all127_original_S6_domains=127,all27_actual_L6_and_complete_rankone_fibers=27,actual_transport_cover=tr,all4_complete_original_middle_multiset_covers=summary,all53726_complete40_variable_C_kernels_checked=True,positive_original_row_identities=323184,direct_original_C_column_pairings=12927360,positive_row_target_stream_sha256=digest,all_original_family_symmetry_coefficients=3072,mathematical_review_sha256=PINS['INDEPENDENT_MATHEMATICAL_REVIEW.md'],precise_H10_mixed_J3_only=True,regular_regular_J3_or_J2_or_whole_H10_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19],subject_bytes_unchanged=True,seconds=time.monotonic()-started)
def main():
    ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args()
    out=run();dest=HERE/'independent_verification.json'
    if a.freeze:
        assert not dest.exists();dest.write_text(json.dumps(out,indent=2)+'\n')
    print(json.dumps(out,indent=2))
if __name__=='__main__':main()

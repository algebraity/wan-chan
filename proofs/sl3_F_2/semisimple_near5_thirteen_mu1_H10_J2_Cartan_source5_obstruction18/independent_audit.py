"""Separate physical original-factor audit of Cartan source-five/six.
No subject source, graph function, prior negative, compiler or solver is run.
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
import independent_source_frames as F

H=Path(__file__).resolve().parent
ROOT=H.parents[2]
SUBJECT={
    'README.md':'be09c9e964880d92ec27b65a023fe96c8d2f3a200a5dacfbec28463bd009a3f8',
    'verify.py':'51427539e77ea80f9e6e98f9700c22f1db0f9c2a355ea1b661e29b2dbcc1c891',
    'data.json':'ff4f2d651331b7466ceebe5d8c60fb0828cd6e6d4cab70f225bc49e6f6a3440e',
    'verification.json':'539dd9eba6957c2c67d6dd334ac7b38d1867de08808f66e3b0040e94370e8df4',
    'dependency_graph.py':'24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79',
    'INDEPENDENT_MATHEMATICAL_REVIEW.md':'cb06a95541128b4d602f74b93baddbd99869b8a30cab0f9320ecfe2e5d9bc737',
    'SECOND_MATHEMATICAL_REVIEW.md':'313568ec372c53d06808fa0df73644d509c976b8b283b2aea7b4af3fd0940d5b',
    'SECOND_SOURCE_MATHEMATICAL_REVIEW.md':'74a3f355b8608d36582581c5b080639b440de4acecff476e4e981603654d1795',
    'PRE_FREEZE_SOURCE_REVIEW.json':'58c334be2ed42a50a1858bcc01ec6912735164f4077cbc558ff04883a60a59c4',
}
OLD_HELPERS={
    'independent_geometry.py':'58cfba30786bf17e566070c538d5c0657db0d8ae420c60ae760f153feb8bf205',
    'independent_provenance.py':'c91f4654fbc6b00e2fe3a669be4c6fe2608b50a6ab068dfa36acb14c8f851d5e',
}
ORDINARY='d7e2d0d71b1959e3489836aa7cf03ba713eff7e51dc2b40a25e77ce85f1fca0c'


def sha(p):
    h=hashlib.sha256()
    with Path(p).open('rb') as f:
        for b in iter(lambda:f.read(1<<20),b''):h.update(b)
    return h.hexdigest()


def read(p):return json.loads(p.read_text())


def minor(rows,p):
    rr,cc=p['row_indices'],p['column_indices']
    assert len(rr)==len(cc)==len(set(rr))==len(set(cc))==4
    a=[sum((rows[i]>>j&1)<<k for k,j in enumerate(cc)) for i in rr]
    assert a==p['literal_square_rows'] and G.rank(a)==4 and p['determinant_F2']==1


def op(b,c,width):return sum(c<<(width*i) for i in range(4) if b>>i&1)


def physical_charts(T,roles,published):
    expected={}
    # Dense descending physical R bases and reversed W basis differ from
    # every literal subject coordinate frame. Full R, including x, is kept.
    for y,r in roles.items():
        for us in [frozenset(r['Q'])]+[frozenset(G.span(r['Q']|{v})) for v in sorted(r['Ky']-{0},reverse=True)]:
            R=G.ann(us);rb=G.greedy(R);wb=G.W;width=len(rb)
            assert width in [5,6] and 64 in R
            rows=[sum(G.dot(T[a][w],v)<<(width*i+j) for i,w in enumerate(wb) for j,v in enumerate(rb)) for a in G.U]
            L=G.span(rows)
            assert len(L)==64 and G.rank(rows)==6
            assert {a for a in range(256) if not G.combo(rows,a)}=={0,64,y,64^y}
            yw=next(c for c in range(16) if G.combo(wb,c)==y)
            for b in range(1,16):
                if G.dot(b,yw):
                    assert all(op(b,c,width) not in L for c in range(1,1<<width))
            expected[y,us]=dict(R=R,rb=rb,rows=rows,L=L,yword=yw)
    assert len(expected)==24
    records=published['all24_full_physical_cross_contexts'];seen=set();triple_sets={}
    rankone_pairings=0
    for c in records:
        y=c['actual_y'];r=roles[y];us=frozenset(G.span(c['allowed_full_G_other_span_basis']))
        key=(y,us);assert key in expected and key not in seen;seen.add(key)
        assert c['actual_role_index']==r['index'] and c['actual_z']==r['z']
        rb=c['full_physical_R_basis'];width=len(rb)
        assert G.span(rb)==expected[key]['R'] and c['full_R_includes_old_x']
        wr=[1,4,64,128]
        rows=[sum(G.dot(T[a][w],v)<<(width*i+j) for i,w in enumerate(wr) for j,v in enumerate(rb)) for a in G.U]
        assert c['full_actual_first_rows']==rows
        ls=G.span(rows)
        assert G.span(c['actual_cross_image_basis'])==ls and len(ls)==64
        assert set(c['full_actual_first_kernel'])=={a for a in range(256) if not G.combo(rows,a)}=={0,64,y,64^y}
        yw=next(w for w in range(16) if G.combo(wr,w)==y)
        assert c['actual_middle_y_word']==yw
        assert c['all8_original_middle_y_one_chart_forms']==[b for b in range(16) if G.dot(b,yw)]
        assert len(c['all8_original_middle_y_one_chart_forms'])==8
        assert c['actual_cross_image_dimension']==c['first_rank_equals_original_D_dimension']==6
        assert c['ten_injective_original_middle_columns_exceed_chart_size']
        fibers={}
        for b in range(1,16):
            fibers[b]=[v for v in range(1,1<<width) if op(b,v,width) in ls]
            rankone_pairings+=(1<<width)-1
            assert not fibers[b] if G.dot(b,yw) else True
        assert c['all15_actual_rankone_fibers']==[dict(middle_word=b,all_nonzero_third_words=fibers[b]) for b in range(1,16)]
        triple_sets[key]={gs for gs in product(sorted(us,reverse=True),repeat=3) if G.rank(gs)==G.rank(us)}
        assert len(triple_sets[key])==(42 if len(us)==4 else 168)
    assert seen==set(expected)
    # Subject U indices are a codec only; map them through exact physical spans.
    ui={}
    for c in records:
        ri=c['actual_role_index'];us=frozenset(G.span(c['allowed_full_G_other_span_basis']))
        choices=[q for q in records if q['actual_role_index']==ri]
        ui[ri,choices.index(c)]=us
    census=Counter()
    for f in published['all3276_same_original_G_full_column_triples']:
        y=next(y for y,r in roles.items() if r['index']==f['actual_role_index'])
        us=ui[f['actual_role_index'],f['allowed_U_index']]
        gs=tuple(f['same_original_full_CG_columns'])
        assert gs in triple_sets[y,us];triple_sets[y,us].remove(gs)
        assert f['exact_G_other_span_dimension']==G.rank(us)
        census[G.rank(us)]+=1
    assert all(not s for s in triple_sets.values()) and census==Counter({2:252,3:3024})
    assert published['zero_and_repeated_original_G_columns_retained'] and published['no_quotient_gauge_or_arbitrary_GL4_tensor_symmetry']
    return dict(all24_actual_chart_spaces_first_kernel_E_and_image_dimension6=True,
        independently_changed_W_and_full_R_bases=True,full_R_retains_x=True,
        all_forbidden_y_one_rankone_products_absent=True,literal_fiber_membership_pairings=rankone_pairings,
        all3276_original_zero_repeated_G_triples=True,rank2_and_rank3_triple_census=dict(census))


def full_six_spaces(roles,Nx,published):
    # Enumerate actual full sets, not the subject's quotient basis ordering.
    twos={frozenset(G.span([a,b])) for a,b in product(Nx,Nx) if G.rank([a,b])==2}
    assert len(twos)==35
    odd={c for c in range(256) if G.dot(c,64)}
    spaces={frozenset(G.span(k|{c})) for k,c in product(twos,odd)}
    assert len(spaces)==1120
    ss=published['all1120_containing_full_original_CIz_span_bases']
    assert len(ss)==len({frozenset(G.span(s)) for s in ss})==1120
    assert {frozenset(G.span(s)) for s in ss}==spaces
    for s in spaces:assert len(s)==8 and {c for c in s if not G.dot(c,64)}<=Nx
    expected={y:{frozenset(G.span(r['Q']|{v})) for v in range(256) if not G.dot(v,64) and G.dot(v,y)} for y,r in roles.items()}
    assert all(len(u)==16 for u in expected.values())
    provided=published['all96_actual_full_CG_spaces_with_y_kernel_Q'];seen=set();basiswords={};stream=hashlib.sha256()
    for r in provided:
        y=next(y for y,t in roles.items() if t['index']==r['actual_role_index']);rr=roles[y]
        u=frozenset(G.span(r['actual_full_CG_span_basis']));key=(r['actual_role_index'],r['actual_full_G_span_index'])
        assert u in expected[y] and (y,u) not in seen;seen.add((y,u))
        assert u&Nx=={0} and {c for c in u if not G.dot(c,y)}==rr['Q']
        assert G.span(r['exact_y_kernel_Q'])==rr['Q'] and r['intersection_with_full_Nx']==[0]
        basiswords[key]={(gs,sum(G.dot(c,y)<<i for i,c in enumerate(gs))) for gs in product(sorted(u-{0},reverse=True),repeat=3) if G.rank(gs)==3}
        assert Counter(w for gs,w in basiswords[key])==Counter({w:24 for w in range(1,8)})
        for si,s in enumerate(ss):
            assert len(G.span(set(s)|set(u)))==64 and G.rank(list(s)+list(u))==6
            stream.update(bytes([key[0],key[1],si&255,si>>8,*s,*r['actual_full_CG_span_basis']]))
    assert seen=={(y,u) for y,uu in expected.items() for u in uu} and len(seen)==96
    assert stream.hexdigest()==published['all107520_direct_full_rank6_S_plus_U_pairings_sha256']
    for ri,ui,*rest in published['all16128_original_ordered_CG_basis_frames']:
        gs,w=tuple(rest[:3]),rest[3]
        assert (gs,w) in basiswords[ri,ui];basiswords[ri,ui].remove((gs,w))
    assert all(not s for s in basiswords.values())
    assert published['exact_final_linear_implication']==dict(source_z_active_terms=6,full_other_C_rank=6,
        actual_source_z_matrix_rank=4,forced_full_selected_B_rank=4,selected_B_image='actual N_z',
        same_original_B_columns_killing_Wz=6,at_most_live_terms=12,completed_SEM_full_decomposition_live_lower=13)
    return dict(independent_full_CIz_space_cover=1120,independent_CG_containing_spaces=96,
        complete_original_CG_ordered_bases=16128,direct_full_rank6_sum_checks=107520,
        published_full_rank6_stream_checked=True,all_full_hidden_lifts_retained=True)


def count_controls(published):
    activity={}
    for w in range(31,-1,-1):
        a,b=w.bit_count()+3,(31^w).bit_count()+3
        if min(a,b)<4:tag,side='ACTUAL_POINT_RANK4_FLOOR',None
        elif min(a,b)==4:tag,side='SEPARATE_TIGHT4_SEVEN_BRANCH',None
        else:tag,side='SOURCE5_SIX_TARGET',0 if a==5 else 1
        activity[w]=(a,b,tag,side)
    for r in published['all32_labeled_original_three_active_G_activity_words']:
        assert r['original_G_y_word']==7
        assert activity.pop(r['original_I_y_word'])==(r['A_y'],r['A_z'],r['case'],r['source5_side'])
    assert not activity
    maps=set()
    for r in published['all20_whole_original_slot_reorientation_maps']:
        iy=tuple(r['old_original_Iy']);iz=[i for i in range(5) if i not in iy]
        assert len(iy)==2 and r['old_original_Iz']==iz and r['original_G']==[15,16,17]
        assert r['same_original_source']=='oldA' and (r['new_selected'],r['new_other']) in [('oldB','oldC'),('oldC','oldB')]
        assert r['new_outside_five']==list(iy)+[15,16,17]
        assert r['new_inside_thirteen']==iz+list(range(5,15))
        assert r['final_z_same_original_active_six']==iz+[15,16,17]
        maps.add((iy,r['new_selected']))
    assert maps==set(product(combinations(range(5),2),['oldB','oldC']))
    rank4={(mu,h):(h.bit_count(),int(h==1023)) for mu,h in product([1,0],range(1023,-1,-1))}
    for mu,h,n,k in published['all2048_rank4_labeled_H_and_new_mu_controls']:assert rank4.pop((mu,h))==(n,k)
    assert not rank4
    words={};compatible={}
    for p,cy,gword,mu in product(range(31,0,-1),[1,0],range(7,-1,-1),[1,0]):
        py,pz=p&3,p>>2;yw=(py if cy else 0)|(gword<<2)
        if py and pz:tag,pp='OLD_UNIQUE_CIRCUIT_INCOMPATIBLE',None
        elif py:
            pp=py;tag='COMPATIBLE_NONZERO_OLD_IY' if yw==(pp if mu else 0) else 'NEW_POINT_WORD_INCOMPATIBLE'
        elif not mu:
            pp=list(range(1,32));tag='COMPATIBLE_ZERO_OLD_IY_MU0' if not yw else 'NEW_POINT_WORD_INCOMPATIBLE'
        else:
            pp=gword<<2;tag='COMPATIBLE_ZERO_OLD_IY_MU1' if yw else 'NEW_POINT_WORD_INCOMPATIBLE'
        words[p,cy,gword,mu]=(yw,pp,tag)
        if tag.startswith('COMPATIBLE_'):compatible[p,cy,gword,mu]=tag
    assert len(words)==992 and len(compatible)==118
    for r in published['all992_full_original_point_and_kernel_controls']:
        key=(r['old_P'],r['old_common_c_y'],r['old_G_C_y_word'],r['new_mu'])
        assert words.pop(key)==(r['new_other_outside_y_word'],r['new_kernel_P_prime'],r['case'])
    assert not words
    expected={};census=Counter()
    for (p,cy,gword,mu),tag in compatible.items():
        py,pz=p&3,p>>2
        for hword in range(1023,-1,-1):
            h=hword.bit_count();g=gword.bit_count()
            inside=pz.bit_count()*cy+h
            ay=p.bit_count()*cy+h+g
            az=p.bit_count()*(1-cy)+(1023^hword).bit_count()+g
            if py:
                assert not pz and not gword and mu==cy and p.bit_count()<=2
                if h<10:code=0 if mu else 1;assert mu or ay<10
                else:code=2;assert az<=2<4
            elif not mu:
                assert not gword and ay==inside and ay+az==p.bit_count()+10
                if ay<10:code=1
                else:code=3;assert az<=3<4
            else:
                assert gword and 18-6<13;code=4
            expected[p,cy,gword,mu,hword]=(inside,ay,az,code);census[code]+=1
    assert len(expected)==120832
    for row in published['all120832_rank5_labeled_H_controls']:
        assert expected.pop(tuple(row[:5]))==tuple(row[5:])
    assert not expected and census==Counter({0:3069,1:17021,2:6,3:384,4:100352})
    assert published['rank5_contradiction_census']=={str(k):census[k] for k in range(5)}
    return dict(all32_activity_words_and_both_source_labels=True,all20_original_full_slot_maps=True,
        all2048_rank4_mu_H_controls=True,all992_point_kernel_words=True,
        compatible_original_point_kernel_controls=118,all120832_labeled_rank5_H_controls=True,
        rank5_contradiction_census=dict(census),zero_mu_arbitrary_kernel_word_retained=True,
        inside_and_total_other_point_bounds_distinguished=True)


def main():
    start=time.monotonic()
    for n,h in {**SUBJECT,**OLD_HELPERS}.items():assert sha(H/n)==h,n
    helper_sha=sha(H/'independent_source_frames.py')
    d=read(H/'data.json');primary=read(H/'verification.json')
    assert d['source_sha256']==primary['source_sha256']==SUBJECT['verify.py']
    assert d['proof_sha256']==primary['proof_sha256']==SUBJECT['README.md'] and primary['data_sha256']==SUBJECT['data.json']
    assert primary['exact_counts']==d['exact_counts'] and primary['complete_three_G_source5_six_exclusion']
    ordinary_path=ROOT/'results/sl3_F_2'/H.name/'ordinary_replay.json'
    assert sha(ordinary_path)==ORDINARY
    ordinary=read(ordinary_path)
    assert ordinary['frozen_sha256']==SUBJECT and ordinary['all_frozen_bytes_preserved']
    assert ordinary['full_receipts_equal_except_seconds'] and ordinary['complete_computed_payload_rebuilt_and_compared']
    assert {k:v for k,v in ordinary['full_ordinary_receipt'].items() if k!='seconds'}=={k:v for k,v in primary.items() if k!='seconds'}
    tree=ast.parse((H/'verify.py').read_text())
    seeds=next(ast.literal_eval(n.value) for n in tree.body if isinstance(n,ast.Assign) and any(isinstance(t,ast.Name) and t.id=='PINS' for t in n.targets))
    seeds[str((H/'dependency_graph.py').relative_to(ROOT))]=SUBJECT['dependency_graph.py']
    assert seeds==d['immutable_dependencies'] and len(seeds)==44
    graph=P.audit(ROOT,seeds,d['declared_dependency_graph'],H/'dependency_graph.py')
    names=['semisimple_minimal12_exclusion18','semisimple_near5_thirteen_zero_mu_small_support18',
        'semisimple_near5_thirteen_zero_mu_point8_obstruction18','semisimple_near5_thirteen_zero_mu_point9_obstruction18',
        'semisimple_near5_thirteen_mu1_H9_complete_obstruction18']
    inherited={}
    for name in names:
        base=ROOT/'proofs/sl3_F_2'/name
        p,q,payload=[read(base/n) for n in ['verification.json','independent_audit.json','data.json']]
        parent=read(ROOT/'results/sl3_F_2'/name/'parent_audit.json')
        assert p['data_sha256']==seeds[str((base/'data.json').relative_to(ROOT))]
        assert p.get('source_sha256',p.get('verifier_sha256'))==seeds[str((base/'verify.py').relative_to(ROOT))]
        assert q.get('subject_data_sha256',q.get('data_sha256'))==p['data_sha256']
        assert q.get('subject_source_sha256',q.get('primary_source_sha256'))==p.get('source_sha256',p.get('verifier_sha256'))
        assert q.get('audit_source_sha256',q.get('independent_source_sha256'))==seeds[str((base/'independent_audit.py').relative_to(ROOT))]
        assert p['status'].endswith('_PASS') and q['status'].endswith('_PASS')
        assert parent['status']=='MATHEMATICAL_REVIEW_PRIMARY_AND_INDEPENDENT_ROOT_REPLAY_PASS_LEAN_PENDING'
        inherited[name]=payload
    sem,small,h8,h9,mu1=[inherited[n] for n in names]
    assert len(sem['all84_ownSEM_live13_instances'])==84 and sem['inherited_ordinary_SEM_restriction_lower']==12
    assert not sem['ordinary_SEM_restriction_rank13_claim'] and not sem['solver_result_used_as_premise']
    assert 'weights5,6,7 excluded' in small['scope'] and h8['complete_precise_zero_mu_otherC8_exclusion']
    assert 'exclude precise zero-mu Cx9' in h9['scope'] and mu1['precise_mu1_inside_H_lower_bound']==10
    assert mu1['selected_own_B_point_lower_bound'] is None
    interface=d['completed_negative_interfaces']
    assert interface['SEM_full_decomposition_radical_live_lower']==13 and not interface['SEM_intrinsic_restriction_rank13_claim']
    assert interface['precise_mu1_inside_H_lower_bound']==interface['precise_zero_mu_other_C_point_lower_bound']==10
    assert interface['zero_mu_lower10_exact_completed_components']==names[1:4]
    assert interface['selected_own_B_point_lower_bound'] is None and not interface['constituent_negative_verifiers_executed']
    assert interface['large_support_bridge_is_in_completed_point9_input']
    T=G.actual();X=64;Nx=G.span(G.N);W=G.span(G.W)
    assert G.span(T[X][u] for u in G.U)==Nx and G.ann(Nx)==W
    primitive=[[T[a][b] for b in G.U] for a in G.U]
    assert primitive==d['all512_actual_trace_coefficients']
    gram=[sum(G.tr(G.mm(G.mat(a),G.mat(b)))<<j for j,b in enumerate(G.U)) for a in G.U]
    assert d['literal_trace_Gram_rows']==gram and G.rank(gram)==8
    assert d['literal_matrix_basis']==[sum(v<<i for i,v in enumerate(G.mat(a))) for a in G.U]
    sems={a for a in range(1,256) if G.mm(G.mat(a),G.mat(a))==G.mat(a)}
    assert len(sems)==28
    section={c:max(v for v in range(256) if T[X][v]==c) for c in Nx}
    spaces=G.all_spaces();seen=set();census=Counter()
    for r in d['all127_actual_E2_S6_domains']:
        e=frozenset([0]+r['actual_E_points']);s=frozenset(G.ann(e))
        assert s in spaces and spaces[s][0]==e and e not in seen;seen.add(e)
        assert G.span(r['actual_S6_basis'])==set(s)
        y=min(set(e)-{0,X});out=[T[y][w] for w in [1,4,64,128]]
        assert r['actual_cross_outputs']==out and r['actual_cross_rank']==G.rank(out);census[G.rank(out)]+=1
    assert len(seen)==127 and census==Counter({2:13,3:36,4:78})
    targets={y for y in sems if y!=X and X^y in sems and not T[X][y]}
    roles={}
    for ri,r in enumerate(d['all6_actual_ordered_Cartan_source5_roles']):
        y,z=r['source_weight5_y'],r['source_weight6_z']
        assert y in targets and z==X^y and r['original_source']==X and y not in roles
        Ny,Nz=[G.span(T[a][u] for u in G.U) for a in [y,z]]
        Ky,Kz,Q=Nx&Ny,Nx&Nz,Ny&Nz
        assert all(len(k)==4 for k in [Ky,Kz,Q]) and G.rank(Ky|Kz|Q)==6
        assert G.span(Ky|Kz)==Nx and G.span(Ky|Q)==Ny and G.span(Kz|Q)==Nz
        assert G.span(T[y][w] for w in W)==Q
        for n,k in [('Nx',Nx),('Ny',Ny),('Nz',Nz),('Ky',Ky),('Kz',Kz),('Q',Q)]:assert G.span(r['full_'+n+'_basis'])==k
        minor([T[y][u] for u in G.U],r['actual_y_rank4_minor']);minor([T[z][u] for u in G.U],r['actual_z_rank4_minor'])
        roles[y]=dict(index=ri,z=z,Ny=Ny,Nz=Nz,Ky=Ky,Kz=Kz,Q=Q)
    assert set(roles)==targets and len(roles)==6
    source=F.audit(G,T,Nx,W,section,d['full_original_source_frame_calibration'])
    cross=physical_charts(T,roles,d['rank4_actual_cross_calibration'])
    final=full_six_spaces(roles,Nx,d['rank5_mu1_full_six_column_calibration'])
    words=count_controls(d['original_point_kernel_count_calibration'])

    # Separate tuple-matrix GL3 cover and complete physical dual maps.
    gl={sum(v<<i for i,v in enumerate(a)):(a,b) for a,b in G.gl3()}
    norms=set()
    for a,b in gl.values():norms.add(G.coord(G.mm(G.mm(a,G.mat(X)),b)))
    assert norms==sems
    transport=d['same_original_physical_transports'];tc=dc=ic=0;centers=set();pairs=set()
    for r in transport['all28_actual_input_inverse_and_full_original_covector_maps']:
        a,b=gl[r['actual_GL3_matrix']]
        assert sum(v<<i for i,v in enumerate(b))==r['actual_GL3_inverse']
        images=[G.coord(G.mm(G.mm(a,G.mat(u)),b)) for u in G.U]
        reverse=[G.coord(G.mm(G.mm(b,G.mat(u)),a)) for u in G.U]
        im=[G.combo(images,v) for v in range(256)];back=[G.combo(reverse,v) for v in range(256)]
        dual=[sum(G.dot(c,v)<<i for i,v in enumerate(reverse)) for c in range(256)]
        x=r['actual_source'];assert x==im[X] and x in sems and x not in centers;centers.add(x)
        assert r['full_input_map']==im and r['full_inverse_input_map']==back and r['same_original_full_covector_map']==dual
        assert all(back[im[v]]==v for v in range(256))
        for aa,bb,cc in product(G.U,repeat=3):
            assert G.dot(T[G.combo(images,aa)][G.combo(images,bb)],G.combo(images,cc))==G.dot(T[aa][bb],cc);tc+=1
        for c,u in product(range(256),G.U):assert G.dot(dual[c],im[u])==G.dot(c,u);dc+=1
        imageN=G.span(T[x][u] for u in G.U)
        secnew={c:max(v for v in range(256) if T[x][v]==c) for c in imageN}
        bindings=r['all6_original_source_role_bindings'];assert len(bindings)==6
        for q in bindings:
            y0=q['canonical_source5_preimage'];rr=roles[y0];y,z=im[y0],im[rr['z']]
            assert [q['actual_source'],q['actual_source5_y'],q['actual_source6_z']]==[x,y,z]
            assert q['same_original_slot_role_map_indices']==list(range(20))
            assert y in sems and z in sems and y^z==x and not T[x][y]
            for n,aa,bb in [('Ky',x,y),('Kz',x,z),('Q',y,z)]:
                actual=G.span(T[aa][u] for u in G.U)&G.span(T[bb][u] for u in G.U)
                assert actual=={dual[c] for c in rr[n]}
            for c,f in product(Nx,repeat=2):
                assert G.dot(dual[c],secnew[dual[f]])==G.dot(c,section[f]);ic+=1
            pairs.add((x,y))
    assert centers==sems and pairs=={(x,y) for x,y in product(sems,repeat=2) if x!=y and not T[x][y] and x^y in sems}
    assert len(pairs)==168 and [tc,dc,ic]==[14336,57344,43008]
    assert {tuple(p) for p in transport['all6_original_family_role_permutations']}==set(permutations(range(3)))
    for p in permutations(range(3)):
        for args in product(G.U,repeat=3):assert G.dot(T[args[p[0]]][args[p[1]]],args[p[2]])==G.dot(T[args[0]][args[1]],args[2])
    assert d['complete_Cartan_J2_three_G_source5_six_original_factor_exclusion']
    assert [d[k] for k in ['original_full_AH_rank','original_restricted_BH_rank','original_D_equals_row_AH_and_ker_BH_dimension']]==[6,4,6]
    for k in ['both_selected_oldB_and_selected_oldC_liveness_derived_before_old_inputs','all_original_zero_repeated_columns_and_full_lifts_retained','total_other_point_and_inside_H_prime_kept_distinct','no_arbitrary_GL4_tensor_symmetry_used']:assert d[k]
    for k in ['tight4_seven_or_two_G_or_whole_H10_exclusion_claim','actual_Lean_or_production_admission_claim','extension_field_or_global_rank_claim']:assert not d[k]
    for n,h in {**SUBJECT,**OLD_HELPERS}.items():assert sha(H/n)==h,n
    assert sha(ordinary_path)==ORDINARY and sha(H/'independent_source_frames.py')==helper_sha
    out=dict(status='INDEPENDENT_COMPLETE_CARTAN_J2_THREE_G_SOURCE5_SIX_ORIGINAL_FACTOR_OBSTRUCTION_PASS',
        audit_source_sha256=sha(__file__),subject_hashes=SUBJECT,
        helper_hashes={**OLD_HELPERS,'independent_source_frames.py':helper_sha},ordinary_receipt_sha256=ORDINARY,
        dependency_graph=graph,all127_physical_E2_S6_domains=True,all6_ordered_Cartan_roles_and12_positive_rank4_minors=True,
        complete_original_source_frames=source,complete_physical_chart_cover=cross,
        complete_full_rank_six_containing_space_cover=final,complete_original_point_and_count_cover=words,
        all28_full_input_inverse_and_covector_maps=True,actual_tensor_transport_coefficients=tc,
        full_original_covector_pairings=dc,full_inverse_form_transport_pairings=ic,
        physical_ordered_Cartan_roles=len(pairs),exact_completed_SEM13_mu1_inside10_zero_mu_total10_interfaces=True,
        intrinsic_SEM13_or_selected_own_floor_claim=False,
        compiler_solver_subject_negative_or_producer_calls=0,all_frozen_subject_bytes_preserved=True,
        tight4_seven_two_G_whole_H10_Lean_admission_extension_or_global_claim=False,
        seconds=time.monotonic()-start)
    dest=H/'independent_verification.json';assert not dest.exists()
    dest.write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()

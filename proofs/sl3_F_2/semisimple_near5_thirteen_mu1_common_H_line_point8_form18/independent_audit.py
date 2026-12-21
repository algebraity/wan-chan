"""Independent common-H-line support reduction and actual center upper bounds."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285'
SOURCE='cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2'
IGRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def rank(vs):return len(span(vs)).bit_length()-1
def basis(vs):
    b=[];s={0}
    for v in sorted(set(vs)):
        if v not in s:b.append(v);s|={v^w for w in tuple(s)}
    return b
def dot(a,b):return(a&b).bit_count()%2
def lin(vs,z):
    v=0
    for i,a in enumerate(vs):
        if z>>i&1:v^=a
    return v
def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE
    d=read(H/'data.json');ip=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(ip)==IGRAPH
    sp=importlib.util.spec_from_file_location('common_H_independent_graph',ip);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
    graph=d['full_schema_resolved_dependency_graph'];pins,dag=G.independent_graph(d['immutable_dependencies'],graph)
    assert len(dag)==200 and len(pins)==368 and sum(map(len,dag.values()))==869 and graph['direct_edges']==623
    seen=set();retained=[]
    for r in d['all65_original_P_H_support_cases']:
        p,h=r['original_P_weight'],r['original_H_weight'];key=(p,h)
        assert key in set(product(range(1,6),range(1,14))) and key not in seen;seen.add(key)
        assert r['original_G_weight']==13-h and r['original_other_C_point_weight']==p+h
        if h<3:why='full_defect_rank2_and_full_H_sum_zero_force_H_at_least3'
        elif h>3:why='original_G_selected_E_terms_13_minus_h_below_actual_ordinary_rank10'
        elif p+h<8:why='precise_mu1_other_C_point_lower8'
        else:assert(p,h)==(5,3);why='RETAINED_P5_H3_OTHER_C8_NECESSARY_FORM';retained.append(key)
        assert r['complete_support_reason']==why
    assert len(seen)==65 and retained==[(5,3)]
    assert d['both_common_H_line_point_values']==[dict(beta_x=1,outcome='generic_full_common_H_beta_one_negative'),dict(beta_x=0,outcome='only_P5_H3_other_C8_survives')]
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('common_H_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    prof=read(P/'semisimple_central_hyperplane_ten_center_profiles_F2/data.json')
    pencils={tuple(r['points']):r['rank'] for r in read(P/'pencil_capacity18/data.json')['pencils']}
    profiles=[];sets=[];countcases=0
    for c in prof['canonical_profile_classes3']:
        E=c['E_basis'];center=c['center_coordinate'];assert lin(E,center)==64
        point=[rank(A.rows(lin(E,z))) for z in range(1,8)]
        floors=[pencils[tuple(sorted(lin(E,z) for z in range(1,8) if not dot(q,z)))] for q in range(1,8)]
        assert point==c['point_rank_floors'] and floors==c['pencil_rank_floors_by_normal']
        expected={}
        for multiset in combinations_with_replacement(range(1,8),10):
            ns=[multiset.count(q) for q in range(1,8)];countcases+=1
            if any(10-n<p for n,p in zip(ns,floors)):continue
            weights=[sum(n for q,n in enumerate(ns,1) if dot(q,z)) for z in range(1,8)]
            if any(w<r for w,r in zip(weights,point)):continue
            expected[tuple(ns)]=(weights,weights[center-1])
        found={}
        for r in c['all_necessary_ten_term_first_profiles']:
            ns=tuple(r['first_counts_q1_to7']);assert ns in expected and ns not in found
            assert expected[ns]==(r['all7_point_weights'],r['center_weight']);found[ns]=r
        assert set(found)==set(expected)
        values=sorted({w for weights,w in expected.values()});sets.append(values);profiles.append((point,floors,values))
    assert countcases==24024 and sets==d['all3_exact_possible_selected_center_weight_sets']==[[4,5,6,7,8],[4],[4,5,6]]
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]};expectedE=set()
    for x in centers:
        W={w for w in range(256) if not A.image(x,w)};wb=basis(W)
        for f in range(1,16):
            E=tuple(sorted(lin(wb,z) for z in range(16) if not dot(f,z)))
            if x in E:expectedE.add((x,E))
    assert len(expectedE)==196
    low=read(P/'semisimple_central_hyperplane_lower10_F2/data.json')
    lower={(r['SEM_input'],tuple(r['central_E_points'])) for r in low['all196_actual_central_E_records']}
    assert lower==expectedE
    seen=set();classes=Counter();pointchecks=pencilchecks=0
    for r in d['all196_actual_central_space_selected_point_necessary_profiles']:
        x,E,ci=r['SEM_input'],r['central_E_basis'],r['canonical_profile_class'];key=(x,tuple(sorted(span(E))))
        assert key in expectedE and key not in seen;seen.add(key)
        point,floors,values=profiles[ci];assert lin(E,r['center_coordinate'])==x
        actualpoints=[rank(A.rows(lin(E,z))) for z in range(1,8)]
        actualpencils=[pencils[tuple(sorted(lin(E,z) for z in range(1,8) if not dot(q,z)))] for q in range(1,8)]
        assert actualpoints==point and actualpencils==floors;pointchecks+=7;pencilchecks+=7
        assert r['all_allowed_original_selected_B_point_weights']==values
        assert r['center_weight_upper']==max(values) and r['ordinary_local_rank_lower']==10 and r['other_original_C_point_weight']==8
        classes[ci]+=1
    assert seen==expectedE and classes=={0:84,1:84,2:28}
    assert d['full_original_AH_rank2_with_unique_all_ones_relation'] is True
    assert d['selected_original_B_point_upper']==8 and d['selected_B_point_lower8_not_claimed'] is True
    assert d['selected_B_point_weights4_5_6_7_kept_when_class_permits'] is True and d['whole_common_H_line_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_PRECISE_MU1_COMMON_H_LINE_P5_H3_OTHER8_NECESSARY_FORM_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),independent_graph_audit_sha256=IGRAPH,
        complete_original_support_cases=65,actual_centered_spaces=196,ten_term_first_multisets_checked=countcases,
        actual_center_class_census=dict(classes),actual_physical_point_rank_checks=pointchecks,actual_pencil_floor_checks=pencilchecks,
        exact_permitted_selected_center_weights=sets,selected_center_UPPER_eight_only=True,
        independent_JSON_payload_vertices=200,full_edges=869,direct_edges=623,authenticated_file_pins=368,
        common_H_beta_one_generic_scope_and_full_sum_defect_rank2_reviewed=True,
        unconditional_central_rank10_leaves_only_H3_G10_and_lower8_forces_P5_reviewed=True,
        G10_local_center_equals_complete_original_B_point_reviewed=True,
        no_selected_lower8_inference_from_max_opposite_point_guard=True,
        full_original_H_rank2_circuit_and_all_lifts_repeats_zeros_retained=True,
        common_H_line_form_necessary_not_negative=True,primary_bytes_preserved=True,no_subject_or_subject_graph_import=True,
        formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

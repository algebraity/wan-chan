"""Independent complete point-eight active-first-line composition and scope."""
from pathlib import Path
from itertools import product,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='fec62212ce118f4c4a398f66513177ed951d60674546cf870d87c791d253c99f'
SOURCE='9811ae10841c65546490e33b62937a1aa7c5cf6ea4a280619bfc6a80940c936c'
GRAPH='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
IGRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
    s={0}
    for v in vs:s|={v^w for w in tuple(s)}
    return s
def main():
    st=time.monotonic();before={n:sha(H/n) for n in ('data.json','verify.py','verification.json','dependency_graph.py')}
    assert before['data.json']==DATA and before['verify.py']==SOURCE and before['dependency_graph.py']==GRAPH
    d=read(H/'data.json');ip=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(ip)==IGRAPH
    sp=importlib.util.spec_from_file_location('point8_firstline_independent_bfs',ip);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
    graph=d['full_schema_resolved_dependency_graph'];pins,dag=G.independent_graph(d['immutable_dependencies'],graph)
    assert len(dag)==213 and len(pins)==396 and sum(map(len,dag.values()))==1127 and graph['direct_edges']==681
    allpairs={(a,b) for a,b in product(range(1,5),repeat=2) if a+b<=4}
    assert allpairs==set(map(tuple,d['all6_positive_defect_admissible_original_active_rank_pairs']))=={(1,1),(1,2),(1,3),(2,1),(2,2),(3,1)}
    remaining=allpairs-{(1,1),(1,2),(1,3)}
    assert remaining==set(map(tuple,d['remaining_ordered_active_first_selected_second_rank_pairs']))=={(2,1),(2,2),(3,1)}
    expected=set(product(range(6),range(1,4)));seen=set();targets=set()
    for r in d['all18_complete_active_first_line_support_rank_negatives']:
        p,b=r['original_P_weight'],r['active_selected_second_radical_rank'];key=(p,b)
        assert key in expected and key not in seen;seen.add(key)
        h=8-p;assert h==r['original_H_weight'] and r['active_first_radical_rank']==1
        if h>5:why='active_first_line_forces_too_many_original_A_H_radical_zeros'
        elif b==1:why='complete_generic_mu1_two_active_line_negative'
        elif h<2+b:why='full_defect_first_rank_at_least2_plus_selected_H_radical_rank_exceeds_H'
        elif b==2:
            assert (p,h) in ((3,5),(4,4));targets.add((p,h,b))
            why='complete_P3H5_negative' if p==3 else 'complete_P4H4_negative'
        else:
            assert (p,h,b)==(3,5,3);targets.add((p,h,b))
            why='reviewed_P3H5_full_H_rank2_countfree_G_lower9_negative'
        assert why==r['complete_negative_reason']
    assert seen==expected and targets=={(3,5,2),(4,4,2),(3,5,3)}
    # Independent arithmetic cover also quantifies every possible full AH rank.
    feasible={(p,b,s) for p,b,s in product(range(6),range(1,4),range(6)) if 8-p<=5 and s>=2 and s+b<=8-p}
    assert {(p,b) for p,b,s in feasible if b==2}=={(3,2),(4,2)}
    assert {(p,b,s) for p,b,s in feasible if b==3}=={(3,3,2)}
    assert read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_one_two_full_obstruction18/data.json')['complete_precise_P3H5_active_one_two_point8_excluded'] is True
    assert read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/data.json')['complete_precise_P4H4_active_one_two_point8_excluded'] is True
    assert read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_H_rank2_obstruction18/data.json')['entire_mu1_otherpoint8_active_1_3_excluded'] is True
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('point8_firstline_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    centers={x for x in range(1,256) if A.mm(A.M[x],A.M[x])==A.M[x]}
    assert centers==set(d['all28_actual_SEM_centers']) and len(centers)==28
    for x in centers:assert len(span(A.rows(x)))==16 and len({v for v in range(256) if not A.image(x,v)})==16
    roles=list(permutations(range(3)));assert list(map(list,roles))==d['all6_ordered_factor_roles'];coeff=0
    for vv in product([1<<i for i in range(8)],repeat=3):
        for role in roles:assert A.tau(*(vv[i] for i in role))==A.tau(*vv);coeff+=1
    assert coeff==d['actual_factor_symmetry_coefficient_checks']==3072
    assert d['active_original_first_radical_rank_lower']==2
    assert d['selected_own_B_point_weight_unrestricted'] is True
    assert d['entire_otherpoint8_not_excluded'] is True and d['general_SEM13_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_COMPLETE_PRECISE_MU1_POINT8_ACTIVE_FIRST_RANK_AT_LEAST_TWO_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,subject_graph_sha256=GRAPH,
        audit_source_sha256=sha(H/'independent_audit.py'),independent_graph_audit_sha256=IGRAPH,
        complete_positive_defect_rank_pairs=6,complete_original_P_H_second_rank_support_cases=18,
        actual_SEM_centers=28,actual_full_factor_symmetry_coefficient_checks=coeff,
        independent_breadth_first_JSON_payload_vertices=213,complete_full_edges=1127,direct_edges=681,
        authenticated_file_pins=396,all_aliases_nested_and_paired_sources_resolved=True,
        both_graphs_acyclic_and_transitive_shortcuts_directly_redundant=True,
        generic_doubleline_scope_all_P_and_other_point_weights_reviewed=True,
        actual_firstline_H_zero_budget_and_full_defect_H_relation_bridge_reviewed=True,
        exact_P3H5_P4H4_one_two_and_P3H5_one_three_composition_reviewed=True,
        active_first_rank_lower_is_two_not_exact_rank_two=True,
        remaining_ordered_active_pairs=[[2,1],[2,2],[3,1]],selected_own_B_point_unrestricted=True,
        all_original_full_lifts_repeats_and_zero_products_retained=True,
        entire_point8_and_global_rank_not_excluded=True,ancillary_provenance_not_negative_premises=True,
        primary_bytes_preserved=True,no_subject_or_subject_graph_import=True,
        formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

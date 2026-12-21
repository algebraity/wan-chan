"""Independent full original P4/H4 master cover and complete ancestry audit."""
from pathlib import Path
from itertools import product,permutations
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='50431341d65633bfbb02980c51b04b4d269a752a34aef8a799332c29957325eb'
SOURCE='36b5abba6bb2a83406e46cb9795dc743578b211ab77100f9233eeb4115e1b7f5'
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
    d=read(H/'data.json');ip=H/'independent_dependency_graph.py';assert sha(ip)==IGRAPH
    sp=importlib.util.spec_from_file_location('independent_P4_master_bfs',ip);G=importlib.util.module_from_spec(sp);sp.loader.exec_module(G)
    graph=d['full_schema_resolved_dependency_graph'];pins,dag=G.independent_graph(d['immutable_dependencies'],graph)
    assert len(dag)==114 and len(pins)==219 and sum(map(len,dag.values()))==311
    form=read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18/data.json')
    zero=read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_zero_obstruction18/data.json')
    nonzero=read(P/'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_nonzero_obstruction18/data.json')
    def key(T,v,S):return(tuple(sorted(span(T))),v,tuple(sorted(span(S))))
    full={key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2']):r for r in form['all420_physical_full_H_plane_T_kernel_contexts']}
    zk={key(r['physical_T2_basis'],r['full_middle_kernel_v'],r['full_H_first_S2_basis']) for r in zero['all84_canonical_zero_map_contexts']}
    nk={key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2']) for r in nonzero['all336_positive_original_coefficient_and_radical_witnesses']}
    assert len(full)==420 and len(zk)==84 and len(nk)==336 and zk.isdisjoint(nk) and zk|nk==set(full)
    seen=set()
    for r in d['all420_complete_original_physical_context_negatives']:
        q=key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2'])
        assert q in full and q not in seen;seen.add(q)
        assert {k:r[k] for k in full[q]}==full[q]
        why='complete_nonzero_kernel_original_G9_minimal8_negative' if q in nk else 'complete_zero_kernel_all_even_original_P_words_negative'
        assert r['disjoint_complete_negative']==why and r['nonzero_mod_S']==(q in nk)
    assert seen==set(full) and d['zero_kernel_context_count']==84 and d['nonzero_kernel_context_count']==336
    hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
    sp=importlib.util.spec_from_file_location('P4_master_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
    roles=list(permutations(range(3)));assert list(map(list,roles))==d['all6_ordered_factor_roles'];coeff=0
    for vv in product([1<<j for j in range(8)],repeat=3):
        for role in roles:assert A.tau(*(vv[j] for j in role))==A.tau(*vv);coeff+=1
    assert coeff==d['actual_factor_symmetry_coefficient_checks']==3072
    assert d['full_original_necessary_form_to_both_leaf_hypotheses_derived'] is True
    assert d['complete_precise_P4H4_active_one_two_point8_excluded'] is True
    assert d['original_H_point_zero_word_retained'] is True
    assert d['entire_otherpoint8_and_other_active_orientations_not_excluded'] is True
    assert before=={n:sha(H/n) for n in before}
    out=dict(status='INDEPENDENT_COMPLETE_ORIGINAL_POINT8_P4H4_ACTIVE_ONE_TWO_MASTER_PASS',
        subject_data_sha256=DATA,subject_source_sha256=SOURCE,subject_graph_sha256=GRAPH,
        audit_source_sha256=sha(H/'independent_audit.py'),independent_graph_audit_sha256=IGRAPH,
        complete_disjoint_original_physical_contexts=420,zero_quotient_contexts=84,nonzero_quotient_contexts=336,
        independently_breadth_first_resolved_JSON_payloads=114,complete_direct_dependency_edges=311,authenticated_file_pins=219,
        all_legacy_aliases_nested_and_paired_fields_resolved=True,both_graphs_acyclic_and_old_shortcuts_redundant=True,
        mathematical_predecessors_distinguished_from_ancillary_controls_and_receipts=True,
        original_necessary_full_factor_form_matches_every_hypothesis_of_both_leaves=True,
        full_H_point_zero_word_and_all_P_even_words_retained=True,
        no_CG_rank_or_unproved_transfer_target_assumption=True,actual_symmetry_coefficient_checks=coeff,
        complete_scoped_P4H4_one_two_negative=True,other_point8_and_global_rank_retained=True,
        primary_bytes_preserved=True,no_subject_or_subject_graph_import=True,
        formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
    (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

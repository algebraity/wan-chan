"""Complete full-original P4/H4 point8 active-(1,2) composition."""
from pathlib import Path
from itertools import product,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18':('5662bbb248ec631aafbcba83e36c226b71f520a292148c96e016129a1e23d190','3ac775600d70f181c868480c96982e0c673edb49b56b37d3446a3a6bc9bf6f81'),
 'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_zero_obstruction18':('232578fbd18bb9d30906ba4c26215c4c53e8b699e979d3b84ec20255e6f96ab5','890eea2dfe79bfdc638d7517c56c4e823635fe02507ace02877f9778d42eae9d'),
 'semisimple_near5_thirteen_mu1_point8_P4H4_kernel_nonzero_obstruction18':('b291316db38e73153fb96a747921d3fa8e97b390a1f068f4f30f7327c1466ba9','d8123657258fe6212b62f205db7c738d5d7a0a1be481888fdaa83d7179166e8a')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 spec=importlib.util.spec_from_file_location('P4H4_master_graph',gp);G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins)
 assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 get=lambda n:read(P/n/'data.json');form=get('semisimple_near5_thirteen_mu1_point8_P4H4_kernel_form18');zero=get('semisimple_near5_thirteen_mu1_point8_P4H4_kernel_zero_obstruction18');pos=get('semisimple_near5_thirteen_mu1_point8_P4H4_kernel_nonzero_obstruction18')
 assert zero['complete_zero_map_branch_excluded']and pos['entire_P4H4_nonzero_kernel_quotient_excluded']
 key=lambda T,v,S:(tuple(sorted(span(T))),v,tuple(sorted(span(S))))
 allkeys={key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2']) for r in form['all420_physical_full_H_plane_T_kernel_contexts']}
 zk={key(r['physical_T2_basis'],r['full_middle_kernel_v'],r['full_H_first_S2_basis'])for r in zero['all84_canonical_zero_map_contexts']}
 pk={key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2'])for r in pos['all336_positive_original_coefficient_and_radical_witnesses']}
 assert len(allkeys)==420 and len(zk)==84 and len(pk)==336 and not zk&pk and zk|pk==allkeys
 cover=[]
 for r in form['all420_physical_full_H_plane_T_kernel_contexts']:
  q=key(r['physical_T_basis2'],r['unique_full_G_middle_kernel_v'],r['full_AH_plane_basis2']);which='complete_nonzero_kernel_original_G9_minimal8_negative'if q in pk else'complete_zero_kernel_all_even_original_P_words_negative'
  assert r['nonzero_mod_S']==(q in pk);cover.append(dict(r,disjoint_complete_negative=which))
 spec=importlib.util.spec_from_file_location('P4H4_master_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A);roles=list(permutations(range(3)));cells=0
 for i,j,k in product(range(8),repeat=3):
  vv=[1<<i,1<<j,1<<k]
  for role in roles:assert A.tr(*(vv[p]for p in role))==A.tr(*vv);cells+=1
 return dict(scope='Complete precise mu1 otherpoint8 P4/H4 activeopposite(1,2) excluded; otherforms/globalrank separate.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all420_complete_original_physical_context_negatives=cover,zero_kernel_context_count=84,nonzero_kernel_context_count=336,
  direct_mathematical_predecessor_packages=list(PACKAGES),full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,
  all6_ordered_factor_roles=list(map(list,roles)),actual_factor_symmetry_coefficient_checks=cells,
  full_original_necessary_form_to_both_leaf_hypotheses_derived=True,both_full_Mxv_mod_S_values_excluded=True,
  complete_precise_P4H4_active_one_two_point8_excluded=True,original_H_point_zero_word_retained=True,
  all_original_full_I5_H4_G9_factors_lifts_zero_products_and_repeats_retained=True,
  entire_otherpoint8_and_other_active_orientations_not_excluded=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_MU1_POINT8_P4H4_ACTIVE_ONE_TWO_ANALYTIC_COMPOSITION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),physical_contexts=420,
  dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Independent exact other-C8 active22 original-support composition and B-line form."""
from pathlib import Path
from collections import Counter
from itertools import combinations,product
import hashlib,importlib.util,json,time
ROOT=Path('/hdd/math/sl3_tensor_rank');H=Path(__file__).resolve().parent;P=ROOT/'proofs/sl3_F_2'
SOURCE='7d0068f45a667bf234ab6801863af76e9cf6f27a59d50c9a38e1fec73b4e5e40';DATA='27df3b5da5dc9ec8662f230034b7a9eb976da21bdcf57edbc8354205d04f29ab'
GRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'verify.py')==SOURCE and sha(H/'data.json')==DATA
 before={f:sha(H/f)for f in('verify.py','data.json','README.md','dependency_graph.py')};d=json.loads((H/'data.json').read_text())
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)==GRAPH
 s=importlib.util.spec_from_file_location('C8_independent_complete_graph',gp);G=importlib.util.module_from_spec(s);s.loader.exec_module(G);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 labels={'0':'nonzero_mu1_outside_kernel_cannot_be_zero','1':'unit_kernel_forces_zero_full_B_factor','2':'completed_original_P2H6_active22_obstruction','3':'completed_original_P3H5_active22_obstruction','4':'completed_original_P4H4_active22_obstruction','5':'H3_full_A_rank_plus_selected_B_rank2_contradiction'}
 assert d['completed_case_code_labels']==labels
 actual={tuple(r[:2]):r[2]for r in d['all43758_original_other_point8_support_records']};assert len(actual)==43758
 reconstructed={};census=Counter();apps=Counter();mapped=[];canonical={2:(0,1),3:(2,3,4),4:(1,2,3,4)}
 # Enumerate outside and inside supports separately, not choose(18,8).
 for pw in range(32):
  pp=[i for i in range(5)if pw>>i&1];p=len(pp);h=8-p
  for hcoords in combinations(range(13),h):
   hw=sum(1<<i for i in hcoords);hh=[5+i for i in hcoords];key=pw,hw;assert key not in reconstructed;reconstructed[key]=p;census[f'P{p}_H{h}']+=1
   if p not in canonical:continue
   insidezero=[i for i in range(5)if i not in pp];gg=sorted(set(range(5,18))-set(hh))
   # Fill the original indices into the leaf's own outside slots first.
   perm=[None]*18
   for j,old in zip(canonical[p],pp):perm[j]=old
   for j,old in zip([j for j in range(5)if j not in canonical[p]],insidezero):perm[j]=old
   perm[5:5+h]=hh;perm[5+h:]=gg
   inverse={old:new for new,old in enumerate(perm)}
   assert len(inverse)==18 and sorted(perm)==list(range(18))
   assert {inverse[i]for i in pp}==set(canonical[p])and {inverse[i]for i in hh}==set(range(5,5+h))and {inverse[i]for i in gg}==set(range(5+h,18))
   assert len(gg)==13-h;apps[f'P{p}_H{h}_G{len(gg)}']+=1;mapped.append((tuple(sorted(pp+hh)),p,perm))
 assert reconstructed==actual and len(reconstructed)==43758
 assert dict(census)==d['complete_support_census']=={'P0_H8':1287,'P1_H7':8580,'P2_H6':17160,'P3_H5':12870,'P4_H4':3575,'P5_H3':286}
 assert dict(apps)==d['same_original_support_leaf_application_census']=={'P2_H6_G7':17160,'P3_H5_G8':12870,'P4_H4_G9':3575}
 digest=hashlib.sha256()
 for _,p,perm in sorted(mapped):digest.update(bytes([p]+perm))
 assert digest.hexdigest()==d['all33605_original_factor_permutation_maps_sha256']and len(mapped)==33605
 assert {str(p):list(v)for p,v in canonical.items()}==d['original_leaf_canonical_P_indices']
 arith=[]
 for p in range(6):
  h=8-p;possible=[[defect,first]for defect,first in product(range(2,5),range(2,7))if defect<=first and first+2<=h]
  arith.append(dict(original_P_cardinality=p,original_H_cardinality=h,possible_full_defect_and_AH_ranks=possible,nonzero_outside_kernel=p!=0,unit_outside_kernel_excluded_by_full_B_nonzero=p==1))
 assert arith==d['all6_complete_original_P_H_rank_arithmetic_cases']and not arith[5]['possible_full_defect_and_AH_ranks']
 prior=[[a,b]for b in range(1,5)for a in range(2,5)if a+b<=4];assert sorted(prior)==d['other_point8_prior_ordered_active_rank_pairs']==[[2,1],[2,2],[3,1]]
 remaining=sorted(v for v in prior if v!=[2,2]);assert remaining==d['other_point8_remaining_ordered_active_rank_pairs']==[[2,1],[3,1]]
 line=d['remaining_precise_otherC8_common_selected_H_line_form'];assert line==dict(original_P_support=5,original_H_support=3,original_G_support=10,beta_x=0,full_original_AH_rank=2,full_AH_unique_all_ones_relation=True,selected_own_B_point_upper=8,selected_own_B_point_allowed_by_center_class=[[4,5,6,7,8],[4],[4,5,6]],selected_own_B_point_lower8_claimed=False)
 # Authenticate each separate primary+peer and its exact original-factor
 # scope fields; these are negative/necessity predecessors, not new lemmas.
 prereqs={n:json.loads((P/n/'data.json').read_text())for n in d['mathematical_predecessor_packages']}
 for n,r in prereqs.items():
  audit=json.loads((P/n/'independent_audit.json').read_text());assert audit['status'].endswith('PASS')
  assert str((P/n/'independent_audit.py').relative_to(ROOT))in d['ancillary_completed_independent_artifacts']
  if n.endswith('nonzero_relation_refinements18'):assert r['full_defect_rank_interval']==[2,4]and not audit['whole_mu1_branch_excluded']
  elif n.endswith('P2H6_two_two_obstruction18'):assert r['complete_P2H6_active_two_two_exclusion']
  elif n.endswith('P3H5_two_two_complete_obstruction18'):assert r['complete_precise_P3H5_active22_otherC8_excluded']
  elif n.endswith('P4H4_two_two_obstruction18'):assert r['complete_P4H4_active_two_two_exclusion']and r['same_nine_original_G_terms_supply_AnnS_W_V']and r['no_H211_BH_full_rank_CG_bound_or_selected_B_point_premise']
  elif n.endswith('mu1_active_first_rank2_18'):assert r['original_active_first_radical_rank_lower']==2 and r['other_point8_remaining_ordered_active_first_selected_second_rank_pairs']==[[2,1],[2,2],[3,1]]
  elif n.endswith('common_H_line_point8_form18'):assert r['original_H_support_exact3']and r['original_P_support_exact5']and r['full_original_AH_rank2_with_unique_all_ones_relation']and r['entire_precise_mu1_common_H_line_forces_beta_x_zero']and r['selected_B_point_lower8_not_claimed']and r['selected_original_B_point_upper']==8
  else:raise AssertionError(n)
 assert len(prereqs)==6 and d['complete_precise_otherC8_active_two_two_exclusion']and d['complete_precise_otherC8_22_remaining_selected_B_rank_one']
 assert not d['whole_precise_mu1_otherC8_excluded']and not d['whole_general_SEM13_excluded']and not d['production_admitted']and d['formal_pending']and d['solver_calls']==0 and d['global_rank_claim']is None and d['extension_field_rank_claim']is None
 assert d['all_original_full_factors_lifts_zero_products_and_repetitions_retained']and d['no_first_line_H_zero_budget_applied_to_active22']and d['no_selected_B_lower_bound_from_maximum_point5_guard']
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_OTHER_C8_ACTIVE22_ORIGINAL_SUPPORT_COMPOSITION_AND_REMAINING_B_LINE_FORM_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,complete_original_support_masks=len(actual),support_census=dict(census),exact_original_full_factor_leaf_permutations=len(mapped),leaf_application_census=dict(apps),all_original_leaf_maps_digest=digest.hexdigest(),remaining_ordered_rank_pairs=remaining,selected_B_lower8_claimed=False,mathematical_predecessor_packages=6,expanded_dependency_file_pins=len(pins),expanded_dependency_DAG=dag,scope_is_new_composition_only_prior_leaves_have_separate_reviews=True,no_subject_verifier_imported=True,all_frozen_primary_bytes_preserved=True,formal_pending=True,whole_precise_mu1_otherC8_excluded=False,whole_general_SEM13_excluded=False,solver_calls=0,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

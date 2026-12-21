"""Complete other-C8 active22 support cover and precise remaining B-line form."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
P2='semisimple_near5_thirteen_mu1_point8_P2H6_two_two_obstruction18'
P3='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_complete_obstruction18'
P4='semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18'
FIRST='semisimple_near5_thirteen_mu1_active_first_rank2_18'
LINE='semisimple_near5_thirteen_mu1_common_H_line_point8_form18'
PACKAGES={
 REF:('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 P2:('03f2eb40aaa83b4f83637f24b1a0dcf7bc0b4945aa88c058af8672e2426d41fe','ea104ca5e674a2d782a0dc1a52604ed4310851714b393ea041349616310077d6'),
 P3:('2589f1d382d71163774e4a5874d36985628bffb083bb9e76be2c15ff401a3e27','923a7178be72666ce1fa9f090dd6beaf0ce91daae24648d8b819e04bb8703bdf'),
 P4:('d8bbb38de7b68928338b749e1fd3a002a5ac387e2f1a2a4b753972ec01867e68','ef4bafc2d9725f6e419605dcdf1a25c2f5116f45f7218f3183f7a1a1bb7cd6c1'),
 FIRST:('115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963','1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42'),
 LINE:('fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285','cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2')}
PEERS={
 REF:('fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d','5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
 P2:('6450447185fc01ba682f4e8ed66646c6570f970b96491c4dbda72a02b4b2fd20','8a1138ec9104e416cd035f9a361802bd8c45c82e8329c04f45616db1ae3968ab'),
 P3:('a41eb8305e50e8e216c533a1c6137d9deeaabc54f3f0732fd832d6150b5db9e6','8dbaade0f936351629d114b12cbce0ccbfd043e278ff071b67d93b01f719cce6'),
 P4:('31a2a9c77719743abc1117546527b73fe3d2da2e8e8db9877f18c6dc1d7b3ea9','e8e4a0f7f4bcfe981bd7cbb78f62f6806ebb605491d29d00f5323bb425a995e2'),
 FIRST:('481f33cfda7d8ae3a4573f915bf05a35227bcc940e9060fc51a0b50b18040ab7','945b9269cba30dfacd8915acc2bf16ac78e13a543d26cf06206344be6e760875'),
 LINE:('b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d','41cf47d3c06da7e49c01691b046d396901c1aef5036d2ebffa41e9499b52df5f')}
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def compute():
 assert all('PENDING'not in h for rows in(PACKAGES,PEERS)for hs in rows.values()for h in hs),'All three support negatives require completed exact primary and separate gates'
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peers={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peers);pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 assert ds[REF]['full_defect_rank_interval']==[2,4]
 assert ds[P2]['complete_P2H6_active_two_two_exclusion']and ds[P3]['complete_precise_P3H5_active22_otherC8_excluded']and ds[P4]['complete_P4H4_active_two_two_exclusion']
 assert ds[P4]['same_nine_original_G_terms_supply_AnnS_W_V']and ds[P4]['no_H211_BH_full_rank_CG_bound_or_selected_B_point_premise']
 assert ds[FIRST]['original_active_first_radical_rank_lower']==2 and ds[LINE]['original_H_support_exact3']and ds[LINE]['original_P_support_exact5']
 assert ds[LINE]['full_original_AH_rank2_with_unique_all_ones_relation']and ds[LINE]['entire_precise_mu1_common_H_line_forces_beta_x_zero']
 assert ds[LINE]['selected_B_point_lower8_not_claimed']and ds[LINE]['selected_original_B_point_upper']==8
 for n in PACKAGES:
  r=read(P/n/'independent_audit.json')
  if n==REF:
   assert r['independent_source_sha256']==PEERS[n][0]and r['data_sha256']==PACKAGES[n][0]and r['primary_source_sha256']==PACKAGES[n][1]and r['whole_mu1_branch_excluded']is False
  else:
   assert r['audit_source_sha256']==PEERS[n][0]and r['subject_data_sha256']==PACKAGES[n][0]and r['subject_source_sha256']==PACKAGES[n][1]and r['global_rank_claim']is None
  assert r['status'].endswith('PASS')
 ranks=[]
 for p in range(6):
  h=8-p;possible=[[d,s]for d,s in product(range(2,5),range(2,7))if s>=d and s+2<=h]
  if p==5:assert not possible
  if p in(2,3,4):assert possible
  ranks.append(dict(original_P_cardinality=p,original_H_cardinality=h,possible_full_defect_and_AH_ranks=possible,nonzero_outside_kernel=p!=0,unit_outside_kernel_excluded_by_full_B_nonzero=p==1))
 supports=[];counts=Counter();application_counts=Counter();hsh=hashlib.sha256();canonicalP={2:[0,1],3:[2,3,4],4:[1,2,3,4]}
 # Exhaust all choose(18,8) original other-point supports relative to the
 # unchanged original source partition I5/J13.
 for support in combinations(range(18),8):
  pp=[i for i in support if i<5];hh=[i for i in support if i>=5];p=len(pp);h=len(hh);pm=sum(1<<i for i in pp);hm=sum(1<<(i-5)for i in hh)
  if p==0:code=0
  elif p==1:code=1
  elif p==5:code=5
  else:
   assert p in(2,3,4)and h>=4;code=p
   ll=[i for i in range(5)if i not in pp];gg=[i for i in range(5,18)if i not in hh]
   perm=(pp+ll if p==2 else ll+pp)+hh+gg
   assert sorted(perm)==list(range(18))and [perm[i]for i in canonicalP[p]]==pp
   assert set(perm[5:5+h])==set(hh)and set(perm[5+h:])==set(gg)and len(gg)==13-h
   application_counts[f'P{p}_H{h}_G{len(gg)}']+=1
   hsh.update(bytes([p]+perm))
  supports.append([pm,hm,code]);counts[f'P{p}_H{h}']+=1
 assert len(supports)==43758 and len(set((p,h)for p,h,_ in supports))==43758
 assert counts=={'P0_H8':1287,'P1_H7':8580,'P2_H6':17160,'P3_H5':12870,'P4_H4':3575,'P5_H3':286}
 assert application_counts=={'P2_H6_G7':17160,'P3_H5_G8':12870,'P4_H4_G9':3575}
 ordered=[[a,b]for a,b in product(range(2,5),range(1,5))if a+b<=4]
 assert ordered==[[2,1],[2,2],[3,1]]and ordered==ds[FIRST]['other_point8_remaining_ordered_active_first_selected_second_rank_pairs']
 remaining=[r for r in ordered if r!=[2,2]];assert remaining==[[2,1],[3,1]]
 allowed=ds[LINE]['all3_exact_possible_selected_center_weight_sets'];assert allowed==[[4,5,6,7,8],[4],[4,5,6]]
 graph=load('complete_other_C8_active22_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise SEM13 mu1 sourceA5 selectedB13 otherC8 active opposite radical ranks22 original-support obstruction and scoped remaining selected-B-line form.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_artifacts=peers,all6_complete_original_P_H_rank_arithmetic_cases=ranks,complete_support_record_format=['original_P_word5','original_H_word13','completed_case_code'],completed_case_code_labels={'0':'nonzero_mu1_outside_kernel_cannot_be_zero','1':'unit_kernel_forces_zero_full_B_factor','2':'completed_original_P2H6_active22_obstruction','3':'completed_original_P3H5_active22_obstruction','4':'completed_original_P4H4_active22_obstruction','5':'H3_full_A_rank_plus_selected_B_rank2_contradiction'},all43758_original_other_point8_support_records=supports,complete_support_census=dict(counts),same_original_support_leaf_application_census=dict(application_counts),all33605_original_factor_permutation_maps_sha256=hsh.hexdigest(),original_leaf_canonical_P_indices={str(k):v for k,v in canonicalP.items()},other_point8_prior_ordered_active_rank_pairs=ordered,other_point8_remaining_ordered_active_rank_pairs=remaining,remaining_precise_otherC8_common_selected_H_line_form=dict(original_P_support=5,original_H_support=3,original_G_support=10,beta_x=0,full_original_AH_rank=2,full_AH_unique_all_ones_relation=True,selected_own_B_point_upper=8,selected_own_B_point_allowed_by_center_class=allowed,selected_own_B_point_lower8_claimed=False),complete_precise_otherC8_active_two_two_exclusion=True,complete_precise_otherC8_22_remaining_selected_B_rank_one=True,all_original_full_factors_lifts_zero_products_and_repetitions_retained=True,no_first_line_H_zero_budget_applied_to_active22=True,no_selected_B_lower_bound_from_maximum_point5_guard=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,whole_precise_mu1_otherC8_excluded=False,whole_general_SEM13_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_PRECISE_OTHER_C8_ACTIVE22_SUPPORT_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_point8_supports=43758,exact_original_support_leaf_applications=33605,complete_precise_otherC8_active_two_two_exclusion=True,otherC8_remaining_ordered_active_rank_pairs=[[2,1],[3,1]],selected_B_lower8_claimed=False,dependency_JSON_vertices=g['data_nodes'],dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

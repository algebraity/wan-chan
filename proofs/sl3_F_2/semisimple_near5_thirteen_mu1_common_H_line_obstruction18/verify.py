"""Complete precise mu1 common-H-line and other-C8 original-role composition."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={'semisimple_near5_thirteen_mu1_common_H_line_point8_form18': ['fc2931f9a81ced0fe1b8f2abded4131165dd10282b62dc0f42887b531abac285', 'cd93008cac34bd06314d9d53d6a2689d89e2d4f7cc4f49a8fb9c16be88c2fbc2'], 'semisimple_near5_thirteen_nonzero_relation_refinements18': ['849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861', '6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'], 'semisimple_near5_thirteen_mu1_active_first_rank2_18': ['115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963', '1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42'], 'semisimple_near5_thirteen_mu1_point8_P5H3_first_two_obstruction18': ['d09b391865128893866e31b9639eeb8dd1706fb0251783e023540cd68b954a89', 'e9cdd68e2cc48c7d3e706aefeadc37200768958fc59c20e0ecfc5c948b55c789'], 'semisimple_near5_thirteen_mu1_point8_P5H3_first_three_J7_obstruction18': ['24bc2a967dfe4dce11e4a22112c45ddeed1fc42bc8a813f6035e584377dea757', 'c6179c30b21e1d9ff5eb5398ff10c90ede6b3c8db3c498031c915e292a60158b'], 'semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18': ['66a99ea5d2023acf5a36c97484c2cd6a4d54eb40741a4514bbb2ff04c2794e8b', '77ef58a5ed430bf8d8128944540939ad18534dd7d241e433db54e58e5a51f123'], 'semisimple_near5_thirteen_mu1_point8_two_two_obstruction18': ['27df3b5da5dc9ec8662f230034b7a9eb976da21bdcf57edbc8354205d04f29ab', '7d0068f45a667bf234ab6801863af76e9cf6f27a59d50c9a38e1fec73b4e5e40'], 'semisimple_near5_thirteen_mu1_other_point_lower8_18': ['2c6959c188a9f858d39c32f4781f030c25783d395b203eae087fc520b996f400', '443c1f2bdc73e904f9f52fbca0747a086b2ff9abca81afae596e694d474cef52']}
PEERS={'semisimple_near5_thirteen_mu1_common_H_line_point8_form18': ['b62283f07e2f8501022dc031e5e75d088ce081aa178cff87a3844c976c87a48d', '41cf47d3c06da7e49c01691b046d396901c1aef5036d2ebffa41e9499b52df5f'], 'semisimple_near5_thirteen_nonzero_relation_refinements18': ['fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d', '5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'], 'semisimple_near5_thirteen_mu1_active_first_rank2_18': ['481f33cfda7d8ae3a4573f915bf05a35227bcc940e9060fc51a0b50b18040ab7', '945b9269cba30dfacd8915acc2bf16ac78e13a543d26cf06206344be6e760875'], 'semisimple_near5_thirteen_mu1_point8_P5H3_first_two_obstruction18': ['58fc59390b148701c2c7bf02f5c22a442c6156b22a160453b0cbf27b656b65a1', 'fe5fa8b30f7f779510e07e4b204611f156869a8135f6302d4738d272b7b634a7'], 'semisimple_near5_thirteen_mu1_point8_P5H3_first_three_J7_obstruction18': ['c21b16dab7cc43fe7954fff534531757073b08a76d1e41a4bf32ca886db00e67', '60ff7eaf59af1683408ee9698e71c77b60c203264bf37d15d4fdfacf8835ae58'], 'semisimple_near5_thirteen_mu1_point8_P5H3_common_H_S_D2_obstruction18': ['a28482d3c11af038a83d7bbbbeafab537c19dc117a680359739b46de7975d6a9', 'fa8f066ef5a4218636a3b8fc3bd4c27d68c7845db811e6f77e0865a761e55398'], 'semisimple_near5_thirteen_mu1_point8_two_two_obstruction18': ['8dca52141c7b131ccce607be6e2dfe22e5b125ac208371069155c591f756dbd0', '2efa06b4ab04896ddd717d396ec7f73dec736ef8a2b1d84cd126cd365938dadd'], 'semisimple_near5_thirteen_mu1_other_point_lower8_18': ['deaae7c63f51b3e48911c1e9aa29fc5b95994bc305e7a96af6c7d47147787d01', '7192b4302b1b9fd75d2415e93ecc10951ac85ae15f03c0f87ee65cfcd4b65ce3']}
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
LINE,REF,FIRST,A2,A3,D7,C8,LOWER8=list(PACKAGES)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={z^v for z in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in p:v^=p[k]
   else:p[k]=v;break
 return len(p)
def lin(bs,v):
 z=0
 for i,b in enumerate(bs):
  if v>>i&1:z^=b
 return z
def compute():
 assert not any('PENDING'in h for hs in PEERS.values()for h in hs)
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 ancillary={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(ancillary);pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GRAPH_SHA
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 for n in PACKAGES:
  r=read(P/n/'independent_audit.json')
  if n==REF:assert r['independent_source_sha256']==PEERS[n][0]and r['primary_source_sha256']==PACKAGES[n][1]and r['data_sha256']==PACKAGES[n][0]
  else:assert r['audit_source_sha256']==PEERS[n][0]and r['subject_source_sha256']==PACKAGES[n][1]and r['subject_data_sha256']==PACKAGES[n][0]
  assert r['status'].endswith('PASS')
  if 'mathematical_specification_sha256'in ds[n]:
   h=ds[n]['mathematical_specification_sha256'];assert sha(P/n/'README.md')==h;pins[str((P/n/'README.md').relative_to(ROOT))]=h
 assert ds[LINE]['original_P_support_exact5']and ds[LINE]['original_H_support_exact3']and ds[LINE]['full_original_AH_rank2_with_unique_all_ones_relation']and ds[LINE]['entire_precise_mu1_common_H_line_forces_beta_x_zero']
 assert ds[REF]['full_defect_rank_interval']==[2,4]
 assert ds[FIRST]['entire_precise_mu1_active_first_line_excluded']and ds[FIRST]['original_active_first_radical_rank_lower']==2
 assert ds[A2]['complete_precise_common_H_line_active_first_two_exclusion']
 assert ds[A3]['complete_precise_common_H_line_active_first_three_J7_exclusion']
 assert ds[D7]['complete_canonical_seven_S_common_H_subcase_excluded']
 assert ds[C8]['complete_precise_otherC8_active_two_two_exclusion']and ds[C8]['other_point8_remaining_ordered_active_rank_pairs']==[[2,1],[3,1]]
 assert ds[LOWER8]['precise_mu1_other_C_point_lower_bound']==8 and ds[LOWER8]['nonzero_relation_both_active_opposite_radical_ranks_positive']
 x=64;WB=[1,4,64,128];N=span([2,8,16,32]);D=span([1,4,128]);AX={v for v in range(256)if not dot(v,x)}
 planes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(sorted(AX-{0}),2)});assert len(planes)==2667
 leaf2={tuple(sorted(span(c['full_original_AH_S_basis'])))for c in ds[A2]['all840_original_full_S_and_actual_frame_contexts']}
 leaf3={tuple(sorted(span(c['full_original_AH_S_basis'])))for c in ds[A3]['all1785_original_full_S_and_actual_frame_contexts']}
 leaf7={tuple(sorted(span(c['full_S_basis'])))for c in ds[D7]['all7_actual_contexts_and_complete_pair_space_covers']}
 counts=Counter();records=[];matched2=set();matched3=set();matched7=set()
 for S in planes:
  sb=[v for v in S if v][:2];assert rank(sb)==2;rw=[sum(dot(s,w)<<i for i,w in enumerate(WB))for s in sb];a=1+rank(rw);inter=rank(set(S)&N)
  assert a==3-inter
  if inter==2:assert set(S)<=N and a==1;code='UNIVERSAL_ACTIVE_FIRST_LINE';counts[code]+=1
  elif inter==1:assert S in leaf2 and a==2;code='ORIGINAL_FIRST_TWO';matched2.add(S);counts[code]+=1
  elif set(S)<=D:assert S in leaf7 and a==3;code='ORIGINAL_SEVEN_D_PLANES';matched7.add(S);counts[code]+=1
  else:assert S in leaf3 and a==3;code='ORIGINAL_FIRST_THREE_NON_D';matched3.add(S);counts[code]+=1
  records.append(dict(full_original_S_nonzero_vectors=list(S[1:]),full_S_intersection_N_dimension=inter,original_S_radical_restriction_rank=rank(rw),forced_original_active_first_rank=a,completed_original_leaf=code))
 assert matched2==leaf2 and matched3==leaf3 and matched7==leaf7
 assert counts=={'UNIVERSAL_ACTIVE_FIRST_LINE':35,'ORIGINAL_FIRST_TWO':840,'ORIGINAL_FIRST_THREE_NON_D':1785,'ORIGINAL_SEVEN_D_PLANES':7}
 # Every full surjective defect map and every restriction of its same S
 # basis, including zero/equal restricted columns and all odd A5 words.
 ev=[w for w in range(16)if not(w>>2&1)];odd=[w for w in range(16)if w>>2&1]
 qmaps=[q for q in product(range(4),repeat=4)if rank(q)==2];assert len(qmaps)==210;rr=Counter();stream=hashlib.sha256()
 for sw in product(ev,repeat=2):
  sr=rank(sw)
  for q in qmaps:
   for a5 in odd:
    active=[a5^lin(sw,t)for t in q]+[a5]+list(sw)+[sw[0]^sw[1]]
    ar=rank(active);assert ar==1+sr;rr[f'S_W_rank{sr}_active_rank{ar}']+=1;stream.update(bytes([*sw,*q,a5,ar]))
 assert sum(rr.values())==107520
 # Exact ordered original first/selected ranks at the other C=x slice.
 allpairs=[[a,b]for a,b in product(range(1,5),repeat=2)if a+b<=4]
 afterfirst=[p for p in allpairs if p[0]>=2];assert afterfirst==ds[C8]['other_point8_prior_ordered_active_rank_pairs']
 after22=[p for p in afterfirst if p!=[2,2]];assert after22==ds[C8]['other_point8_remaining_ordered_active_rank_pairs']
 roles=[]
 for a,b in afterfirst:
  code='COMPLETED_ACTIVE_TWO_TWO'if[a,b]==[2,2]else'COMPLETED_COMMON_SELECTED_H_LINE'
  assert b==1 or[a,b]==[2,2]
  roles.append(dict(original_source='A',original_selected='B',original_other='C',original_other_point=8,original_ordered_active_ranks=[a,b],completed_original_leaf=code))
 spec=importlib.util.spec_from_file_location('common_line_complete_graph',H/'dependency_graph.py');G=importlib.util.module_from_spec(spec);spec.loader.exec_module(G);graph=G.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise SEM13 mu1 common-selected-H-line original-factor exclusion, selected active rank>=2, all other-C8 exclusion and precise otherC>=9. SourceA5/selectedB13/otherC roles fixed; no whole SEM13/global claim.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_separate_artifacts=ancillary,all2667_full_original_S_plane_cases=records,complete_full_S_geometric_census=dict(counts),all107520_original_defect_and_A5_restriction_cases=dict(rr),complete_original_active_rank_formula_stream_sha256=stream.hexdigest(),all_ordered_positive_active_otherC8_rank_pairs=allpairs,after_prior_first_rank_one_exclusion=afterfirst,all3_completed_original_otherC8_rank_role_maps=roles,entire_precise_mu1_common_selected_H_line_excluded=True,original_selected_active_radical_rank_lower=2,original_first_active_radical_rank_lower=2,entire_precise_mu1_otherC8_excluded=True,precise_mu1_other_C_point_lower_bound=9,selected_own_B_point_unrestricted=True,no_new_original_mode_swap_or_point5_guard=True,all_full_factors_N_lifts_projected_zeros_and_repeats_retained=True,mu_zero_not_covered=True,whole_general_SEM13_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r=dict(status='COMPLETE_PRECISE_MU1_COMMON_H_LINE_AND_OTHER_C8_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),complete_full_S_geometric_census=d['complete_full_S_geometric_census'],original_defect_and_first_rank_cases=107520,complete_original_C8_rank_role_cases=3,entire_precise_mu1_common_selected_H_line_excluded=True,precise_mu1_other_C_point_lower_bound=9,both_original_active_radical_rank_lowers=[2,2],selected_own_B_point_unrestricted=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

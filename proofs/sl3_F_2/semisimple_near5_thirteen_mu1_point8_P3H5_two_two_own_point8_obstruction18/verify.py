"""Complete original-support composition excluding selected B8 in precise P3H5(2,2)."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'own_point7_obstruction18':('895317c6bab02850c926b25a19770e28d3722a8f313d595f089d9f6d1de30175','72a315f36ccea3dbb1a29c87c6947267a8acefff4bd231ad9433489c92f33ad0'),
 PRE+'own_point8_form18':('76f9c27fc677fcceb3c25d55d77c93acc4753248c2463aedeea3f885310d40b7','d63093d89667196197beddc47a10a2e69b9ef1b954bf9ef392b7fa4289c5f89f'),
 PRE+'own_point8_H2_obstruction18':('6243e385fa0e19970be9e0eaded9b6f74145ff5996da1be0aa7be20318312510','adbe792edfdddcd1d5c6504ae077b37c1c148fb11ea2c451b0492068841d939b'),
 PRE+'G_C_line_six_obstruction18':('5ec7c2f2ba697663f5fa3fe84ca37bf36108776333e4f0d06a53e041e415cb16','37c05fc33b1062c77dc96a22808d68ac4d38dc38f977137507d4dc01ed6c40d0'),
 PRE+'own_point8_H4_R_domain18':('b1b988d4b02f3dff4d1b4290036327f218b74f2b24d97887809ac566bc43ecd4','52d77cf8e896c9ad620232ed90b015cd2e32d645ca059253bb813e5583529613'),
 PRE+'own_point8_H4_obstruction18':('98bc9b40d668d7905098c138b15b754aaf2050782304f92dc0f926b1b488c6f9','d0f4bee651ab91737194109beb1423b7841aa62bb425f71b7edfb963eb8c18b8'),
 PRE+'own_point8_H3_two_two_obstruction18':('3fda1a68b583edf0b576e3c9674b6e7ab673961a9060a3cc58502067818e5c67','7d506681a0e070692b8310891a91efa081ee163113042aa4040b5a35d8bfc7e6'),
 PRE+'own_point8_H3_product_line_R_domain18':('05c84078192d51975311292430686b054a5136cf0d5bba42f69b0eb1671c4230','5c318cb56eca87500ee30d7524799cc3c14b51825a97ac0109d30afbb4a53fee'),
 PRE+'own_point8_H3_product_line_obstruction18':('010071c86ed318fd6eadb568cb1e72dac30b425c3359eef5bb2b1879bdb5277d','9dd331a52efcaacbe9219dadb24c85d76434ac76359be0e378839289e797c71d'),
 PRE+'own_point8_H3_product_plane_R_full_domain18':('cbbb5af28a3015355b2c629a0898464d80933015f6abecab2bf72a1ce17558a7','7f73f304a33b97dcaf68a730865b7cbe06a4d10423db0927dd72ec6a98800198'),
 PRE+'own_point8_H3_product_plane_full_obstruction18':('8a7284c62705b05a0848bc9050f5278876ad1257eb2d1128fb16924ec7af5880','39da25dc6d741935d46d6a70378e7a07be15c2d09a94c02e7123f5c4522ec684')}
PEERS={
 PRE+'own_point8_form18':('7825830b8b0d63936c300c02cfbca840f7a6d43836ca3529db6683d2b1b0aa73','7fc7cd4d33d298501eecc89d897d0539cc8b39676311392118124376a6c897bf'),
 PRE+'own_point8_H2_obstruction18':('fb2c18706f40a158b1bf9fe8b4b466864233fd448c6db7153cf2f921093988ad','aa494e749d182a25ada3673759f85d801bd7098244858c84139c4e2b87cb13de'),
 PRE+'G_C_line_six_obstruction18':('d804b52e220e85fda6da8b2c6fd9f05f4dd07b0b2a576c956ddffd74303ce5c5','d6b197f6babb2a882a6f515221c82c78accf04a42237d12c4d17763d2f830206'),
 PRE+'own_point8_H4_R_domain18':('332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695','09dd854933ca28ced4542f59cb53a81e3db2627a0513b4ed8f1639d85dee7dd4'),
 PRE+'own_point8_H4_obstruction18':('37146bfdaf6a48c5d9235a66c77e9be063be61f8b6a23b0cebc4e6db1ce71a9c','f6b4bf67ccbc1db175df646d413852e25797c0698f6cfa8273490a524d24a066'),
 PRE+'own_point8_H3_two_two_obstruction18':('3facff3341721d6e8d329fdedc7328f48ccadbd3c585171d6073268286d63de6','65c5eb7df34b6cf97fb27a34e6fa10c1765895a9c3bd3c64e50413dbb3a593ea'),
 PRE+'own_point8_H3_product_line_R_domain18':('6adfa4286d3c39316eedc9b77dc3d031434e373171d0917014d59b761aee095b','954c3f6d866ab79b93b5735127364ef71e69f5e8a39a5e669dd6e04b54c1a183'),
 PRE+'own_point8_H3_product_line_obstruction18':('666f66d0856fd10c29bdd163c92781d6c7530fb0a623b4dc85ea5dcbd9cd37e0','56a3f4c40f8c18ca0de0d85d20918d2cc6e19d9bc2cb574e4ebb56db7901b7d3'),
 PRE+'own_point8_H3_product_plane_R_full_domain18':('8c22e88ee739ce2455b9b06c91cee02edce2008d2cc79aeffb0a58ed556ae152','58ae6fd8b16eda2214696a2e53c462960961460d99159a3dce660186c4f6d4d8'),
 PRE+'own_point8_H3_product_plane_full_obstruction18':('b2b3dd925e76054430b1c17e3aaba9d8371b57e48976c3ce72a4716de5e839f4','d29fa4ee6837334fb0c73473604840e4416f0fdaa12a3d002748f0d666f591bd')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def compute():
 assert not any('PENDING' in h for hs in PEERS.values()for h in hs),'Final independent gate is required before freezing this master'
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins);hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8_complete_master_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(source,receipt)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==source and a['subject_data_sha256']==PACKAGES[n][0]and a['subject_source_sha256']==PACKAGES[n][1]and a['status'].endswith('PASS')and a['global_rank_claim']is None
 ds={n:read(P/n/'data.json')for n in PACKAGES};lower=ds[PRE+'own_point7_obstruction18'];form=ds[PRE+'own_point8_form18'];assert lower['selected_B_point_lower8_with_predecessors']and lower['selected_B_point_range']==[8,12]
 assert form['all_A1C2_cases_excluded']and form['H4_A2C2_excluded_by_generic_K4_nonzero_lines']
 assert ds[PRE+'own_point8_H2_obstruction18']['complete_B8_H2_A1C3_excluded'];assert ds[PRE+'G_C_line_six_obstruction18']['B8_H2_A2C2_excluded']
 assert ds[PRE+'own_point8_H4_obstruction18']['complete_B8_H4_A1C3_excluded'];assert ds[PRE+'own_point8_H3_two_two_obstruction18']['complete_B8_H3_A2C2_excluded']
 assert ds[PRE+'own_point8_H3_product_line_obstruction18']['H3_B8_A1C3_product_line_excluded'];assert ds[PRE+'own_point8_H3_product_plane_full_obstruction18']['H3_B8_A1C3_product_plane_excluded']
 assert ds[PRE+'own_point8_H3_product_plane_R_full_domain18']['complete_original_first_controls']==3566712
 prior={tuple(r['original_B8_active_slots']):r for r in form['all1287_original_B8_supports']};assert len(prior)==1287
 remaining=form['all2030_remaining_original_support_and_rank_cases'];assert len(remaining)==2030
 bysupport={s:[]for s in prior};census=Counter();applications=Counter();expanded=[]
 for r in remaining:
  s=tuple(r['original_B8_active_slots']);a=r['active_first_W_rank'];c=r['active_third_W_rank'];h=r['h'];g=r['g'];assert h+g==8 and s in prior
  if(h,a,c)==(2,1,3):cases=[dict(active_original_K_product_rank='all',leaf='complete_original_H2_R2_full_third_rank_obstruction')]
  elif(h,a,c)==(2,2,2):cases=[dict(active_original_K_product_rank='all',leaf='generic_original_six_G_third_line_obstruction')]
  elif(h,a,c)==(4,1,3):cases=[dict(active_original_K_product_rank='all',leaf='complete_original_H4_R4_full_lift_and_pair_relation_obstruction')]
  elif(h,a,c)==(3,2,2):cases=[dict(active_original_K_product_rank='all',leaf='complete_original_H3_two_two_R3_full_lift_obstruction')]
  else:
   assert(h,a,c)==(3,1,3);cases=[dict(active_original_K_product_rank=0,leaf='three_original_R_products_cannot_span_required_small_four_space'),dict(active_original_K_product_rank=1,leaf='complete_original_product_line_R3_full_lift_obstruction'),dict(active_original_K_product_rank=2,leaf='complete_original_product_plane_R3_full_middle_deficit_obstruction')]
  rec=dict(original_B8_active_slots=list(s),h=h,g=g,active_first_W_rank=a,active_third_W_rank=c,all_disjoint_original_active_product_cases=cases,all_cases_closed=True);bysupport[s].append(rec);expanded.append(rec);census[f'h{h}_A{a}_C{c}']+=1
  for cc in cases:applications[cc['leaf']]+=1
 assert census=={'h4_A1_C3':350,'h3_A1_C3':560,'h3_A2_C2':560,'h2_A1_C3':280,'h2_A2_C2':280}and sum(applications.values())==3150,census
 support=[];hcounts=Counter();Hs=set(range(5,10));Gs=set(range(10,18))
 for slots in combinations(range(5,18),8):
  r=prior[slots];hh=sorted(set(slots)&Hs);kk=sorted(set(slots)&Gs);rr=sorted(Gs-set(kk));assert r['original_active_H_slots']==hh and r['original_active_G_slots']==kk and r['original_inactive_R_slots']==rr and(r['h'],r['g'])==(len(hh),len(kk));hcounts[len(hh)]+=1
  support.append(dict(original_B8_active_slots=list(slots),original_active_H_slots=hh,original_active_G_slots=kk,original_inactive_R_slots=rr,prior_complete_original_support_reason=r['reason'],all_original_remaining_rank_and_product_alternatives=bysupport[slots],every_original_case_closed=True))
 assert hcounts=={5:56,4:350,3:560,2:280,1:40,0:1}
 A=load('B8_complete_master_actual',hp);centers=[x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)];assert len(centers)==28;physical=[]
 for x in centers:assert rank(A.rows(x))==4 and len(A.radical(x))==16;physical.append(dict(actual_SEM_center=x,actual_matrix_rank=4,actual_radical_dimension=4))
 cells=0
 for i,j,k in product(range(8),repeat=3):
  v=[1<<i,1<<j,1<<k]
  for q in permutations(range(3)):assert A.tr(*(v[z]for z in q))==A.tr(*v);cells+=1
 assert cells==3072
 return dict(scope='Complete selected B8 exclusion and precise scoped9<=B(x)<=12 in SEM13mu1otherC8 P3H5active22; no wholebranch/globalclaim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_source_and_receipt_pins=peerpins,all1287_complete_original_B8_supports=support,complete_original_H_support_census={str(k):v for k,v in sorted(hcounts.items())},all2030_complete_original_support_active_rank_cases=expanded,complete_original_rank_case_census=dict(census),complete_original_disjoint_leaf_application_census=dict(applications),all_original_leaf_applications=3150,all28_actual_SEM_calibrations=physical,actual_all_six_factor_permutation_coefficients=cells,all_original_indices_lifts_repetitions_and_zero_product_orientations_retained=True,product_line_not_confused_with_third_plane_rank=True,beta_in_Gamma_only_derived_in_original_product_plane_case=True,only_canonical_corrected_product_plane_full_packets_used=True,historical_serialization_failures_not_mathematical_premises=True,no_cross_mode_full_image_inference_without_actual_full_equation=True,no_generic_point5_guard_selected_lower9_inference=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,all_selected_B8_original_supports_excluded=True,selected_B_point_lower9_with_predecessors=True,selected_B_point_range=[9,12],whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'Noncanonical JSON value before freeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_ORIGINAL_PRECISE_P3H5_TWO_TWO_SELECTED_B8_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_B8_supports=1287,complete_original_rank_cases=2030,complete_disjoint_leaf_applications=3150,dependency_JSON_vertices=g['data_nodes'],full_dependency_edges=g['all_edges'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,selected_B_point_range=[9,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

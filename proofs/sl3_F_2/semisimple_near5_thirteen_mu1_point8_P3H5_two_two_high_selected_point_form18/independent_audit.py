"""Separate high-selected support and complete six-space/parity-domain review."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='aaf7d127267fb285b62aa52d016510fe9c811b17bdfb7644422e012d18c626dc';DATA='2d673dc1478d411ef63fa8116a8f06894703e9cca9f99115edf2956a3b18b9c8'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for w in vs:v^=w
 return v
def lin(bs,z):return xor(v for i,v in enumerate(bs)if z>>i&1)
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
def outer(a,c,n=4):return xor(c<<(3*i)for i in range(n)if a>>i&1)
def main():
 st=time.monotonic();files=('verify.py','data.json','verification.json','dependency_graph.py');before={f:sha(H/f)for f in files};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';pins,dag=load('high_point_separate_graph',gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 for path,h in d['ancillary_completed_independent_source_and_receipt_pins'].items():
  assert sha(ROOT/path)==h
  if path.endswith('.json'):
   p=ROOT/path;a=read(p);assert a['audit_source_sha256']==sha(p.with_suffix('.py'))and a['subject_source_sha256']==sha(p.parent/'verify.py')and a['subject_data_sha256']==sha(p.parent/'data.json')and a['status'].endswith('PASS')and a['global_rank_claim']is None
 supports={tuple(r['original_active_slots']):r for r in d['all377_complete_original_selected_B10_to12_supports']};expected={s for n in(10,11,12)for s in combinations(range(5,18),n)};assert set(supports)==expected and len(supports)==377;census=Counter();ret={};rankcases={}
 for slots,r in supports.items():
  hs=sorted(set(slots)&set(range(5,10)));gs=sorted(set(slots)&set(range(10,18)));rr=sorted(set(range(10,18))-set(slots));b=len(slots);h=len(hs);g=len(gs)
  assert (r['selected_B_point'],r['original_active_H_slots'],r['original_active_G_K_slots'],r['original_inactive_G_R_slots'])==(b,hs,gs,rr)
  if h not in(0,2,3,4):assert r['reason']=='excluded_original_H_relation_code_point_weight';census['H_code_excluded']+=1;continue
  if g==6:assert r['reason']=='all_original_G_weight6_cases_excluded';census['G6_excluded']+=1;continue
  assert g in(7,8)and r['reason']=='remaining_original_G7_or_G8_full_lift_form'
  aa=[a for a in range(2,4)if(4+a)+8<=b+4 and(h!=4 or a==3)]
  assert r['all_active_first_W_rank_alternatives']==aa and r['active_third_W_rank']==4 and r['original_K_first_U_rank']==2 and r['original_K_first_AnnS_rank']==4 and r['original_K_third_W_rank']==3 and r['original_full_CK_rank_range']==([5,5]if g==7 else[5,6]);ret[slots]=r;census[f'B{b}_H{h}_G{g}']+=1
  for a in aa:rankcases[slots,a]=dict(selected_B_point=b,original_active_slots=list(slots),active_first_W_rank=a,active_third_W_rank=4,active_full_first_rank=4+a,active_full_third_rank=8,active_H_W_zero_forced=(a==2),H3_full_first_span_L_forced=(a==2 and h==3),all_full_original_lifts_retained=True)
 assert len(ret)==145 and len(rankcases)==155 and census==d['complete_original_support_census']=={'H_code_excluded':92,'G6_excluded':140,'B10_H2_G8':10,'B10_H3_G7':80,'B11_H3_G8':10,'B11_H4_G7':40,'B12_H4_G8':5}
 assert {tuple(r['original_active_slots']):r for r in d['all145_remaining_original_high_point_supports']}==ret
 assert {(tuple(r['original_active_slots']),r['active_first_W_rank']):r for r in d['all155_remaining_original_active_W_rank_cases']}==rankcases
 cases={(r['first_U_rank'],r['third_W_rank']):r['completed_leaf']for r in d['all12_complete_original_G6_restriction_cases']};assert set(cases)==set(product(range(3),range(4)))
 for(t,e),leaf in cases.items():
  if t==0:assert leaf=='two_R_slots_cannot_supply_actual_small_rank4'
  elif t==1:assert leaf=='generic_K6_first_U_line_obstruction'
  elif e==0:assert leaf=='six_zero_fullcross_products_leave_only_two_R_slots'
  elif e==1:assert leaf=='generic_at_least_six_G_third_line_obstruction'
  elif e==2:assert leaf=='generic_K6_two_first_third_plane_obstruction'
  else:assert 4+(2+e)>6+2 and leaf=='same_original_Mx_rank2_Sylvester_first4_third_at_least5'
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';im=load('high_point_distinct_actual_trace',hp).actual();WB=[1,4,64,128];DB=[1,4,128];N=span([2,8,16,32]);W=span(WB);D=span(DB)
 R1={outer(a,c)for a,c in product(range(1,16),range(1,8))};smallR1={outer(a,c,2)for a,c in product(range(1,4),range(1,8))}
 assert len(R1)==105
 for r in d['all63_complete_small_common_first_intersections']:
  ub=r['physical_U_mod_x_basis'];beta=r['beta'];assert span([64]+ub)=={w for w in W if not dot(beta,w)}
  ps=set(r['provided_small_pair_space']);E=ps&{outer(r['nonzero_first_line'],c,2)for c in range(8)};assert sorted(E)==r['complete_common_first_intersection']and rank(E)==r['rank_upper2']<=2
 fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries'];expectgi={i for i,r in enumerate(fc)if r['reason']=='retained_complete_original_pair_space_and_kernel_domain'}
 contexts={r['prior_fullcross_physical_geometry_index']:r for r in d['all1152_complete_original_S_c_contexts']};assert set(contexts)==expectgi and len(contexts)==1152;rrs={r['prior_fullcross_physical_geometry_index']:r for r in d['all60_complete_unique_pair_six_catalogue_contexts']};count=Counter();g7=[];g8=[];extensionchecks=0;factorchecks=0
 for gi,r in contexts.items():
  g=fc[gi];S=span(g['full_original_AH_S_basis']);ab=r['physical_AnnS_mod_x_basis'];tb=r['physical_T_basis'];assert r['full_original_AH_S_basis']==g['full_original_AH_S_basis']and r['original_c_W_coordinates']==g['original_c_W_coordinates']
  assert span([64]+ab)=={a for a in range(256)if all(not dot(a,s)for s in S)}and len(ab)==4 and span(tb)==span(g['physical_T_basis'])and len(tb)==3
  vv=[im[a][w]for a,w in product(ab,WB)];tr=rank(vv);assert vv==r['all16_actual_full_third_columns']and tr==r['actual_full_third_rank'];count[tr]+=1
  if tr==7:
   ii,jj,sq=r['positive_actual_seven_minor'];assert len(ii)==len(jj)==7 and sq==[sum((vv[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]and rank(sq)==7;assert gi not in rrs;continue
  assert tr==5 and gi in rrs;z=rrs[gi];assert z['physical_AnnS_mod_x_basis']==ab and z['physical_T_basis']==tb
  vals=[im[a][t]for a,t in product(ab,tb)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];K=span(rows);Q=span(im[a][64]for a in ab)
  assert span(vv)==span(list(Q)+list(D))and len(Q)==4 and vals==z['all12_actual_full_middle_columns']and rows==z['all8_actual_pair_image_rows']and sorted(K)==z['actual_pair_five_space']and len(K)==32 and rank(K&R1)<5
  # Enumerate ALL127 ambient one-dimensional quotient extensions, not just R1 cosets.
  quotient={min(v^k for k in K)for v in range(4096)};assert len(quotient)==128;allwithR1={};admissible=[]
  for q0 in quotient-{0}:
   E=K|{k^q0 for k in K};pts=sorted(E&R1);rr=rank(pts);extensionchecks+=1
   if (E-K)&R1:allwithR1[tuple(sorted(E))]=(pts,rr)
   if rr==6:admissible.append((E,pts))
  assert len(admissible)==1
  assert {tuple(q0['complete_pair_six_extension']):(q0['all_nonzero_rankone_points'],q0['rankone_span_rank'])for q0 in z['all_complete_rankone_coset_extensions']}==allwithR1
  E,pts=admissible[0];assert sorted(E)==z['unique_rankone_generated_provided_pair_six_space']and pts==z['all_nonzero_provided_rankone_points'];relations=[w for w in range(1,1<<len(pts))if not lin(pts,w)]
  assert relations==z['complete_nonzero_rankone_relation_words'];assert sorted(w.bit_count()for w in relations)==z['complete_relation_weight_multiset']==([3]if len(pts)==7 else[3,6,7])
  zeros={tuple(x)for x in z['all23_original_projected_zero_factor_orientations']};assert zeros=={(a,c)for a,c in product(range(16),range(8))if not a or not c}and len(zeros)==23
  for p,(a,c)in z['nonzero_original_factor_pairs'].items():assert outer(a,c)==int(p)and a and c;factorchecks+=1
  expect7=set();expect8=set()
  for w in [0]+relations:
   supp=[p for j,p in enumerate(pts)if w>>j&1];sr=rank(supp);wt=w.bit_count()
   if wt in(0,3):assert wt+2*(5-sr)>7 and wt+2*(6-sr)>8;continue
   if wt==7:
    assert sr==6;expect8.add(tuple(sorted(supp+[0])))
    for p in [0]+pts:expect7.add((tuple(sorted(supp)),p))
   else:
    assert wt==6 and sr==5
    for p in pts:
     if p in span(supp):continue
     expect8.add(tuple(sorted(supp+[p,p])));expect7.add((tuple(sorted(supp+[0])),p))
  assert {tuple(sorted(p))for p in z['all_G8_zero_sum_spanning_product_multisets']}==expect8
  assert {(tuple(sorted(p['original_K7_product_multiset'])),p['original_R_product'])for p in z['all_G7_zero_sum_with_R_spanning_product_multisets']}==expect7
  g8.extend((gi,p)for p in expect8);g7.extend((gi,p,q0)for p,q0 in expect7)
 assert count=={7:1092,5:60}and extensionchecks==7620 and factorchecks==432 and len(g7)==132 and len(g8)==36
 assert {(r['prior_fullcross_physical_geometry_index'],tuple(sorted(r['original_G8_product_multiset'])))for r in d['all36_projected_G8_multiset_controls']}==set(g8)
 assert {(r['prior_fullcross_physical_geometry_index'],tuple(sorted(r['original_K7_product_multiset'])),r['original_R_product'])for r in d['all132_projected_G7_R1_multiset_controls']}==set(g7)
 assert d['all_original_G_middle_point_weight6_cases_excluded']and d['selected_B_point_range']==[10,12]and d['remaining_actual_contexts_after_zero_sum_pair_constraints']==12 and d['all_original_full_first_S_third_N_and_middle_lifts_retained']and d['no_selected_B10_to12_exclusion_claim']and not d['whole_P3H5_branch_excluded']and not d['production_admitted']and d['formal_pending']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in files}
 out=dict(status='SEPARATE_HIGH_SELECTED_SUPPORT_AND_COMPLETE_PAIR_DOMAIN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),original_high_supports=377,remaining_original_supports=145,remaining_active_W_rank_cases=155,original_G6_restriction_alternatives=12,actual_physical_contexts=1152,positive_actual_third7_minors=1092,complete_retained_pair_geometries=60,all_ambient_pair_six_extensions_checked=extensionchecks,complete_rankone_factor_points=factorchecks,projected_original_G7_R1_multisets=132,projected_original_G8_multisets=36,all23_zero_orientations_and_full_invisible_lifts_retained=True,primary_curation_independent_from_subject_verifier=True,reviewer_also_authored_separate_G8_primary_with_same_geometric_domain=True,shared_mathematical_domain_requires_root_independent_review=True,primary_bytes_preserved=True,no_selected_B10_to12_exclusion_claim=True,selected_B_point_range=[10,12],whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Complete original selectedB9 support reduction; remaining K6 AU2/CW2 is open."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2];PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_obstruction18':('8ffff6d006dffa21b0e2a50c8fef03b6ffd18be0af333f1c613e89184424f0aa', 'e9cd728f10f6b5ad77455251f28560693ec4fa4599cb99c2f24386cbd188778f'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9', 'c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G7_R1_obstruction18':('0dfb8afa0f3da4cf5133338bfb30ba88836dff150b6275e3bb6d32e2da2f757e', '85c68552c55bccc202f39b54ae000f2d8e1458c217fc963d870695e7769e0564'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_C_line_six_obstruction18':('5ec7c2f2ba697663f5fa3fe84ca37bf36108776333e4f0d06a53e041e415cb16', '37c05fc33b1062c77dc96a22808d68ac4d38dc38f977137507d4dc01ed6c40d0'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G5_first_line_third_plane_obstruction18':('eef8dbc2155ad4ad6436f51e4695589557d27c5c5839359cd6db1300fd2a3667', 'f51748e0d20564bca3f5f7c38b5161e7a69e1bf79aa6e5eed1f5d8b6b544064a'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G5_two_first_third_line_obstruction18':('de6569e126375436bfb696bec07a624a570dedecc15f43250cdb7151ea647938', '81ee9f55cb70ea8669e5c94aef38a03cc308aa21e33285ef168f83dfdf4b701a'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G6_first_U_line_obstruction18':('41965b00fc53e4bb8faae4ae07f9738fb9cd858af813549917c14d89a793f9c3', 'c1ad7685e6f6c1ee0ddf7b93d3d5761678e27998cec97450b547b915a4f18bab'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a', '38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18':('5c68a128315845a40115be32b8d0e09f7edc8e8a08762e16071ef34af7bfb271', '987e44fda84db17a8d2bef7d828a8be3bada97bed0f0f8b414b4c9d7f26b3e7f'),
}
PEERS={'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_obstruction18': ('e09f18ed8508bd281090f664e4ce72934d9dd683be0481b3edced94bb12481aa', '52ccbe8d3ee82869d84baaa1f8245cd652aa383b920f91c6bea342e861bbf0a2'), 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G7_R1_obstruction18': ('97f216d29409a114046f11bd85df0eca61c5661c2fe9d040ef2c394a327fe414', 'a9612404616584783602f441cf76d3db98ff8de9474dcbda97d30e7c8b488a53'), 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_C_line_six_obstruction18': ('d804b52e220e85fda6da8b2c6fd9f05f4dd07b0b2a576c956ddffd74303ce5c5', 'd6b197f6babb2a882a6f515221c82c78accf04a42237d12c4d17763d2f830206'), 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G5_first_line_third_plane_obstruction18': ('cfaa79fa3245a994804c973f24f5516eea90780e7ccbffa66ee03d988f0943d8', 'e6286d1dab9efcf583d45c63ef126704e42300f0b49cd459a3bffd0a15a8710b'), 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G5_two_first_third_line_obstruction18': ('de9ca1e4ec6fecb470dfb417acc54d3c5aee0dc1ce3bbe03dfd2f50d84bedd7e', 'a034262feb1bb487400784c104c69da08b6a067e0fd98e61dd6392ebfb17d256'), 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G6_first_U_line_obstruction18': ('71e432282f42716eb0d4b8b933a4c9b9a783af29dae9b25e9293e21fc844aedc', '0869f33debcf0b2aa0b5f28c2fb24b57266125c9b0c750f0a92dcb608b795566')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 sp=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(sp);sp.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 v=0
 for i,b in enumerate(bs):
  if z>>i&1:v^=b
 return v
def span(bs):
 ss={0}
 for b in bs:ss|={b^v for v in tuple(ss)}
 return ss
def rank(vs):
 piv={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in piv:v^=piv[j]
   else:piv[j]=v;break
 return len(piv)
def outer(a,c):return sum(c<<(3*i)for i in range(2)if a>>i&1)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)};peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(peerpins);hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B9support_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 for n,(ss,rr)in PEERS.items():
  a=read(P/n/'independent_audit.json');assert a['audit_source_sha256']==ss and a['subject_source_sha256']==PACKAGES[n][1]and a['subject_data_sha256']==PACKAGES[n][0]and a['status'].endswith('PASS')and a['global_rank_claim']is None
 ds={n:read(P/n/'data.json')for n in PACKAGES};assert ds[PRE+'own_point8_obstruction18']['selected_B_point_range']==[9,12]
 for n,key in [('G7_R1_obstruction18','generic_original_K7_R1_excluded'),('G_C_line_six_obstruction18','generic_original_G_third_line_six_excluded'),('G5_first_line_third_plane_obstruction18','generic_original_K5_first_U_line_third_W_plane_excluded'),('G5_two_first_third_line_obstruction18','generic_original_K5_two_first_third_line_excluded'),('G6_first_U_line_obstruction18','generic_original_K6_first_U_line_excluded')]:assert ds[PRE+n][key]
 hc=ds['semisimple_near5_thirteen_mu1_point8_P3H5_Hrank3_code18'];assert hc['possible_nonzero_H_middle_point_weights']==[2,3,4]and hc['selected_H_radical_rowspace_equals_full_AH_relation_code']
 pair=ds[PRE+'G_pair_form18'];common=[]
 for r in pair['all3_complete_original_projected_pair_domains']:
  S=set(r['full_pair_space'])
  for rho in(1,2,3):
   E={outer(rho,c)for c in range(8)if outer(rho,c)in S};assert rank(E)<=2;common.append(dict(provided_small_pair_space=sorted(S),nonzero_first_U_line=rho,complete_common_first_intersection=sorted(E),rank_upper2=rank(E)))
 assert len(common)==9
 rankpairs=[(a,c)for a,c in product(range(1,4),range(1,5))if c>=2 and a+c<=5];assert rankpairs==[(1,2),(1,3),(1,4),(2,2),(2,3),(3,2)]
 covers=[];rankcases=[];allsub=[];remaining=[];hcounts=Counter();reasons=Counter();Hs=set(range(5,10));Gs=set(range(10,18))
 for slots in combinations(range(5,18),9):
  hh=sorted(set(slots)&Hs);kk=sorted(set(slots)&Gs);rr=sorted(Gs-set(kk));h=len(hh);g=len(kk);hcounts[h]+=1;rec=dict(original_B9_active_slots=list(slots),original_active_H_slots=hh,original_active_G_K_slots=kk,original_inactive_G_R_slots=rr,h=h,g=g,all_remaining_rank_subcases=[])
  if h in(1,5):rec['reason']='excluded_original_H_relation_code_point_weight';covers.append(rec);continue
  assert h in(2,3,4)and g==9-h;rec['reason']='complete_original_active_W_rank_cover'
  for a,c in rankpairs:
   ts=[a-1]if h==4 else list(range(max(0,a-1),min(a,2)+1));cases=[]
   for t,e in product(ts,range(min(c-1,3)+1)):
    if e==0:why='positive_full_cross_pair_lower6_with_at_least5_zero_G_products'
    elif t==0:why='remaining_R_at_most3_cannot_supply_small_rank4'
    elif h==2:
     if t==1:why='common_first_intersection_at_most2_plus_single_R_below4'
     elif e==1:why='common_third_plane_at_most2_plus_single_R_below4'
     else:assert(a,c,t,e)==(2,3,2,2);why='generic_original_K7_R1_AU2_CW2_obstruction'
    elif h==3:
     if e==1:why='generic_at_least6_original_G_third_line_obstruction'
     elif t==1:why='generic_original_K6_first_U_line_obstruction_no_CW_rank_premise'
     else:assert(a,c,t,e)==(2,3,2,2);why='remaining_original_H3_G6_AU2_CW2_full_K_four_four_form'
    else:
     if t==1 and e==1:why='three_original_R_quotient_basis_full_middle_D_then_positive_third_rank'
     elif t==1 and e==2:why='generic_original_K5_first_U_line_third_W_plane_obstruction'
     else:assert(t,e)==(2,1);why='generic_original_K5_two_first_third_W_line_obstruction'
    sub=dict(original_B9_active_slots=list(slots),h=h,g=g,active_first_W_rank=a,active_third_W_rank=c,original_K_first_U_rank=t,original_K_third_W_rank=e,reason=why,excluded=not why.startswith('remaining_original'))
    cases.append(sub);allsub.append(sub);reasons[why]+=1
    if not sub['excluded']:remaining.append(sub)
   rc=dict(original_B9_active_slots=list(slots),h=h,g=g,active_first_W_rank=a,active_third_W_rank=c,complete_disjoint_original_K_restriction_cases=cases);rankcases.append(rc);rec['all_remaining_rank_subcases'].append(rc)
  covers.append(rec)
 assert len(covers)==715 and hcounts=={5:70,4:280,3:280,2:80,1:5}
 assert len(rankcases)==3840 and len(allsub)==15280 and len(remaining)==280,(len(rankcases),len(allsub),len(remaining))
 assert all((r['h'],r['g'],r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank'])==(3,6,2,3,2,2)for r in remaining)
 # All possible even W first subspaces: restriction kernel is beta.
 ev=span([1,4,128]);subspaces={tuple(sorted(span(bs)))for a in(1,2,3)for bs in combinations(ev-{0},a)if rank(bs)==a};assert len(subspaces)==15;restriction=[]
 W=span([1,4,64,128])
 for beta in sorted(ev-{0}):
  U={w for w in W if not dot(beta,w)};ub=[]
  for u in sorted(U):
   if rank([64]+ub+[u])>len(ub)+1:ub.append(u)
  for SA in sorted(subspaces):
   a=rank(SA);t=rank(sum(dot(v,u)<<i for i,u in enumerate(ub))for v in SA);assert t==a-int(beta in SA)
   restriction.append(dict(beta=beta,full_active_even_first_W_space=list(SA),active_first_W_rank=a,original_K_first_U_rank=t,beta_contained=(beta in SA),rank2_U_image_forces_all_active_H_W_zero=(a==t==2)))
 assert len(restriction)==105
 # Complete full H circuit normalization in a basis of S with L=<1,2>.
 normal=[];LL={0,1,2,3}
 for a,b in permutations((1,2,3),2):
  for v,w in permutations((4,5,6,7),2):
   cols=[a,b,a^b,v,w];ell=v^w;assert ell in LL-{0};code={z for z in range(32)if not lin(cols,z)};assert len(code)==4 and sorted(z.bit_count()for z in code-{0})==[3,3,4]
   j=cols[:3].index(ell);other=next(k for k in range(3)if k!=j);last=next(k for k in range(3)if k not in(j,other));perm=[j,other,last,3,4];can=[cols[k]for k in perm];assert can==[ell,cols[other],ell^cols[other],v,v^ell]
   ccode={z for z in range(32)if not lin(can,z)};assert ccode=={0,7,25,30}
   Btypes=[3,1,1,2,2]
   for s,t in product(range(2),repeat=2):assert not lin(can,sum(((b0&1)*s^((b0>>1)&1)*t)<<i for i,b0 in enumerate(Btypes)))
   normal.append(dict(full_H_first_columns_in_original_active_then_inactive_order=cols,full_H_relation_code=sorted(code),inactive_pair_difference_original_active_index=j,simultaneous_original_slot_permutation=perm,canonical_full_original_H_first_columns=can,canonical_original_H_middle_W_types=Btypes,canonical_B_point_H_word=7))
 assert len(normal)==72
 assert[c for c in range(4,9)if 4+c-6<=2]==[4]
 return dict(scope='Complete original selectedB9 support necessity inpreciseP3H5active22: onlyH3G6 activeW(2,3), KU2/CW2 andfullKfirst/third4/4 remain. NotB9exclusion.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,ancillary_completed_independent_source_and_receipt_pins=peerpins,all715_original_B9_supports=covers,original_H_G_support_census={str(k):v for k,v in sorted(hcounts.items())},all3840_original_positive_active_W_rank_cases=rankcases,all15280_complete_original_K_restriction_cases=allsub,complete_original_subcase_census=dict(reasons),all280_remaining_original_B9_support_cases=remaining,all9_complete_small_common_first_intersections=common,all105_even_first_W_subspace_restriction_cases=restriction,all72_complete_full_H_circuit_and_middle_restriction_normalizations=normal,remaining_original_H_point_weight=3,remaining_original_G_point_weight=6,remaining_ordered_active_W_ranks=[2,3],remaining_original_active_H_full_first_span_is_exact_original_C_L_plane_L=True,remaining_original_K_first_U_rank=2,remaining_original_K_first_AnnS_rank=4,remaining_original_K_full_third_rank=4,remaining_original_K_third_W_rank=2,remaining_original_H_kernel_type=[2,2,1],remaining_canonical_full_H_A_pattern=['a','b','a+b','v','v+a'],remaining_canonical_original_H_B_W_pattern=['s+t','s','s','t','t'],all_original_R2_full_first_middle_third_lifts_retained=True,no_remaining_full_R_C_rank_assumption=True,all_original_zero_products_and_repetitions_retained=True,only_reviewed_count_independent_subset_theorems_applied=True,selected_B_point_range_with_predecessors=[9,12],selected_B9_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'NoncanonicalJSONbeforefreeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_ORIGINAL_PRECISE_P3H5_SELECTED_B9_SUPPORT_NECESSITY_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_B9_supports=715,positive_original_active_rank_cases=3840,complete_original_K_rank_subcases=15280,remaining_original_supports=280,full_H_circuit_normalizations=72,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,remaining_ordered_active_W_ranks=[2,3],remaining_original_K_first_and_full_third_ranks=[4,4],selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

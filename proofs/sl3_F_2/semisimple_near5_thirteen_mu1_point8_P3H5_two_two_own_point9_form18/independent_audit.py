"""Separate original-support, restriction-rank and full H circuit necessity audit."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent; P=H.parent; ROOT=H.parents[2]
SOURCE='6ad2d0f7ef8e7b7955ee2adbbacb39bb9f7866e01085fccc831d1077209e24ff'
DATA='d346ffbb94f592ce5d4b83f80f4b392fe05692104a128b78685269c61e9fe65d'
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p): return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p); m=importlib.util.module_from_spec(s); s.loader.exec_module(m); return m
def dot(a,b): return (a&b).bit_count()%2
def xor(vs):
 a=0
 for v in vs:a^=v
 return a
def span(vs):
 s={0}
 for v in vs:s.update(v^x for x in tuple(s))
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def outer(a,c): return xor(c<<(3*j) for j in range(2) if a>>j&1)
def class_of(h,t,e):
 if not e:return 'positive_full_cross_pair_lower6_with_at_least5_zero_G_products'
 if not t:return 'remaining_R_at_most3_cannot_supply_small_rank4'
 if h==2:
  if t==1:return 'common_first_intersection_at_most2_plus_single_R_below4'
  if e==1:return 'common_third_plane_at_most2_plus_single_R_below4'
  return 'generic_original_K7_R1_AU2_CW2_obstruction'
 if h==3:
  if e==1:return 'generic_at_least6_original_G_third_line_obstruction'
  if t==1:return 'generic_original_K6_first_U_line_obstruction_no_CW_rank_premise'
  return 'remaining_original_H3_G6_AU2_CW2_full_K_four_four_form'
 return {(1,1):'three_original_R_quotient_basis_full_middle_D_then_positive_third_rank',
         (1,2):'generic_original_K5_first_U_line_third_W_plane_obstruction',
         (2,1):'generic_original_K5_two_first_third_W_line_obstruction'}[t,e]
def main():
 st=time.monotonic(); files=('verify.py','data.json','verification.json','dependency_graph.py'); before={f:sha(H/f) for f in files}
 assert before['verify.py']==SOURCE and before['data.json']==DATA
 d=read(H/'data.json'); gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 pins,dag=load('B9_independent_BFS',gp).independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 peers=d['ancillary_completed_independent_source_and_receipt_pins']; receipts=0
 for path,h in peers.items():
  assert sha(ROOT/path)==h
  if path.endswith('.json'):
   f=ROOT/path; a=read(f); assert a['status'].endswith('PASS') and a['global_rank_claim'] is None
   assert a['audit_source_sha256']==sha(f.with_suffix('.py'))
   assert a['subject_source_sha256']==sha(f.parent/'verify.py') and a['subject_data_sha256']==sha(f.parent/'data.json'); receipts+=1
 assert receipts==6
 # Rebuild a Cartesian set of feasible rank parameters before assigning any leaf.
 W=span((1,4,64,128)); D=span((1,4,128)); restr={}
 for beta in D-{0}:
  U={u for u in W if not dot(beta,u)}
  ub=[]
  for u in sorted(U):
   if rank([64]+ub+[u])>1+len(ub):ub.append(u)
  allsub={tuple(sorted(span(bs))) for k in range(1,4) for bs in combinations(D-{0},k) if rank(bs)==k}
  for SA in allsub:
   a=rank(SA); t=rank(sum(dot(v,u)<<j for j,u in enumerate(ub)) for v in SA)
   assert t==a-int(beta in SA)
   restr[beta,SA]=(a,t,beta in SA)
 assert len(restr)==105
 for r in d['all105_even_first_W_subspace_restriction_cases']:
  a,t,b=restr[r['beta'],tuple(r['full_active_even_first_W_space'])]
  assert (a,t,b)==(r['active_first_W_rank'],r['original_K_first_U_rank'],r['beta_contained'])
  assert r['rank2_U_image_forces_all_active_H_W_zero']==(a==t==2)
 support={tuple(r['original_B9_active_slots']):r for r in d['all715_original_B9_supports']}
 assert set(support)==set(combinations(range(5,18),9)); hc=Counter(); reason=Counter(); expected={}; coarse={}; remaining=[]
 for slots,r in support.items():
  active=set(slots); hh=sorted(active&set(range(5,10))); kk=sorted(active&set(range(10,18))); rr=sorted(set(range(10,18))-active); h=len(hh); hc[h]+=1
  assert (r['original_active_H_slots'],r['original_active_G_K_slots'],r['original_inactive_G_R_slots'],r['h'],r['g'])==(hh,kk,rr,h,len(kk))
  if h not in (2,3,4):
   assert h in(1,5) and not r['all_remaining_rank_subcases'] and r['reason']=='excluded_original_H_relation_code_point_weight';continue
  assert r['reason']=='complete_original_active_W_rank_cover'
  for a,c in product(range(1,4),range(2,5)):
   if (4+a)+(4+c)>9+4:continue
   # K first restriction loses at most the beta line; H4 forces that line present.
   ts={t for aa,t,b in restr.values() if aa==a and (h!=4 or b)}
   es=range(c) # one odd H direction, all K third columns even.
   cases=[]
   for t,e in product(sorted(ts),es):
    why=class_of(h,t,e); key=(slots,a,c,t,e); reason[why]+=1
    x=dict(original_B9_active_slots=list(slots),h=h,g=9-h,active_first_W_rank=a,active_third_W_rank=c,original_K_first_U_rank=t,original_K_third_W_rank=e,reason=why,excluded=not why.startswith('remaining_original'))
    expected[key]=x;cases.append(x)
    if not x['excluded']:remaining.append(x)
   coarse[slots,a,c]=dict(original_B9_active_slots=list(slots),h=h,g=9-h,active_first_W_rank=a,active_third_W_rank=c,complete_disjoint_original_K_restriction_cases=cases)
  assert r['all_remaining_rank_subcases']==[coarse[slots,a,c] for a,c in product(range(1,4),range(2,5)) if (slots,a,c) in coarse]
 assert hc=={1:5,2:80,3:280,4:280,5:70}
 actual={(tuple(r['original_B9_active_slots']),r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank']):r for r in d['all15280_complete_original_K_restriction_cases']}
 assert actual==expected and len(expected)==15280
 assert {(tuple(r['original_B9_active_slots']),r['active_first_W_rank'],r['active_third_W_rank']):r for r in d['all3840_original_positive_active_W_rank_cases']}==coarse and len(coarse)==3840
 assert d['complete_original_subcase_census']==dict(reason)
 assert d['all280_remaining_original_B9_support_cases']==remaining and len(remaining)==280
 assert all((r['h'],r['g'],r['active_first_W_rank'],r['active_third_W_rank'],r['original_K_first_U_rank'],r['original_K_third_W_rank'])==(3,6,2,3,2,2) for r in remaining)
 # All small provided four-spaces: separately enumerate their common first/third intersections.
 pair=read(P/(PRE+'G_pair_form18')/'data.json'); intersections={}; third=Counter()
 for q in pair['all3_complete_original_projected_pair_domains']:
  S=set(q['full_pair_space']);assert len(S)==16
  for rho in range(1,4):
   E={outer(rho,c) for c in range(8)}&S; assert rank(E)<=2
   intersections[tuple(sorted(S)),rho]=(sorted(E),rank(E))
  for gamma in range(1,8):
   E={outer(a,gamma) for a in range(4)}&S;assert rank(E)<=2;third[rank(E)]+=1
 assert len(intersections)==9
 for r in d['all9_complete_small_common_first_intersections']:
  assert intersections[tuple(r['provided_small_pair_space']),r['nonzero_first_U_line']]==(r['complete_common_first_intersection'],r['rank_upper2'])
 # Brute-force all 432 original H tuples satisfying the active/inactive beta pattern.
 # The full relation code, rather than a prescribed normal form, selects exactly 72.
 norms={}; kernels=Counter()
 for first in product(range(1,4),repeat=3):
  for tail in product(range(4,8),repeat=2):
   cols=first+tail
   if rank(cols)!=3:continue
   code={z for z in range(32) if not xor(v for j,v in enumerate(cols) if z>>j&1)}
   if 7 not in code or sorted(z.bit_count() for z in code-{0})!=[3,3,4]:continue
   assert len(code)==4 and xor(first)==0 and len(set(first))==3 and tail[0]!=tail[1]
   ell=xor(tail); j=first.index(ell); k=min(set(range(3))-{j}); l=next(iter(set(range(3))-{j,k})); perm=[j,k,l,3,4]
   can=[cols[i] for i in perm]; assert can==[ell,cols[k],ell^cols[k],tail[0],tail[0]^ell]
   norms[cols]=(sorted(code),j,perm,can); kernels[tuple(sorted(code))]+=1
 assert len(norms)==72
 assert len(d['all72_complete_full_H_circuit_and_middle_restriction_normalizations'])==72
 actualnorms=set(); middlechecks=0
 for r in d['all72_complete_full_H_circuit_and_middle_restriction_normalizations']:
  cols=tuple(r['full_H_first_columns_in_original_active_then_inactive_order']); actualnorms.add(cols)
  code,j,perm,can=norms[cols]
  assert (r['full_H_relation_code'],r['inactive_pair_difference_original_active_index'],r['simultaneous_original_slot_permutation'],r['canonical_full_original_H_first_columns'])==(code,j,perm,can)
  assert r['canonical_original_H_middle_W_types']==[3,1,1,2,2] and r['canonical_B_point_H_word']==7
  ker={z for z in range(32) if not xor(v for i,v in enumerate(can) if z>>i&1)}; assert ker=={0,7,25,30}
  # All 56 independent actual W forms s(x)=1, t(x)=0, t!=0.
  for s in range(16):
   if not s&1:continue
   for t in range(2,16,2):
    bs=[s^t,s,s,t,t]; assert rank(bs)==2 and sum((b&1)<<i for i,b in enumerate(bs))==7
    assert {sum(dot(b,z)<<i for i,b in enumerate(bs)) for z in range(16)}==ker
    middlechecks+=1
 assert actualnorms==set(norms) and middlechecks==4032
 assert [c for c in range(4,9) if 4+c<=6+2]==[4]
 flags={'remaining_original_H_point_weight':3,'remaining_original_G_point_weight':6,'remaining_ordered_active_W_ranks':[2,3],'remaining_original_K_first_U_rank':2,'remaining_original_K_first_AnnS_rank':4,'remaining_original_K_full_third_rank':4,'remaining_original_K_third_W_rank':2,'remaining_original_H_kernel_type':[2,2,1],'selected_B_point_range_with_predecessors':[9,12]}
 for f,v in flags.items():assert d[f]==v
 for f in ('remaining_original_active_H_full_first_span_is_exact_original_C_L_plane_L','all_original_R2_full_first_middle_third_lifts_retained','no_remaining_full_R_C_rank_assumption','all_original_zero_products_and_repetitions_retained','only_reviewed_count_independent_subset_theorems_applied'):assert d[f]
 assert not d['selected_B9_excluded'] and not d['whole_P3H5_branch_excluded'] and not d['production_admitted'] and d['formal_pending'] and d['global_rank_claim'] is None
 assert before=={f:sha(H/f) for f in files}
 out=dict(status='INDEPENDENT_ORIGINAL_SELECTED_B9_NECESSARY_SUPPORT_FORM_REVIEW_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),completed_peer_bindings=receipts,original_supports=715,positive_active_W_rank_cases=3840,complete_original_K_rank_subcases=15280,remaining_original_H3_G6_cases=280,even_first_restriction_cases=105,small_common_first_intersections=9,small_common_third_intersections=21,full_H_tuples_considered=432,full_H_circuit_normalizations=72,actual_middle_W_form_assignments=middlechecks,remaining_ordered_active_W_ranks=[2,3],remaining_original_K_first_AnnS_and_full_third_ranks=[4,4],all_original_R2_lifts_and_zero_products_retained=True,no_full_R_third_rank_assumption=True,subject_verifier_or_exporter_not_imported=True,primary_bytes_preserved=True,selected_B9_excluded=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Separate original-coefficient and deficit/parity audit of the d2 curation.

Exploratory baseline authored by this reviewer; independent mathematical review
belongs to root.  No subject verifier/exporter or exploratory file is imported.
"""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import hashlib,importlib.util,json,time,struct
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
SOURCE='39da25dc6d741935d46d6a70378e7a07be15c2d09a94c02e7123f5c4522ec684';DATA='8a7284c62705b05a0848bc9050f5278876ad1257eb2d1128fb16924ec7af5880'
DOMAIN_SOURCE='7f73f304a33b97dcaf68a730865b7cbe06a4d10423db0927dd72ec6a98800198'
DOMAIN_DATA='cbbb5af28a3015355b2c629a0898464d80933015f6abecab2bf72a1ce17558a7'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def xor(vs):
 v=0
 for a in vs:v^=a
 return v
def lin(vs,z):return xor(v for i,v in enumerate(vs)if z>>i&1)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   b=v&-v
   if b in p:v^=p[b]
   else:p[b]=v;break
 return len(p)
def replay_published_mask_stream(columns,targets):
 # Canonical published stream convention.  Actual coefficients are built
 # separately below; every returned mask is checked as a literal dual witness.
 piv={}
 for col in columns:
  while col:
   i=col.bit_length()-1
   if i in piv:col^=piv[i]
   else:piv[i]=col;break
 order=sorted(piv,reverse=True)
 for ti,target in enumerate(targets):
  rem=target
  for i in order:
   if rem>>i&1:rem^=piv[i]
  if rem:
   mask=rem&-rem
   for i in sorted(piv):
    if dot(mask,piv[i]):mask^=1<<i
   assert dot(mask,target)and all(not dot(mask,v)for v in columns)
   return ti,mask,len(piv)
 return None,None,len(piv)
def minor(rows,cert,r):
 ii,jj,mm=cert;assert len(ii)==len(jj)==len(mm)==r and len(set(ii))==len(set(jj))==r
 assert mm==[sum((rows[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]and rank(mm)==r
def main():
 st=time.monotonic();before={f:sha(H/f)for f in('verify.py','data.json','verification.json','dependency_graph.py')};assert before['verify.py']==SOURCE and before['data.json']==DATA;d=read(H/'data.json')
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';assert sha(hp)=='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';table=load('H3plane_negative_separate_actual',hp).actual()
 dp=P/(PRE+'own_point8_H3_product_plane_R_full_domain18');assert sha(dp/'verify.py')==DOMAIN_SOURCE and sha(dp/'data.json')==DOMAIN_DATA;dr=read(dp/'independent_audit.json');assert dr['status']=='SEPARATE_COMPLETE_ORIGINAL_H3_B8_PRODUCT_PLANE_R_DOMAIN_AUDIT_PASS';dom=read(dp/'data.json')
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601';G=load('H3plane_negative_separate_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 local=dom['all3528_original_local_R3_profiles'];contexts=dom['all3456_original_S_c_Gamma_physical_cases'];families=dom['all_complete_original_first_families'];WB=(1,4,64,128);betas=(1,4,5,128,129,132,133)
 eqdig={b:hashlib.sha256()for b in betas};certdig={b:hashlib.sha256()for b in betas};control_digest=hashlib.sha256();counts=Counter();bybeta=defaultdict(Counter);pairings=0;final=d['all15168_original_relaxed_consistent_controls_and_positive_final_obstructions'];final_index=0;cache={};paircache={};joined=Counter();pairranks=Counter();gen=Counter();masksizes=Counter()
 def matrix(a,b):
  if(a,b)not in paircache:paircache[a,b]=xor(1<<(4*i+j)for i in range(4)for j in range(4)if(a>>i&1)and(b>>j&1))
  return paircache[a,b]
 rankone={xor(c<<(2*i)for i in range(3)if a>>i&1)for a,c in product(range(1,8),range(1,4))};assert len(rankone)==21
 parity=Counter()
 for five in product(range(4),repeat=5):
  if not xor(0 if i==0 else 1<<(i-1)for i in five):
   rr=rank(0 if i==0 else 1<<(i-1)for i in five);assert rr<=2;parity[rr]+=1
 for fi,f in enumerate(families):
  ci,li,n,ww0,ww1,expectedL=f;c=contexts[ci];l=local[li];beta=c['beta'];bb=[v^(n if l['unique_original_R_quotient_relation_word']>>j&1 else 0)for j,v in enumerate(l['full_original_R_middle_base'])];cw=l['original_C_R_D_parts'];au=l['original_A_R_U_coordinates'];bw=[sum(dot(v,w)<<j for j,w in enumerate(WB))for v in bb]
  if ci not in cache:
   ab=c['physical_first_AnnS_mod_x_basis'];Gamma=c['original_Gamma_basis'];dual=c['physical_Gamma_dual_inputs_in_W'];nv=c['physical_N_mod_Q_dual_inputs_in_Ann_Q_Gamma'];encode=lambda t:xor(1<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB)if dot(table[a][w],t));gm=list(map(encode,dual));nm=list(map(encode,nv));assert gm==c['actual_Gamma_coefficient_matrices16']and nm==c['actual_N_mod_Q_coefficient_matrices16'];cache[ci]=(ab,Gamma,dual,nv,gm,nm)
  ab,Gamma,dual,nv,gm,nm=cache[ci];gamma_coeffs=[[dot(v,t)for v in cw]for t in dual];n_coeffs=[[dot(v,t)for v in cw]for t in nv]
  for z0,z1 in product(ww0,ww1):
   aa=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(au)];R=[matrix(a,b)for a,b in zip(aa,bw)];K=[v^xor(m for m,s in zip(R,cc)if s)for v,cc in zip(gm,gamma_coeffs)];targets=[v^xor(m for m,s in zip(R,cc)if s)for v,cc in zip(nm,n_coeffs)];columns=R+K
   control_digest.update(bytes([beta]+aa));control_digest.update(ci.to_bytes(2,'little'));control_digest.update(li.to_bytes(2,'little'));control_digest.update(bytes([n]));counts['all_original_first_controls']+=1;bybeta[beta]['all_original_first_controls']+=1;eqdig[beta].update(struct.pack('<7H',*(columns+targets)))
   ti,mask,rk=replay_published_mask_stream(columns,targets)
   if mask is not None:
    assert 0<mask<65536 and all(not dot(mask,v)for v in columns)and dot(mask,targets[ti]);counts['positive_actual_AnnQ_inconsistency']+=1;bybeta[beta]['positive_actual_AnnQ_inconsistency']+=1;bybeta[beta]['coefficient_rank_'+str(rk)]+=1;pairings+=6;masksizes[mask.bit_count()]+=1;certdig[beta].update(struct.pack('<IBBBBH',fi,z0,z1,ti,rk,mask));continue
   # Independent low-pivot consistency/rank check for every retained family.
   assert rank(columns)==rank(columns+targets)==rk;counts['complete_relaxed_AnnQ_consistent_controls']+=1;bybeta[beta]['complete_relaxed_AnnQ_consistent_controls']+=1;r=final[final_index];final_index+=1;assert(r['original_first_family_index'],r['original_first_word0'],r['original_first_word1'])==(fi,z0,z1)
   T=c['physical_T_basis'];full=[table[a][t]^xor(b for av,b,cv in zip(aa,bb,cw)if(av>>i&1)and dot(cv,t))for i,a in enumerate(ab)for t in T];actualrank=rank(full);L=rank(bb+full);joined[L]+=1;pairranks[actualrank]+=1;assert L==expectedL==r['actual_original_BR_plus_K_middle_image_rank']and full==r['all12_actual_original_K_middle_images']and actualrank==r['actual_K_full_middle_rank'];cap=min(4,L-2);assert cap==r['original_provided_K_pair_rank_upper_from_BG7']
   if actualrank>cap:
    assert r['reason']=='positive_actual_K_pair_rank_exceeds_original_BG7_deficit_ceiling';minor(full,r['positive_actual_K_rank_minor'],cap+1);counts['positive_actual_K_rank_deficit_obstruction']+=1;bybeta[beta]['positive_actual_K_rank_deficit_obstruction']+=1;continue
   assert L==5 and cap==actualrank==3;q=lin(ab[:2],next(z for z in(1,2,3)if not dot(l['active_first_U_line'],z)));coords={lin(ab,z):z for z in range(16)};Ts=span(T);t0=c['physical_R_only_T0_generator']
   def residual(a,t):return table[a][t]^xor(b for av,b,cv in zip(aa,bb,cw)if dot(av,coords[a])and dot(cv,t))
   assert all(not residual(q,t)for t in Ts)and all(not residual(a,t0)for a in ab)
   first=r['physical_AnnS_mod_q_basis'];third=r['physical_Gamma_dual_T_inputs'];assert len(first)==3 and rank([q]+first)==4 and span([q]+first)==span(ab)and [[dot(g,t)for g in Gamma]for t in third]==[[1,0],[0,1]]and all(t in Ts for t in third)
   values=[residual(a,t)for a,t in product(first,third)];rows=[sum((v>>j&1)<<i for i,v in enumerate(values))for j in range(8)];SS=span(rows);points=sorted(SS&rankone);pr=rank(points);assert rows==r['all8_actual_K_pair_image_rows']and sorted(SS)==r['complete_original_actual_K_pair_space']and points==r['all_nonzero_rankone_points']and pr==r['rankone_point_span_rank']and len(SS)==8;gen[len(points),pr]+=1
   # Recheck the invariant after an unrelated descending quotient basis choice.
   alt=[]
   for a in sorted(span(ab),reverse=True):
    if rank([q]+alt+[a])>len(alt)+1:alt.append(a)
   assert len(alt)==3;altthird=[max(t for t in Ts if[dot(g,t)for g in Gamma]==[int(i==j)for i in range(2)])for j in range(2)];vv=[residual(a,t)for a,t in product(alt,altthird)];altSS=span(sum((v>>j&1)<<i for i,v in enumerate(vv))for j in range(8));assert(rank(altSS&rankone),len(altSS&rankone))==(pr,len(points))
   if pr<3:
    assert r['reason']=='complete_actual_pair_space_rankone_points_fail_to_span3';counts['positive_rankone_generation_obstruction']+=1;bybeta[beta]['positive_rankone_generation_obstruction']+=1
   else:
    assert len(points)==3 and pr==3 and r['reason']=='three_independent_rankone_points_cannot_be_spanned_by_five_zero_sum_original_products';counts['positive_original_five_slot_parity_obstruction']+=1;bybeta[beta]['positive_original_five_slot_parity_obstruction']+=1
 assert final_index==len(final)==15168 and counts==d['complete_original_obstruction_census']and counts['all_original_first_controls']==dom['complete_original_first_controls']==3566712 and control_digest.hexdigest()==dom['complete_original_first_control_bytes_sha256']and pairings==d['direct_positive_actual_mask_pairings']==21309264
 blocks=d['all7_compact_direct_positive_actual_AnnQ_certificate_blocks'];assert len(blocks)==7
 for b in blocks:
  beta=b['nonzero_even_beta'];assert b['census']==dict(bybeta[beta])and b['positive_actual16row_mask_stream_sha256']==certdig[beta].hexdigest()and b['all_literal5columns_and2targets_bytes_sha256']==eqdig[beta].hexdigest()
 assert{str(k):v for k,v in sorted(parity.items())}==d['all1024_ordered_three_point_zero_sum_five_profiles_rank_census'];assert d['all10_visible_original_N_mod_Q_lift_variables_independent']and d['all6_invisible_R_Q_bits_and_all_first_S_shifts_free']and d['no_full_C_R_containment_from_a_different_cross']and d['H3_B8_A1C3_product_plane_excluded']and not d['selected_B8_excluded']and d['global_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='SEPARATE_COMPLETE_ORIGINAL_H3_B8_PRODUCT_PLANE_COEFFICIENT_DEFICIT_PARITY_AUDIT_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),domain_separate_audit_receipt_sha256=sha(dp/'independent_audit.json'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),complete_original_census=dict(counts),direct_positive_actual16_row_mask_pairings=pairings,all7_equation_and_positive_mask_stream_digests_exact=True,actual_K_full_middle_rank_census={str(k):v for k,v in sorted(pairranks.items())},joined_BR_and_actual_K_image_rank_census={str(k):v for k,v in sorted(joined.items())},actual_pair_rankone_generation_census={str(k):v for k,v in sorted(gen.items())},all1024_ordered_zero_sum_five_profiles_checked=True,all_original_zero_and_repeated_products_retained=True,full_middle_deficit_bound_preserves_all_original_middle_lifts=True,all10_visible_coupled_N_mod_Q_variables_independent=True,all6_invisible_original_R_Q_bits_and_all_first_S_shifts_free=True,no_subject_verifier_exporter_or_scratch_imported=True,reviewer_authored_original_exploratory_baseline=True,independent_root_mathematical_review_remains_separate=True,primary_bytes_preserved=True,product_plane_excluded=True,selected_B8_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

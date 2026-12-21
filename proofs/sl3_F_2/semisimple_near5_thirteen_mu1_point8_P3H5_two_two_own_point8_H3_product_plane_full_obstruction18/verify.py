"""Positive original Ann(Q) masks and full-middle rank/parity obstruction."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DN='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H3_product_plane_R_full_domain18'
DP='cbbb5af28a3015355b2c629a0898464d80933015f6abecab2bf72a1ce17558a7';SP='7f73f304a33b97dcaf68a730865b7cbe06a4d10423db0927dd72ec6a98800198'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79';WB=[1,4,64,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 v=0
 for u in vs:v^=u
 return v
def lin(bs,z):return xor(b for j,b in enumerate(bs)if z>>j&1)
def span(bs):
 s={0}
 for b in bs:
  if b not in s:s|={b^v for v in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def basis(vs):
 b=[];ss={0}
 for v in sorted(set(vs)):
  if v not in ss:b.append(v);ss=span(b)
 return b
def minor(vs,r,width):
 selected=[]
 for i,v in enumerate(vs):
  if rank([vs[j]for j in selected]+[v])>len(selected):selected.append(i)
  if len(selected)==r:break
 assert len(selected)==r
 for cols in combinations(range(width),r):
  mm=[sum((vs[i]>>j&1)<<k for k,j in enumerate(cols))for i in selected]
  if rank(mm)==r:return [selected,list(cols),mm]
 raise AssertionError('Missing positive minor')
def positive_or_consistent(columns,targets):
 piv={}
 for col in columns:
  while col:
   p=col.bit_length()-1
   if p in piv:col^=piv[p]
   else:piv[p]=col;break
 order=sorted(piv,reverse=True)
 for ti,target in enumerate(targets):
  residual=target
  for p in order:
   if residual>>p&1:residual^=piv[p]
  if residual:
   mask=residual&-residual
   for p in reversed(order):
    if dot(mask,piv[p]):mask^=1<<p
   assert dot(mask,target)==1 and all(dot(mask,col)==0 for col in columns)
   return ti,mask,len(piv)
 return None,None,len(piv)
def actual(hp):
 A=load('B8H3d2_negative_actual',hp);unit=[[sum(A.tr(1<<i,1<<j,1<<k)<<k for k in range(8))for j in range(8)]for i in range(8)];rt=[[0]*256 for _ in range(8)]
 for i in range(8):
  for b in range(1,256):z=b&-b;rt[i][b]=rt[i][b^z]^unit[i][z.bit_length()-1]
 table=[[0]*256 for _ in range(256)]
 for a in range(1,256):z=a&-a;table[a]=[u^v for u,v in zip(table[a^z],rt[z.bit_length()-1])]
 return table

def compute():
 pins={str((P/DN/'data.json').relative_to(ROOT)):DP,str((P/DN/'verify.py').relative_to(ROOT)):SP};hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('B8H3d2_negative_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 table=actual(hp);d=read(P/DN/'data.json');locals=d['all3528_original_local_R3_profiles'];contexts=d['all3456_original_S_c_Gamma_physical_cases'];families=d['all_complete_original_first_families'];allcounts=Counter();bybeta=defaultdict(Counter);certdig={b:hashlib.sha256()for b in(1,4,5,128,129,132,133)};eqdig={b:hashlib.sha256()for b in certdig};control_digest=hashlib.sha256();final=[];cache={};pairings=0
 def omat(a,b):return xor(b<<(4*i)for i in range(4)if a>>i&1)
 rankone={xor(c<<(2*i)for i in range(3)if a>>i&1)for a,c in product(range(1,8),range(1,4))};assert len(rankone)==21
 parity=Counter()
 for five in product(range(4),repeat=5):
  ps=[0 if j==0 else 1<<(j-1)for j in five]
  if not xor(ps):
   r=rank(ps);assert r<=2;parity[r]+=1
 for fi,f in enumerate(families):
  ci,li,n,words0,words1,Lrank=f;c=contexts[ci];l=locals[li];beta=c['beta'];bb=[b^(n if l['unique_original_R_quotient_relation_word']>>j&1 else 0)for j,b in enumerate(l['full_original_R_middle_base'])];cw=l['original_C_R_D_parts'];au=l['original_A_R_U_coordinates'];bw=[sum(dot(b,w)<<j for j,w in enumerate(WB))for b in bb]
  if ci not in cache:
   ab=c['physical_first_AnnS_mod_x_basis'];Gamma=c['original_Gamma_basis'];dual=c['physical_Gamma_dual_inputs_in_W'];nv=c['physical_N_mod_Q_dual_inputs_in_Ann_Q_Gamma'];cm=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in dual];cn=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in nv];assert cm==c['actual_Gamma_coefficient_matrices16']and cn==c['actual_N_mod_Q_coefficient_matrices16'];cache[ci]=(ab,Gamma,dual,nv,cm,cn)
  ab,Gamma,dual,nv,cm,cn=cache[ci];cg=[[dot(v,t)for v in cw]for t in dual];cgN=[[dot(v,t)for v in cw]for t in nv];rmbase=[omat(a,b)for a,b in zip(au,bw)]
  word0={z:[(b<<8)if z>>j&1 else 0 for j,b in enumerate(bw)]for z in words0};word1={z:[(b<<12)if z>>j&1 else 0 for j,b in enumerate(bw)]for z in words1}
  for z0,z1 in product(words0,words1):
   af=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(au)];rm=[a^b^e for a,b,e in zip(rmbase,word0[z0],word1[z1])];mats=[v^xor(m for m,bit in zip(rm,bits)if bit)for v,bits in zip(cm,cg)];rhs=[v^xor(m for m,bit in zip(rm,bits)if bit)for v,bits in zip(cn,cgN)];columns=rm+mats;control_digest.update(bytes([beta]+af));control_digest.update(ci.to_bytes(2,'little'));control_digest.update(li.to_bytes(2,'little'));control_digest.update(bytes([n]));allcounts['all_original_first_controls']+=1;bybeta[beta]['all_original_first_controls']+=1
   ti,mask,rk=positive_or_consistent(columns,rhs)
   for v in columns+rhs:eqdig[beta].update(v.to_bytes(2,'little'))
   if mask is not None:
    # A direct positive actual16-row contradiction at physical nv[ti].
    assert dot(mask,rhs[ti])==1 and all(not dot(mask,col)for col in columns)
    allcounts['positive_actual_AnnQ_inconsistency']+=1;bybeta[beta]['positive_actual_AnnQ_inconsistency']+=1;bybeta[beta]['coefficient_rank_'+str(rk)]+=1;pairings+=6
    certdig[beta].update(fi.to_bytes(4,'little'));certdig[beta].update(bytes([z0,z1,ti,rk]));certdig[beta].update(mask.to_bytes(2,'little'))
    continue
   allcounts['complete_relaxed_AnnQ_consistent_controls']+=1;bybeta[beta]['complete_relaxed_AnnQ_consistent_controls']+=1
   # The whole K tensor on AnnS x V x T is fixed before any N-lift choice.
   T=c['physical_T_basis'];full=[table[a][t]^xor(b for av,b,cv in zip(af,bb,cw)if (av>>i&1)and dot(cv,t))for i,a in enumerate(ab)for t in T];r=rank(full);L=rank(bb+full);assert L==Lrank
   cap=min(4,L-2);rec=dict(original_first_family_index=fi,original_first_word0=z0,original_first_word1=z1,actual_K_full_middle_rank=r,actual_original_BR_plus_K_middle_image_rank=L,original_provided_K_pair_rank_upper_from_BG7=cap,all12_actual_original_K_middle_images=full)
   if r>cap:
    rec['reason']='positive_actual_K_pair_rank_exceeds_original_BG7_deficit_ceiling';rec['positive_actual_K_rank_minor']=minor(full,cap+1,8);allcounts['positive_actual_K_rank_deficit_obstruction']+=1;bybeta[beta]['positive_actual_K_rank_deficit_obstruction']+=1
   else:
    assert r==3 and cap==3 and L==5
    qco=next(z for z in(1,2,3)if not dot(l['active_first_U_line'],z));q=lin(ab[:2],qco);aq={lin(ab,z):z for z in range(16)};fb=[]
    for a in ab:
     if rank([q]+fb+[a])>len(fb)+1:fb.append(a)
    assert len(fb)==3;Ts=span(T);dualT=[next(t for t in sorted(Ts)if[dot(v,t)for v in Gamma]==[int(j==h)for j in range(2)])for h in range(2)]
    def image(a,t):
     az=aq[a];return table[a][t]^xor(b for av,b,cv in zip(af,bb,cw)if dot(av,az)and dot(cv,t))
    assert all(not image(q,t)for t in Ts);t0=c['physical_R_only_T0_generator'];assert all(not image(a,t0)for a in ab)
    values=[image(a,t)for a,t in product(fb,dualT)];rows=[sum((v>>j&1)<<i for i,v in enumerate(values))for j in range(8)];SS=span(rows);assert len(SS)==8;points=sorted(SS&rankone);pr=rank(points);rec.update(physical_AnnS_mod_q_basis=fb,physical_Gamma_dual_T_inputs=dualT,all8_actual_K_pair_image_rows=rows,complete_original_actual_K_pair_space=sorted(SS),all_nonzero_rankone_points=points,rankone_point_span_rank=pr)
    if pr<3:
     rec['reason']='complete_actual_pair_space_rankone_points_fail_to_span3';allcounts['positive_rankone_generation_obstruction']+=1;bybeta[beta]['positive_rankone_generation_obstruction']+=1
    else:
     assert len(points)==3 and pr==3;rec['reason']='three_independent_rankone_points_cannot_be_spanned_by_five_zero_sum_original_products';allcounts['positive_original_five_slot_parity_obstruction']+=1;bybeta[beta]['positive_original_five_slot_parity_obstruction']+=1
   final.append(rec)
 assert allcounts['all_original_first_controls']==d['complete_original_first_controls']==3566712
 assert control_digest.hexdigest()==d['complete_original_first_control_bytes_sha256']
 assert allcounts['complete_relaxed_AnnQ_consistent_controls']==15168 and allcounts['positive_rankone_generation_obstruction']==456 and allcounts['positive_original_five_slot_parity_obstruction']==108,allcounts
 assert allcounts['positive_actual_K_rank_deficit_obstruction']==14604 and allcounts['positive_actual_AnnQ_inconsistency']==3551544 and pairings==21309264,allcounts
 blocks=[dict(nonzero_even_beta=b,census=dict(bybeta[b]),positive_actual16row_mask_stream_sha256=certdig[b].hexdigest(),all_literal5columns_and2targets_bytes_sha256=eqdig[b].hexdigest())for b in sorted(certdig)]
 return dict(scope='Complete precise H3/B8 A1C3 active-product-plane exclusion via original full middle deficit; no wholeB8 or global claim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all7_compact_direct_positive_actual_AnnQ_certificate_blocks=blocks,compact_hashes_are_provenance_each_mask_directly_checked_on_replay=True,positive_mask_digest_convention='For each failed first control in family/product order: family4LE,word0,word1,target_index,rank,mask2LE. Physical target is nv[target_index].',actual_coefficient_digest_convention='For each control in order: five16bitcolumns then two16bittargets, each2LE; separate beta streams.',complete_original_obstruction_census=dict(allcounts),direct_positive_actual_mask_pairings=pairings,all15168_original_relaxed_consistent_controls_and_positive_final_obstructions=final,all1024_ordered_three_point_zero_sum_five_profiles_rank_census={str(k):v for k,v in sorted(parity.items())},provided_original_K_pair_all_ones_relation_from_Bx=True,field_independent_original_full_middle_deficit_applied=True,all10_visible_original_N_mod_Q_lift_variables_independent=True,all6_invisible_R_Q_bits_and_all_first_S_shifts_free=True,no_full_C_R_containment_from_a_different_cross=True,no_exploratory_template_or_profile_filter_imported=True,H3_B8_A1C3_product_plane_excluded=True,selected_B8_excluded=False,whole_P3H5_branch_excluded=False,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'Noncanonical JSON value before freeze'
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='COMPLETE_ORIGINAL_B8_H3_PRODUCT_PLANE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),original_first_controls=d['complete_original_obstruction_census']['all_original_first_controls'],positive_actual_AnnQ_masks=d['complete_original_obstruction_census']['positive_actual_AnnQ_inconsistency'],positive_final_original_middle_rank_or_parity_cases=15168,dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,H3_B8_A1C3_product_plane_excluded=True,selected_B8_excluded=False,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

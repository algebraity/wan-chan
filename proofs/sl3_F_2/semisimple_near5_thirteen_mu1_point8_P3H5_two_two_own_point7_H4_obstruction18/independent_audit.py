"""Independent actual AnnQ equations and exact original K support contradictions."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='c30ed41b7b67a54c017092162e74a15075de8fc3c7a1507624c0e5e621859587';SOURCE='5b3d7f19a0ca25f20ed830e7dd5ea6a31e105b431b78d99861b89daf5a7d3f37'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 ps={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in ps:v^=ps[j]
   else:ps[j]=v;break
 return list(ps.values())
def lin(vs,z):
 r=0
 for i,v in enumerate(vs):
  if z>>i&1:r^=v
 return r
def witness(cols,target):
 piv={}
 for i in range(96):
  row=sum(((c>>i)&1)<<j for j,c in enumerate(cols));rhs=target>>i&1;mask=1<<i
  while row:
   p=row&-row
   if p in piv:r,h,m=piv[p];row^=r;rhs^=h;mask^=m
   else:piv[p]=row,rhs,mask;break
  else:
   if rhs:return mask
 return None

def main():
 start=time.monotonic();before={f:sha(H/f)for f in('data.json','verify.py','verification.json','dependency_graph.py')};assert before['data.json']==DATA and before['verify.py']==SOURCE;d=read(H/'data.json')
 ap=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py'
 assert sha(ap)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';assert sha(gp)=='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
 A,G=load('independent_H4_final_actual',ap),load('independent_H4_final_graph',gp);pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 rdpath=P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_H4_R_lifts18';assert sha(rdpath/'independent_audit.py')=='56df3ccc7ca8917169fc2979186f5d4fe92127ad94cac73a1187037324c7b65f';assert sha(rdpath/'independent_audit.json')=='480c44801263adefe8890e44f284ad16f2e7fc9ec7f3b1ef0455b9099e1323ae'
 controls=read(rdpath/'data.json')['all50352_complete_original_R_AnnS_first_lift_controls'];assert len(controls)==50352
 neg={r['original_full_A_control_index']:r for r in d['all50328_positive_original_full_N_linear_inconsistency_certificates']};sur={r['original_full_A_control_index']:r for r in d['all24_relaxed_system_control_records']};last={r['original_full_A_control_index']:r for r in d['all24_positive_exact_original_K_support_contradictions']}
 assert len(neg)==50328 and len(sur)==len(last)==24 and set(sur)==set(last)and set(neg).isdisjoint(sur)and set(neg)|set(sur)==set(range(50352))
 wb=[1,4,64,128];W=span(wb);nb=[2,8,16,32];charcache={};termcache={};actualcache={};eqc=Counter();maskdigest=hashlib.sha256();pairings=0;support=[]
 def term(a,b,c,tb):
  ck=tb,c
  if ck not in charcache:charcache[ck]=sum(dot(c,t)<<i for i,t in enumerate(tb))
  chars=charcache[ck];key=a,b,chars
  if key not in termcache:
   bits=0
   for i,j in product(range(4),repeat=2):
    if a>>i&1 and b>>j&1:bits|=chars<<(24*i+6*j)
   termcache[key]=bits
  return termcache[key]
 def build(r,tb):
  ab=tuple(r['physical_first_basis_U_E']);key=ab,tb
  if key not in actualcache:actualcache[key]=sum(A.tau(u,w,t)<<(24*i+6*j+k)for i,u in enumerate(ab)for j,w in enumerate(wb)for k,t in enumerate(tb))
  aa=r['full_R_first_restriction_profiles'];bf=r['full_original_B_R'];bc=[sum(dot(b,w)<<i for i,w in enumerate(wb))for b in bf];ds=r['full_original_C_D_parts'];Y=r['full_K_gamma_coefficient_columns'];yc=[sum(dot(y,w)<<i for i,w in enumerate(wb))for y in Y]
  base=0
  for a,b,c in zip(aa,bc,ds):base^=term(a,b,c,tb)
  gamma=r['forced_active_C_even_W_line'];base^=term(4,yc[0],gamma,tb)^term(8,yc[1],gamma,tb)
  cols=[]
  for mask in r['complete_full_C_N_generators40']:
   col=0
   for i,(a,b)in enumerate(zip(aa,bc)):col^=term(a,b,mask>>(8*i)&255,tb)
   cols.append(col)
  for n in nb:cols.append(term(4,yc[0],n,tb)^term(8,yc[1],n,tb))
  return cols,actualcache[key]^base
 for ri,r in enumerate(controls):
  Q=span(r['actual_K_point_Q_basis']);annQ={t for t in range(256)if all(not dot(t,q)for q in Q)};record=neg.get(ri,sur.get(ri));tb=tuple(record['physical_third_AnnQ_basis']);assert len(tb)==6 and span(tb)==annQ
  cols,target=build(r,tb);assert len(cols)in(4,8)
  if ri in neg:
   x=neg[ri];assert cols==x['all96_original_full_N_parameter_columns']and target==x['full96_actual_target_after_original_R_and_gamma_parts']and len(cols)==x['parameter_count'];mask=x['nonzero_original_equation_XOR_mask'];assert 0<mask<1<<96 and dot(mask,target)==1 and all(not dot(mask,c)for c in cols);pairings+=len(cols)+1;eqc['positive_linear_contradictions']+=1
   # Independent physical third basis and lowest-pivot equation witness.
   other=tuple(basis(sorted(annQ,reverse=True)));altc,altt=build(r,other);z=witness(altc,altt);assert z and dot(z,altt)==1 and all(not dot(z,c)for c in altc);maskdigest.update(str((ri,z)).encode())
   cr=len(basis(altc));assert len(basis(altc+[altt]))==cr+1;eqc['rebased_coefficient_rank_'+str(cr)]+=1
  else:
   x=sur[ri];assert len(cols)==x['parameter_count']and lin(cols,x['one_relaxed_solution_bits'])==target and len(basis(cols))==x['coefficient_rank'];assert r['quotient_rank']==1 and not r['complete_full_C_N_generators40'];f=last[ri]
   a=r['rank1_K_first_E_profile'];z=f['first_E_coordinates'];assert 1<=a<=3 and z in(1,2,3)and not dot(a,z)
   assert all(dot(b,z)==1 for b in(1,2,3)if b!=a)
   u=lin(r['physical_first_basis_U_E'][2:],z);assert u==f['physical_first_input_annihilating_repeated_K_factor'];qb=A.image(u,64);assert qb==f['necessary_full_K_third_covector']and qb in Q-{0}
   w,t=f['physical_middle_input'],f['physical_full_third_input'];assert w in W and not dot(qb,t)
   residual=A.image(u,w)^lin(r['full_original_C_D_parts'],sum(dot(aa,z<<2)*dot(bb,w)<<j for j,(aa,bb)in enumerate(zip(r['full_R_first_restriction_profiles'],r['full_original_B_R']))))
   assert residual==f['fully_known_actual_R_subtracted_third_covector']and dot(residual,t)==f['positive_actual_residual_coefficient']==1 and f['necessary_K_coefficient']==0 and f['no_original_R_C_N_parameters']
   assert f['full_original_R_C_D_parts']==r['full_original_C_D_parts']
   found=None
   for ww in sorted(W,reverse=True):
    res=A.image(u,ww)^lin(r['full_original_C_D_parts'],sum(dot(aa,z<<2)*dot(bb,ww)<<j for j,(aa,bb)in enumerate(zip(r['full_R_first_restriction_profiles'],r['full_original_B_R']))))
    tt=next((v for v in range(255,-1,-1)if not dot(qb,v)and dot(res,v)),None)
    if tt is not None:found=(ww,tt);break
   assert found;support.append(dict(original_control_index=ri,independent_middle_input=found[0],independent_third_input=found[1]));eqc['positive_exact_original_K_support_contradictions']+=1
 assert eqc['positive_linear_contradictions']==50328 and eqc['positive_exact_original_K_support_contradictions']==24 and pairings==d['direct_positive_linear_certificate_pairings']
 cells=0;bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json')
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336 and before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_H4_ORIGINAL_ANNQ_AND_EXACT_K_SUPPORT_OBSTRUCTION_PASS',subject_source_sha256=SOURCE,subject_data_sha256=DATA,audit_source_sha256=sha(H/'independent_audit.py'),authenticated_file_pins=len(pins),complete_JSON_vertices=len(dag),complete_full_edges=sum(map(len,dag.values())),all_original_controls_covered=50352,independent_obstruction_census=dict(eqc),positive_primary_certificate_pairings=pairings,independently_rebased_systems=50328,independent_rebased_witness_digest_sha256=maskdigest.hexdigest(),all24_independent_exact_support_witnesses=support,actual_transport_coefficients=cells,full_original_N_lifts_and_AR_S_shifts_retained=True,full_qb_from_actual_middle_x_not_quotient_substitute=True,two_actual_blocks_kept_separate=True,subject_verifier_not_imported=True,primary_bytes_preserved=True,H4G3_selected_B7_excluded=True,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

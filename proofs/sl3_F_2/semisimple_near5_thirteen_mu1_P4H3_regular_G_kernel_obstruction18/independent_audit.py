"""Independent complete full-slice affine separation replay, Agent2."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DPIN='a2deecffe5bed18e814e3ed97eddbcf957c705978f1546e3e1e9fbeaa64d3ebf'
VPIN='60cfd98532aa3633e7337fdba5fddb34b5d8b05ce6906e6b8fed15d5f57712bf'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xx(vs):
 r=0
 for v in vs:r^=v
 return r
def outer(a,c):return sum(c<<(8*i)for i in range(8)if a>>i&1)
def polyprod(p,q):
 # Independent packed triangular coefficient indexing; squares get their own bit.
 out=0
 for i in range(64):
  if p>>i&1:
   for j in range(64):
    if q>>j&1:
     k,l=max(i,j),min(i,j);out^=1<<(k*(k+1)//2+l)
 return out

def raw64():
 V=[[1<<(off+i)for i in range(8)]for off in(0,8,16,24,32,40,48,56)]
 e,s,c,a,*U=V;checks=0
 for eps,zeta in product([1,2,4,7],[3,5,6]):
  AI=[e]+[[s[i]^U[j+1][i]^((eps>>j&1)*U[0][i])^((zeta>>j&1)*a[i])for i in range(8)]for j in range(3)]+[s]
  CI=[U[0]]+[[c[i]^U[j+1][i]for i in range(8)]for j in range(3)]+[c]
  us=[xx(U[k+1][i]for k in range(3))for i in range(8)]
  ue=[xx(U[k+1][i]for k in range(3)if eps>>k&1)for i in range(8)]
  uz=[xx(U[k+1][i]for k in range(3)if zeta>>k&1)for i in range(8)]
  for i,j in product(range(8),repeat=2):
   left=xx(polyprod(ai[i],ci[j])for ai,ci in zip(AI,CI))
   right=polyprod(e[i],U[0][j])^polyprod(s[i],us[j])^polyprod(U[0][i]^us[i],c[j])^xx(polyprod(u[i],u[j])for u in U[1:])^polyprod(U[0][i],ue[j])^polyprod(a[i],uz[j])
   assert left==right;checks+=1
 assert polyprod(1,1)==1 and polyprod(1<<40,1<<40)==1<<(40*41//2+40)
 return checks

def literal_matrix(U,a,pars,eps=1,zeta=3):
 e,s,c,h0,h1,h2=pars;u0=U[0]
 ue=xx(U[j+1]for j in range(3)if eps>>j&1);uz=xx(U[j+1]for j in range(3)if zeta>>j&1)
 AI=[e]+[s^U[j+1]^((eps>>j&1)*u0)^((zeta>>j&1)*a)for j in range(3)]+[s]
 CI=[u0]+[c^U[j+1]for j in range(3)]+[c]
 AH=[u0,a,a^u0];CH=[h0^ue,h1^uz,h2]
 return xx(outer(ai,ci)for ai,ci in zip(AI,CI))^xx(outer(ai,ci)for ai,ci in zip(AH,CH))

def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('regular_negative_alternate_actual',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=json.loads((P/'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json').read_text())
 reg=json.loads((P/'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/data.json').read_text())
 expected={r['outside_frame_index']:r for r in reg['all840_frame_kernel_cases']if r['regular_kernel_status']=='UNIQUE_ALPHA_NECESSARY_ONLY'}
 recs=d['all216_complete_frame_records'];assert len(recs)==216 and {r['outside_frame_index']for r in recs}==set(expected)
 X=64;N=A.span(A.rows(X));W=A.span([1,4,64,128]);annx=[1,2,4,8,16,32,128]
 assert d['complete_discrete_epsilon_values']==[1,2,4,7] and d['complete_discrete_zeta_values']==[3,5,6]
 leaves=pairings=preimages=raworigins=0
 for rec in recs:
  fi=rec['outside_frame_index'];rr=expected[fi];base=old['all840_unordered_P4_outside_B_frames'][fi]
  B=base['outside_B_columns_i0_P1_P2_P3_P4'];U=base['actual_dual_columns_u0_u1_u2_u3'];u0=U[0]
  assert B==rec['outside_B_columns']and U==rec['actual_dual_columns_U']
  alpha=rr['all_allowed_alpha_cases'][0]['alpha_section'];assert alpha==rec['alpha_section']
  fulla={alpha^n for n in N};aa=rec['all8_a_representatives']
  assert len(aa)==8 and {a for ap in aa for a in[ap,ap^u0]}==fulla==set(rec['all16_full_a_lifts'])
  certs={(c['regular_input'],c['a_representative']):c for c in rec['all16_affine_separators']}
  assert len(certs)==16 and set(certs)==set(product(rr['all_I_active_candidate_pair'],aa))
  for nf in rec['both_regular_input_normal_forms']:
   v=nf['regular_input'];assert v in rr['all_I_active_candidate_pair']and A.rank(A.rows(v))==6 and all(A.dot(v,b)for b in B)
   t=next(y for y in W-{0}if not A.image(v,y));assert t==nf['common_IH_kernel_t']and A.rank(A.rows(t))==nf['t_actual_rank']
   S={q for q in range(256)if not A.dot(q,t)};assert len(S)==128 and A.span(nf['full_common_IH_span_basis7'])==S
   assert S==A.span(list(N)+A.rows(v))
   fc=[q for q in range(256)if A.dot(q,X)and not A.dot(q,t)]
   assert fc==nf['all64_full_c_point_one_ann_t']
   forced=rr['all_allowed_alpha_cases'][0]['forced_two_covector_restrictions']
   for key,field in [('A_I0_value','all32_full_e0_preimages'),('A_P4_value','all32_full_s_preimages')]:
    vals=[q for q in range(256)if all(A.dot(q,r['H_input'])==r[key]for r in forced)]
    assert vals==nf[field]and len(vals)==32;preimages+=len(vals)
   assert len(nf['all7_selected_beta_b_fibres'])==7
   for bf in nf['all7_selected_beta_b_fibres']:
    beta=bf['beta_section'];vals=[q for q in range(256)if q^beta in N and A.dot(q,v)]
    assert vals==bf['all8_full_b_lifts']and len(vals)==8;preimages+=len(vals)
   preimages+=len(fc)
  for (v,a),c in certs.items():
   target=sum(A.image(v,1<<i)<<(8*i)for i in range(8));assert target==c['actual_regular_matrix64']
   sep=c['separator64'];assert 0<sep<1<<64
   origin=literal_matrix(U,a,[X]*6);assert origin==c['affine_origin64']
   assert A.dot(sep,target^origin)==1
   for partner in[a,a^u0]:
    assert literal_matrix(U,partner,[X]*6)==origin;raworigins+=1
    for k,n in product(range(6),annx):
     ps=[X]*6;ps[k]^=n
     generator=literal_matrix(U,partner,ps)^origin
     assert not A.dot(sep,generator);pairings+=1
   leaves+=1
 assert leaves==3456 and pairings==290304 and preimages==79488
 assert raw64()==768
 for r in d['all28_actual_SEM_transports']:
  fw,iv=r['full_input_forward_images8'],r['full_input_inverse_images8']
  assert A.lin(fw,X)==r['SEM_input']and all(A.lin(iv,A.lin(fw,v))==v for v in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.dot(A.image(fw[i],fw[j]),fw[k])==A.dot(A.image(1<<i,1<<j),1<<k)
 out={'status':'INDEPENDENT_ALL_REGULAR_G_KERNELS_EXCLUDED_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'complete_frames':216,'complete_full_a_regular_cases':leaves,
      'literal_original_factor_generator_pairings':pairings,'literal_origins_and_partner_checks':raworigins,
      'unreduced_64_variable_matrix_coefficients':768,'full_normal_preimages':preimages,'actual_transport_coefficients':14336,
      'all_full_factor_lifts_preserved':True,'no_selected_G_rank_premise':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

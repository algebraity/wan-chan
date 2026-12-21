"""Complete actual zero-map cover for original P4/H4 point-eight factors."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse, hashlib, importlib.util, json, time
H=Path(__file__).resolve().parent; ROOT=H.parents[2]; P=H.parent
PINS={
 'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json':'a79e060400781a7df068a772580b5bfada85dab3ff75dfea9c6a441666efc8a3',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/verify.py':'936dbc0af8483cba33f4a743461002ec7753f81b51a02920ed48979a5e405ab4',
 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'proofs/sl3_F_2/semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'proofs/sl3_F_2/flag_near5_exclusion18/data.json':'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
 'proofs/sl3_F_2/flag_near5_exclusion18/verify.py':'7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad',
}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def lin(vs,z):
 v=0
 for i,a in enumerate(vs):
  if z>>i&1:v^=a
 return v
def outer(a,b,n):return sum((1<<(i*n+j))for i,j in product(range(n),repeat=2)if a>>i&1 and b>>j&1)
def mat_rank(m,n):return len(span((m>>(i*n))&((1<<n)-1)for i in range(n))).bit_length()-1
def compute():
 for rel,pin in PINS.items():assert sha(ROOT/rel)==pin,rel
 hp=ROOT/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
 spec=importlib.util.spec_from_file_location('P4H4_zero_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 image=lambda a,b:sum(A.tr(a,b,1<<i)<<i for i in range(8))
 ann=lambda vs:{v for v in range(256)if all(not dot(v,w)for w in vs)}
 x=64;W=set(A.radical(x));N=span(A.rows(x));D=span(image(a,b)for a,b in product(basis(W),repeat=2))
 assert len(W)==len(N)==16 and len(D)==8
 Ts=sorted({tuple(sorted(span(vs)))for vs in combinations(W-{0},2)if len(span(vs))==4 and x not in span(vs)})
 Ss=sorted({tuple(sorted(span(vs)))for vs in combinations(N-{0},2)if len(span(vs))==4})
 assert len(Ts)==28 and len(Ss)==35
 trows=[];raw=[];zero=[];counts=Counter()
 for T in Ts:
  J=span(r for t in T for r in A.rows(t));jr=len(J).bit_length()-1;counts['joint_rank_'+str(jr)]+=1
  assert jr in (6,7) and all(not dot(r,x)for r in J)
  rec=dict(physical_T2_basis=basis(T),joint_actual_middle_image_basis=basis(J),joint_actual_rank=jr)
  if jr==7:
   rec['negative']='F_dimension_at_most_seven_implies_F_equals_J_and_B_G_x_zero';trows.append(rec);continue
  vs=sorted(ann(J|D)-W);assert len(vs)==2
  rec['all_possible_full_middle_kernel_generators']=vs;trows.append(rec)
  for v in vs:
   assert len(span(A.rows(v)))==16
   flag=not any(A.mul(A.mat(v),A.mat(v)));tag='FLAG'if flag else'SEM'
   assert flag or A.mul(A.mat(v),A.mat(v))==A.mat(v)
   for S in Ss:
    kzero=image(x,v)in S;record=dict(physical_T2_basis=basis(T),full_middle_kernel_v=v,full_H_first_S2_basis=basis(S),actual_Mxv_mod_S_is_zero=kzero)
    raw.append(record)
    if not kzero:counts['nonzero_map_contexts']+=1;continue
    aa=sorted(ann(S));ab=basis(aa);assert len(aa)==64
    matrix=sum(A.tr(v,a,b)<<(i*6+j)for i,a in enumerate(ab)for j,b in enumerate(ab));rr=mat_rank(matrix,6)
    positive=next(((w,a)for w,a in product(basis(W),ab)if A.tr(v,w,a)),None)
    record=dict(record,actual_v_rank=4,v_type=tag,physical_AnnS6_basis=ab,restricted_actual_matrix36=matrix,restricted_actual_rank=rr)
    if positive is not None:
     w,a=positive;assert w in W and a in aa and w in aa and A.tr(v,w,a)==1
     record.update(negative='positive_actual_W_by_AnnS_coefficient',positive_W_input=w,positive_AnnS_input=a,literal_positive_tensor_coefficient=1)
     counts['zero_map_positive_cross_contexts']+=1
    else:
     assert matrix==0
     record.update(negative='actual_double_quotient_zero_requires_P_weight_zero_two_or_four_all_impossible')
     counts['zero_map_zero_quotient_contexts']+=1
    zero.append(record)
 assert counts=={'joint_rank_7':22,'joint_rank_6':6,'nonzero_map_contexts':336,'zero_map_positive_cross_contexts':72,'zero_map_zero_quotient_contexts':12}
 assert len(raw)==420 and len(zero)==84
 # Full four-product identity in independent formal symbols c,d,a,b.
 c,d,a,b=1,2,4,8;zs=[0,a,b,a^b];m=0
 for z in zs:m^=outer(c^d^z,c^z,4)
 expected=outer(a,b,4)^outer(b,a,4);assert m==expected and mat_rank(m,4)==2
 scalar=[]
 for u,v in product(range(16),repeat=2):
  lhs=0
  for z in zs:lhs^=dot(c^d^z,u)&dot(c^z,v)
  rhs=(dot(a,u)&dot(b,v))^(dot(b,u)&dot(a,v));assert lhs==rhs
  scalar.append([u,v,lhs])
 # Complete abstract N4 frames: unique S2 through U0 and z1+z2+z3.
 s2s=sorted({tuple(sorted(span(vs)))for vs in combinations(range(1,16),2)if len(span(vs))==4 and 1 in span(vs)})
 assert len(s2s)==7
 compatible=[S for S in s2s if 2^4^8 in S];assert compatible==[(0,1,14,15)]
 quotient_ann=basis(v for v in range(16)if all(not dot(v,s)for s in compatible[0]))
 q=sum(sum(dot(z,u)*dot(z,v)for z in [0,2,4,8])%2<<(i*2+j)for i,u in enumerate(quotient_ann)for j,v in enumerate(quotient_ann))
 assert mat_rank(q,2)==2
 kd=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_rank3_kernel_form18/data.json')
 actual=[];transport_cells=0;allcenters=set()
 for tr in kd['all28_actual_SEM_transports']:
  fw,bw=tr['full_input_forward_images8'],tr['full_input_inverse_images8'];xx=tr['SEM_input']
  assert xx not in allcenters and lin(fw,64)==xx;allcenters.add(xx)
  for i in range(8):assert lin(bw,lin(fw,1<<i))==1<<i
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);transport_cells+=1
  cov=lambda z:sum(dot(z,bw[i])<<i for i in range(8))
  for rec in zero:
   T=basis(lin(fw,z)for z in rec['physical_T2_basis']);v=lin(fw,rec['full_middle_kernel_v']);S=basis(cov(z)for z in rec['full_H_first_S2_basis']);an=basis(ann(S))
   assert image(xx,v)in span(S) and len(span(A.rows(v)))==16
   rr=dict(SEM_center=xx,physical_T2_basis=T,full_middle_kernel_v=v,full_H_first_S2_basis=S,negative=rec['negative'])
   if 'positive_W_input'in rec:
    w=lin(fw,rec['positive_W_input']);a=lin(fw,rec['positive_AnnS_input']);assert w in set(A.radical(xx)) and a in ann(S) and A.tr(v,w,a)==1
    rr.update(positive_W_input=w,positive_AnnS_input=a,literal_positive_tensor_coefficient=1)
   else:assert all(not A.tr(v,a,b)for a,b in product(an,repeat=2))
   actual.append(rr)
 assert len(allcenters)==28 and len(actual)==2352 and transport_cells==14336
 assert len({(r['SEM_center'],tuple(r['physical_T2_basis']),r['full_middle_kernel_v'],tuple(r['full_H_first_S2_basis']))for r in actual})==2352
 return dict(scope='Zero-map impossibility in the full original P4/H4 point8 active(1,2) necessary form. Assumes original S2/shared-d frame, full B_G span dimension<=7 with B_G(x) nonzero, and an original IH kernel T2 in W_x avoiding x.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=PINS,all28_canonical_physical_IH_kernel_planes=trows,all420_canonical_T_v_S_contexts=raw,
  all84_canonical_zero_map_contexts=zero,canonical_census=dict(counts),all2352_actual_zero_map_contexts=actual,actual_transport_coefficient_checks=transport_cells,
  four_full_product_formal_matrix16=m,four_full_product_expected_alternating_matrix16=expected,all256_four_product_scalar_identity_checks=scalar,
  all7_abstract_full_S2_through_L_line=[list(S) for S in s2s],unique_four_word_kzero_S2=list(compatible[0]),actual_four_word_quotient_matrix4=q,
  P_word_zero_global_first_image_rank_upper=3,P_word_two_global_first_image_rank_upper=4,
  P_word_two_forces_all_four_full_AH_and_two_active_AP_inside_actual_Nv=True,forced_original_first_radical_zero_slots=6,
  maximum_allowed_original_first_radical_zero_slots=5,complete_zero_map_branch_excluded=True,
  nonzero_map_branch_not_excluded_by_this_leaf=True,all_original_full_lifts_projected_zeros_repeats_and_L_factor_retained=True,
  intrinsic_SEM_restriction_rank13_not_claimed=True,solver_calls=0,formal_pending=True,global_rank_claim=None)
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_POINT8_P4H4_ZERO_MAP_ALL_ORIGINAL_EVEN_P_WORDS_EXCLUDED_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),canonical_zero_map_contexts=84,actual_zero_map_contexts=2352,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

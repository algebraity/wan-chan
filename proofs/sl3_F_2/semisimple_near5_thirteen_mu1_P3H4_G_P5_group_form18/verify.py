"""Complete P3/H4 full G group-sum normal form and formal diagonal code."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json':'beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f',
 'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/verify.py':'fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'alternating_three_rankone_superspaces_F2/data.json':'06f195ce5d1647b766435cc6f1f870c67d5cfb2e3e4cddd7875c9dd9409e2dbc',
 'alternating_three_rankone_superspaces_F2/verify.py':'003f473200cb8491d31675932bc64a93f75da31770924200557b1b04cab4a260',
 'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def xx(vs):
 v=0
 for w in vs:v^=w
 return v
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def comp(n,k):
 if k==1:yield(n,);return
 for a in range(n+1):
  for tail in comp(n-a,k-1):yield(a,)+tail

def quad(a,c):
 return sum(((a>>i)&1)*((c>>i)&1)<<i for i in range(3))|sum(((((a>>i)&1)*((c>>j)&1))^(((a>>j)&1)*((c>>i)&1)))<<(3+t)for t,(i,j)in enumerate(((0,1),(0,2),(1,2))))
def outer(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))
def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';s=importlib.util.spec_from_file_location('P3H4_group_full_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 rank7=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_rank7_18/data.json');assert rank7['full_G_middle_rank_exact']==7 and rank7['projected_G_pairspan_rank_exact']==5
 profiles=[z for z in comp(9,7)if sum(bool(v)for v in z[:6])>=5];assert len(profiles)==840 and Counter(sum(bool(v)for v in z[:6])for z in profiles)=={5:756,6:84}
 records=[];census=Counter();groups=[]
 for m in range(1,8):
  points=[r for r in range(1,8)if r!=m];pairs=[(r,r^m)for r in points];products=[outer(a,c)for a,c in pairs];assert rank(products)==5 and not xx(products)
  assert len(span(quad(a,c)for a,c in pairs))==4
  for missing in points:
   assert rank([r^missing for r in points if r!=missing])==3
  groups.append(dict(offset_m=m,ordered_six_first_points=points,all_three_transpose_classes=[sorted([a,c])for a,c in pairs if a<c],all_six_outer_products=products))
  for profile in profiles:
   multiplicities=profile[:6];z=profile[6];occupied=[i for i,n in enumerate(multiplicities)if n];g=len(occupied)
   slots=[];groupids=[]
   for i,n in enumerate(multiplicities):
    ids=[]
    for _ in range(n):ids.append(len(slots));slots.append(pairs[i])
    groupids.append(ids)
   zeroids=list(range(len(slots),9));assert len(zeroids)==z
   slots.extend([(0,0)]*z) # placeholders mean only zero projected PRODUCT;
   # the other original projected factor remains arbitrary outside this code.
   reps=[ids[-1]for ids in groupids if ids];extras=[j for j in range(9)if j not in reps];assert len(extras)==9-g
   B=[0]*9
   if g==5:
    missing=points[next(i for i,n in enumerate(multiplicities)if not n)];t=missing
    for k,j in enumerate(extras):B[j]=1<<(3+k)
   else:
    missing=None;t=8
    for k,j in enumerate(extras):B[j]=1<<(4+k)
   for i,ids in enumerate(groupids):
    if ids:B[ids[-1]]=points[i]^t^xx(B[j]for j in ids[:-1])
   assert rank(B)==7
   for i,ids in enumerate(groupids):assert xx(B[j]for j in ids)==points[i]^t
   # All full middle directions are formal independent vector coordinates.
   for i,j,k in product(range(3),range(7),range(3)):
    value=xx(dot(a,1<<i)*((b>>j)&1)*dot(c,1<<k)for(a,c),b in zip(slots,B))
    assert value==int(j<3 and len({i,j,k})==3)
   qrows=[sum(((quad(a,c)>>q)&1)<<j for j,(a,c)in enumerate(slots))for q in range(6)]
   code=span(qrows);ker={word for word in range(512)if not xx(B[j]for j in range(9)if word>>j&1)}
   assert len(code)==len(ker)==4 and code==ker
   assert all(not(word>>j&1)for word in code for j in zeroids)
   assert all(all((word>>j&1)==(word>>ids[0]&1)for j in ids)for word in code for ids in groupids if ids)
   words=sorted(code-{0});assert all(word.bit_count()>=3 for word in words)
   # Every nonzero word selects four possible P5points; omitted groups can
   # remove a selected point, but do not change its original code identity.
   for word in words:
    active={points[i]for i,ids in enumerate(groupids)if ids and word>>ids[0]&1}
    assert len(active)in(3,4)
   census[(g,z)]+=1
   records.append(dict(offset_m=m,multiplicities_at_ordered_six_points=list(multiplicities),zero_product_slots=z,occupied_points=g,
    missing_point=missing,ordered_full_middle_normal_form_vectors7=B,free_excess_original_slot_indices=extras,
    common_t_in_symbolic_full_coordinates=t,formal_quadratic_coefficient_rows6=qrows,all_three_full_B_relation_words=words))
 assert len(records)==5880
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');actual=[];cells=0
 for tr in old['all28_full_actual_transports']:
  fw=tr['full_input_forward_images8'];x=tr['SEM_input'];Q=[A.lin(fw,q)for q in(1,4,128)];D=span(A.image(u,v)for u,v in product(Q,repeat=2));assert len(D)==8
  section={sum(dot(d,q)<<j for j,q in enumerate(Q)):d for d in D};assert len(section)==8
  for m in range(1,8):
   for i,j,k in product(range(3),range(8),range(3)):
    supplied=xx(((r>>i)&1)*dot(section[r],1<<j)*(((r^m)>>k)&1)for r in range(1,8)if r!=m)
    assert supplied==A.tau(Q[i],1<<j,Q[k]);cells+=1
  actual.append(dict(SEM_input=x,common_physical_quotient_basis3=Q,full_D_sections_in_covector_order=[section[r]for r in range(8)]))
 assert cells==14112 and len(actual)==28
 return dict(scope='Necessary full original G-middle group-sum and exact formal-diagonal relation code for precise mu1 P3/H4; no whole branch exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/r).relative_to(ROOT)):h for r,h in PINS.items()},
  full_B_rank=7,projected_pair_rank=5,full_B_kernel_dimension=2,group_sum_identity='U_r = delta(r) + t in full eight-dimensional covectors',
  g5_missing_point_forces_t_in_D=True,g5_four_excess_original_middle_columns_independent_mod_D=True,
  g6_common_t_outside_D=True,g6_three_excess_original_middle_columns_independent_mod_D_plus_t=True,
  all7_complete_projected_P5_group_geometries=groups,all5880_multiplicity_full_middle_code_contexts=records,
  profile_census=[dict(occupied_points=g,zero_product_slots=z,contexts=n)for(g,z),n in sorted(census.items())],
  canonical_profiles_per_m=840,five_point_profiles_per_m=756,six_point_profiles_per_m=84,
  ordinary_formal_diagonal_code_equals_full_middle_kernel=True,all_three_relation_words_have_weight_at_least3=True,
  projected_zero_slot_placeholder_means_only_product_zero=True,zero_slot_other_factor_and_all_N_lifts_free=True,
  all28_actual_full_D_section_records=actual,actual_full_middle_tensor_coefficients=cells,
  all_original_full_columns_retained=True,other_actual_equations_and_selected_live_constraints_retained=True,
  solver_calls=0,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_FULL_G_P5_GROUP_SUM_AND_EXACT_DIAGONAL_CODE_PASS',data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),
  projected_multiplicity_contexts=5880,profiles_per_m=840,actual_full_tensor_cells=14112,full_B_relation_dimension=2,
  formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

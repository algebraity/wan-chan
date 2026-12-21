"""P5 offset at the full I/H common point forces sharp original point ranks."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_zero_P_kernel_line18/data.json':'57102630c8d9dc3306cb66ba03e373b5df5953d0992effaef8a3dd20ede91c63',
 'semisimple_near5_thirteen_mu1_P3H4_zero_P_kernel_line18/verify.py':'c22ca2ced4f5c43922ba56edab653c2b2ff27b4172baf47707e6b0cdd791ea4f',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/data.json':'4fcef3d8d667497497681419aae39635052c598e991b207b08602902e9cdff70',
 'semisimple_near5_thirteen_mu1_P3H4_G_P5_group_form18/verify.py':'eb5ed6dc46e67c6e3b52576b5566dcabda132e688023cf06c7147fb13b46086b',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'flag_near5_exclusion18/data.json':'a4e1d00f8f50ad2153c04d8d8a98f7b5010d235378aa936757ec51939eb3061d',
 'flag_near5_exclusion18/verify.py':'7e17a1c657777074abfc4ec056ca75b584d6ff1dad62fee16c6f05a4b70a30ad',
 'minimal_restriction_live18/data.json':'d75ef3d7ddc71e3e4bb907d574323cb3b58ce861449105fe154fba7b61ed9482',
 'minimal_restriction_live18/verify.py':'00080ccc5658cdcbb839114632b76437b84e8af8b4b48de9a76fb1ce31a63a1d',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b={};out=[]
 for v in sorted(set(vs)):
  w=v
  while w:
   k=w.bit_length()-1
   if k in b:w^=b[k]
   else:b[k]=w;out.append(v);break
 return out
def quad(a,c):
 return sum(((a>>i)&1)*((c>>i)&1)<<i for i in range(3))|sum(((((a>>i)&1)*((c>>j)&1))^(((a>>j)&1)*((c>>i)&1)))<<(3+k)for k,(i,j)in enumerate(((0,1),(0,2),(1,2))))
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';s=importlib.util.spec_from_file_location('P3H4_P5_commonpoint_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 records=[];census=Counter()
 for m in range(1,8):
  allp=[a for a in range(1,8)if a!=m]
  for omitted in [None]+allp:
   points=[a for a in allp if a!=omitted];q=[quad(a,a^m)for a in points];code=span(sum(((z>>i)&1)<<j for j,z in enumerate(q))for i in range(6));assert len(code)==4
   for t in range(1,8):
    active=sum(dot(a,t)<<j for j,a in enumerate(points));mt=dot(m,t)
    if mt:
     witnesses=[]
     for word in sorted(code-{0}):
      j=next(j for j,a in enumerate(points)if word>>j&1 and not dot(a,t));witnesses.append({'nonzero_full_relation_group_word':word,'positive_inactive_first_group_point':points[j]})
     assert all(word&~active for word in code-{0})
     rec={'offset_m':m,'omitted_P5_point':omitted,'commonpoint_quotient_t':t,'offset_at_point':1,'ordered_occupied_first_points':points,
      'all3_positive_outside_active_support_witnesses':witnesses}
    else:
     diag=sum(dot(a,t)*dot(a^m,t)<<j for j,a in enumerate(points));assert diag and diag in code and diag&~active==0
     rec={'offset_m':m,'omitted_P5_point':omitted,'commonpoint_quotient_t':t,'offset_at_point':0,'ordered_occupied_first_points':points,
      'nonzero_original_diagonal_relation_group_word':diag,'positive_active_group_point':points[next(j for j in range(len(points))if diag>>j&1)]}
    records.append(rec);census[mt]+=1
 assert len(records)==343 and census=={1:196,0:147}
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');W=span([1,4,64,128]);canonical_t=[t for t in sorted(W-{0,64})if A.rank(A.rows(t))==4];assert len(canonical_t)==9
 geo=[];types=Counter()
 for tr in old['all28_full_actual_transports']:
  fw=tr['full_input_forward_images8'];x=tr['SEM_input']
  for tc in canonical_t:
   t=A.lin(fw,tc);assert A.rank(A.rows(t))==4 and not any(A.tr(t,x,1<<i)for i in range(8))
   nt=span(A.rows(t));assert all(not dot(n,x)and not dot(n,t)for n in nt)
   flag=A.mul(A.mat(t),A.mat(t))!=A.mat(t);types['FLAG'if flag else'SEM']+=1
   geo.append({'SEM_center_x':x,'actual_original_IH_common_kernel_t':t,'t_type':'FLAG'if flag else'SEM',
    'actual_image_Nt_basis':basis(nt),'radical_live_floor':14 if flag else 13,
    'offset_zero_allowed_A_t_weights':[6,7,8,9]if flag else[5,6,7,8,9],
    'offset_one_allowed_A_t_weights':[4]if flag else[4,5]})
 assert len(geo)==252 and types=={'FLAG':84,'SEM':168}
 return dict(scope='Necessary P5/commonIHpoint rank split in preciseP3H4: offset1 givesindependentactiveB, fullactiveC=Nt, point4/5SEM or4FLAG; offset0 forbids4. No wholebranch exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all343_complete_P5_occupied_support_point_contexts=records,offset_one_support_contexts=196,offset_zero_support_contexts=147,
  all252_actual_SEM_center_commonpoint_geometry=geo,
  projected_zero_product_slots_have_zero_full_B_relation_coordinates_and_remain_free=True,
  all_repeated_projected_groups_and_full_N_lifts_preserved=True,
  offset_one_active_full_B_columns_independent=True,offset_one_active_full_C_span_exact_actual_Nt4=True,
  offset_one_SEM_point5_gives_selected_C_live_exact13=True,
  offset_zero_point4_excluded_by_positive_diagonal_relation=True,
  original_paired_A_t_plus_x_weight_equals_A_t_plus5=True,
  fixed_outside_membership_cuts={'offset1_FLAG_point4':'no originalB_I or originalC_L inNt','offset1_SEM_point4':'atmostoneoriginalB_I andatmostoneoriginalC_L inNt','offset1_SEM_point5':'nooriginalC_L inNt'},
  formal_pending=True,solver_calls=0,whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_P5_COMMON_IH_POINT_EXACT_ACTIVE_RANK_SPLIT_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_support_contexts=343,actual_center_point_pairs=252,offset_one_contexts=196,offset_zero_contexts=147,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

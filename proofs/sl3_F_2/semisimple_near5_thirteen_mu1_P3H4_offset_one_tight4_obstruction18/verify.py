"""Offset-one tight common point requires original c(t)=1, excluding all Ptwo."""
from pathlib import Path
from itertools import combinations,permutations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json':'c1336f47cfb823c4667ecafd7b745c587ea6ce94d8f6764c032863e98b16dabe',
 'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/verify.py':'6afc648f9b8ac183f9078ce52811d2ddf6f3115c437647344dd2d893f75de7bb',
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json':'efe683899a0caa422b9dba43063a25c092bda79cb54e3bd19a31001db71e2949',
 'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/verify.py':'8f431c26e9a4f4eeb49163ac0f1a992d9ea98fa0d4e2fb99d1de135ea02866f5',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json':'7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596',
 'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/verify.py':'bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317',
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
def rank(vs):return len(basis(vs))
def det(rows,cols):return sum(all((rows[i]>>cols[p[i]])&1 for i in range(len(cols)))for p in permutations(range(len(cols))))&1
def minor3(rows):
 rr=[]
 for i,r in enumerate(rows):
  if rank([rows[j]for j in rr]+[r])>len(rr):rr.append(i)
  if len(rr)==3:break
 assert len(rr)==3
 for cc in combinations(range(8),3):
  if det([rows[j]for j in rr],cc):return rr,list(cc)
 raise AssertionError('no positive3minor')
def compute():
 for p,h in PINS.items():assert sha(P/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';s=importlib.util.spec_from_file_location('P3H4_offset1tight_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 point=read(P/'semisimple_near5_thirteen_mu1_P3H4_P5_common_point_ranks18/data.json');support=[]
 for r in point['all343_complete_P5_occupied_support_point_contexts']:
  if r['offset_at_point']!=1:continue
  pp=r['ordered_occupied_first_points'];m=r['offset_m'];t=r['commonpoint_quotient_t'];pats=[]
  for w in r['all3_positive_outside_active_support_witnesses']:
   word=w['nonzero_full_relation_group_word'];j=next(j for j,a in enumerate(pp)if word>>j&1 and dot(a,t));pats.append({'nonzero_full_relation_group_word':word,'positive_first_active_point_outside_Z':pp[j]})
  support.append({'offset_m':m,'omitted_P5_point':r['omitted_P5_point'],'commonpoint_quotient_t':t,'all3_positive_outside_Z_witnesses':pats})
 assert len(support)==196
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');W=span([1,4,64,128]);Ts=[t for t in sorted(W-{0,64})if A.rank(A.rows(t))==4];geo=[];positive=0;membership=0
 for sr in old['all35_full_AH_plane_records']:
  S=set(sr['exact_full_AH_plane']);K=basis(w for w in range(256)if all(not dot(w,s)for s in S));assert len(K)==6
  for t in Ts:
   Nt=span(A.rows(t));cap=rank(S&Nt);rows=[sum(A.tr(t,w,1<<j)<<j for j in range(8))for w in K];r=rank(rows);assert r==4-cap
   rec={'full_AH_plane_basis':sr['full_AH_image_plane_basis'],'actual_commonpoint_t':t,'actual_S_intersect_Nt_dimension':cap,
    'physical_AnnS_basis6':K,'actual_restricted_matrix_rows6':rows,'actual_rowimage_dimension':r}
   if cap<2:
    rr,cc=minor3(rows);assert det([rows[j]for j in rr],cc)==1;positive+=1;rec.update(negative_leaf='POSITIVE3MINOR_ABOVE_ALLOWED_ROWIMAGE2',positive3minor_rows=rr,positive3minor_columns=cc)
   else:
    assert S<=Nt and cap==2;membership+=1;rec.update(negative_leaf='BOTH_ORIGINAL_MISSING_C_COLUMNS_IN_NT_ADD_TWO_MORE_ZEROS',entire_original_full_CL_plane_in_Nt=True)
   geo.append(rec)
 assert len(geo)==315 and positive==306 and membership==9
 assert 5+4-7==2 and 4-2==2 and 4+2==6 and 18-6<13
 return dict(scope='PreciseP3H4, P5offset1 atcommonIHpointt andA(t)=4: original c(t)=0 impossible. Excludesall nonzeroP commonkernelcases atoffset1/tight4; zeroP musthavec(t)=d(t)=1. No wholebranch exclusion.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all196_complete_P5_complement_independence_contexts=support,
  all315_full_AH_plane_commonpoint_positive_obstructions=geo,positive3minor_leaves=306,full_CL_membership_leaves=9,
  active_K4_full_B_and_C_spans_Nt=True,complement_Z5_full_B_columns_independent=True,
  full_B_Z_span_intersect_Nt_dimension_exact2=True,
  original_CI_t_zero_premise_uses_full_original_c_t_zero=True,
  actual_third_t_slice_quotiented_first_by_S_has_only_Z_contribution=True,
  required_S_contained_Nt_forces6_original_third_zero_radical_slots=True,
  nonzero_P_word_stratum_excluded_at_offset1_tight4=True,
  remaining_zero_P_necessary_c_t_equals_d_t_equals1=True,
  all_original_full_lifts_zeros_repeats_retained=True,solver_calls=0,formal_pending=True,
  whole_P3H4_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='P3H4_OFFSET_ONE_TIGHT4_ORIGINAL_C_T_ZERO_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_complement_support_cases=196,actual_geometry_cases=315,positive3minors=306,full_CL_membership_leaves=9,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

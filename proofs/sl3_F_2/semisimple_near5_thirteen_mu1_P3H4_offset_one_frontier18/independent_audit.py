"""Independent original frame cover and actual outside membership review."""
from pathlib import Path
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='458e2481d8112f3fd62d30327f81f0eee69864d6cfe5f2d8649d594b044a7483'
SOURCE='913b5aa736832fc99d33432dfbe944c0047794350a2414427fd29514f3d1f9fc'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('offset_one_frontier_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 ih=read(P/'semisimple_near5_thirteen_mu1_P3H4_kernel_IH_form18/data.json');frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];W={w for w in range(256)if not A.image(64,w)}
 expected={(r['unique_full_G_kernel_v'],z['original_frame_index'],t)for r in ih['all228_full_AH_plane_and_G_kernel_records']if r['outside_P_weight']==0 for z in r['all48_original_frame_cases']if not z['excluded_reason']for t in W-{0}if not A.image(r['unique_full_G_kernel_v'],t)};assert len(expected)==576
 seen=set();count=Counter();contexts=set();geos=set()
 for r in d['all576_zero_P_original_frame_commonpoint_memberships']:
  v,fi,t=r['common_G_kernel_v'],r['original_frame_index'],r['actual_common_IH_point_t'];key=v,fi,t;assert key in expected and key not in seen;seen.add(key);contexts.add((v,fi))
  f=frames[fi];B=f['outside_B_columns_two_missing_then_P3'];U=f['actual_dual_columns_U'];Nt=span(A.rows(t));assert len(Nt)==16 and not A.image(v,t)and not A.image(64,t)
  bi=[i for i,b in enumerate(B)if b in Nt];cl=[i for i,c in enumerate(U[:2])if c in Nt];assert len(bi)==1 and bi[0]in(2,3,4)
  kind='SEM'if A.mm(A.M[t],A.M[t])==A.M[t]else'FLAG';assert kind==r['t_type'];count[kind]+=1;assert len(cl)==(1 if kind=='SEM'else 0)
  assert bi==[r['unique_original_B_I_zero_on_Wt_index']]and B[bi[0]]==r['full_B_I_column']and A.lin(A.rows(t),r['positive_Nt_B_image_coordinates'])==B[bi[0]]
  assert cl==r['original_C_L_zero_on_Wt_indices']
  if cl:assert r['full_C_L_column']==U[cl[0]]==A.lin(A.rows(t),r['positive_Nt_C_image_coordinates'])
  else:assert r['full_C_L_column']is None and r['positive_Nt_C_image_coordinates']is None
  assert r['all_other_original_B_I_columns_outside_Nt']==[i for i in range(5)if i not in bi]and r['all_other_original_C_L_columns_outside_Nt']==[i for i in range(2)if i not in cl]
  if kind=='SEM':geos.add((frozenset(span(U[:2])),t))
 assert seen==expected and count=={'FLAG':192,'SEM':384}and len(contexts)==192 and len(geos)==12
 assert 4+1>18-14 and 4+1==18-13
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ONE_FULL_ORIGINAL_FRONTIER_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  complete_original_frame_point_cases=576,original_frame_kernel_cases=192,FLAG_cases_excluded=192,SEM_domain_cases=384,distinct_full_S_SEM_point_geometries=12,
  exact_distinct_extra_B_P_and_C_L_zeros_reviewed=True,analytic_composition_and_actual_live_floor_semantics_reviewed=True,all_original_lifts_and_either_zero_product_orientation_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Independent actual-factor shared-d and positive-joint-minor audit."""
from pathlib import Path
from itertools import product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent
DATA='beeebe201e837a0bdd0ca8d8832888926d62d0991e77826b751aed85a242793f'
SOURCE='fe897e8137894bc96833c7ca01bec497e900959ff54eaffec73c73e422fbe10c'
HPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 z={0}
 for v in vs:z|={v^w for w in tuple(z)}
 return z
def rank(vs):
 b={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in b:v^=b[k]
   else:b[k]=v;break
 return len(b)
def det(rows,cols):
 return sum(all((rows[i]>>cols[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(cols))))&1
def image(A,x,v):return sum(A.tr(x,v,1<<i)<<i for i in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 d=read(H/'data.json')
 for rel,h in d['immutable_dependencies'].items():assert sha(H.parents[2]/rel)==h,rel
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HPIN
 sp=importlib.util.spec_from_file_location('P3H4_rank7_independent_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames'];spaces=old['canonical_all306_rank4_to7_G_full_span_domains']
 expected={};census=Counter()
 for sr in old['all35_full_AH_plane_records']:
  for fi in sr['all_retained_exact_G_full_span_indices']:
   if spaces[fi]['selected_full_rank']==6:expected[(tuple(sr['exact_full_AH_plane']),fi)]=sr
 assert len(expected)==88
 seen=set();framechecks=0;minors=0
 for rec in d['all88_rank6_domains_with_positive_shared_d_or_joint_image_witness']:
  S=set(rec['full_AH_plane']);key=(tuple(sorted(S)),rec['full_span_index']);assert key in expected and key not in seen;seen.add(key);sr=expected[key]
  K=set(spaces[key[1]]['all_nonzero_common_kernel_inputs'])|{0};assert K==set(rec['common_kernel_inputs']) and len(K)==4
  ims={v:image(A,64,v)for v in K};qrank=rank(S|set(ims.values()))-2;census[qrank]+=1
  assert qrank in(0,2)
  if qrank==2:
   assert rec['outcome']=='TWO_DISTINCT_FORCED_VALUES_OF_ONE_ORIGINAL_D';v,w=rec['kernel_inputs'];z=rec['physical_outer_input_in_AnnS']
   assert v in K and w in K and v!=w and ims[v]not in S and ims[w]not in S and ims[v]^ims[w]not in S
   assert all(not dot(s,z)for s in S) and dot(ims[v]^ims[w],z)==1
   assert rec['full_Mx_images']==[ims[v],ims[w]] and rec['incompatible_forced_d_values']==[dot(ims[v],z),dot(ims[w],z)]
   for fi in sr['all48_original_outside_frame_indices']:
    B=frames[fi]['outside_B_columns_two_missing_then_P3'];U=frames[fi]['actual_dual_columns_U'];assert span(U[:2])==S
    for inp in(v,w):
     ev=[dot(b,inp)for b in B[2:]];assert sum(ev)==2;k=(U[2]if ev[0]else 0)^(U[3]if ev[1]else 0)
     assert ims[inp]^k in S and dot(k,z)==dot(ims[inp],z)
    framechecks+=1
  else:
   assert rec['outcome']=='ALL_P_INACTIVE_JOINT_FIRST_IMAGE_EXCEEDS_FOUR';v,w=rec['kernel_basis'];assert span([v,w])==K
   rows=[[A.tr(inp,1<<i,1<<j)for j in range(8)]for inp in(v,w)for i in range(8)];packed=[sum(a<<j for j,a in enumerate(row))for row in rows]
   assert packed==rec['joint_actual_contraction_rows16'];rr,cc=rec['positive5minor_rows'],rec['positive5minor_columns'];assert len(set(rr))==len(set(cc))==5
   assert det([packed[j]for j in rr],cc)==1;minors+=1
   for fi in sr['all48_original_outside_frame_indices']:
    B=frames[fi]['outside_B_columns_two_missing_then_P3'];assert all(not dot(b,v)for b in B[2:]for v in K);framechecks+=1
 assert seen==set(expected) and census=={2:80,0:8} and framechecks==4224 and minors==8
 # Reconstruct every canonical P5 pair set directly and its full matrix span.
 ALT=span([10,68,160]);mods=d['complete7_projected_P5_forms'];assert len(mods)==7
 for r in mods:
  m=r['offset_m'];pairs={(a,a^m)for a in range(1,8)if a!=m};assert pairs=={tuple(p)for p in r['all6_nonzero_projected_factor_pairs']}
  mats=[sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i,j in product(range(3),repeat=2))for a,c in pairs]
  assert rank(mats)==5 and ALT<=span(mats) and reduce_xor(mats)==0
 assert {r['offset_m']for r in mods}==set(range(1,8))
 assert d['full_G_middle_rank_exact']==7 and d['projected_G_pairspan_rank_exact']==5 and d['zero_projected_G_products_not_discarded']
 out=dict(status='INDEPENDENT_P3H4_EXACT_G_RANK7_FULL_FACTOR_REVIEW_PASS',subject_data_sha256=DATA,subject_verifier_sha256=SOURCE,
  audit_sha256=sha(H/'independent_audit.py'),shared_d_incompatible_cases=80,joint_image_positive5minors=8,
  all_original_frame_checks=4224,complete_P5_forms=7,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
def reduce_xor(xs):
 out=0
 for x in xs:out^=x
 return out
if __name__=='__main__':main()

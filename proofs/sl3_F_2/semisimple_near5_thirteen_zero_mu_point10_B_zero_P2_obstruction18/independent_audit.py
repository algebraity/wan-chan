"""Independent full h8-transfer preservation and literal image-cap review."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='e2cacf753598acfc6abc4b28520910fbf05656db9ed4b374856ab1940077dc26'
VP='6f8e73a1e71281e9b502958597f1295ea8d470df737b36fbb1f79cf19da476a2'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for w in vs:
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;break
 return len(piv)
def image(A,a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def main():
 st=time.monotonic();assert sha(H/'data.json')==DP and sha(H/'verify.py')==VP;d=read(H/'data.json')
 for p,h in d['immutable_dependencies'].items():assert sha(ROOT/p)==h,p
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;sp=importlib.util.spec_from_file_location('h10_Bzero_P2_peer_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 expected={(x,z,v)for x,z in product(sem,repeat=2)if x!=z and not image(A,x,z)for v in sem&A.radical(z)-A.radical(x)}
 assert len(expected)==672;seen=set();census=Counter()
 for r in d['all672_actual_three_SEM_point_full_image_obstructions']:
  x,z,u,v=r['original_SEM_x'],r['near_A5_point_z'],r['other_A6_point_u'],r['transferred_SEM_B5_point_v'];assert(x,z,v)in expected and(x,z,v)not in seen;seen.add((x,z,v));assert u==x^z and u in sem
  Nz,Nu,Nv=span(A.rows(z)),span(A.rows(u)),span(A.rows(v));cap=Nu&Nv;T=span(Nz|cap);AnnE={a for a in range(256)if not dot(a,x)and not dot(a,z)}
  assert span(r['full_Nz_basis4'])==Nz and span(r['full_Nu_intersect_Nv_basis'])==cap and span(r['full_H_containing_five_space_basis'])==T
  assert span(r['full_original_H_image_AnnE_basis6'])==AnnE and len(T)==32 and len(AnnE)==64 and T<=AnnE
  a,f=r['positive_AnnE_covector_outside_containing_space'],r['positive_physical_separator_annihilating_containing_space']
  assert a in AnnE-T and dot(a,f)and all(not dot(t,f)for t in T)
  rr=rank(cap);assert rr==r['actual_intersection_rank'];census[rr]+=1
 assert seen==expected and census=={1:336,2:336}
 pairs={(x,z)for x,z,v in expected};seenpairs=set()
 for r in d['all168_positive_Mx_image_outside_Nz_witnesses']:
  x,z=r['original_SEM_x'],r['near_A5_point_z'];assert(x,z)in pairs and(x,z)not in seenpairs;seenpairs.add((x,z))
  w,f=r['positive_Mx_input_w'],r['positive_test_f_in_Wz'];gamma=image(A,x,w)
  assert gamma==r['positive_Mx_image_gamma_outside_Nz']and f in A.radical(z)and A.tr(x,w,f)==1
 assert seenpairs==pairs and len(pairs)==168
 expectedparts={(tuple(iu),tuple(pp),tuple(hu))for iu in combinations(range(5),3)for pp in combinations(iu,2)for hu in combinations(range(5,15),4)};assert len(expectedparts)==6300;seenparts=set()
 I=set(range(5));OH=set(range(5,15));OG=set(range(15,18))
 for r in d['all6300_complete_original_support_partitions']:
  key=tuple(r['original_I_u3']),tuple(r['original_P2']),tuple(r['original_H_u4']);assert key in expectedparts and key not in seenparts;seenparts.add(key)
  iu,pp,hu=map(set,key);iz=I-iu;hz=OH-hu;i0=r['original_I_remaining_i0'];assert iu-pp=={i0}
  assert set(r['new_z_outside_I5'])==iz|OG and set(r['new_z_inside_H8'])==pp|hz and set(r['new_z_remainder_G5'])=={i0}|hu
  assert len(pp|hz)==8 and len(pp|hu)==6 and set(r['original_H_z6'])==hz
 assert seenparts==expectedparts
 lines=d['all28_active_Hprime_line_old_x_evaluation_controls'];assert {(r['old_x_nonzero_quotient_input'],r['active_Hprime_first_line_alpha'])for r in lines}=={(q,a)for q,a in product(range(1,8),repeat=2)if dot(q,a)}
 assert(d['new_z_orientation_source'],d['new_z_orientation_selected'],d['new_z_orientation_other'],d['new_z_mu'])==('originalA','originalB','originalC',0)
 assert(d['weight8_transfer_source'],d['weight8_transfer_selected'],d['weight8_transfer_other'])==('originalB','originalA','originalC')and not d['transferred_other_C_point_upper_bound_claimed']
 for ra,rb in product(range(5,9),repeat=2):
  if ra+rb<=10:assert ra==rb==5
 out=dict(status='INDEPENDENT_REDUCED_ZERO_MU_H10_B_ZERO_P2_COMPLETE_OBSTRUCTION_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,
  audit_sha256=sha(H/'independent_audit.py'),actual_full_image_cases=672,positive_actual_Mx_witnesses=168,
  complete_original_support_partitions=6300,full_line_controls=28,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

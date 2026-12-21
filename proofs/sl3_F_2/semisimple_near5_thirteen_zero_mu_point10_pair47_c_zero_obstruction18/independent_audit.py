"""Independent full-factor paired4/7 c-zero review and complete word covers."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='c235700afd901829206d8bb756312e5344f840089fd4d8ea96d9a05e799b076f'
VP='8f62124dba6a07fe1be2a0f8284061b3bf3de324aa2e3e7aaf5ea4e93566c363'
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
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP;sp=importlib.util.spec_from_file_location('h10_pair47_peer_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mul(A.mat(x),A.mat(x))==A.mat(x)};expected={(x,u)for x,u in product(sem,repeat=2)if x!=u and not image(A,x,u)};assert len(expected)==168;seen=set()
 for r in d['all168_actual_ordered_SEM_Cartan_pair47_geometries']:
  x,u,z=r['original_SEM_x'],r['point_A4_u'],r['point_A7_z'];assert(x,u)in expected and(x,u)not in seen;seen.add((x,u));assert z==x^u and z in sem
  Nu,Nz=span(A.rows(u)),span(A.rows(z));E={0,x,u,z};AnnE={a for a in range(256)if all(not dot(a,e)for e in E)}
  assert len(Nu)==len(Nz)==16 and len(AnnE)==64 and span(r['full_Nu_basis4'])==Nu and span(r['full_Nz_basis4'])==Nz
  assert span(r['full_H_first_span_AnnE_basis6'])==AnnE
  assert x in A.radical(u)&A.radical(z)and u in A.radical(x)&A.radical(z)and z in A.radical(x)&A.radical(u)
  assert all(not dot(n,x)for n in Nz)and all(not A.tr(e,e,1<<i)for e in E for i in range(8))
 assert seen==expected
 census=Counter();high=0
 for a in range(1024):
  wa=a.bit_count()
  for b in range(1024):
   wb=b.bit_count();wx=(a^b).bit_count();assert wa+wb+wx<=20
   census[wa,wb,wx]+=1
   if wx>=5:assert wa+wb<=15
   if wa>=8 and wb>=8:assert wx<=4;high+=1
 assert high==3136 and sum(census.values())==1048576
 saved={(r['Bu_weight'],r['Bz_weight'],r['Bx_weight']):r['original_word_pair_count']for r in d['all_middle_point_weight_triple_census']};assert dict(census)==saved
 cwords=d['all1024_original_C_H_Cartan_evaluation_words'];assert {r['original_C_H_at_u_word']for r in cwords}==set(range(1024))
 for r in cwords:
  hu,hz=r['original_C_H_at_u_word'],r['original_C_H_at_z_word'];assert hz==hu^1023 and r['original_C_u_weight']==hu.bit_count()and r['original_C_z_weight']==hz.bit_count()
  if hu.bit_count()>=4 and hz.bit_count()>=4 and hu.bit_count()!=4:assert(hu.bit_count(),hz.bit_count())in((5,5),(6,4))
 expectedsub={(hu,b)for hu in range(1024)if hu.bit_count()==6 for b in range(1024)if b&~hu==0};assert len(expectedsub)==13440
 found=set();counts=Counter()
 for r in d['all13440_original_Bz_support_cases_in_six_four_pair']:
  hu,b=r['original_C_Hu_six_word'],r['original_B_H_at_z_word'];assert(hu,b)in expectedsub and(hu,b)not in found;found.add((hu,b));assert r['original_C_Hz_four_word']==hu^1023 and r['original_B_z_weight']==b.bit_count()
  k=b.bit_count();why=r['complete_negative_reason'];counts[why]+=1
  if k<4:assert why=='actual_Bz_matrix_rank_floor'
  elif k==4:assert why=='tight_Bz_active_CH_x1_outside_Nz'
  elif k==5:assert why=='SEM_source_B5_has_both_opposite_points_A7_C4_below8'
  else:assert k==6 and b==hu and why=='full_AHu_rank6_plus_CHu_rank_at_least5_exceeds_sixterm_rank4_Sylvester'
 assert found==expectedsub and dict(counts)==d['Bz_subcase_census']
 roles=d['exact_point5_roles'];assert len(roles)==3
 assert {(r['case'],r['source'],r.get('selected'),r.get('other'))for r in roles}=={
  ('C_u5_A_u4','originalC','originalA','originalB'),('C_z5_A_z7','originalC','originalA','originalB'),('B_z5_A_z7_C_z4','originalB',None,None)}
 assert 6+5>6+4 and 8+8>15 and 18-8<13
 out=dict(status='INDEPENDENT_REDUCED_ZERO_MU_H10_PAIR47_C_ZERO_OBSTRUCTION_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,
  audit_sha256=sha(H/'independent_audit.py'),actual_Cartan_contexts=168,middle_word_pairs=1048576,third_word_cases=1024,
  complete_Bz_subwords=13440,seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

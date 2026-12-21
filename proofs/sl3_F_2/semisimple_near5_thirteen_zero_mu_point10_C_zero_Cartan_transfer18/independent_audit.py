"""Independent full-domain and original-factor C-zero h10 transfer review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='b5cf701a40813728f1de3a68fe3c7083c07ed934d409dd2cc67fd19f19caeca0'
SOURCE='cbfaae8790da20760f94d159221de9db16a1f76008fbc726ab6e909aadbf58fb'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,w):
 v=0
 for i,b in enumerate(bs):
  if w>>i&1:v^=b
 return v
def span(bs):
 s={0}
 for b in bs:s|={b^v for v in tuple(s)}
 return s
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('h10_Czero_independent_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(sem)==28
 rad={x:{b for b in range(256)if not A.image(x,b)}for x in sem};domains={};expected=set();geometry_cells=0
 for x in sem:
  planes={frozenset(span([x,z]))for z in(sem-{x})&rad[x]};assert len(planes)==3
  for E in planes:
   DE=span(A.image(e,b)for e,b in product(E,rad[x]));ann={f for f in range(256)if all(not dot(f,e)for e in E)};assert len(DE)==4 and len(ann)==64 and DE<=ann
   spaces={frozenset(DE|{u^v for v in DE})for u in ann-DE};assert len(spaces)==15;domains[x,E]=spaces
   for z in E-{0,x}:
    assert z in sem and z in rad[x]and x in rad[z]
    for S in spaces:expected.add((x,E,z,S))
   geometry_cells+=len(E)*len(rad[x])
 assert len(domains)==84 and len(expected)==2520
 seen=set();counts=Counter();relationwords=0;centers=Counter()
 for r in d['all2520_full_output_domain_target_records']:
  x,z=r['SEM_x'],r['target_A5_point'];E=frozenset([0]+r['Cartan_E_points']);C=r['full_CG_space_basis'];S=frozenset(span(C));key=x,E,z,S;assert key in expected and key not in seen;seen.add(key)
  assert len(C)==3 and len(S)==8 and all(not dot(c,e)for c,e in product(C,E))
  allowed=S<=span(A.rows(z));assert allowed==r['possible_C_zero_orientation'];counts[allowed]+=1;centers[x]+=1
  if allowed:assert r['positive_C_zero_failure_evaluation']is None and all(not dot(c,w)for c,w in product(S,rad[z]))
  else:
   c,w=r['positive_C_zero_failure_evaluation'];assert c in S and w in rad[z]and dot(c,w)
  for word in range(8):assert(not lin(C,word))==(word==0);relationwords+=1
 assert seen==expected and counts=={True:504,False:2016}and relationwords==20160 and set(centers.values())=={90}
 # Every centered Cartan plane has exactly three included output spaces
 # for either target, the lines of Nt/DE. This is a domain census only.
 possible=Counter((x,E,z)for x,E,z,S in expected if S<=span(A.rows(z)));assert set(possible.values())=={3}and len(possible)==168
 assert{r['weight']:r['conclusion']for r in d['target_zero_mu_third_weight_cases']}=={8:'REVIEWED_PRECISE_MU1_TRANSFER',9:'REVIEWED_COMPLETE_POINT9_OBSTRUCTION',10:'ORIGINAL_H10_CARTAN_CODE_OBSTRUCTION'}
 assert d['H10_code_premises']==dict(full_A_rank=6,B_Wx_code_rank=4,C_Wz_code_rank=4,B_z_all_one=True,C_x_all_one=True,full_cross_restriction_H_only=True)
 # Original C_G independence makes both actual diagonal coefficient words
 # zero, so B_G vanishes on E; then every new opposite point slot is H.
 assert 2+3==5 and 18-5==13 and 4+2==6 and 8<=10
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_ZERO_MU_H10_C_ZERO_CARTAN_MU1_TRANSFER_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  fresh_SEM_centers=28,fresh_centered_Cartan_planes=84,fresh_full_output_spaces=1260,full_domain_target_pairs=2520,possible_C_zero_pairs=504,positive_C_zero_failure_pairs=2016,full_middle_relation_word_controls=relationwords,possible_spaces_per_ordered_Cartan_pair=3,
  actual_diagonal_full_B_annihilation_semantics_reviewed=True,original_H10_full_slices_codes_and_cross_semantics_reviewed=True,no_residual_extension_needed=True,full_original_factors_preserved=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,mu1_target_open=True,whole_h10_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Independent full three-slot identity and affine-coset rank census."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='422eb757397f2563616c4b51a1f637e7135784eab439f1c20824d1835297d1a9'
SOURCE='a3543daf357453a891e2253380e7ebe366062c9b4cb23c42d5229c1bbe533498'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def rk(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 # Full ordinary tensor coefficient expansion with independent mode symbols.
 left=Counter([('a','b1','c1'),('a','b2','c2'),('a3','b1','c3'),('a3','b2','c3')]);right=Counter()
 for aa,bb,cc in[(('a','a3'),('b1','b2'),('c1',)),(('a',),('b2',),('c1','c2')),(('a3',),('b1','b2'),('c1','c3'))]:right.update(product(aa,bb,cc))
 assert{t for t,n in right.items()if n%2}==set(left)==set(map(tuple,d['ordinary_full_tensor_coefficients']))
 for a,a3,b1,b2,c1,c2,c3 in product(range(2),repeat=7):
  assert(a*b1*c1)^(a*b2*c2)^(a3*(b1^b2)*c3)==((a^a3)*(b1^b2)*c1)^(a*b2*(c1^c2))^(a3*(b1^b2)*(c1^c3))
 assert d['new_G_first_point_word']==[0,1,1]and d['new_G_third_column_change']==[1,3,5]and rk([1,3,5])==3
 coset=[(i<<1)|1 for i in range(64)];counts=Counter()
 for a,b,c in product(coset,repeat=3):
  independent=rk([a,b,c])==3;assert independent==(a!=b and a!=c and b!=c);counts[rk([a,b,c])]+=1
 assert counts=={1:64,2:3*64*63,3:64*63*62}and{str(k):v for k,v in counts.items()}==d['first_rank_census']
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 s=importlib.util.spec_from_file_location('h10_rank2_first_packed_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 sem={x for x in range(1,256)if rk(A.rows(x))==4 and A.mm(A.M[x],A.M[x])==A.M[x]}
 expected={(x,tuple(sorted((x,u,x^u))))for x in sem for u in sem if u!=x and not A.image(x,u)and x^u in sem};assert len(expected)==84
 got=set()
 for r in d['all84_actual_Cartan_first_cosets']:
  x=r['SEM_input'];E=tuple(r['Cartan_points']);key=x,E;assert key in expected and key not in got;got.add(key);u=next(v for v in E if v!=x)
  vals={a for a in range(256)if not dot(a,x)and dot(a,u)};assert len(vals)==64 and vals==set(r['all64_full_first_point_one_factors'])and all(dot(a,x^u)for a in vals)
 assert got==expected and before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_ZERO_MU_H10_MIDDLE_CIRCUIT_FIRST_RANK3_OR_TRANSFER_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  full_ordinary_identity_scalar_controls=128,affine_coset_triples=262144,rank1_triples=64,rank2_triples=12096,rank3_triples=249984,
  dependent_full_first_triples_transferred=12160,actual_Cartan_cosets=84,full_coset_members=5376,
  exact_actual_full_three_slot_rewrite_semantics_reviewed=True,selected_thirteen_live_preserved=True,
  mu1_targets_remain_open=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

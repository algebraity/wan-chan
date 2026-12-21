"""Exact three-slot rewrite and first-rank necessity in the G middle circuit."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter
import argparse, hashlib, json, time

H=Path(__file__).resolve().parent;P=H.parent;R=H.parents[2]
PINS={
 'semisimple_near5_thirteen_zero_mu_point10_G_middle_pair_transfer18/data.json':'ccdbc8474348180d5e87ab2f5539e7996655b9d3b0cf6660aa7ba5444ed8f498',
 'semisimple_near5_thirteen_zero_mu_point10_G_middle_pair_transfer18/verify.py':'fd928dc9cf1f6622fdf25e6be22b69dcdbd400e29d484caa2b61fb6dd11646a3',
 'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/data.json':'2f6edc08e581d5be31472407a5a6cdb8e7ff35b552d91ecb4fbc87731c9d6026',
 'semisimple_near5_thirteen_zero_mu_point10_two_G_complete_transfer18/verify.py':'e5bdf1f55b238f1fb50ae8f541d0679a2514d4f8f556dee6c30bd78576fb0210'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rank(vs):
 b={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in b:v^=b[k]
   else:b[k]=v;break
 return len(b)
def expand(ts):
 out=set()
 for a,b,c in ts:
  for t in product(a,b,c):out.symmetric_difference_update({t})
 return out
def compute():
 for rel,h in PINS.items():assert sha(P/rel)==h
 # Each token is a free vector symbol in its own tensor mode.
 left=expand([(['a'],['b1'],['c1']),(['a'],['b2'],['c2']),(['a3'],['b1','b2'],['c3'])])
 right=expand([(['a','a3'],['b1','b2'],['c1']),(['a'],['b2'],['c1','c2']),(['a3'],['b1','b2'],['c1','c3'])])
 assert left==right and len(left)==4
 assert rank([1,3,5])==3
 cs=[1|(v<<1)for v in range(64)];counts=Counter()
 for a,b,c in product(cs,repeat=3):
  r=rank([a,b,c]);repeated=len({a,b,c})<3
  assert (r<3)==repeated
  counts[r]+=1
 assert counts=={1:64,2:12096,3:249984}
 old=json.loads((P/'semisimple_near5_thirteen_zero_mu_point10_G_middle_pair_transfer18/data.json').read_text())
 cosets=[];seen=set()
 for sr in old['all28_actual_frame_covers']:
  x=sr['SEM_input']
  for er in sr['all45_centered_domain_frames']:
   E=tuple(er['E_points']);key=x,E
   if key in seen:continue
   seen.add(key);u=next(v for v in E if v!=x)
   vals=[a for a in range(256)if not(a&x).bit_count()%2 and(a&u).bit_count()%2]
   assert len(vals)==64 and all((a&(x^u)).bit_count()%2 for a in vals)
   cosets.append(dict(SEM_input=x,Cartan_points=list(E),all64_full_first_point_one_factors=vals))
 assert len(cosets)==84
 return dict(scope='Untransferred reduced zero-mu h10 full-middle rank2 circuit requires full G first rank3. Other full-middle rank3 and mu1 targets remain open.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/k).relative_to(R)):v for k,v in PINS.items()},
  ordinary_full_tensor_coefficients=[list(t)for t in sorted(left)],new_G_first_point_word=[0,1,1],
  new_G_third_column_change=[1,3,5],complete_affine_coset_triples=64**3,first_rank_census=dict(counts),
  all84_actual_Cartan_first_cosets=cosets,all_full_lifts_retained=True,full_middle_relation_word=7,
  transferred_targets_mu1_still_open=True,solver_calls=0,formal_pending=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=json.loads(json.dumps(compute()));p=H/'data.json'
 if a.freeze:assert not p.exists();p.write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads(p.read_text())
 out=dict(status='ZERO_MU_H10_MIDDLE_CIRCUIT_FIRST_RANK3_OR_MU1_TRANSFER_PASS',data_sha256=sha(p),source_sha256=sha(H/'verify.py'),
  all_first_triples=262144,dependent_first_triples_transferred=12160,actual_Cartan_cosets=84,solver_calls=0,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Agent2 read-only independent support enumeration on all sixteen radical points."""
from pathlib import Path
import json,itertools,hashlib,collections
H=Path(__file__).resolve().parent;R=H.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def rank(A):
 B={}
 for v in reversed(A):
  while v:
   h=v.bit_length()-1
   if h not in B:B[h]=v;break
   v^=B[h]
 return len(B)
def dot(x,y):return (x&y).bit_count()%2
def main():
 D=json.loads((H/'data.json').read_text());assert sha(H/'data.json')=='b9405de86af4984f7c373dade6d8f45614781a5a94d03679fdcf2a21c087d0e7'
 codes=json.loads((R/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes'];base=json.loads((R/'proofs/sl3_F_2/semisimple_six_minimal_live18/data.json').read_text());tot=0;counts=[];eligible=[]
 for rec,old in zip(D['cases'],base['binary_cases']):
  ci=rec['anchor']['code_index'];s=rec['anchor']['code_input'];Q=codes[ci]['factor_columns'];O=[t for t,q in enumerate(Q) if not dot(q,s)];C5={tuple(q['radical_points']) for q in old['confined_C5_support_candidates']};nn=0;uu=0
  for rr in rec['radical_candidates']:
   U=rr['radical_points'];evaluation=[sum(dot(q,x)<<i for i,x in enumerate(U)) for q in Q];got=[]
   assert sum(bool(v) for v in evaluation)==rr['selected_live']
   for J in itertools.combinations(O,5):
    tot+=1
    if rank([Q[t] for t in J])==5 and len({evaluation[t] for t in J}-{0})==1:got.append(J)
   assert set(got)=={tuple(q['active_slots']) for q in rr['B5_supports']}
   if got:assert tuple(U) not in C5;uu+=1
   nn+=len(got)
  counts.append(nn);eligible.append(uu)
 assert tot==74448 and counts==[0,12,0,6] and eligible==[0,8,0,6]
 out={'status':'INDEPENDENT_ANALYTIC_REVIEW_PASS','data_sha256':sha(H/'data.json'),'all16point_restriction_checks':True,'full_Gaussian_rank_checks':tot,'support_counts':counts,'eligible_radical_counts':eligible,'joint_B5_C5_count':0,'generic_coverage_reviewed':True,'zero_restrictions_allowed':True,'source_sha256':sha(Path(__file__))}
 (H/'analytic_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

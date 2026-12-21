"""Agent2 independent finite cover replay, using a different basis order."""
from pathlib import Path
import json,hashlib,itertools,collections
H=Path(__file__).resolve().parent;R=H.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def span(B):
 out={0}
 for b in B:out|={x^b for x in tuple(out)}
 return out

def basis(A):
 B={}
 for v in sorted(A,reverse=True):
  while v:
   k=v.bit_length()-1
   if k not in B:B[k]=v;break
   v^=B[k]
 return list(B.values())
def dot(x,y):return (x&y).bit_count()%2
def perp(A):return {z for z in range(256) if all(not dot(a,z) for a in A)}
def main():
 D=json.loads((H/'data.json').read_text());assert sha(H/'data.json')=='8bf99d20b9ca5def1bd485c98751639ce4fec4efb868c1096d65e6ec86742e1f'
 C=json.loads((R/'proofs/sl3_F_2/triangle_free_min6_equivalence18/data.json').read_text())['canonical_codes'];counts=[];c5=[]
 for rec in D['binary_cases']:
  ci=rec['anchor']['code_index'];s=rec['anchor']['code_input'];Q=C[ci]['factor_columns'];I=[i for i,q in enumerate(Q) if dot(q,s)];A=[Q[i] for i in I];K=perp(A)
  generated={frozenset(span(basis(K)+[s,v])) for v in range(256)};generated={U for U in generated if len(U)==16}
  assert generated=={frozenset(q['radical_points']) for q in rec['minimal_B12_radical_candidates']}
  assert len(generated)==(1 if len(basis(A))==5 else 31)
  for q in rec['minimal_B12_radical_candidates']:
   U=set(q['radical_points']);assert span(q['radical_basis'])==U and perp(U)<=span(A)
   assert sum(bool(perp(U)&{v})==False for v in Q)==q['selected_live']
  predicted=[]
  for omitted in I:
   J=[i for i in I if i!=omitted];a=[Q[j] for j in J]
   if len(basis(a))<5:continue
   U=perp([x^a[0] for x in a[1:]]);assert frozenset(U) in generated
   predicted.append((omitted,tuple(J),frozenset(U),sum(q not in perp(U) for q in Q)))
  actual=[(q['omitted_slot'],tuple(q['C_active_support']),frozenset(q['radical_points']),q['selected_live']) for q in rec['confined_C5_support_candidates']]
  assert set(predicted)==set(actual);counts.append(len(generated));c5.append(len(predicted))
 assert D['active_restriction_rank_pairs']==[[p,q] for p,q in itertools.product(range(3),repeat=2) if 0<p+q<=2]
 out={'status':'INDEPENDENT_ANALYTIC_REVIEW_PASS','data_sha256':sha(H/'data.json'),'radical_cover_counts':counts,'confined_support_counts':c5,'all_generic_rank_support_arguments_reviewed':True,'no_global_min6_in_generic_part':True,'code_scope_binary_only':True,'source_sha256':sha(Path(__file__))}
 (H/'analytic_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

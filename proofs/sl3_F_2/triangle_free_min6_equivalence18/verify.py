"""Verify static coordinate/GL8 witnesses, with no graph-isomorphism dependency."""
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SOURCE=ROOT/'proofs/sl3_F_2/triangle_free_min6_lifts18/data.json'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def apply(I,x):
 z=0
 for i,b in enumerate(I):
  if x>>i&1:z^=b
 return z
def span(B):return {apply(B,x) for x in range(1<<len(B))}
def main():
 D=json.loads(SOURCE.read_text())['code_cases'];J=json.loads((HERE/'data.json').read_text())
 assert J['lift_cover_source_sha256']==sha(SOURCE)
 assert len(J['equivalences'])==len(D)==336
 R={int(k):v for k,v in J['representative_case_indices'].items()}
 assert R=={19:0,20:2}
 for i,w in enumerate(J['equivalences']):
  assert w['case_index']==i
  C=D[i];K=D[R[w['A6']]];P=w['coordinate_permutation'];H=w['row_basis_images']
  assert sorted(P)==list(range(18)) and len(H)==8 and len(span(H))==256
  def perm(x):return sum((x>>j&1)<<P[j] for j in range(18))
  assert all(perm(g)==apply(K['generator_rows'],h) for g,h in zip(C['generator_rows'],H))
  assert {perm(w) for w in span(C['generator_rows'])}==span(K['generator_rows'])
  assert C['weight_histogram']['6']==K['weight_histogram']['6']==w['A6']
 assert J['canonical_codes']==[{k:D[i][k] for k in ('generator_rows','factor_columns','weight_histogram')} for i in (0,2)]
 out={'status':'ALL_336_COORDINATE_GL8_EQUIVALENCES_VERIFIED','coordinate_classes':2,'classes_weight6_counts':[19,20],'basis_identities':336*8,'all_codeword_equivalences':336*256,'data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'complete_code_equivalence_cover':True,'physical_orientation_unproved':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

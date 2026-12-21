"""Positive binary matrix/support/row-identity calibration of the full proof.
No original-C assignment search or negative producer is executed.
"""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,json,time
H=Path(__file__).resolve().parent
R=H.parents[2]
PINS={
 'README.md':'a84296a0ce8b3eb3bfaef2f86ceb43bf700e5ee950878febe4ae9854f033493f',
 'SECOND_MATHEMATICAL_REVIEW.md':'8ed4328630f67899c16eec40f2dd33bef9e23c3d0a0a1f6d848260f74e41e7ba'}
TABLE=[
([1,2,3,4,6,8,9,10,11],487,30),([1,2,3,4,6,8,10,13,15],7,32),
([1,2,3,4,6,9,11,12,14],7,32),([1,2,3,5,7,8,9,10,11],487,30),
([1,2,3,5,7,8,10,11,14],7,32),([1,2,3,5,7,8,10,12,14],7,32),
([1,2,3,5,7,9,11,13,15],7,32),([1,2,3,5,8,9,10,11,14],247,30),
([1,2,3,5,8,10,11,12,14],255,31),([1,2,3,8,9,10,11,12,13],127,30),
([1,2,3,8,9,10,11,12,14],127,29),([1,2,3,8,9,10,11,13,15],127,30),
([1,2,8,9,10,11,12,13,14],447,31),([1,2,8,9,10,11,12,13,15],13,32),
([2,4,5,6,7,8,9,10,11],11,32),([2,4,5,6,7,12,13,14,15],510,31),
([2,8,9,10,11,12,13,14,15],11,32)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()&1
def lin(bs,w):
 out=0
 for i,b in enumerate(bs):
  if w>>i&1:out^=b
 return out
def span(bs):
 out={0}
 for b in bs:out|={b^x for x in list(out)}
 return out
def pivots(rows):
 out={}
 for row in rows:
  for j,q in sorted(out.items(),reverse=True):
   if row>>j&1:row^=q
  if row:out[row.bit_length()-1]=row
 return out
def rank(rows):return len(pivots(rows))
def kernel(rows,n):
 p=pivots(rows);out=[]
 for free in range(n):
  if free in p:continue
  w=1<<free
  for j,row in sorted(p.items()):
   if dot(w,row):w^=1<<j
  assert all(not dot(w,row) for row in rows);out.append(w)
 assert len(out)==n-len(p) and rank(out)==len(out)
 return out
def representation(rows,target):
 p={}
 for i,row in enumerate(rows):
  w=1<<i
  for j,(q,v) in sorted(p.items(),reverse=True):
   if row>>j&1:row^=q;w^=v
  if row:p[row.bit_length()-1]=(row,w)
 witness=0
 for j,(q,w) in sorted(p.items(),reverse=True):
  if target>>j&1:target^=q;witness^=w
 assert target==0
 return witness
def matrix(word):
 a,b,c,d,e=[word>>i&1 for i in range(5)]
 rows=[b|((c^e)<<1),a|(d<<2)|(e<<3),(d<<1)|(c<<2),(a<<1)|(c<<2)|(b<<3)]
 return sum(v<<(4*i) for i,v in enumerate(rows))
def outer(b,c):return sum(c<<(4*i) for i in range(4) if b>>i&1)
def compute():
 for f,h in PINS.items():assert sha(H/f)==h
 matrices=[matrix(w) for w in range(32)];L=set(matrices);Lbasis=[matrix(1<<i) for i in range(5)]
 assert len(L)==32 and rank(Lbasis)==5
 ann=kernel(Lbasis,16);assert len(ann)==11
 matrows=[];fibers={};ranks=Counter()
 for w,M in enumerate(matrices):
  cols=[sum((M>>(4*i+j)&1)<<i for i in range(4)) for j in range(4)];r=rank(cols);ranks[r]+=1
  matrows.append(dict(parameters=w,packed_matrix=M,full_middle_columns=cols,rank=r))
  if r==2:fibers.setdefault(tuple(sorted(span(cols)-{0})),[]).append(M)
 assert ranks=={0:1,2:15,3:8,4:8}
 PH={0,1,2,3,8,9,10,11}
 lines={tuple(sorted([u,v,u^v])) for u,v in combinations(range(1,16),2)}
 allowed={l for l in lines if 2 in l or set(l)<=PH or l in [(1,12,13),(5,11,14)]}
 assert len(lines)==35 and len(allowed)==13 and set(fibers)==allowed
 bad=sorted(lines-allowed);supports=[];admissible=[]
 for S in combinations(range(1,16),9):
  forbidden=next((l for l in bad if set(l)<=set(S)),None)
  supports.append(dict(all9_distinct_middle_points=list(S),positive_forbidden_line=None if forbidden is None else list(forbidden)))
  if forbidden is None:admissible.append(list(S))
 assert len(supports)==5005 and admissible==[S for S,_,_ in TABLE]
 cases=[];witnesses=0
 for B,delta,expected_rank in TABLE:
  assert rank(B)==4 and 0<delta<512 and lin(B,delta)==0
  db=kernel([sum((b>>j&1)<<i for i,b in enumerate(B)) for j in range(4)],9)
  assert len(db)==5
  E=[sum(dot(f,outer(b,1<<j))<<(4*i+j) for i,b in enumerate(B) if d>>i&1 for j in range(4)) for d in db for f in ann]
  Z=[sum((b>>i&1)<<(4*k+j) for k,b in enumerate(B) if delta>>k&1) for i,j in product(range(4),repeat=2)]
  assert len(E)==55 and len(Z)==16 and rank(E)==rank(E+Z)==expected_rank
  ws=[representation(E,z) for z in Z]
  assert all(0<=w<1<<55 and lin(E,w)==z for w,z in zip(ws,Z))
  cases.append(dict(same_original_sorted_middle_B=B,nonzero_original_relation_delta=delta,exact_D_basis=db,all55_homogeneous_C_coefficient_rows=E,all16_same_original_relation_output_rows=Z,all16_positive_55_row_XOR_witnesses=ws,rank_of_E_and_augmented_EZ=expected_rank,all36_scalar_C_coordinates_unrestricted=True))
  witnesses+=16
 assert witnesses==272
 return dict(scope='Pure displayed binary L5: no injective nine-distinct-middle original relation map onto L; physical sl3 application separate',field='F2',source_sha256=sha(Path(__file__)),proof_sha256=sha(H/'README.md'),immutable_dependencies={str((H/f).relative_to(R)):h for f,h in PINS.items()},all32_positive_scalar_matrices=matrows,full11_dimensional_matrix_annihilator_basis=ann,all13_positive_ranktwo_middle_column_fibers=[dict(middle_line=list(k),all_ranktwo_matrices=v) for k,v in sorted(fibers.items())],all5005_distinct_nine_point_support_controls=supports,all17_arbitrary_C_coefficient_identity_cases=cases,exact_counts=dict(scalar_matrices=32,ranktwo_matrices=15,rankthree_matrices=8,rankfour_matrices=8,distinct_ranktwo_middle_lines=13,nine_point_supports=5005,forbidden_line_support_witnesses=4988,admissible_geometric_supports=17,homogeneous_C_rows_per_case=55,arbitrary_C_coordinates=36,positive_XOR_row_witnesses=272,exact_binary_coefficient_equalities=272*36),complete_pure_nine_relation_map_obstruction=True,unrestricted_C_assignment_enumeration=False,subject_or_prior_negative_import_or_execution=False,physical_L5_F3_full_transport_gate_complete=False,whole_noncommuting_J2_H10_or_global_claim=False,actual_Lean_or_production_admission=False,extension_field_claim=False)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--preflight',action='store_true');ap.add_argument('--write',action='store_true');args=ap.parse_args();tick=time.monotonic();payload=compute()
 if args.preflight:print(json.dumps(dict(status='NINE_RELATION_MAP_POSITIVE_COEFFICIENT_PREFLIGHT_PASS',exact_counts=payload['exact_counts'],seconds=time.monotonic()-tick),indent=2));return
 if args.write:(H/'data.json').write_text(json.dumps(payload,indent=2)+'\n')
 assert json.loads(json.dumps(payload))==payload==json.loads((H/'data.json').read_text())
 result=dict(status='PURE_BINARY_L5_NINE_RELATION_MAP_POSITIVE_COEFFICIENT_CERTIFICATES_PASS',source_sha256=sha(Path(__file__)),data_sha256=sha(H/'data.json'),proof_sha256=sha(H/'README.md'),exact_counts=payload['exact_counts'],physical_or_global_exclusion_claim=False,seconds=time.monotonic()-tick)
 if args.write:(H/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps(result,indent=2))
if __name__=='__main__':main()

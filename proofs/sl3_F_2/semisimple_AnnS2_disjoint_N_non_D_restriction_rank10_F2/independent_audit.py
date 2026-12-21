"""Independent complete disjoint-N/non-D Ann(S2)×W×V rank-ten audit.

Self-contained sparse-row 3x3 matrix multiplication, commutator and trace;
all two-planes of Ann(x) enumerated before domain filtering; descending
physical bases; low-pivot RREF quotient; different quotient-plane ordering
and proper-span functionals. No subject source/helper, compiler or solver.
"""
from pathlib import Path
from collections import Counter,defaultdict
from itertools import combinations
import hashlib,json,struct,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
SOURCE='b86701638373939efc7cc0f21705f7fd781b6330f0cdc009566786f40b18f54c'
DATA='4465067a68110632ef7a1665a9e9d91576b0ed45fc66a9ab7ef064ba9e807e87'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()&1
def lin(bs,z):
 o=0
 for i,b in enumerate(bs):
  if z>>i&1:o^=b
 return o
def span(bs):
 s={0}
 for v in bs:s|={v^w for w in s}
 return s
def reduced(vs):
 p={}
 for v in vs:
  for i in sorted(p):
   if v>>i&1:v^=p[i]
  if v:
   i=(v&-v).bit_length()-1
   for j in p:
    if p[j]>>i&1:p[j]^=v
   p[i]=v
 return tuple(p[i]for i in sorted(p))
def rank(vs):return len(reduced(vs))
def rem(v,bs):
 for b in bs:
  if v&(b&-b):v^=b
 return v
def physical_basis(space,initial=()):
 b=list(initial);s=span(b)
 for v in sorted(space,reverse=True):
  if v not in s:b.append(v);s|={w^v for w in s}
 assert s==set(space)
 return b
def ann(vs):return{q for q in range(256)if all(not dot(q,v)for v in vs)}
def matrix_rows(packed):return tuple((packed>>(3*i))&7 for i in range(3))
def multiply(a,b):
 return tuple(lin(b,row)for row in a)
def trace(a):return sum((a[i]>>i)&1 for i in range(3))&1
def actual():
 # These are the eight repository trace-zero coordinate matrices. Matrix
 # multiplication is sparse XOR of complete rows, independent of the pinned
 # primary/helper entry-by-entry implementations.
 bs=list(map(matrix_rows,[2,4,8,32,64,128,17,272]))
 assert all(not trace(b)for b in bs)
 primitive=[]
 for a in bs:
  row=[]
  for b in bs:
   comm=tuple(v^w for v,w in zip(multiply(a,b),multiply(b,a)))
   row.append(sum(trace(multiply(comm,c))<<k for k,c in enumerate(bs)))
  primitive.append(row)
 table=[]
 for a in range(256):
  left=[lin([primitive[i][j]for i in range(8)],a)for j in range(8)];row=[0]*256
  for b in range(1,256):
   bit=b&-b;row[b]=row[b^bit]^left[bit.bit_length()-1]
  table.append(row)
 assert all(table[a][b]==table[b][a]for a in range(256)for b in range(256))
 return table,primitive
def positive_failure(points,E,dimension):
 bs=reduced(points);assert len(bs)<dimension
 target=next(v for v in E if rem(v,bs));missing=rem(target,bs)
 # Pick the highest free coordinate, unlike the primary's lowest coordinate.
 f=1<<(missing.bit_length()-1)
 for b in bs:
  if dot(b,f):f^=b&-b
 assert f and dot(f,target)==1 and all(not dot(f,p)for p in points)
 return len(bs),f,target
def main():
 st=time.monotonic();assert sha(H/'verify.py')==SOURCE and sha(H/'data.json')==DATA
 d=json.loads((H/'data.json').read_text());pins={'verify.py':SOURCE,'data.json':DATA,'README.md':d['mathematical_specification_sha256']}
 for f,h in pins.items():assert sha(H/f)==h
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 table,primitive=actual();x=64;WB=(128,64,4,1);W=span(WB);N=ann(W);AX=ann([x]);units=[1<<i for i in range(8)]
 assert N==span((2,8,16,32))and len(AX)==128 and all(table[x][w]==0 for w in W)
 # Exhaust ALL2667 two-dimensional subspaces of Ann(x), rather than taking
 # the subject's seven-plane graph parameterization as a completeness premise.
 allplanes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(AX-{0}),2)};assert len(allplanes)==2667
 D=span((1,4,128));disjoint=[s for s in allplanes if not set(s)&N];assert len(disjoint)==1792
 domain=[s for s in disjoint if not set(s)<=D];assert len(domain)==1785
 excluded={tuple(sorted(span(r['full_S_basis'])-{0})):r for r in d['all7_zero_graph_exceptions_excluded_from_theorem']};assert set(excluded)=={s for s in disjoint if set(s)<=D}and len(excluded)==7
 for s,r in excluded.items():
  ab=r['physical_AnnS_mod_x_basis'];assert span([x]+ab)==ann(s)
  cols=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(d['physical_W_basis']))for t in units];assert cols==r['all8_actual_third_slice_matrices20']and rank(cols)==r['actual_J_rank']==6
 records=d['all1785_complete_actual_restrictions_and_quotient_covers'];assert len(records)==1785
 target={tuple(sorted(span(r['full_S_basis'])-{0})):r for r in records};assert set(target)==set(domain)
 r1=[sum(b<<(4*i)for i in range(5)if a>>i&1)for a in range(31,0,-1)for b in range(15,0,-1)]
 assert len(set(r1))==465 and set(r1)==set(d['all465_nonzero_rankone_matrices'])
 totals=Counter();insidec=Counter();graphc=Counter();positive_hash=hashlib.sha256();coordinate_cells=0;independent=[]
 for s in sorted(domain,reverse=True):
  S={0,*s};old=target[s];db=old['projected_D_basis'];values=old['full_N_graph_values'];sb=old['full_S_basis']
  assert span(sb)==S and len(db)==rank(db)==2 and all(v in N for v in values)and sb==[a^v for a,v in zip(db,values)]and span(db)=={v&133 for v in S}and any(values)
  graphc[str(rank(values))]+=1
  AS=ann(s);ab=physical_basis(AS,[x])[1:];assert len(ab)==5
  columns=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in units];J=reduced(columns);assert len(J)==7
  # Rebuild every published physical coefficient and the complete published
  # image/rank-one set, without importing its actual implementation.
  oa=old['physical_AnnS_mod_x_basis'];ow=old['physical_middle_W_basis'];assert span([x]+oa)==AS and span(ow)==W
  oc=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(oa)for j,w in enumerate(ow))for t in units]
  assert oc==old['all8_actual_third_slice_matrices20'];coordinate_cells+=160
  oj=reduced(oc);assert oj==reduced(old['actual_third_image_basis20'])and len(oj)==7
  assert {p for p in r1 if not rem(p,oj)}==set(old['all_nonzero_rankone_points_in_J'])
  groups=defaultdict(list)
  for p in r1:groups[rem(p,J)].append(p)
  inside=groups.pop(0,[]);insidec[len(inside),rank(inside)]+=1;wc=Counter();lc=Counter();pc=Counter()
  def check(points,E,dim,q=0,r=0):
   if len(points)<dim:return False
   rk,f,t=positive_failure(points,E,dim);wc[f'dim{dim}_rank{rk}']+=1
   positive_hash.update(struct.pack('<9I',*s,dim,q,r,rk,f,t));return True
  base=check(inside,J,7);assert old['J_obstruction']==('POSITIVE_PROPER_SPAN_FUNCTIONAL'if base else'POINT_CARDINALITY')
  for q,points in groups.items():
   lc['complete_occupied_quotient_lines']+=1
   if check(inside+points,J+(q,),8,q):lc['positive_rank_failures']+=1
   else:lc['point_cardinality_failures']+=1
  # Choose the TWO LARGEST occupied quotient directions if all three are
  # occupied; the subject chooses the two smallest. Missing-third planes
  # retain their unique occupied pair. This covers every eligible plane once.
  for q,r in combinations(sorted(groups,reverse=True),2):
   t=q^r
   if t in groups and t>r:continue
   count=len(inside)+len(groups[q])+len(groups[r])+len(groups.get(t,[]));pc['complete_occupied_quotient_planes']+=1
   if count<9:pc['point_cardinality_failures']+=1;continue
   points=inside+groups[q]+groups[r]+groups.get(t,[])
   assert check(points,J+(q,r),9,q,r);pc['positive_rank_failures']+=1
  assert dict(lc)==old['complete_quotient_line_census'],(s,lc,old['complete_quotient_line_census'])
  assert dict(pc)==old['complete_quotient_plane_census'],(s,pc,old['complete_quotient_plane_census'])
  assert dict(wc)==old['positive_witness_rank_census'],(s,wc,old['positive_witness_rank_census'])
  totals['S_spaces']+=1;totals.update({f'lines_{k}':v for k,v in lc.items()});totals.update({f'planes_{k}':v for k,v in pc.items()});totals.update({f'positive_{k}':v for k,v in wc.items()})
  independent.append(dict(actual_S=list(s),independent_AnnS_mod_x_basis=ab,independent_W_basis=list(WB),independent_actual_third_image_basis=list(J),complete_line_census=dict(lc),complete_plane_census=dict(pc),independent_positive_rank_census=dict(wc)))
 assert dict(totals)==d['complete_census']
 assert graphc=={'1':315,'2':1470}
 assert {f'points{a}_rank{b}':v for(a,b),v in insidec.items()}==d['actual_J_inside_R1_census']
 for f,h in pins.items():assert sha(H/f)==h
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 out=dict(status='INDEPENDENT_ALL1785_ACTUAL_DISJOINT_N_NON_D_ANN_S2_RESTRICTION_RANK_AT_LEAST10_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,mathematical_specification_sha256=pins['README.md'],self_contained_3x3_sparse_row_commutator_trace=True,no_subject_or_actual_helper_import=True,actual_primitive_tensor_cells=512,all_Ann_x_two_planes_enumerated=2667,complete_S_domain=1785,complete_disjoint_N_domain=1792,all7_D2_zero_graph_exceptions_actual_rank6_and_not_in_theorem=True,all_published_actual_restriction_cells_reconstructed=coordinate_cells,complete_census=dict(totals),independent_positive_witness_stream_sha256=positive_hash.hexdigest(),positive_functionals_constructed_and_directly_checked=sum(v for k,v in totals.items()if k.startswith('positive_dim')),different_descending_physical_bases_and_low_pivot_quotient=True,primary_positive_functional_stream_not_used_as_premise=True,all1785_independent_actual_contexts=independent,original_zero_repeated_products_and_invisible_lifts_preserved_by_rankone_space_criterion=True,generic_canonical_F2_restriction_theorem_only=True,original_common_H_branch_application_separate=True,domain_selected_by_disjoint_N_and_non_D_not_actual_J_rank=True,formal_pending=True,all_primary_mathematical_bytes_preserved=True,solver_calls=0,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()


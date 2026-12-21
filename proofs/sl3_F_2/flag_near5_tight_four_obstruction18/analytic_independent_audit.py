"""Agent2 exhaustive-span/static-witness replay, independent of primary pivots."""
from pathlib import Path
import json,itertools,hashlib,importlib.util,time,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];SP=HERE.parent/'alternating_three_rankone_superspaces_F2/data.json'
AP=HERE.parent/'cross_mode_rank4_18/verify.py';s=importlib.util.spec_from_file_location('A',AP);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return (a&b).bit_count()%2
def xor(xs):
 v=0
 for x in xs:v^=x
 return v
def span(xs):
 S={0}
 for x in xs:S|={y^x for y in list(S)}
 return S
def app(H,x):return xor(h for i,h in enumerate(H) if x>>i&1)
def mat(a,b):return sum((a>>i&1)*(b>>j&1)<<(3*i+j) for i,j in itertools.product(range(3),repeat=2))
def sigma(m):return sum((m>>(3*i+i)&1)<<i for i in range(3))|sum(((m>>(3*i+j)&1)^(m>>(3*j+i)&1))<<(3+z) for z,(i,j) in enumerate(itertools.combinations(range(3),2)))

def main():
 st=time.monotonic();files=[HERE/'data.json',HERE/'verify.py',SP];pins=[sha(p) for p in files];D=json.loads(files[0].read_text());S={0,10,68,160,10^68,10^160,68^160,10^68^160};P=json.loads(SP.read_text());R1=[{'left':a,'right':c,'matrix':mat(a,c),'quadratic_image':sigma(mat(a,c))} for a,c in itertools.product(range(1,8),repeat=2)];assert P['all_rankone_matrices']==R1
 actual=[[[sum((w>>i&1)*(v>>j&1)*A.T[i][j][k] for i,j in itertools.product(range(8),repeat=2))%2 for k in range(8)] for v in [1,2,32,64]] for w in [1,2,32,64]];assert actual==D['actual_two_W_tensor_coefficients'];assert all(sum((w>>i&1)*(v>>j&1)*(z>>k&1)*A.T[i][j][k] for i,j,k in itertools.product(range(8),repeat=3))%2==0 for w,v,z in itertools.product([1,2,32,64],repeat=3))
 # Different complete enumeration: compare unordered spans, not primary RREFs.
 seen={};counts=collections.Counter()
 for dim in (2,3):
  spaces={tuple(sorted(span(t))) for t in itertools.combinations(range(1,64),dim) if len(span(t))==1<<dim};sources=[r for r in P['space_records'] if r['dimension']==3+dim];assert len(spaces)==(651 if dim==2 else 1395) and {tuple(sorted(span(r['quotient_basis']))) for r in sources}==spaces and len(sources)==len(spaces)
 for index,r in enumerate(P['space_records']):
  us=span(r['quotient_basis']);pts=[p for p in R1 if p['quadratic_image'] in us];assert pts==r['nonzero_rankone_matrices'];full=span(p['matrix'] for p in pts);assert len(full)==1<<r['rankone_span_dimension'];assert r['rankone_spanned']==(len(full)==1<<r['dimension'])
  if r['dimension']==5 and r['rankone_spanned']:assert len(pts)==6;counts['rank1_spanned_P5']+=1
  if r['dimension']==6 and r['rankone_spanned'] and len(pts)>=9:seen[index]=pts
 assert counts['rank1_spanned_P5']==7 and len(seen)==70
 expected={(i,t) for i,ps in seen.items() for t in itertools.combinations(range(len(ps)),9)};records=D['AC_subset_certificates'];keys=[(r['space_index'],tuple(r['rankone_point_indices'])) for r in records];assert len(keys)==len(set(keys))==len(expected)==6202 and set(keys)==expected
 GL=D['GL3_basis_images'];assert GL==[list(t) for t in itertools.product(range(1,8),repeat=3) if len(span(t))==8] and len(GL)==168
 r0=[];r1=[];U=[2,32,64]
 for v in range(1,8):
  for out,x in ((r0,app(U,v)),(r1,app(U,v)^1)):
   M=[sum((sum((x>>i&1)*A.T[i][j][k] for i in range(8))%2)<<k for k in range(8)) for j in range(8)];out.append(len(span(M)).bit_length()-1)
 assert r0==D['pair_rank_at_zero_shift'] and r1==D['pair_rank_at_x_shift']
 for rec in records:
  pts=[seen[rec['space_index']][i] for i in rec['rankone_point_indices']];aa=[p['left'] for p in pts];cc=[p['right'] for p in pts];ms=[p['matrix'] for p in pts];wa=[sum(dot(a,v) for a in aa) for v in range(1,8)];wc=[sum(dot(c,v) for c in cc) for v in range(1,8)]
  def lines(w):return [l for l in range(8) if all(w[v-1]+5*dot(l,v)>=r0[v-1] and w[v-1]+5*(1-dot(l,v))>=r1[v-1] for v in range(1,8))]
  if rec['kind']=='COMMON_LINE_POINT_FLOOR_FAILURE':
   weights=wa if rec['failed_mode']=='A' else wc;assert rec['failed_mode'] in ('A','C') and not lines(weights);h=rec['line_failures'];assert [a['common_line_U_coords'] for a in h]==list(range(8))
   for a in h:
    l,v,bit=a['common_line_U_coords'],a['quotient_input'],a['x_shift'];assert v in range(1,8) and bit in (0,1) and weights[v-1]+5*(dot(l,v)^bit)<(r1[v-1] if bit else r0[v-1]);counts['line_scalar_hints']+=1
   counts['point_rejections']+=1
  else:
   assert rec['kind']=='COMPLETE_KERNEL_ORIENTATION_FAILURE' and lines(wa)==rec['A_common_lines'] and lines(wc)==rec['C_common_lines']
   # Nullspace independently complete by brute force all512 possible masks.
   NS={z for z in range(512) if xor(m for i,m in enumerate(ms) if z>>i&1)==0};assert len(span(ms))==64 and len(NS)==8;K=rec['pair_map_kernel_basis'];assert len(K)==3 and span(K)==NS
   rows=[sum((m>>j&1)<<i for i,m in enumerate(ms)) for j in range(9)];RR=rec['pair_map_rref_certificates'];ps=[r['coefficient_mask'].bit_length()-1 for r in RR];free=rec['pair_map_free_coordinates'];assert len(RR)==len(set(ps))==6 and free==[i for i in range(9) if i not in ps]
   for r,p in zip(RR,ps):assert r['rhs']==0 and xor(rows[i] for i in r['source_row_indices'])==r['coefficient_mask'] and all((r['coefficient_mask']>>q&1)==(p==q) for q in ps)
   assert all([k>>f&1 for f in free]==[int(i==j) for j in range(3)] for i,k in enumerate(K));b0=[sum((k>>i&1)<<j for j,k in enumerate(K)) for i in range(9)];assert all(b0) and len(span(b0))==8
   fs=rec['orientation_failures'];assert [f['GL3_index'] for f in fs]==list(range(168))
   for f in fs:
    bb=[app(GL[f['GL3_index']],b) for b in b0];AB=[mat(a,b) for a,b in zip(aa,bb)];BC=[mat(b,c) for b,c in zip(bb,cc)];assert f['failed_pair'] in ('AB','BC') and f['kind']=='MISSING_ALTERNATING_BASIS';h,t=f['dual_separator'],f['target'];assert 0<h<512 and t in (10,68,160) and dot(h,t)==1;pp=AB if f['failed_pair']=='AB' else BC;assert all(not dot(h,p) for p in pp)
    if f['failed_pair']=='BC':assert S<=span(AB);counts['AB_partial_controls']+=1
    assert all(sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in zip(aa,bb,cc))%2==0 for i,j,k in itertools.product(range(3),repeat=3));counts['orientation_negatives']+=1;counts['dual_scalar_hints']+=10
   counts['kernel_cases']+=1
  counts['subset_sources']+=1
 assert counts['subset_sources']==6202 and counts['point_rejections']==6146 and counts['line_scalar_hints']==49168 and counts['kernel_cases']==56 and counts['orientation_negatives']==9408 and counts['AB_partial_controls']==32
 assert pins==[sha(p) for p in files];report={'status':'ANALYTIC_INDEPENDENT_FLAG_R9_OBSTRUCTION_PASS','primary_data_sha256':pins[0],'primary_source_sha256':pins[1],'pairspace_dependency_sha256':pins[2],'counts':dict(counts),'alternative_full_quotient_space_cover':True,'nullspace_cover_method':'all512bitmasks','primary_artifacts_unchanged':True,'full_unpadded_length18_projection_semantics_reviewed':True,'global_interval':[18,19],'global_rank19_claim':False,'seconds':time.monotonic()-st};(HERE/'analytic_independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

"""Complete1785 actual disjoint-N non-D restrictions have ordinary rank>=10.

The graph domain and rank-one-space proof are in README.md. Every positive
proper-span functional is derived and directly checked, including all lifts.
"""
from pathlib import Path
from itertools import combinations, product
from collections import Counter, defaultdict
import argparse, hashlib, importlib.util, json, struct, time

H=Path(__file__).resolve().parent; ROOT=H.parents[2]
DEPENDENCIES={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py':'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s.update(v^w for w in tuple(s))
 return s
def pivots(vs):
 p={}
 for v in vs:
  while v:
   i=v.bit_length()-1
   if i in p:v^=p[i]
   else:p[i]=v;break
 return p
def rem(v,p):
 for i in sorted(p,reverse=True):
  if v>>i&1:v^=p[i]
 return v
def basis(space,initial=()):
 b=list(initial);s=span(b)
 for v in sorted(space):
  if v not in s:b.append(v);s=span(b)
 assert s==set(space)
 return b
def proper_span_witness(points,E,dimension):
 p=pivots(points);assert len(p)<dimension
 target=next(v for v in E if rem(v,p));missing=rem(target,p);f=missing&-missing
 for i in sorted(p):
  if dot(p[i],f):f^=1<<i
 assert f and dot(f,target)==1 and all(not dot(f,v)for v in points)
 return len(p),f,target

def payload():
 for rel,pin in DEPENDENCIES.items():assert sha(ROOT/rel)==pin
 ap=ROOT/next(iter(DEPENDENCIES));spec=importlib.util.spec_from_file_location('disjoint1785_pinned_actual',ap);M=importlib.util.module_from_spec(spec);spec.loader.exec_module(M);T=M.actual()
 x=64;WB=(1,4,64,128);W=span(WB);N=span((2,8,16,32));D=span((1,4,128))
 assert N=={a for a in range(256)if all(not dot(a,w)for w in W)}
 assert all(T[x][w]==0 for w in W)
 planes=sorted({tuple(sorted(span((a,b))))for a,b in combinations(sorted(D-{0}),2)});assert len(planes)==7
 r1=[sum(b<<(4*i)for i in range(5)if a>>i&1)for a in range(1,32)for b in range(1,16)];assert len(set(r1))==465
 rows=[];excluded=[];seen=set();totals=Counter();insidec=Counter();witness_hash=hashlib.sha256()
 for plane in planes:
  db=basis(plane);assert len(db)==2
  for n1,n2 in product(sorted(N),repeat=2):
   sb=[db[0]^n1,db[1]^n2];S=span(sb);key=tuple(sorted(S));assert key not in seen;seen.add(key)
   assert len(S)==4 and S&N=={0} and all(not dot(v,x)for v in S)
   AS={a for a in range(256)if all(not dot(a,s)for s in S)};ab=basis(AS,[x])[1:];assert len(ab)==5
   columns=[sum(dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)]
   jp=pivots(columns);J=[jp[i]for i in sorted(jp,reverse=True)]
   if n1==n2==0:
    assert S<=D and len(jp)==6
    excluded.append(dict(full_S_basis=sb,physical_AnnS_mod_x_basis=ab,all8_actual_third_slice_matrices20=columns,actual_J_rank=6,domain_exclusion='S_CONTAINED_IN_D_ZERO_GRAPH_MAP'))
    continue
   assert not S<=D and len(jp)==7
   groups=defaultdict(list)
   for v in r1:groups[rem(v,jp)].append(v)
   inside=groups.pop(0,[]);lc=Counter();pc=Counter();wc=Counter();local=hashlib.sha256();insidec[len(inside),len(pivots(inside))]+=1
   def check(points,E,dim,q=0,r=0):
    if len(points)<dim:return False
    rk,f,target=proper_span_witness(points,E,dim)
    raw=struct.pack('<6I',dim,q,r,rk,f,target);local.update(raw);witness_hash.update(raw);wc[f'dim{dim}_rank{rk}']+=1
    return True
   basepositive=check(inside,J,7)
   for q,qs in sorted(groups.items()):
    lc['complete_occupied_quotient_lines']+=1
    if check(inside+qs,J+[qs[0]],8,q):lc['positive_rank_failures']+=1
    else:lc['point_cardinality_failures']+=1
   for q,r in combinations(sorted(groups),2):
    t=q^r
    if t in groups and not(q<r<t):continue
    pc['complete_occupied_quotient_planes']+=1
    count=len(inside)+len(groups[q])+len(groups[r])+len(groups.get(t,[]))
    if count<9:pc['point_cardinality_failures']+=1;continue
    pts=inside+groups[q]+groups[r]+groups.get(t,[])
    assert check(pts,J+[groups[q][0],groups[r][0]],9,q,r)
    pc['positive_rank_failures']+=1
   assert lc['complete_occupied_quotient_lines']==lc['point_cardinality_failures']+lc['positive_rank_failures']
   assert pc['complete_occupied_quotient_planes']==pc['point_cardinality_failures']+pc['positive_rank_failures']
   totals['S_spaces']+=1;totals.update({f'lines_{k}':v for k,v in lc.items()});totals.update({f'planes_{k}':v for k,v in pc.items()});totals.update({f'positive_{k}':v for k,v in wc.items()})
   rows.append(dict(full_S_basis=sb,projected_D_basis=db,full_N_graph_values=[n1,n2],physical_AnnS_mod_x_basis=ab,physical_middle_W_basis=list(WB),all8_actual_third_slice_matrices20=columns,actual_third_image_basis20=J,all_nonzero_rankone_points_in_J=inside,J_obstruction='POSITIVE_PROPER_SPAN_FUNCTIONAL'if basepositive else'POINT_CARDINALITY',complete_quotient_line_census=dict(lc),complete_quotient_plane_census=dict(pc),positive_witness_rank_census=dict(wc),positive_witness_stream_sha256=local.hexdigest()))
 assert len(seen)==1792 and len(rows)==1785 and len(excluded)==7
 for rel,pin in DEPENDENCIES.items():assert sha(ROOT/rel)==pin
 return dict(immutable_dependencies=DEPENDENCIES,mathematical_specification_sha256=sha(H/'README.md'),primary_source_sha256=sha(H/'verify.py'),canonical_x=x,physical_W_basis=list(WB),physical_N_basis=[2,8,16,32],physical_D_basis=[1,4,128],complete_disjoint_N_graph_domain=1792,complete_non_D_original_S2_domain=1785,all7_zero_graph_exceptions_excluded_from_theorem=excluded,all465_nonzero_rankone_matrices=r1,all1785_complete_actual_restrictions_and_quotient_covers=rows,complete_census=dict(totals),actual_J_inside_R1_census={f'points{a}_rank{b}':v for(a,b),v in insidec.items()},positive_witness_stream_sha256=witness_hash.hexdigest(),all1785_actual_third_images_have_rank7=True,all1785_restricted_tensor_ranks_at_least10=True,all_rankone_generated_containing_spaces_dim7_8_9_excluded=True,domain_is_all_disjoint_N_S2_not_contained_D_not_a_J_rank_filter=True,ordinary_rankone_space_criterion_covers_zeros_repetitions_and_all_original_lifts=True,no_original_expression_point_weight_or_completion_live_hypothesis=True,generic_canonical_F2_actual_restriction_theorem_only=True,original_branch_application_separate=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=None)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=payload()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 out=dict(status='ALL1785_ACTUAL_ANN_S2_DISJOINT_N_NON_D_RESTRICTIONS_ORDINARY_RANK_AT_LEAST10_FINITE_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),complete_census=d['complete_census'],positive_witness_stream_sha256=d['positive_witness_stream_sha256'],all1785_actual_restrictions_and_all7_excluded_zero_graph_contexts_checked=True,all1785_restricted_tensor_ranks_at_least10=True,all_rankone_generated_containing_spaces_dim7_8_9_excluded=True,all_original_lifts_zeros_and_repetitions_retained=True,original_branch_composition_separate=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

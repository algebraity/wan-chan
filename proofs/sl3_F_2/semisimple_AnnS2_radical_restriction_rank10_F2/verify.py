"""Complete actual rank-one quotient-line/plane obstruction for all840 S2.

The mathematical domain and ordinary-rank implication are in README.md.
All positive rank-failure functionals are derived and checked, never assumed.
"""
from pathlib import Path
from itertools import combinations
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,struct,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];P=H.parent
DEPENDENCIES={
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point8_H4_R_domain18/independent_audit.py':'332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695',
 'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py':'ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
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
def rem(v,ps):
 for i in sorted(ps,reverse=True):
  if v>>i&1:v^=ps[i]
 return v
def basis(vs,initial=()):
 b=list(initial);s=span(b)
 for v in sorted(vs):
  if v not in s:b.append(v);s=span(b)
 assert s==set(vs)
 return b
def proper_span_witness(points,E,dimension):
 p=pivots(points);assert len(p)<dimension
 target=next(v for v in E if rem(v,p))
 r=rem(target,p);functional=r&-r
 for i in sorted(p):
  if dot(p[i],functional):functional^=1<<i
 assert functional and dot(functional,target)==1
 assert all(dot(functional,v)==0 for v in points)
 return len(p),functional,target

def payload():
 for rel,pin in DEPENDENCIES.items():assert sha(ROOT/rel)==pin
 ap=ROOT/next(iter(DEPENDENCIES));spec=importlib.util.spec_from_file_location('rank10_actual_pinned',ap);M=importlib.util.module_from_spec(spec);spec.loader.exec_module(M);table=M.actual()
 x=64;WB=(1,4,64,128);W=span(WB);N=span((2,8,16,32));D=span((1,4,128));unit=[1<<i for i in range(8)]
 assert{a for a in range(256)if all(not dot(a,w)for w in W)}==N
 assert all(table[x][w]==0 for w in W)
 r1=[sum(b<<(4*i)for i in range(5)if a>>i&1)for a in range(1,32)for b in range(1,16)];assert len(set(r1))==465
 rows=[];totals=Counter();insidec=Counter();contextkeys=set();witness_hash=hashlib.sha256()
 for l in sorted(N-{0}):
  for beta in sorted(D-{0}):
   U={w for w in W if not dot(beta,w)};ub=basis(U,[x])[1:];assert len(ub)==2
   for n in sorted(v for v in N if v<(v^l)):
    S=span((l,beta^n));key=tuple(sorted(S));assert key not in contextkeys;contextkeys.add(key)
    assert len(S)==4 and S&N=={0,l} and all(not dot(s,x)for s in S)
    AS={a for a in range(256)if all(not dot(a,s)for s in S)};ab=basis(AS,[x]+ub)[1:];assert len(ab)==5
    columns=[sum(dot(table[a][w],t)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for t in unit];jp=pivots(columns);assert len(jp)==7;J=[jp[i]for i in sorted(jp,reverse=True)]
    groups=defaultdict(list)
    for v in r1:groups[rem(v,jp)].append(v)
    inside=groups.pop(0,[]);pc=Counter();lc=Counter();wc=Counter();insidec[len(inside),len(pivots(inside))]+=1;local_hash=hashlib.sha256()
    def check(points,E,dimension,q=0,r=0):
     if len(points)<dimension:return False
     rk,f,target=proper_span_witness(points,E,dimension)
     raw=struct.pack('<6I',dimension,q,r,rk,f,target);local_hash.update(raw);witness_hash.update(raw);wc[f'dim{dimension}_rank{rk}']+=1
     return True
    # The candidate J itself; cardinality or a positive proper-span witness.
    basepositive=check(inside,J,7);totals['S_spaces']+=1
    for q,qs in sorted(groups.items()):
     points=inside+qs;lc['complete_occupied_quotient_lines']+=1
     if check(points,J+[qs[0]],8,q):lc['positive_rank_failures']+=1
     else:lc['point_cardinality_failures']+=1
    for q,r in combinations(sorted(groups),2):
     t=q^r
     if t in groups and not(q<r<t):continue
     points_count=len(inside)+len(groups[q])+len(groups[r])+len(groups.get(t,[]));pc['complete_occupied_quotient_planes']+=1
     if points_count<9:pc['point_cardinality_failures']+=1;continue
     points=inside+groups[q]+groups[r]+groups.get(t,[])
     assert check(points,J+[groups[q][0],groups[r][0]],9,q,r)
     pc['positive_rank_failures']+=1
    assert sum(lc[k]for k in('point_cardinality_failures','positive_rank_failures'))==lc['complete_occupied_quotient_lines']
    assert sum(pc[k]for k in('point_cardinality_failures','positive_rank_failures'))==pc['complete_occupied_quotient_planes']
    totals.update({f'lines_{k}':v for k,v in lc.items()});totals.update({f'planes_{k}':v for k,v in pc.items()});totals.update({f'positive_{k}':v for k,v in wc.items()})
    rows.append(dict(full_S_basis=[l,beta^n],original_CL_line=l,beta=beta,N_mod_CL_representative=n,physical_AnnS_mod_x_basis=ab,physical_middle_W_basis=list(WB),all8_actual_third_slice_matrices20=columns,actual_third_image_basis20=J,all_nonzero_rankone_points_in_J=inside,J_obstruction='POSITIVE_PROPER_SPAN_FUNCTIONAL'if basepositive else'POINT_CARDINALITY',complete_quotient_line_census=dict(lc),complete_quotient_plane_census=dict(pc),positive_witness_rank_census=dict(wc),positive_witness_stream_sha256=local_hash.hexdigest()))
 assert len(rows)==len(contextkeys)==840
 return dict(immutable_dependencies=DEPENDENCIES,mathematical_specification_sha256=sha(H/'README.md'),primary_source_sha256=sha(H/'verify.py'),canonical_x=x,physical_W_basis=list(WB),physical_N_basis=[2,8,16,32],complete_original_S2_domain=840,all465_nonzero_rankone_matrices=r1,all840_complete_actual_restrictions_and_quotient_covers=rows,complete_census=dict(totals),actual_J_inside_R1_census={f'points{a}_rank{b}':v for(a,b),v in insidec.items()},positive_witness_stream_sha256=witness_hash.hexdigest(),all840_actual_third_images_have_rank7=True,all840_restricted_tensor_ranks_at_least10=True,all_rankone_generated_containing_spaces_dim7_8_9_excluded=True,ordinary_rankone_space_criterion_covers_zeros_repetitions_and_all_original_lifts=True,no_original_c_or_middle_point_weight_or_K_rank_hypothesis=True,whole_P4H4_original_branch_composition_pending=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,extension_field_tensor_rank_claim=None)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--write-data',action='store_true');args=ap.parse_args();st=time.monotonic();d=payload()
 if args.write_data:(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((H/'data.json').read_text())
 receipt=dict(status='ALL840_ACTUAL_ANN_S2_RADICAL_RESTRICTIONS_ORDINARY_RANK_AT_LEAST10_FINITE_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),complete_census=d['complete_census'],positive_witness_stream_sha256=d['positive_witness_stream_sha256'],all840_restrictions_checked=True,all_rankone_generated_containing_spaces_dim7_8_9_excluded=True,ordinary_rankone_space_criterion_covers_zeros_repetitions_and_all_original_lifts=True,whole_P4H4_original_branch_composition_pending=True,formal_pending=True,production_admitted=False,solver_calls=0,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'verification.json').write_text(json.dumps(receipt,indent=2)+'\n');print(json.dumps(receipt,indent=2))
if __name__=='__main__':main()

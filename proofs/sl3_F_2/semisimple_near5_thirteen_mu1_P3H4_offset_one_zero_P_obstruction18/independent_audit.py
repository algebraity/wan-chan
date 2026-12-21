"""Independent actual-tensor and complete pair-circuit review."""
from pathlib import Path
from itertools import product,combinations
from collections import defaultdict
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DP='f73fca4e1c6171c43201fb01ec61d1f8a7a5481d1911ab76c00d23a47a72cafc'
VP='f48eebd027941099d645a4c75ddcae56f36fbf9ebc7776dd5fcd6c983d3244b4'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 piv={}
 for w in vs:
  while w:
   k=w.bit_length()-1
   if k in piv:w^=piv[k]
   else:piv[k]=w;break
 return len(piv)
def image(A,b,c):return sum(A.tr(1<<i,b,c)<<i for i in range(8))
def outer(a,c):return sum(a<<(4*j)for j in range(3)if c>>j&1)
def xx(vs):
 q=0
 for v in vs:q^=v
 return q
def main():
 st=time.monotonic();assert sha(H/'data.json')==DP and sha(H/'verify.py')==VP;d=read(H/'data.json')
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h,rel
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(hp)==HP
 spec=importlib.util.spec_from_file_location('P3H4_offset1_peer_actual',hp);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 front=read(P/'semisimple_near5_thirteen_mu1_P3H4_offset_one_frontier18/data.json')
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 cover=defaultdict(set)
 for r in front['all576_zero_P_original_frame_commonpoint_memberships']:
  if r['t_type']!='SEM':continue
  S=span(frames[r['original_frame_index']]['actual_dual_columns_U'][:2])
  cover[tuple(sorted(S)),r['actual_common_IH_point_t']].add((r['common_G_kernel_v'],r['original_frame_index']))
 assert len(cover)==12 and sum(map(len,cover.values()))==384
 r1={outer(a,c):(a,c)for a,c in product(range(1,16),range(1,8))};assert len(r1)==105
 seen=set();neg=kept=positive=extensions=0
 for r in d['all12_actual_zero_P_SEM_quotient_contexts']:
  S=span(r['original_full_H_plane_basis']);t=r['actual_SEM_commonpoint_t'];key=(tuple(sorted(S)),t)
  assert key in cover and key not in seen;seen.add(key)
  assert set(map(tuple,r['all_original_frame_kernel_cover_keys']))==cover[key]
  Wx=A.radical(64);Wt=A.radical(t);assert A.mul(A.mat(t),A.mat(t))==A.mat(t)
  qb=r['physical_middle_quotient_Wx_mod_t_basis'];qc=r['physical_third_quotient_Wt_mod_x_basis'];qa=r['physical_first_quotient_AnnE_mod_S_basis']
  assert rank(qb+[t])==4 and span(qb+[t])==Wx and rank(qc+[64])==4 and span(qc+[64])==Wt
  assert all(not dot(s,w)for s,w in product(S,Wx))
  AnnE={a for a in range(256)if not dot(a,64)and not dot(a,t)};canon=lambda a:min(a^s for s in S)
  qspace={canon(a)for a in AnnE};assert rank(qa)==4 and span(qa)==qspace
  coords={A.lin(qa,u):u for u in range(16)}
  cols=[sum(coords[canon(image(A,b,c))]<<(4*j)for j,c in enumerate(qc))for b in qb]
  assert cols==r['actual_B_mode_image_basis_three_matrices']and rank(cols)==3
  assert rank(coords[canon(image(A,b,c))]for b,c in product(Wx,Wt))==4
  assert all(not image(A,t,c)for c in Wt)and all(not image(A,b,64)for b in Wx)
  T=span(cols);expected={frozenset(span(list(T)+[v]))for v in range(1,4096)if v not in T};assert len(expected)==511
  found=set();localkept=0
  for leaf in r['all511_complete_four_space_extension_leaves']:
   U=frozenset(span(list(T)+[leaf['positive_extra_matrix_outside_actual_T']]))
   assert U in expected and U not in found;found.add(U);extensions+=1
   pp=sorted(U&r1.keys());assert pp==leaf['all_nonzero_rankone_points'];rr=rank(pp);assert rr==leaf['rankone_span_dimension']
   if rr<4:
    f=leaf['positive_separating_linear_functional12'];w=leaf['positive_unspanned_matrix']
    assert w in U and dot(f,w)and all(not dot(f,p)for p in pp);neg+=1
   else:
    assert rr==4;localkept+=1;kept+=1
    sums={tuple(c):xx(c)for k in(4,5)for c in combinations(pp,k)};assert all(sums.values())
    listed=leaf['all_distinct_four_five_point_positive_sum_witnesses']
    assert {tuple(z['distinct_rankone_matrices'])for z in listed}==set(sums)
    for z in listed:assert sums[tuple(z['distinct_rankone_matrices'])]>>z['positive_nonzero_sum_coefficient']&1;positive+=1
  assert found==expected and localkept==5
 assert seen==set(cover)and(extensions,neg,kept,positive)==(6132,6072,60,540)
 triples={tuple(c)for c in combinations(sorted(r1),3)if not xx(c)}
 assert len(triples)==350
 assert {tuple(r['three_distinct_nonzero_rankone_matrices'])for r in d['all350_binary_three_rankone_point_factor_span_checks']}==triples
 for c in triples:assert rank(r1[p][0]for p in c)<=2
 # The claimed rank step is forced over every possible numerical rank pair.
 for rR,rJ in product(range(6),range(5)):
  if rR>=4 and rJ>=4 and 3>=rR+rJ-5:assert(rR,rJ)==(4,4)
 out=dict(status='INDEPENDENT_P3H4_OFFSET_ONE_COMPLETE_ZERO_P_OBSTRUCTION_PASS',subject_data_sha256=DP,subject_verifier_sha256=VP,
  audit_sha256=sha(H/'independent_audit.py'),actual_contexts=12,original_frame_point_cover=384,
  all_extensions=extensions,positive_separators=neg,retained_spaces=kept,positive_four_five_sums=positive,rankone_triples=350,
  seconds=time.monotonic()-st,formal_pending=True,global_rank_claim=None)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

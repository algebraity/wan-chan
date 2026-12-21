"""Independent count-free full P3/S2 kernel cover and original slot bound."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='20263568f3a0430182e0e1e471f1c9b71ff74e3a11fa5d85c322860dc74ac828'
SOURCE='60ab91b409e514dfd8af87f5e40ba6b0bdd6a2f70803c7581a34ffed4630ed14'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def det(rows,cols):return sum(all(dot(rows[i],1<<cols[p[i]])for i in range(len(rows)))for p in permutations(range(len(rows))))%2
def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('count_free_P3_S2_packed',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 W={v for v in range(256)if not A.image(64,v)};N=span(A.rows(64));D=span(A.image(a,c)for a,c in product(W,repeat=2));assert D==span([1,4,128])and len(N)==16
 assert all(A.rank(A.rows(v))>=4 for v in range(1,256))
 for i,j,k in product(range(3),repeat=3):assert A.tau([1,4,128][i],[1,4,128][j],[1,4,128][k])==int(len({i,j,k})==3)
 # Dual enumeration: extend D by every 1/2/3-space in V*/D and retain
 # precisely the full spans whose W restriction is surjective.
 db=basis(D);qb=[]
 for f in range(256):
  if A.rank(db+qb+[f])>len(db)+len(qb):qb.append(f)
 assert len(qb)==5;lowspaces=set();rankcounts=Counter();wb=basis(W)
 for j in(1,2,3):
  Us={frozenset(span(vs))for vs in combinations(range(1,32),j)if A.rank(vs)==j}
  for U in Us:
   F=span(db+[A.lin(qb,u)for u in basis(U)])
   if A.rank([sum(dot(f,w)<<k for k,w in enumerate(wb))for f in F])!=4:continue
   lowspaces.add(frozenset(F));rankcounts[3+j]+=1
 assert len(lowspaces)==276 and rankcounts=={4:16,5:120,6:140}
 old=read(P/'semisimple_near5_thirteen_mu1_P3H4_G_kernel_domains18/data.json');spaces=old['canonical_all306_rank4_to7_G_full_span_domains'];index={frozenset(span(r['exact_full_selected_span_basis'])):i for i,r in enumerate(spaces)};assert lowspaces<=index.keys()
 low={index[F]for F in lowspaces};K={i:{v for v in range(256)if all(not dot(v,f)for f in span(spaces[i]['exact_full_selected_span_basis']))}for i in low}
 planes={frozenset(span([a,b]))for a,b in combinations(sorted(N-{0}),2)};assert len(planes)==35
 baseplanes={frozenset(r['exact_full_AH_plane']):r for r in old['all35_full_AH_plane_records']};covers={frozenset(r['full_S_plane']):r for r in d['all35_S_planes_complete_lowrank_covers']};assert planes==baseplanes.keys()==covers.keys()
 thirty={v for v in range(1,256)if all(not dot(v,f)for f in D)}-W;assert len(thirty)==30
 retained=set();minors=0;rejected=0;framechecks=0
 frames=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json')['all1680_outside_B_frames']
 for S in planes:
  sr=baseplanes[S];ann={a for a in range(256)if all(not dot(a,s)for s in S)};ab=sr['physical_AnnS_basis6'];assert span(ab)==ann and len(ab)==6
  oldtests={r['common_G_kernel_v']:r for r in sr['all30_common_kernel_tests']};assert oldtests.keys()==thirty;tests={}
  for v in thirty:
   r=oldtests[v];rows=[sum(A.tau(a,v,b)<<j for j,b in enumerate(ab))for a in ab];upper=0 if A.image(64,v)in S else 2;passed=A.rank(rows)<=upper;tests[v]=passed
   assert rows==r['AnnS_restricted_actual_matrix_rows6']and upper==r['required_rank_upper']and passed==r['passes_necessary_test']
   if not passed:
    rr,cc=r['positive_failing_minor'];assert len(rr)==len(cc)==upper+1 and det([rows[i]for i in rr],cc)==1;minors+=1
  leaves={r['full_span_index']:r for r in covers[S]['all276_complete_low_fullspan_cases']};assert leaves.keys()==low
  for i in low:
   bad={v for v in K[i]-{0}if not tests[v]};r=leaves[i]
   if bad:assert r['negative_type']=='positive_single_kernel_minor'and r['actual_kernel_v']in bad;rejected+=1
   else:assert r['negative_type']=='shared_original_d_or_joint_first_image'and len(K[i])==4;retained.add((S,i))
  for fi in sr['all48_original_outside_frame_indices']:
   f=frames[fi];U=f['actual_dual_columns_U'];B=f['outside_B_columns_two_missing_then_P3'];assert span(U[:2])==set(S)and B[4]==B[2]^B[3]and A.rank(B)==4
   assert A.xor(A.outer(U[j],B[j])for j in range(4))==A.xor(r<<(8*j)for j,r in enumerate(A.rows(64)))
   for v in thirty:
    ww=[dot(b,v)for b in B[2:]];assert sum(ww)in(0,2)and bool(any(ww))==(A.image(64,v)not in S);framechecks+=1
 assert minors==822 and rejected==9572 and len(retained)==88 and framechecks==50400
 seen=set();strong=Counter()
 for r in d['all88_count_independent_stronger_kernel_witnesses']:
  S=frozenset(r['full_AH_plane']);i=r['full_span_index'];key=S,i;assert key in retained and key not in seen;seen.add(key);assert K[i]==set(r['common_kernel_inputs'])
  targets={min(A.image(64,v)^s for s in S)for v in K[i]}
  if r['outcome']=='TWO_DISTINCT_FORCED_VALUES_OF_ONE_ORIGINAL_D':
   v,w=r['kernel_inputs'];f=r['physical_outer_input_in_AnnS'];ims=[A.image(64,v),A.image(64,w)];assert len(targets)==4 and v in K[i]and w in K[i]and ims==r['full_Mx_images']and all(not dot(s,f)for s in S)and dot(ims[0]^ims[1],f);strong['shared_d']+=1
  else:
   assert targets=={0};v,w=r['kernel_basis'];assert span([v,w])==K[i];rows=A.rows(v)+A.rows(w);assert rows==r['joint_actual_contraction_rows16'];rr,cc=r['positive5minor_rows'],r['positive5minor_columns'];assert len(rr)==len(cc)==5 and det([rows[j]for j in rr],cc);strong['joint_image']+=1
 assert seen==retained and strong=={'shared_d':80,'joint_image':8}
 for r in d['all19_original_G_cardinality_sylvester_cases']:
  g=r['original_G_slots'];assert r['excluded_by_7_plus5_minus_g_exceeds3']==(g<9)and r['full_middle_rank_lower']==7 and r['original_outer_pair_rank_lower']==5 and r['Sylvester_target_rank']==3
 assert before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_COUNT_FREE_ORIGINAL_P3_FULL_H_PLANE2_G_LOWER9_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,
  fresh_dual_enumerated_low_fullspans=276,fresh_full_H_planes=35,complete_lowrank_plane_span_cases=9660,positive_actual_single_kernel_minors=822,all_original_frame_kernel_word_checks=50400,stronger_shared_d_cases=80,stronger_positive_joint_image_minors=8,
  original_H_count_and_BH_radical_rank_not_assumed=True,formal_alternation_shared_original_d_and_double_W_cancellation_reviewed=True,full_middle_surjectivity_and_ordinary_volume_Sylvester_slot_bound_reviewed=True,all_original_lifts_repeats_and_zero_products_retained=True,primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

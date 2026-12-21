"""Independent actual full-frame/kernel-domain and positive-minor review."""
from pathlib import Path
from itertools import combinations,product,permutations
from collections import Counter
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DATA='7d3492939a4265e2fd179a61f295198f7b2f3f4faf34847f8f2f117c23c49596'
SOURCE='bf4a398047d762148770e68398674bb400c62a0b28f2308c33140bcfcb7c2317'
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rk(vs):
 piv={}
 for v in vs:
  while v:
   i=(v&-v).bit_length()-1
   if i in piv:v^=piv[i]
   else:piv[i]=v;break
 return len(piv)
def det(rows,cs):return sum(all((rows[i]>>cs[p[i]])&1 for i in range(len(rows)))for p in permutations(range(len(rows))))%2

def main():
 st=time.monotonic();assert sha(H/'data.json')==DATA and sha(H/'verify.py')==SOURCE
 before={n:sha(H/n)for n in('data.json','verify.py','verification.json')};d=read(H/'data.json')
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';assert sha(hp)==HELP
 sp=importlib.util.spec_from_file_location('P3H4_kernel_domain_packed_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 x=64;W={v for v in range(256)if not A.image(x,v)};N=span(A.rows(x));D=span(A.image(u,v)for u,v in product(W,repeat=2))
 assert W==span([1,4,64,128])and N==span([2,8,16,32])and D==span([1,4,128])
 allS={frozenset({0,a,b,a^b})for a,b in combinations(sorted(N-{0}),2)};assert len(allS)==35
 V0={v for v in range(256)if all(not dot(v,f)for f in D)};kernels={frozenset({0})}
 for dim in range(1,5):
  extensions={frozenset(set(K)|{v^u for u in K})for K in kernels if len(K)==1<<(dim-1)for v in V0-set(K)if v not in W and not (set(K)|{v^u for u in K})& (W-{0})}
  kernels|=extensions
 kernels.remove(frozenset({0}));assert len(kernels)==306 and Counter(8-(len(K).bit_length()-1)for K in kernels)=={4:16,5:120,6:140,7:30}
 spaces=d['canonical_all306_rank4_to7_G_full_span_domains'];assert len(spaces)==306 and{frozenset(z['all_nonzero_common_kernel_inputs']+[0])for z in spaces}==kernels
 for z in spaces:
  K=frozenset(z['all_nonzero_common_kernel_inputs']+[0]);assert z['selected_full_rank']==8-(len(K).bit_length()-1)
 form=read(P/'semisimple_near5_thirteen_mu1_point7_P3H4_full_form18/data.json');frames=form['all1680_outside_B_frames'];groups={S:[]for S in allS}
 for i,f in enumerate(frames):
  U=f['actual_dual_columns_U'];B=f['outside_B_columns_two_missing_then_P3'];assert len(B)==5 and rk(B)==rk(U)==4 and B[2]^B[3]^B[4]==0
  for v in range(256):assert A.lin(U,sum(dot(v,b)<<j for j,b in enumerate(B[:4])))==A.image(x,v)
  groups[frozenset(span(U[:2]))].append(i)
 assert len(frames)==1680 and all(len(v)==48 for v in groups.values())
 records=d['all35_full_AH_plane_records'];assert len(records)==35 and{frozenset(z['exact_full_AH_plane'])for z in records}==allS
 minorcount=0;retained=Counter();alltests=0
 for z in records:
  S=frozenset(z['exact_full_AH_plane']);assert z['all48_original_outside_frame_indices']==groups[S]
  Q=z['physical_AnnS_basis6'];AnnS={v for v in range(256)if all(not dot(v,s)for s in S)};assert len(Q)==6 and span(Q)==AnnS
  tests=z['all30_common_kernel_tests'];vs=V0-W;assert len(tests)==30 and{r['common_G_kernel_v']for r in tests}==vs
  allowed=set()
  for t in tests:
   v=t['common_G_kernel_v'];rows=[sum(A.tau(v,u,w)<<j for j,w in enumerate(Q))for u in Q];assert rows==t['AnnS_restricted_actual_matrix_rows6']
   inactive=A.image(x,v)in S
   for i in groups[S]:
    bits=[dot(v,b)for b in frames[i]['outside_B_columns_two_missing_then_P3'][2:]];assert sum(bits)in(0,2)and(not any(bits))==inactive
   bound=0 if inactive else 2;assert t['required_rank_upper']==bound and rk(rows)==t['restricted_rank']
   if t['passes_necessary_test']:assert rk(rows)<=bound;allowed.add(v)
   else:
    rr,cc=t['positive_failing_minor'];assert len(rr)==len(cc)==(1 if inactive else 3)and det([rows[i]for i in rr],cc)==1;minorcount+=1
   alltests+=1
  assert allowed==set(z['all_allowed_common_kernel_points'])
  keep={i for i,F in enumerate(spaces)if set(F['all_nonzero_common_kernel_inputs'])<=allowed}
  assert keep==set(z['all_retained_exact_G_full_span_indices'])
  fail=z['all_rejected_exact_G_full_spans_with_kernel_witness'];assert{r['full_span_index']for r in fail}==set(range(306))-keep
  for r in fail:assert r['literal_bad_common_kernel']in set(spaces[r['full_span_index']]['all_nonzero_common_kernel_inputs'])-allowed
  for i in keep:retained[spaces[i]['selected_full_rank']]+=1
 assert alltests==1050 and minorcount==822 and retained=={6:88,7:228}
 pc={tuple(z['points']):z['rank']for z in read(P/'pencil_capacity18/data.json')['pencils']};actualsems={v for v in range(1,256)if rk(A.rows(v))==4 and A.mm(A.M[v],A.M[v])==A.M[v]}
 assert{z['SEM_input']for z in d['complete_actual28_geometry']}==actualsems
 for z in d['complete_actual28_geometry']:
  x2=z['SEM_input'];W2={v for v in range(256)if not A.image(x2,v)}
  Es={tuple(sorted((u,v,u^v)))for u,v in combinations(sorted(W2-{0}),2)if x2 not in(u,v,u^v)};assert len(Es)==28 and Counter(pc[E]for E in Es)=={8:21,10:7}
  assert{tuple(r['points'])for r in z['all28_H_plane_annihilator_pencils']}==Es
 cells=0
 for z in d['all28_full_actual_transports']:
  fw,bw=z['full_input_forward_images8'],z['full_input_inverse_images8'];assert A.lin(fw,64)==z['SEM_input']
  assert all(A.lin(bw,A.lin(fw,v))==A.lin(fw,A.lin(bw,v))==v for v in range(256))
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336 and before=={n:sha(H/n)for n in before}
 out=dict(status='INDEPENDENT_P3H4_FULL_G_COMMON_KERNEL_DOMAIN_PASS',subject_data_sha256=DATA,subject_source_sha256=SOURCE,
  audit_source_sha256=sha(H/'independent_audit.py'),packed_actual_helper_sha256=HELP,independently_enumerated_kernel_spaces=306,
  all35_full_AH_planes=35,all_original_outside_frames=1680,actual_kernel_tests=1050,positive_failing_minors=822,
  rank6_domains=88,rank7_domains=228,remaining_AH_planes=31,actual_SEM_inputs=28,all_H_annihilator_pencils=784,
  actual_transport_tensor_cells=cells,full_original_factors_and_shared_d_scope_reviewed=True,
  primary_bytes_preserved=True,no_subject_import=True,formal_pending=True,whole_P3H4_not_excluded=True,global_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

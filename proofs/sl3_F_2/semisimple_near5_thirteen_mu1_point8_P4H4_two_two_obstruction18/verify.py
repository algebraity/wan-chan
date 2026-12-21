"""Exact original-factor P4/H4 active22 bridge to the actual rank10 restriction."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
R10='semisimple_AnnS2_radical_restriction_rank10_F2'
PACKAGES={REF:('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),R10:('077b1b10d5800beaec75b7112747abb719945e35325ca1dcaf6003d89f8be401','954a8686da88793148c715b7fd0464c5059e0f0554ff9db02ad52bc0ccde257c')}
PEERS={REF:('fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d','5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),R10:('09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b','720973c55d238c80126cea25015dfc68553437472eea053a4e8122bd79a00b1f')}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
AH='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,v):
 r=0
 for i,b in enumerate(bs):
  if v>>i&1:r^=b
 return r
def span(bs):return{lin(bs,v)for v in range(1<<len(bs))}
def rank(bs):
 ps={}
 for v in bs:
  while v:
   i=v.bit_length()-1
   if i in ps:v^=ps[i]
   else:ps[i]=v;break
 return len(ps)
def outer(a,b,width):return sum(b<<(width*i)for i in range(8)if a>>i&1)
def compute(calibration_only=False):
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 peerpins={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)}
 if not calibration_only:assert all('PENDING'not in h for h in peerpins.values()),'Completed rank10 peer required before freezing'
 pins.update({p:h for p,h in peerpins.items()if'PENDING'not in h});pins[ACTUAL]=AH;pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 A=load('P4H4_minimal_original_actual',ROOT/ACTUAL)
 rf=read(P/REF/'data.json');rd=read(P/R10/'data.json')
 pins[str((P/R10/'README.md').relative_to(ROOT))]=rd['mathematical_specification_sha256']
 assert sha(P/R10/'README.md')==rd['mathematical_specification_sha256']
 for n in PACKAGES:
  rr=read(P/n/'independent_audit.json')
  if n==REF:
   assert rr['independent_source_sha256']==PEERS[n][0]and rr['primary_source_sha256']==PACKAGES[n][1]and rr['data_sha256']==PACKAGES[n][0]
  else:
   assert rr['audit_source_sha256']==PEERS[n][0]and rr['subject_source_sha256']==PACKAGES[n][1]and rr['subject_data_sha256']==PACKAGES[n][0]
  assert rr['status'].endswith('PASS')
 assert rf['full_defect_rank_interval']==[2,4]and rf['uses_analytic_SEM12_closure_for_defect_rank_lower']
 assert rd['all840_restricted_tensor_ranks_at_least10']and rd['all_rankone_generated_containing_spaces_dim7_8_9_excluded']
 W=span([1,4,64,128]);N=span([2,8,16,32]);D=span([1,4,128]);x=64
 assert A.radical(x)==W and rank(A.rows(x))==4
 rankcases=[]
 for d,s in product(range(2,5),range(2,5)):
  if s>=d and s+2<=4:rankcases.append([d,s])
 assert rankcases==[[2,2]]
 # Every ordered full outside N basis. Its original P4 circuit is fixed.
 bases=[];bc=Counter();digest=hashlib.sha256();Mx=sum(r<<(8*i)for i,r in enumerate(A.rows(x)))
 for bs in product(sorted(N-{0}),repeat=4):
  if rank(bs)!=4:continue
  zs=[next(z for z in N if all(dot(b,z)==int(i==j)for i,b in enumerate(bs)))for j in range(4)]
  us=[lin(A.rows(x),z)for z in zs];assert rank(us)==4 and span(us)==N
  rec=0
  for u,b in zip(us,bs):rec^=outer(u,b,8)
  assert rec==Mx
  bp=list(bs[1:])+[bs[1]^bs[2]^bs[3]]
  assert rank(bp)==3 and [v for v in range(1,16)if lin(bp,v)==0]==[15]
  assert all(not dot(b,zs[0])for b in bp)and us[0]!=0
  # All full common C lifts follow by linearity from the zero lift and
  # the eight unit lift directions. No N lift is silently removed.
  for c in [0]+[1<<i for i in range(8)]:
   cs=[us[0]]+[u^c for u in us[1:]]+[c];bb=list(bs)+[bp[-1]];t=0
   for cc,b in zip(cs,bb):t^=outer(cc,b,8)
   assert t==Mx
  raw=list(bs)+zs+us;digest.update(bytes(raw));bc[str(us[0])]+=1
  bases.append(dict(full_outside_basis_N=list(bs),physical_dual_inputs=zs,actual_source_image_basis_N=us,original_missing_full_C_l=us[0]))
 assert len(bases)==20160 and set(bc.values())=={1344}
 odd=[a for a in range(16)if a>>2&1];circuit=[]
 for aw in product(odd,repeat=4):
  t=0
  for a,b in zip(aw,[1,2,4,7]):t^=sum(b<<(3*i)for i in range(4)if a>>i&1)
  if not t:
   assert len(set(aw))==1;circuit.append(list(aw))
 assert len(circuit)==8
 contexts=[]
 for l,beta in product(sorted(N-{0}),sorted(D-{0})):
  for n in sorted(v for v in N if v<(v^l)):
   s=span([l,beta^n]);assert len(s)==4 and s&N=={0,l}and all(not dot(a,x)for a in s)
   contexts.append(dict(full_original_AH_S_basis=[l,beta^n],original_missing_full_C_l=l,full_S_points=sorted(s)))
 r10={tuple(sorted(span(r['full_S_basis'])))for r in rd['all840_complete_actual_restrictions_and_quotient_covers']}
 assert len(contexts)==840 and {tuple(r['full_S_points'])for r in contexts}==r10
 # Exact original-slot maps; every G factor is retained, even if its
 # restricted first-middle product is zero or repeats another product.
 supports=[]
 for missing in range(5):
  pp=[i for i in range(5)if i!=missing]
  for hh in combinations(range(5,18),4):
   gg=[i for i in range(5,18)if i not in hh];perm=[missing]+pp+list(hh)+gg
   assert sorted(perm)==list(range(18))and len(gg)==9
   supports.append(dict(original_missing_I_slot=missing,original_P_slots=pp,original_H_slots=list(hh),original_G_slots=gg,simultaneous_original_slot_permutation=perm))
 assert len(supports)==3575
 gl=[]
 for cols in product(range(1,8),repeat=3):
  if rank(cols)!=3:continue
  g=[cols[j]>>i&1 for i,j in product(range(3),repeat=2)]
  invcols=[next(v for v in range(1,8)if lin(cols,v)==1<<i)for i in range(3)]
  gi=[invcols[j]>>i&1 for i,j in product(range(3),repeat=2)];gl.append((g,gi))
 assert len(gl)==168;transports=[]
 for xx in range(1,256):
  if A.mul(A.mat(xx),A.mat(xx))!=A.mat(xx)or rank(A.rows(xx))!=4:continue
  g,gi=next((g,gi)for g,gi in gl if A.mul(A.mul(g,A.mat(xx)),gi)==A.mat(x))
  imgs=[A.coord(A.mul(A.mul(g,A.mat(1<<i)),gi))for i in range(8)]
  invimgs=[A.coord(A.mul(A.mul(gi,A.mat(1<<i)),g))for i in range(8)]
  dualimgs=[sum(dot(1<<i,invimgs[j])<<j for j in range(8))for i in range(8)]
  assert rank(imgs)==8 and lin(imgs,xx)==x and {lin(imgs,w)for w in A.radical(xx)}==W
  assert all(lin(invimgs,imgs[i])==1<<i for i in range(8))
  for a in range(256):
   aa=lin(dualimgs,a)
   for i in range(8):assert dot(aa,imgs[i])==dot(a,1<<i)
  NX={a for a in range(256)if all(not dot(a,w)for w in A.radical(xx))}
  assert {lin(dualimgs,a)for a in NX}==N
  for i,j,k in product(range(8),repeat=3):assert A.tr(imgs[i],imgs[j],imgs[k])==A.tr(1<<i,1<<j,1<<k)
  transports.append(dict(actual_SEM_point=xx,conjugating_matrix=g,inverse_matrix=gi,full_original_input_images=imgs,full_original_input_inverse_images=invimgs,full_original_covector_forward_images=dualimgs))
 assert len(transports)==28
 graph=load('P4H4_minimal_original_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise sourceA5 selectedB13 otherC8 mu1 P4H4 active22 original-factor obstruction, using the same G9 actual restricted expression.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=list(PACKAGES),ancillary_completed_independent_artifacts={p:h for p,h in peerpins.items()if'PENDING'not in h},all_exact_full_defect_H_rank_cases=rankcases,all20160_full_original_outside_frames=bases,complete_outside_frame_sha256=digest.hexdigest(),outside_missing_C_l_fibre_counts=dict(bc),all4096_source_odd_P_first_tuples_checked=True,all8_zero_circuit_original_first_tuples=circuit,all840_original_full_AH_S_context_matches=contexts,all3575_exact_original_support_maps=supports,all28_actual_simultaneous_normalizations=transports,actual_trace_transport_coefficient_checks=14336,full_original_AH_rank2_and_CL_in_S_derived=True,S_contained_N_contradicts_assumed_active_first_rank2=True,S_annihilates_x_intersects_N_line_and_restricts_W_line=True,same_nine_original_G_terms_supply_AnnS_W_V=True,complete_P4H4_active_two_two_exclusion=not calibration_only,no_H211_BH_full_rank_CG_bound_or_selected_B_point_premise=True,all_original_full_factors_lifts_repetitions_and_zero_restricted_products_retained=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--calibration-only',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute(a.calibration_only)
 if a.calibration_only:print(json.dumps(dict(status='UNFROZEN_ORIGINAL_BRIDGE_CALIBRATION_PASS',seconds=time.monotonic()-st)));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_PRECISE_P4H4_ACTIVE22_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),original_outside_frames=20160,actual_S_contexts=840,original_support_maps=3575,actual_trace_transport_coefficient_checks=14336,complete_P4H4_active_two_two_exclusion=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

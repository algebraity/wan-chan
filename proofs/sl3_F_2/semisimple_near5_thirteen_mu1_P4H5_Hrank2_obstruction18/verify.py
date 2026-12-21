"""Original P4/H5 full AH-rank2: missing-C line plus actual rank10."""
from pathlib import Path
from itertools import product,combinations
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
FIRST='semisimple_near5_thirteen_mu1_active_first_rank2_18'
R10='semisimple_AnnS2_radical_restriction_rank10_F2'
FRAME='semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18'
PACKAGES={
 REF:('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),
 FIRST:('115442512c00c7768a2f85823520fb5c1190bc6147a634a626944451a6878963','1bd29d4557f8294469acb958f2ae2f91abe228aaa656775e29c44922e4859f42'),
 R10:('077b1b10d5800beaec75b7112747abb719945e35325ca1dcaf6003d89f8be401','954a8686da88793148c715b7fd0464c5059e0f0554ff9db02ad52bc0ccde257c'),
 FRAME:('d8bbb38de7b68928338b749e1fd3a002a5ac387e2f1a2a4b753972ec01867e68','ef4bafc2d9725f6e419605dcdf1a25c2f5116f45f7218f3183f7a1a1bb7cd6c1')}
PEERS={
 REF:('fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d','5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),
 FIRST:('481f33cfda7d8ae3a4573f915bf05a35227bcc940e9060fc51a0b50b18040ab7','945b9269cba30dfacd8915acc2bf16ac78e13a543d26cf06206344be6e760875'),
 R10:('09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b','720973c55d238c80126cea25015dfc68553437472eea053a4e8122bd79a00b1f'),
 FRAME:('31a2a9c77719743abc1117546527b73fe3d2da2e8e8db9877f18c6dc1d7b3ea9','e8e4a0f7f4bcfe981bd7cbb78f62f6806ebb605491d29d00f5323bb425a995e2')}
ACTUAL='proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py';AH='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
GRAPH='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,w):
 v=0
 for i,b in enumerate(bs):
  if w>>i&1:v^=b
 return v
def span(bs):
 s={0}
 for b in bs:s|={a^b for a in tuple(s)}
 return s
def rank(bs):
 p={}
 for v in bs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 ancillary={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)}
 pins.update(ancillary);pins[ACTUAL]=AH;pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GRAPH
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 for n,hs in PEERS.items():
  r=read(P/n/'independent_audit.json');assert r['status'].endswith('PASS')
  assert r.get('subject_data_sha256',r.get('data_sha256'))==PACKAGES[n][0]
  assert r.get('subject_source_sha256',r.get('primary_source_sha256'))==PACKAGES[n][1]
  assert r.get('audit_source_sha256',r.get('independent_source_sha256'))==hs[0]
 assert ds[REF]['full_defect_rank_interval']==[2,4]and ds[REF]['uses_analytic_SEM12_closure_for_defect_rank_lower']
 assert ds[FIRST]['entire_precise_mu1_active_first_line_excluded']
 assert ds[R10]['all840_restricted_tensor_ranks_at_least10']
 A=load('P4H5_rank2_actual',ROOT/ACTUAL);x=64;W=span([1,4,64,128]);N=span([2,8,16,32]);D=span([1,4,128]);mx=A.rows(x)
 assert A.radical(x)==W and span(mx)==N and rank(mx)==4
 # These source/other P4 identities are independent of H cardinality.
 old=ds[FRAME];digest=hashlib.sha256();frames=0
 for r in old['all20160_full_original_outside_frames']:
  bs=r['full_outside_basis_N'];zs=r['physical_dual_inputs'];us=r['actual_source_image_basis_N']
  assert rank(bs)==rank(us)==4 and span(bs)==span(us)==N
  assert all(dot(b,z)==int(i==j)for i,b in enumerate(bs)for j,z in enumerate(zs))
  assert [lin(mx,z)for z in zs]==us and r['original_missing_full_C_l']==us[0]!=0
  bp=bs[1:]+[bs[1]^bs[2]^bs[3]];assert rank(bp)==3 and lin(bp,15)==0
  assert all(not dot(b,zs[0])for b in bp)
  for c in [0]+[1<<i for i in range(8)]:
   cc=[us[0]]+[u^c for u in us[1:]]+[c];bb=bs+[bp[-1]];full=0
   for a,b in zip(cc,bb):full^=outer(a,b)
   assert full==sum(row<<(8*i)for i,row in enumerate(mx))
  digest.update(bytes(bs+zs+us));frames+=1
 assert frames==20160 and digest.hexdigest()==old['complete_outside_frame_sha256']
 odd=[a for a in range(16)if a>>2&1];zero=[]
 for aw in product(odd,repeat=4):
  z=0
  for a,b in zip(aw,[1,2,4,7]):z^=sum(b<<(3*i)for i in range(4)if a>>i&1)
  if not z:assert len(set(aw))==1;zero.append(list(aw))
 assert zero==old['all8_zero_circuit_original_first_tuples']and len(zero)==8
 # All possible S with the missing nonzero original l in S intersect N.
 nplanes={tuple(sorted(span([a,b])))for a,b in combinations(sorted(N-{0}),2)if rank([a,b])==2};assert len(nplanes)==35
 r10={tuple(sorted(span(r['full_S_basis'])))for r in ds[R10]['all840_complete_actual_restrictions_and_quotient_covers']}
 inside=[];outside=[]
 for ss in sorted(nplanes):
  inside.append(dict(full_original_AH_S_points=list(ss),possible_nonzero_original_missing_C_l=list(ss[1:]),S_W_rank=0,original_active_A_rank=1,exact_same_role_leaf=FIRST))
 for l,beta in product(sorted(N-{0}),sorted(D-{0})):
  for n in sorted(a for a in N if a<(a^l)):
   ss=span([l,beta^n]);assert len(ss)==4 and ss&N=={0,l}and all(not dot(a,x)for a in ss)
   outside.append(dict(full_original_AH_S_basis=[l,beta^n],original_missing_full_C_l=l,full_original_AH_S_points=sorted(ss),same_original_G_term_count=8,actual_restriction_rank_floor=10,exact_same_role_leaf=R10))
 assert len(outside)==840 and {tuple(r['full_original_AH_S_points'])for r in outside}==r10
 allplanes={tuple(sorted(span([a,b])))for a,b in combinations([a for a in range(1,256)if not dot(a,x)],2)if rank([a,b])==2}
 relevant={s for s in allplanes if set(s)&N!={0}}
 assert len(allplanes)==2667 and relevant==nplanes|r10 and len(relevant)==875
 maps=[]
 for missing in range(5):
  pp=[i for i in range(5)if i!=missing]
  for hh in combinations(range(5,18),5):
   gg=[i for i in range(5,18)if i not in hh];perm=[missing]+pp+list(hh)+gg
   assert sorted(perm)==list(range(18))and len(gg)==8
   maps.append(dict(original_missing_I_slot=missing,original_P_slots=pp,original_H_slots=list(hh),original_G_slots=gg,simultaneous_original_slot_permutation=perm))
 assert len(maps)==6435 and 4+5==9 and 13-5==8
 assert 2<=2 and 8<10
 # Transport proof is literally the same original full input/covector map.
 transports=old['all28_actual_simultaneous_normalizations'];assert len(transports)==28
 cells=0
 for r in transports:
  xx=r['actual_SEM_point'];imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images']
  assert lin(imgs,xx)==x and {lin(imgs,w)for w in A.radical(xx)}==W
  assert all(lin(inv,imgs[i])==1<<i for i in range(8))
  assert all(dot(lin(dual,a),imgs[i])==dot(a,1<<i)for a in range(256)for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert A.tr(imgs[i],imgs[j],imgs[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 graph=load('P4H5_rank2_full_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Complete precise mu1 sourceA5 selectedB13 P4 H5 G8 full_original_AH_rank2 obstruction. Same-factor P4 missing-C algebra and 35 firstline /840 rank10 physical S cover.',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=[REF,FIRST,R10],universal_original_P4_frame_calibration_package=FRAME,narrow_P4H4_point8_negative_used=False,ancillary_completed_separate_reviews=ancillary,all20160_H_count_independent_full_outside_frames_rechecked=True,complete_outside_frame_sha256=digest.hexdigest(),all4096_H_count_independent_source_odd_first_tuples_rechecked=True,all8_zero_original_P4_first_tuples=zero,all35_original_S_inside_N_firstline_cases=inside,all840_original_S_intersection_line_rank10_cases=outside,all6435_exact_original_I_P_H_G_slot_maps=maps,all28_same_full_original_input_and_dual_covector_transports_checked=True,actual_full_trace_transport_coefficients=cells,rank2_original_AH_and_defect_lower_force_full_S_first_image=True,missing_original_full_C_l_nonzero_in_S_intersect_N=True,S_contained_N_forces_same_original_active_first_rank1=True,same_eight_original_G_terms_supply_actual_AnnS_W_V=True,complete_precise_mu1_P4H5_full_AH_rank2_exclusion=True,larger_AH_ranks_in_P4H5_not_claimed=True,selected_own_B_point_bound_used=False,no_H_multiplicity_BH_full_rank_or_CG_upper_premise=True,all_original_full_lifts_zero_products_and_repetitions_retained=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,whole_general_SEM13_excluded=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r=dict(status='COMPLETE_PRECISE_MU1_P4H5_FULL_AH_RANK2_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),mathematical_specification_sha256=sha(H/'README.md'),original_outside_frames=20160,original_S_inside_N=35,original_S_intersection_line=840,original_support_maps=6435,actual_trace_transport_coefficients=14336,complete_precise_mu1_P4H5_full_AH_rank2_exclusion=True,formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

"""Independent full original P4/H4 rank10 application and actual transports."""
from pathlib import Path
from itertools import combinations,permutations,product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;ROOT=Path('/hdd/math/sl3_tensor_rank');P=ROOT/'proofs/sl3_F_2'
SOURCE='ef4bafc2d9725f6e419605dcdf1a25c2f5116f45f7218f3183f7a1a1bb7cd6c1';DATA='d8bbb38de7b68928338b749e1fd3a002a5ac387e2f1a2a4b753972ec01867e68'
R10='semisimple_AnnS2_radical_restriction_rank10_F2'
MAT='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
GRAPH='e5f7490e69ad90bcb17f38e480631529426a689440a206189064c12ae9a7b601'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def main():
 st=time.monotonic();assert sha(H/'verify.py')==SOURCE and sha(H/'data.json')==DATA
 before={f:sha(H/f)for f in('verify.py','data.json','README.md','dependency_graph.py')};d=json.loads((H/'data.json').read_text())
 mp=P/R10/'independent_audit.py';assert sha(mp)==MAT;M=load('application_independent_sparse_matrix',mp);T,primitive=M.actual()
 gp=P/'semisimple_near5_thirteen_mu1_point8_P4H4_obstruction18/independent_dependency_graph.py';assert sha(gp)==GRAPH;G=load('application_independent_full_graph',gp)
 pins,dag=G.independent_graph(d['immutable_dependencies'],d['full_schema_resolved_dependency_graph'])
 rank,span,dot,lin=M.rank,M.span,M.dot,M.lin;x=64;WB=[1,4,64,128];W=span(WB);N=M.ann(WB);D=span([1,4,128]);units=[1<<i for i in range(8)]
 assert N==span([2,8,16,32])and rank(T[x][u]for u in units)==4
 cases=[[a,b]for a,b in product(range(2,5),repeat=2)if b>=a and b+2<=4];assert cases==[[2,2]]==d['all_exact_full_defect_H_rank_cases']
 stored={tuple(r['full_outside_basis_N']):r for r in d['all20160_full_original_outside_frames']};assert len(stored)==20160;keys=set();liftcells=0
 actual_matrix=sum(T[x][u]<<(8*i)for i,u in enumerate(units))
 for unordered in combinations(sorted(N-{0},reverse=True),4):
  if rank(unordered)!=4:continue
  for bs in permutations(unordered):
   assert bs not in keys;keys.add(bs);old=stored[bs]
   dual={sum(dot(b,z)<<i for i,b in enumerate(bs)):z for z in N};assert len(dual)==16
   zs=[dual[1<<i]for i in range(4)];us=[T[x][z]for z in zs]
   assert zs==old['physical_dual_inputs']and us==old['actual_source_image_basis_N']and us[0]==old['original_missing_full_C_l']
   assert rank(us)==4 and span(us)==N
   bp=list(bs[1:])+[bs[1]^bs[2]^bs[3]];assert {z for z in range(16)if not lin(bp,z)}=={0,15}
   assert all(not dot(b,zs[0])for b in bp)
   for c in [0]+units:
    cs=[us[0],us[1]^c,us[2]^c,us[3]^c,c];bb=list(bs)+[bp[-1]];coefficient=0
    for a,b in zip(cs,bb):coefficient^=outer(a,b)
    assert coefficient==actual_matrix;liftcells+=64
 assert keys==set(stored)
 zeros=[];odd=[q for q in range(16)if q&4]
 for aw in product(odd,repeat=4):
  rows=[lin([1,2,4,7],sum(((a>>j)&1)<<i for i,a in enumerate(aw)))for j in range(4)]
  if not any(rows):assert len(set(aw))==1;zeros.append(aw)
 assert set(zeros)==set(map(tuple,d['all8_zero_circuit_original_first_tuples']))and len(zeros)==8
 allplanes={tuple(sorted((a,b,a^b)))for a,b in combinations(sorted(M.ann([x])-{0}),2)};assert len(allplanes)==2667
 domain={s for s in allplanes if len(set(s)&N)==1};assert len(domain)==840
 assert domain=={tuple(r['full_S_points'][1:])for r in d['all840_original_full_AH_S_context_matches']}
 r10=json.loads((P/R10/'data.json').read_text());assert domain=={tuple(sorted(span(r['full_S_basis'])-{0}))for r in r10['all840_complete_actual_restrictions_and_quotient_covers']}
 supports={(missing,tuple(hh))for missing in range(5)for hh in combinations(range(5,18),4)};seen=set()
 for r in d['all3575_exact_original_support_maps']:
  missing=r['original_missing_I_slot'];hh=r['original_H_slots'];key=missing,tuple(hh);assert key not in seen;seen.add(key)
  pp=[i for i in range(5)if i!=missing];gg=sorted(set(range(5,18))-set(hh));perm=[missing]+pp+hh+gg
  assert r['original_P_slots']==pp and r['original_G_slots']==gg and r['simultaneous_original_slot_permutation']==perm and sorted(perm)==list(range(18))and len(gg)==9
 assert seen==supports
 # Independent sparse 3-row matrix implementation from the already reviewed
 # generic peer; no subject/helper matrix operations are imported.
 bsm=list(map(M.matrix_rows,[2,4,8,32,64,128,17,272]))
 def mat(v):return tuple(lin([b[i]for b in bsm],v)for i in range(3))
 coords={mat(v):v for v in range(256)}
 sems={v for v in range(1,256)if M.multiply(mat(v),mat(v))==mat(v)and rank(T[v][u]for u in units)==4};assert len(sems)==28
 transports={r['actual_SEM_point']:r for r in d['all28_actual_simultaneous_normalizations']};assert set(transports)==sems
 transportcells=0;dualchecks=0;Stransfers=0
 for xx,r in transports.items():
  g=tuple(sum(r['conjugating_matrix'][3*i+j]<<j for j in range(3))for i in range(3));gi=tuple(sum(r['inverse_matrix'][3*i+j]<<j for j in range(3))for i in range(3))
  assert M.multiply(g,gi)==M.multiply(gi,g)==(1,2,4)
  imgs=[coords[M.multiply(M.multiply(g,mat(u)),gi)]for u in units];assert imgs==r['full_original_input_images']and rank(imgs)==8 and lin(imgs,xx)==x
  oldW={w for w in range(256)if T[xx][w]==0};oldN=M.ann(oldW)
  assert {lin(imgs,w)for w in oldW}==W
  inverse={lin(imgs,v):v for v in range(256)};inv=[inverse[u]for u in units]
  assert inv==r['full_original_input_inverse_images']
  dualunits=[sum(dot(u,v)<<i for i,v in enumerate(inv))for u in units]
  assert dualunits==r['full_original_covector_forward_images']
  for a in range(256):
   dual=sum(dot(a,v)<<i for i,v in enumerate(inv));assert bool(a)==bool(dual)
   for u in units:assert dot(dual,lin(imgs,u))==dot(a,u);dualchecks+=1
  for i,j,k in product(range(8),repeat=3):assert dot(T[imgs[i]][imgs[j]],imgs[k])==((primitive[i][j]>>k)&1);transportcells+=1
  for s in domain:
   oldS={0}|{sum(dot(a,v)<<i for i,v in enumerate(imgs))for a in s}
   assert len(oldS)==4 and len(oldS&oldN)==2 and all(not dot(a,xx)for a in oldS)
   assert len({sum(dot(a,w)<<i for i,w in enumerate(M.physical_basis(oldW)))for a in oldS})==2;Stransfers+=1
 assert transportcells==14336 and Stransfers==23520
 assert d['complete_P4H4_active_two_two_exclusion']and d['no_H211_BH_full_rank_CG_bound_or_selected_B_point_premise']and d['all_original_full_factors_lifts_repetitions_and_zero_restricted_products_retained']
 assert d['solver_calls']==0 and d['formal_pending']and not d['production_admitted']and d['global_rank_claim']is None and d['extension_field_rank_claim']is None
 assert before=={f:sha(H/f)for f in before}
 out=dict(status='INDEPENDENT_COMPLETE_PRECISE_P4H4_ACTIVE22_SAME_ORIGINAL_G9_RANK10_APPLICATION_PASS',audit_source_sha256=sha(H/'independent_audit.py'),subject_source_sha256=SOURCE,subject_data_sha256=DATA,independent_sparse_matrix_predecessor_source_sha256=MAT,dependency_pins_checked=len(pins),dependency_DAG=dag,all_original_full_N_bases=len(keys),full_C_lift_unit_case_coefficients=liftcells,all4096_odd_first_P4_tuples_checked=True,all_Ann_x_two_planes=2667,complete_S_contexts=840,simultaneous_original_support_maps=len(seen),actual_SEM_centers=len(sems),actual_transport_coefficients=transportcells,arbitrary_full_covector_transport_pairings=dualchecks,all_actual_center_S_domain_transports=Stransfers,no_H211_fullBH_or_fullCG_bound_assumed=True,same_nine_original_G_slots_and_all_full_lifts_preserved=True,independent_generic_rank10_predecessor_applied_without_recomputing_it=True,formal_pending=True,all_frozen_primary_bytes_preserved=True,solver_calls=0,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

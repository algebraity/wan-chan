"""Unified original P4/P5 H5/full-AH3 J7 obstruction, including missing-slot lifts."""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
REF='semisimple_near5_thirteen_nonzero_relation_refinements18'
FRAME='semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18'
PACKAGES={REF:('849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861','6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317'),FRAME:('d8bbb38de7b68928338b749e1fd3a002a5ac387e2f1a2a4b753972ec01867e68','ef4bafc2d9725f6e419605dcdf1a25c2f5116f45f7218f3183f7a1a1bb7cd6c1')}
PEERS={REF:('fcf3d74857766f39482c9e85de5108a03dc6e90c838c6f7d1ecd46d613edf49d','5a59be2c95902f90e0b6d2dfc88abfaa5f43c6525f48fb5ae45857a1a068edb0'),FRAME:('31a2a9c77719743abc1117546527b73fe3d2da2e8e8db9877f18c6dc1d7b3ea9','e8e4a0f7f4bcfe981bd7cbb78f62f6806ebb605491d29d00f5323bb425a995e2')}
GRAPH='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def outer(a,b):return sum(b<<(8*i)for i in range(8)if a>>i&1)
def limbs(v):return ' '.join(str(v>>(64*i)&((1<<64)-1))for i in range(4))
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 ancillary={str((P/n/f).relative_to(ROOT)):h for n,hs in PEERS.items()for f,h in zip(('independent_audit.py','independent_audit.json'),hs)};pins.update(ancillary)
 for f in('geometry.py','original_basis_cover.cpp'):pins[str((H/f).relative_to(ROOT))]=sha(H/f)
 pins[str((H/'dependency_graph.py').relative_to(ROOT))]=GRAPH
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 F=load('H5_J7_original_geometry',H/'geometry.py');M=F.M;pins[F.ACTUAL]=F.ACTUAL_SHA
 ds={n:read(P/n/'data.json')for n in PACKAGES}
 for n,hs in PEERS.items():
  r=read(P/n/'independent_audit.json');assert r['status'].endswith('PASS')
  assert r.get('subject_data_sha256',r.get('data_sha256'))==PACKAGES[n][0]
  assert r.get('subject_source_sha256',r.get('primary_source_sha256'))==PACKAGES[n][1]
  assert r.get('audit_source_sha256',r.get('independent_source_sha256'))==hs[0]
 assert ds[REF]['full_defect_rank_interval']==[2,4]
 T,_=M.actual();N=M.span(F.NB);W=M.span(F.WB);units=F.UNITS
 assert M.ann(W)==N and M.rank([T[a][64]for a in units])==4
 assert all(M.dot(T[a][b],c)==M.dot(T[b][c],a)==M.dot(T[c][a],b)for a,b,c in product(units,repeat=3))
 # Full outside source formulas for BOTH original P4 and P5, every frame.
 matrix=sum(T[a][64]<<(8*i)for i,a in enumerate(units));framecount=0;sourcechecks=0
 for frame in ds[FRAME]['all20160_full_original_outside_frames']:
  bs=frame['full_outside_basis_N'];zs=frame['physical_dual_inputs'];us=frame['actual_source_image_basis_N']
  assert len(M.reduced(bs))==4 and M.span(bs)==M.span(us)==N
  assert all(M.dot(b,z)==int(i==j)for i,b in enumerate(bs)for j,z in enumerate(zs))
  assert us==[T[64][z]for z in zs]
  for p in(4,5):
   last=M.lin(bs,14 if p==4 else 15);bb=bs+[last]
   assert len(M.reduced(bb))==4 and [v for v in range(1,32)if M.lin(bb,v)==0]==[30 if p==4 else 31]
   for c in[0]+units:
    cc=([us[0]]+[u^c for u in us[1:]]+[c])if p==4 else([u^c for u in us]+[c]);mm=0
    for a,b in zip(cc,bb):mm^=outer(a,b)
    assert mm==matrix;sourcechecks+=1
  framecount+=1
 assert framecount==20160 and sourcechecks==362880
 transports=ds[FRAME]['all28_actual_simultaneous_normalizations'];assert len(transports)==28;transportcells=0
 for r in transports:
  imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images'];xx=r['actual_SEM_point']
  assert M.lin(imgs,xx)==64 and all(M.lin(inv,imgs[i])==1<<i for i in range(8))
  assert all(M.dot(M.lin(dual,a),imgs[i])==M.dot(a,1<<i)for a in range(256)for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k);transportcells+=1
 assert transportcells==14336
 r1=sorted(sum(b<<(4*i)for i in range(4)if a>>i&1)for a in range(1,16)for b in range(1,16));assert len(r1)==len(set(r1))==225
 seen=set();contexts=[];spectrum=Counter();provided=[];covercounts=Counter();lower=[]
 for si,S in enumerate(F.planes3()):
  SS=M.span(S);key=tuple(sorted(SS));assert len(SS)==8 and key not in seen and all(not M.dot(a,64)for a in SS);seen.add(key)
  AS=M.ann(S);ab=M.physical_basis(AS,[64])[1:];assert len(ab)==4
  cols=[sum(M.dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(F.WB))for k in range(8)];J=list(M.reduced(cols));jr=len(J);inter=(len(SS&N)).bit_length()-1
  groups=defaultdict(list)
  for point in r1:groups[M.rem(point,J)].append(point)
  inside=groups.pop(0,[]);spectrum[(inter,jr)]+=1
  row=dict(actual_S3_index=si,full_original_AH_S_basis=S,N_intersection_dimension=inter,physical_AnnS_mod_x_basis=ab,all8_actual_full_third_slice_matrices=cols,actual_third_image_J_basis=J,actual_third_image_rank=jr,all_rankone_points_inside_J=inside)
  if jr!=7:
   lower.append(dict(actual_S3_index=si,full_S3_basis=S,actual_third_image_rank=jr,N_intersection_dimension=inter));contexts.append(row);continue
  assert M.rank(inside)<7
  row['positive_J_not_rankone_generated']=F.certificate(inside,J)
  occupied=[];accepted=[]
  for q,points in sorted(groups.items()):
   allpoints=inside+points;r=M.rank(allpoints);assert r<=8
   record=dict(nonzero_quotient_direction=q,all_rankone_points_in_quotient_coset=points,rankone_span_dimension=r)
   if r==8:
    pts=sorted(allpoints);idx=len(provided);pd=F.provided_data(row,pts)
    provided.append(dict(provided_space_index=idx,actual_S3_index=si,full_original_AH_S_basis=S,N_intersection_dimension=inter,nonzero_quotient_direction=q,complete_rankone_points=pts,original_eight_basis_domain=pd))
    record['accepted_provided_space_index']=idx;accepted.append(idx);covercounts['accepted_rankone_generated_8spaces']+=1
   else:
    record['positive_rankone_generation_failure']=F.certificate(allpoints,J+[q]);covercounts['positive_occupied_line_obstructions']+=1
   occupied.append(record)
  assert len(occupied)<=225 and len(groups)<=511
  row.update(all_occupied_nonzero_rankone_quotient_line_records=occupied,all511_nonzero_quotient_lines_covered=True,empty_quotient_line_count=511-len(occupied),empty_line_outside_rankone_count=0,all_rankone_generated_8space_indices=accepted)
  covercounts['rank7_S_contexts']+=1;covercounts['all_nonzero_quotient_lines']+=511;covercounts['empty_quotient_lines']+=511-len(occupied);covercounts['rank7_S_with_candidates']+=bool(accepted);contexts.append(row)
 assert len(contexts)==len(seen)==11811 and len(lower)==309
 assert covercounts['rank7_S_contexts']==11502 and covercounts['rank7_S_with_candidates']==426 and len(provided)==822
 target=sum(T[a][b]<<(32*i+8*j)for i,a in enumerate(units)for j,b in enumerate(F.NB));uniform=[];remaining=[];payload=[];pointcensus=Counter()
 for p in provided:
  idx=p['provided_space_index'];row=contexts[p['actual_S3_index']];S=row['full_original_AH_S_basis'];base,lb=F.fixed_columns(T,S);assert len(lb)==p['N_intersection_dimension']<=2
  piv={}
  for v in base:F.add(piv,v)
  pd=p['original_eight_basis_domain'];codes=pd['rankone_point_coordinate_words'];aa=pd['one_zero_S_original_first_lift'];readouts=pd['all256_full_original_C_dual_readouts'];universal=dict(piv);pairs=0;duals=0
  for ell in range(1,256):
   zero=[z for z in codes if not M.dot(z,ell)]
   if M.rank(zero)!=7:continue
   duals+=1;c=readouts[ell]
   for a,z in zip(aa,codes):
    if not M.dot(z,ell):continue
    pairs+=1
    for v in F.ac_columns(a,c):F.add(universal,v)
  pointcensus[len(codes)]+=1;p['all_complete_dual_hyperplane_count']=duals;p['all_possible_original_A_C_basis_pairs']=pairs;p['full_fixed_generator_count']=len(base);p['original_S_N_intersection_basis']=lb
  if F.reduce(universal,target):
   f=F.witness(universal,target);assert M.dot(f,target)==1 and all(not M.dot(f,v)for v in base)
   for ell in range(1,256):
    if M.rank([z for z in codes if not M.dot(z,ell)])!=7:continue
    for a,z in zip(aa,codes):
     if M.dot(z,ell):assert all(not M.dot(f,v)for v in F.ac_columns(a,readouts[ell]))
   rec=dict(provided_space_index=idx,positive_full_N_functional=f,uniform_all_possible_basis_generator_span_rank=len(universal));uniform.append(rec);p['uniform_all_basis_positive_functional']=f
  else:
   remaining.append(idx);p['requires_complete_eight_subset_cover']=True
   payload.append(f'{idx} {len(codes)} {len(base)}');payload.append(limbs(target));payload.extend(limbs(v)for v in base);payload.extend(f'{z} {a}'for z,a in zip(codes,aa));payload.append(' '.join(map(str,readouts)))
 assert len(uniform)==384 and len(remaining)==438
 cpp=H/'original_basis_cover.cpp'
 with tempfile.TemporaryDirectory(prefix='sl3_H5_full_original_basis_')as td:
  exe=Path(td)/'cover';subprocess.run(['g++','-O3','-march=native','-std=c++17',str(cpp),'-o',str(exe)],capture_output=True,text=True,check=True)
  run=subprocess.run([str(exe)],input='438\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,check=True,timeout=1800)
 records=[json.loads(line)for line in run.stdout.splitlines()];assert len(records)==439 and [r['provided_space_index']for r in records[:-1]]==remaining
 totals=records[-1];assert totals['all_original_eight_subsets']==8161329 and totals['dependent_subsets']==7486143 and totals['positive_original_bases']==675186,totals
 assert totals['checked_cached_positive_functionals']>0
 # Each stored cached mask also directly annihilates the exact broad
 # original fixed columns. Every actual factor-pair use was checked in C++.
 for rec in records[:-1]:
  p=provided[rec['provided_space_index']];base,_=F.fixed_columns(T,p['full_original_AH_S_basis'])
  for limbs4 in rec['positive_full_N_cached_functionals_words64']:
   f=sum(v<<(64*i)for i,v in enumerate(limbs4));assert M.dot(f,target)and all(not M.dot(f,v)for v in base)
 graph=load('H5_J7_complete_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Precise mu1 P4 orP5 /H5 /G8 with same original full_AH rank3 and actual AnnS_W_V third-image rank7 is impossible. Exact P4 missing-slot lifts retained by broad V_N_(S_intersect_N).',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,mathematical_predecessor_packages=[REF],universal_original_frame_calibration_package=FRAME,narrow_point8_P4H4_negative_used=False,ancillary_completed_separate_reviews=ancillary,all20160_full_P4_P5_source_frames_rechecked=True,complete_literal_full_source_matrix_checks=sourcechecks,all28_original_full_input_covector_transports_checked=True,actual_full_trace_transport_coefficients=transportcells,all11811_actual_S3_restrictions_and_complete_rank7_quotient_covers=contexts,complete_S3_spectrum={str(k):v for k,v in spectrum.items()},complete_rank7_quotient_cover_census=dict(covercounts),all225_nonzero_rankone_matrices=r1,all822_complete_original_provided_pair_domains=provided,provided_rankone_point_census={str(k):v for k,v in pointcensus.items()},all384_uniform_all_basis_positive_full_N_functionals=uniform,all438_complete_original_eight_basis_streams=records[:-1],complete_original_eight_basis_census=totals,all309_lower_J_rank_contexts_separate=lower,both_original_P4_P5_outside_expansions_retained=True,extra_missing_slot_V_N_S_intersect_N_generators_included=True,all_original_first_S_shifts_absorbed_without_loss=True,all32_original_G_middle_N_bits_free=True,all_original_CG_full_coordinates_uniquely_read_from_same_actual_tensor=True,live_point_paired_slack_transfer_or_selected_own_weight_filter_used=False,complete_precise_mu1_P4_P5_H5_full_AH3_J7_exclusion=True,lower_J_contexts_excluded=False,whole_P4H5_or_P5H5_excluded=False,all_original_full_factors_lifts_zero_products_and_repetitions_retained_until_forced_independence=True,full_schema_resolved_dependency_graph=graph,JSON_vertices_include_ancillary_provenance=True,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 r=dict(status='COMPLETE_PRECISE_MU1_P4_P5_H5_FULL_AH3_J7_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),all_actual_S3_contexts=11811,actual_J7_contexts=11502,provided_pair8_spaces=822,uniform_all_basis_negatives=384,complete_original_eight_basis_census=d['complete_original_eight_basis_census'],formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(r,preflight_only=True),indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r['data_sha256']=sha(H/'data.json')
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

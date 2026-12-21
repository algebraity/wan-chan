"""Lower-image H6 obstruction with the explicit independent-G7 hypothesis."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
BASE=H.parent/'semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def limbs(v):return ' '.join(str(v>>(64*i)&((1<<64)-1))for i in range(4))
def kernel_image(M,T,K):
 kb=M.physical(K,[64]);labels=[(a,q)for a in M.UNITS for q in kb]
 rows=[sum(M.dot(T[a][w],q)<<j for j,w in enumerate(M.WB))for a,q in labels]
 return kb,labels,rows
def minor(M,labels,rows):
 chosen=[];ids=[]
 for i,v in enumerate(rows):
  if M.rank(chosen+[v])>len(chosen):chosen.append(v);ids.append(i)
  if len(chosen)==3:break
 assert len(chosen)==3
 columns=next(cs for cs in combinations(range(4),3)if M.rank([sum((r>>j&1)<<k for k,j in enumerate(cs))for r in chosen])==3)
 return dict(physical_first_third_labels=[list(labels[i])for i in ids],row_indices=ids,
  full_actual_middle_rows=chosen,three_middle_column_indices=list(columns))
def compute():
 pins=read(H/'input_pins.json')
 for f in ['input_pins.json','original_basis_cover.cpp','dependency_graph.py']:pins[str((H/f).relative_to(ROOT))]=sha(H/f)
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 F=load('H6_lowerJ_original_geometry',BASE/'geometry.py');M=F.M;T=F.T
 identity=load('H6_lowerJ_symbolic_outside_identity',BASE/'verify.py').source_identity(F)
 assert M.ann(M.span(M.WB))==M.span(M.NB)
 frame=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18/data.json')
 transports=frame['all28_actual_simultaneous_normalizations'];assert len(transports)==28;cells=0
 for r in transports:
  imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images']
  assert M.lin(imgs,r['actual_SEM_point'])==64 and all(M.lin(inv,imgs[i])==1<<i for i in range(8))
  assert all(M.dot(M.lin(dual,a),imgs[i])==M.dot(a,1<<i)for a in range(256)for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 r1=sorted(sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16));assert len(set(r1))==105
 target=sum(T[a][b]<<(32*i+8*j)for i,a in enumerate(M.UNITS)for j,b in enumerate(M.NB))
 seen=set();contexts=[];spectrum=Counter();provided=[];uniform=[];remaining=[];payload=[]
 common_negative=0;rank2=0;hasE=0;other=[];line_counts=Counter()
 for si,S in enumerate(F.planes4()):
  SS=M.span(S);key=tuple(sorted(SS));assert len(SS)==16 and key not in seen;seen.add(key)
  assert all(not M.dot(v,64)for v in SS)
  ab=M.physical(M.ann(S),[64])[1:];assert len(ab)==3
  cols=[sum(M.dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(M.WB))for k in range(8)]
  J=M.pivots(cols);jr=len(J);NI=M.rank(SS&M.span(M.NB));spectrum[(NI,jr)]+=1
  row=dict(actual_S4_index=si,full_original_AH_S_basis=S,N_intersection_dimension=NI,
    physical_AnnS_mod_x_basis=ab,all8_actual_full_third_slice_matrices=cols,actual_J_dimension=jr,actual_J_basis=list(J.values()))
  if jr==7:row['outside_lower_J_scope']=True;other.append(si);contexts.append(row);continue
  assert jr<=6
  Q=M.pivots(T[a][w]for a in ab for w in M.WB);assert len(Q)==jr
  K=M.ann(Q.values());kb,labels,mrows=kernel_image(M,T,K);mr=M.rank(mrows)
  row.update(full_actual_third_covector_Q_basis=list(Q.values()),full_Q_annihilator_K_basis=kb,
    all_actual_common_K_middle_rows=mrows,actual_common_K_middle_rank=mr)
  if mr>2:row['positive_common_K_three_minor']=minor(M,labels,mrows);common_negative+=1;contexts.append(row);continue
  assert mr==2 and jr==6;rank2+=1
  groups=defaultdict(list)
  for point in r1:groups[M.rem(J,point)].append(point)
  inside=groups.pop(0,[]);extensions=[];accepted=[]
  for q,pts in sorted(groups.items()):
   points=sorted(inside+pts);r=M.rank(points)
   er=dict(nonzero_quotient_direction=q,all_rankone_points_in_quotient_coset=pts,rankone_span_dimension=r)
   line_counts['occupied_lines']+=1
   if r!=7:
    er['positive_proper_rankone_span']=M.positive(points,list(J.values())+[q]);line_counts['positive_proper_span_lines']+=1;extensions.append(er);continue
   idx=len(provided);pd=F.provided(S,cols,points);base,L=F.fixed(S)
   assert M.span(pd['all128_full_original_C_readouts'])==M.span(Q.values())
   er['generated_E7_index']=idx;accepted.append(idx);extensions.append(er);line_counts['generated_E7']+=1
   rec=dict(generated_E7_index=idx,actual_S4_index=si,full_original_AH_S_basis=S,N_intersection_dimension=NI,
    nonzero_quotient_direction=q,complete_rankone_points=points,original_basis_domain=pd,full_CG_span_equals_actual_Q=True,
    original_S_N_intersection_basis=L,full_fixed_generator_count=len(base))
   universal=list(base);codes=pd['rankone_point_codes'];aa=pd['one_full_first_lift_per_rankone_point'];cc=pd['all128_full_original_C_readouts'];pairs=0
   for ell in range(1,128):
    if M.rank([z for z in codes if not M.dot(z,ell)])!=6:continue
    for a,z in zip(aa,codes):
     if M.dot(z,ell):universal.extend(F.ac(a,cc[ell]));pairs+=1
   rec['all_possible_original_basis_first_third_pairs']=pairs
   if M.rem(M.pivots(universal),target):rec['uniform_positive_full_middle_N_functional']=M.positive(universal,[target])[0];uniform.append(idx)
   else:
    remaining.append(idx);payload.append(f'{idx} {len(points)} {len(base)}');payload.append(limbs(target))
    payload.extend(limbs(v)for v in base);payload.extend(f'{z} {a}'for z,a in zip(codes,aa));payload.append(' '.join(map(str,cc)))
   provided.append(rec)
  row.update(complete_rankone_points_inside_J=inside,all_occupied_quotient_line_extensions=extensions,
    all63_nonzero_quotient_directions_covered=True,empty_quotient_directions=63-len(groups),all_generated_E7_indices=accepted)
  hasE+=bool(accepted);contexts.append(row)
 assert len(contexts)==len(seen)==11811 and len(other)==9990
 assert common_negative==873 and rank2==948 and hasE==729
 assert len(provided)==6021 and len(uniform)==5739 and len(remaining)==282
 with tempfile.TemporaryDirectory(prefix='sl3_H6_lowerJ_independent_G7_')as td:
  exe=Path(td)/'cover';subprocess.run(['g++','-O3','-std=c++17',str(H/'original_basis_cover.cpp'),'-o',str(exe)],capture_output=True,text=True,check=True)
  p=subprocess.run([str(exe)],input='282\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,check=True,timeout=600)
 records=[json.loads(l)for l in p.stdout.splitlines()];assert len(records)==283 and [r['context']for r in records[:-1]]==remaining
 totals=records[-1];assert totals==dict(complete_contexts=282,all_seven_subsets=4840974,dependent=3743694,
  positive_fullN_bases=1085490,relaxation_survivors=11790,fully_negative_contexts=240)
 controls=[]
 for record in records[:-1]:
  rec=provided[record['context']];base,L=F.fixed(rec['full_original_AH_S_basis'])
  for ww in record['positive_full_N_cached_functionals_words64']:
   f=sum(v<<(64*i)for i,v in enumerate(ww));assert M.dot(f,target)and all(not M.dot(f,v)for v in base)
  assert len(record['all_surviving_original_bases'])==record['relaxation_survivors']
  for choice in record['all_surviving_original_bases']:
   controls.append(dict(generated_E7_index=record['context'],
    **F.middle_planes(rec['full_original_AH_S_basis'],rec['complete_rankone_points'],rec['original_basis_domain'],choice)))
 assert len(controls)==11790 and len({c['generated_E7_index']for c in controls})==42
 assert sum(len(c['all35_same_original_H_middle_plane_obstructions'])for c in controls)==412650
 graph=load('H6_lowerJ_full_graph',H/'dependency_graph.py').compute(pins)
 assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 return dict(scope='Precise mu1 H6/fullAH4/actualJdimension<=6 impossible under explicit independence of all7 original G provided first-middle products',
  source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,
  mathematical_predecessors=['semisimple_near5_thirteen_nonzero_relation_refinements18'],
  rank7_package_used_only_for_generic_geometry_and_full_outside_identity=True,rank7_or_H5_negative_premise_used=False,
  general_full_outside_identity=identity,all28_actual_full_transports=transports,literal_trace_transport_cells=cells,
  all11811_actual_S4_domains=contexts,complete_actual_S4_spectrum={str(k):v for k,v in spectrum.items()},
  all873_positive_common_K_middle_rank3_cases=common_negative,all948_J6_middle_rank2_domains=rank2,
  all63_direction_extension_cover_census=dict(line_counts),all105_actual_nonzero_rankone_matrices=r1,
  all6021_original_provided_E7_domains=provided,all5739_uniform_all_basis_fullN_negatives=uniform,
  all282_complete_original_seven_subset_streams=records[:-1],complete_original_basis_census=totals,
  all11790_original_basis_controls_and_412650_same_H_middle_plane_negatives=controls,
  explicit_original_G7_independence_hypothesis=True,dependent_original_G_cases_excluded=False,
  all_original_full_lifts_zero_readouts_and_every_P_support_retained=True,
  rank7_S4_domains_outside_scope=other,full_schema_resolved_dependency_graph=graph,
  formal_pending=True,production_admitted=False,whole_H6_excluded=False,
  global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 r=dict(status='COMPLETE_PRECISE_MU1_H6_AH4_J_LE6_EXPLICIT_INDEPENDENT_G7_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),
  mathematical_specification_sha256=sha(H/'README.md'),actual_S4_domains=11811,lower_J_domains=1821,
  common_K_negative_contexts=873,J6_middle_rank2_contexts=948,provided_E7_spaces=6021,
  uniform_fullN_spaces=5739,complete_original_basis_census=d['complete_original_basis_census'],
  same_H_middle_plane_negatives=412650,explicit_independence_hypothesis=True,
  formal_pending=True,production_admitted=False,whole_H6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(r,preflight_only=True),indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r['data_sha256']=sha(H/'data.json')
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

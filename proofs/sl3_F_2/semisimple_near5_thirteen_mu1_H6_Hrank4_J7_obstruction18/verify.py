"""Complete original H6/AH4/J7 obstruction, all outside circuit supports."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def limbs(v):return ' '.join(str(v>>(64*i)&((1<<64)-1))for i in range(4))
def source_identity(F):
 # Each coefficient is a full512-cell tensor. Distinct Boolean variables
 # represent arbitrary full a,c,d_j and each missing original A_j.
 M=F.M;T=F.T;bs=M.NB;us=[T[64][z]for z in bs]
 def plus(a,b):
  d=dict(a)
  for k,v in b.items():d[k]=d.get(k,0)^v
  return {k:v for k,v in d.items()if v}
 def const(v):return {0:v}if v else{}
 def tensor(a,b,c):return sum(c<<(64*i+8*j)for i in range(8)if a>>i&1 for j in range(8)if b>>j&1)
 total=0;counts=[]
 for p in range(16):
  index=0
  def variable():
   nonlocal index
   d={1<<(index+i):1<<i for i in range(8)};index+=8;return d
  a=variable();c=variable();ds=[];As=[]
  for j in range(4):
   if p>>j&1:
    dj=variable();aj=plus(plus(a,const(us[j])),dj)
   else:dj=const(us[j]);aj=variable()
   ds.append(dj);As.append(aj)
  poly={}
  def term(aa,b,cc):
   for ka,va in aa.items():
    for kc,vc in cc.items():
     key=ka|kc;poly[key]=poly.get(key,0)^tensor(va,b,vc)
  for j in range(4):term(As[j],bs[j],plus(const(us[j]),c if p>>j&1 else{}))
  term(a,M.lin(bs,p),c)
  for j in range(4):
   term(a,bs[j],const(us[j]));term(const(us[j]),bs[j],c)
   term(const(us[j]),bs[j],const(us[j]));term(ds[j],bs[j],plus(c,const(us[j])))
   if not(p>>j&1):term(plus(As[j],a),bs[j],const(us[j]))
  assert all(v==0 for v in poly.values());counts.append(len(poly));total+=len(poly)
 return dict(all16_original_nonzero_kernel_words_with_last_slot_active=True,
  arbitrary_full_covector_variables_per_word=48,all512_actual_tensor_coefficients_per_monomial=True,
  checked_symbolic_monomials=total,monomial_counts_by_original_word=counts)
def compute():
 pins=read(H/'input_pins.json')
 for f in ['input_pins.json','geometry.py','original_basis_cover.cpp','dependency_graph.py']:
  pins[str((H/f).relative_to(ROOT))]=sha(H/f)
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 F=load('H6_clean_original_geometry',H/'geometry.py');M=F.M;T=F.T
 assert all(M.dot(T[a][b],c)==M.dot(T[b][c],a)==M.dot(T[c][a],b)for a,b,c in product(M.UNITS,repeat=3))
 assert M.ann(M.span(M.WB))==M.span(M.NB)
 assert {v for v in range(256)if not T[64][v]}==M.span(M.WB)
 frame=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18/data.json')
 transports=frame['all28_actual_simultaneous_normalizations'];assert len(transports)==28
 cells=0
 for r in transports:
  imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images']
  assert M.lin(imgs,r['actual_SEM_point'])==64
  assert all(M.lin(inv,imgs[i])==1<<i for i in range(8))
  assert all(M.dot(M.lin(dual,a),imgs[i])==M.dot(a,1<<i)for a in range(256)for i in range(8))
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 identity=source_identity(F)
 r1=sorted(sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16));assert len(set(r1))==105
 target=sum(T[a][b]<<(32*i+8*j)for i,a in enumerate(M.UNITS)for j,b in enumerate(M.NB))
 seen=set();contexts=[];provided=[];spectrum=Counter();payload=[];remaining=[];uniform=[];lower=[];proper=0
 coefficients=0
 for si,S in enumerate(F.planes4()):
  SS=M.span(S);key=tuple(sorted(SS));assert key not in seen and len(SS)==16;seen.add(key)
  assert all(not M.dot(v,64)for v in SS)
  ab=M.physical(M.ann(S),[64])[1:];assert len(ab)==3
  cols=[sum(M.dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(M.WB))for k in range(8)]
  coefficients+=96;J=M.pivots(cols);jr=len(J);NI=M.rank(SS&M.span(M.NB));spectrum[(NI,jr)]+=1
  row=dict(actual_S4_index=si,full_original_AH_S_basis=S,N_intersection_dimension=NI,
    physical_AnnS_mod_x_basis=ab,all8_actual_full_third_slice_matrices=cols,
    actual_J_dimension=jr,actual_J_basis=list(J.values()))
  if jr!=7:lower.append(si);contexts.append(row);continue
  points=[p for p in r1 if not M.rem(J,p)];row['complete_rankone_points_inside_J']=points
  if M.rank(points)<7:
   row['positive_actual_J_not_rankone_generated']=M.positive(points,list(J.values()));proper+=1
   contexts.append(row);continue
  idx=len(provided);pd=F.provided(S,cols,points);base,L=F.fixed(S)
  row['generated_J7_index']=idx;contexts.append(row)
  rec=dict(generated_J7_index=idx,actual_S4_index=si,full_original_AH_S_basis=S,
   N_intersection_dimension=NI,complete_rankone_points=points,original_basis_domain=pd,
   original_S_N_intersection_basis=L,full_fixed_generator_count=len(base))
  universal=list(base);pairs=0;codes=pd['rankone_point_codes'];aa=pd['one_full_first_lift_per_rankone_point'];cc=pd['all128_full_original_C_readouts']
  for ell in range(1,128):
   if M.rank([z for z in codes if not M.dot(z,ell)])!=6:continue
   for a,z in zip(aa,codes):
    if M.dot(z,ell):universal.extend(F.ac(a,cc[ell]));pairs+=1
  rec['all_possible_original_basis_first_third_pairs']=pairs
  if M.rem(M.pivots(universal),target):
   cert=M.positive(universal,[target]);rec['uniform_positive_full_middle_N_functional']=cert[0]
   uniform.append(idx)
  else:
   remaining.append(idx);payload.append(f'{idx} {len(points)} {len(base)}');payload.append(limbs(target))
   payload.extend(limbs(v)for v in base);payload.extend(f'{z} {a}'for z,a in zip(codes,aa));payload.append(' '.join(map(str,cc)))
  provided.append(rec)
 assert len(contexts)==len(seen)==11811 and len(lower)==1821 and proper==9351 and len(provided)==639
 assert len(uniform)==58 and len(remaining)==581
 with tempfile.TemporaryDirectory(prefix='sl3_H6_original_G7_')as td:
  exe=Path(td)/'cover';subprocess.run(['g++','-O3','-std=c++17',str(H/'original_basis_cover.cpp'),'-o',str(exe)],capture_output=True,text=True,check=True)
  p=subprocess.run([str(exe)],input='581\n'+'\n'.join(payload)+'\n',capture_output=True,text=True,check=True,timeout=600)
 records=[json.loads(l)for l in p.stdout.splitlines()];assert len(records)==582
 assert [r['context']for r in records[:-1]]==remaining
 totals=records[-1]
 assert totals==dict(complete_contexts=581,all_seven_subsets=4804464,dependent=3892989,
   positive_fullN_bases=910071,relaxation_survivors=1404,fully_negative_contexts=539)
 controls=[]
 for record in records[:-1]:
  rec=provided[record['context']];base,L=F.fixed(rec['full_original_AH_S_basis'])
  for ww in record['positive_full_N_cached_functionals_words64']:
   f=sum(v<<(64*i)for i,v in enumerate(ww));assert M.dot(f,target)and all(not M.dot(f,v)for v in base)
  assert len(record['all_surviving_original_bases'])==record['relaxation_survivors']
  for choice in record['all_surviving_original_bases']:
   controls.append(dict(generated_J7_index=record['context'],
    **F.middle_planes(rec['full_original_AH_S_basis'],rec['complete_rankone_points'],rec['original_basis_domain'],choice)))
 assert len(controls)==1404
 assert len({c['generated_J7_index']for c in controls})==42
 assert sum(len(c['all35_same_original_H_middle_plane_obstructions'])for c in controls)==49140
 graph=load('H6_complete_dependency_graph',H/'dependency_graph.py').compute(pins)
 assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 return dict(scope='Precise mu1 H6/G7/fullAHrank4 actual AnnS_W_V third-image dimension7 impossible for every original P support',
  source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,
  mathematical_predecessors=['semisimple_near5_thirteen_nonzero_relation_refinements18'],
  frame_package_used_only_for_actual_transports=True,no_H4_or_H5_negative_premise_used=True,
  full_original_outside_identity=identity,all28_actual_full_input_and_dual_covector_transports=transports,
  literal_trace_transport_coefficients=cells,all11811_actual_S4_domains=contexts,
  complete_actual_S4_spectrum={str(k):v for k,v in spectrum.items()},actual_restriction_coefficients=coefficients,
  all105_actual_nonzero_rankone_matrices=r1,all9351_actual_J7_not_generated=proper,
  all639_rankone_generated_J7_domains=provided,all58_uniform_original_basis_negatives=uniform,
  all581_complete_original_seven_subset_streams=records[:-1],complete_original_basis_census=totals,
  all1404_surviving_original_bases_and_49140_middle_plane_negatives=controls,
  all1821_other_J_dimension_S4_domains_separate=lower,complete_H6_AH4_J7_exclusion=True,
  all_original_P_supports_full_lifts_and_zero_repeated_products_retained=True,
  same_original_H_middle_plane_and_G_first_shifts_kept=True,
  full_schema_resolved_dependency_graph=graph,formal_pending=True,production_admitted=False,
  whole_H6_excluded=False,whole_mu1_excluded=False,global_rank_claim=None,
  extension_field_rank_claim=None,global_certified_interval=[18,19])
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 r=dict(status='COMPLETE_PRECISE_MU1_H6_FULL_AH4_J7_ORIGINAL_FACTOR_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),
  mathematical_specification_sha256=sha(H/'README.md'),actual_S4_domains=11811,actual_J7_domains=9990,
  proper_span_J7_negatives=9351,generated_J7_domains=639,uniform_fullN_negatives=58,
  complete_original_basis_census=d['complete_original_basis_census'],same_H_middle_plane_negatives=49140,
  formal_pending=True,production_admitted=False,whole_H6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(r,preflight_only=True),indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r['data_sha256']=sha(H/'data.json')
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

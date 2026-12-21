"""Complete dependent-product H6 proof, preserving the full hidden C covector."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,subprocess,tempfile,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
BASE=H.parent/'semisimple_near5_thirteen_mu1_H6_Hrank4_J7_obstruction18'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def subspaces(M,axes,dimension):
 for ps in combinations(range(len(axes)),dimension):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p+1,len(axes))if j not in ps]
  for word in range(1<<len(free)):
   rows=[1<<p for p in ps]
   for k,(i,j)in enumerate(free):
    if word>>k&1:rows[i]|=1<<j
   yield [M.lin(axes,v)for v in rows]
def positive_three_minor(M,rows,labels):
 chosen=[];indices=[]
 for i,v in enumerate(rows):
  if M.rank(chosen+[v])>len(chosen):chosen.append(v);indices.append(i)
  if len(chosen)==3:break
 assert len(chosen)==3
 cols=next(c for c in combinations(range(4),3)if M.rank([sum((v>>j&1)<<k for k,j in enumerate(c))for v in chosen])==3)
 return dict(row_indices=indices,full_actual_middle_rows=chosen,
  physical_first_third_labels=[list(labels[i])for i in indices],middle_column_indices=list(cols))
def e6_domain(F,S,cols,points,j,q,si):
 M=F.M;T=F.T;points=sorted(points);basis=[]
 for v in points:
  if M.rank(basis+[v])>len(basis):basis.append(v)
 assert len(basis)==6;solve=F.codec(basis);codes=[solve(v)for v in points];words=[solve(v)for v in cols]
 readouts=[sum(M.dot(v,e)<<k for k,v in enumerate(words))for e in range(64)]
 assert all(not(c&64)for c in readouts)
 ab=M.physical(M.ann(S),[64])[1:];full=M.physical(range(256),[64]+ab)
 inv={sum(M.dot(v,u)<<i for i,u in enumerate(full)):v for v in range(256)}
 aa=[inv[F.factor(v)[0]<<1]for v in points];bb=[F.factor(v)[1]for v in points]
 assert all(not M.dot(a,64)for a in aa)
 # The chosen full section is linear in the actual three first coordinates.
 section={a:inv[a<<1]for a in range(8)}
 assert all(section[a^b]==section[a]^section[b]for a,b in product(range(8),repeat=2))
 dual=[min(u for u in range(256)if sum(M.dot(a,u)<<i for i,a in enumerate(S))==1<<k)for k in range(4)]
 cartans=[[64,128],[64,129],[64,132]]
 targets=[sum(T[u][v]<<(16*i+8*k)for i,u in enumerate(dual)for k,v in enumerate(E))for E in cartans]
 ev=[sum(M.dot(a,u)<<i for i,u in enumerate(dual))for a in aa]
 return dict(actual_S4_index=si,S=S,NI=M.rank(M.span(S)&M.span(M.NB)),actual_J_dimension=j,
  E6_quotient_direction=q,complete_rankone_points=points,rankone_coordinate_basis=basis,
  codes=codes,all8_actual_slice_readout_words=words,full_first_lifts=aa,middle_W_columns=bb,
  full_first_lift_S_dual_evaluations=ev,all64_full_C_readouts=readouts,
  physical_S_dual_inputs=dual,actual_middle_E_S_row_targets=targets)
def compute():
 pins=read(H/'input_pins.json')
 for f in ['input_pins.json','dependent_product_cover.cpp','dependency_graph.py']:pins[str((H/f).relative_to(ROOT))]=sha(H/f)
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 F=load('H6_dependent_actual_geometry',BASE/'geometry.py');M=F.M;T=F.T
 identity=load('H6_dependent_general_outside_identity',BASE/'verify.py').source_identity(F)
 r1=sorted(sum(b<<(4*i)for i in range(3)if a>>i&1)for a in range(1,8)for b in range(1,16));assert len(set(r1))==105
 seen=set();contexts=[];domains=[];census=Counter();prefix=Counter();kernel_cases=[]
 for si,S in enumerate(F.planes4()):
  SS=M.span(S);key=tuple(sorted(SS));assert len(SS)==16 and key not in seen;seen.add(key)
  assert all(not M.dot(v,64)for v in SS)
  ab=M.physical(M.ann(S),[64])[1:];assert len(ab)==3
  cols=[sum(M.dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(M.WB))for k in range(8)]
  J=M.pivots(cols);j=len(J);census[(M.rank(SS&M.span(M.NB)),j)]+=1
  row=dict(actual_S4_index=si,S=S,physical_AnnS_mod_x_basis=ab,
   all8_actual_full_third_slice_matrices=cols,actual_J_dimension=j,actual_J_basis=list(J.values()))
  if j==7:row['dependent_case_leaf']='actual_J_dimension_exceeds6';prefix['J7_exceeds_d6']+=1;contexts.append(row);continue
  groups=defaultdict(list)
  for point in r1:groups[M.rem(J,point)].append(point)
  inside=groups.pop(0,[]);row['complete_rankone_points_inside_J']=inside
  if j==6:
   if M.rank(inside)!=6:
    row['positive_J_not_generated']=M.positive(inside,list(J.values()));row['dependent_case_leaf']='J6_requires_d7';prefix['J6_requires_d7']+=1
   else:
    row['dependent_case_leaf']='generated_J6';row['generated_E6_indices']=[len(domains)]
    domains.append(dict(context=len(domains),**e6_domain(F,S,cols,inside,j,0,si)));prefix['J6_generated']+=1
   contexts.append(row);continue
  assert 3<=j<=5 and M.rank(inside)<j
  row['positive_J_not_generated']=M.positive(inside,list(J.values()));extensions=[];accepted=[]
  for q,pts in sorted(groups.items()):
   points=sorted(inside+pts);rank=M.rank(points)
   er=dict(nonzero_quotient_direction=q,all_rankone_points_in_coset=pts,rankone_span_dimension=rank)
   if j==5 and rank==6:
    er['generated_E6_index']=len(domains);accepted.append(len(domains))
    domains.append(dict(context=len(domains),**e6_domain(F,S,cols,points,j,q,si)))
   else:
    assert rank<j+1;er['positive_proper_extension_span']=M.positive(points,list(J.values())+[q])
   extensions.append(er)
  row.update(all_occupied_one_dimensional_extensions=extensions,
   all_nonzero_quotient_directions=(1<<(12-j))-1,empty_quotient_directions=(1<<(12-j))-1-len(groups),generated_E6_indices=accepted)
  if j==5:
   row['dependent_case_leaf']='generated_E6_extensions'if accepted else'J5_requires_d7'
   prefix['J5_with_E6'if accepted else'J5_requires_d7']+=1;contexts.append(row);continue
  assert not accepted and j in (3,4)
  row.update(provided_pair_span_lower=j+2,full_CG_dimension_upper=5,common_kernel_dimension_lower=3,dependent_case_leaf='all_R3_joint_middle_rank_at_least3')
  Q=M.pivots(T[a][w]for a in ab for w in M.WB);assert len(Q)==j
  K=M.ann(Q.values());kb=M.physical(K,[64]);assert len(kb)==8-j
  row['full_actual_Q_basis']=list(Q.values());row['full_Q_annihilator_basis']=kb;indices=[]
  local=set()
  for qb in subspaces(M,kb[1:],2):
   rb=[64]+qb;rspace=M.span(rb);rkey=tuple(sorted(rspace));assert len(rspace)==8 and rkey not in local;local.add(rkey)
   labels=[(a,q)for a in M.UNITS for q in rb]
   values=[sum(M.dot(T[a][w],q)<<k for k,w in enumerate(M.WB))for a,q in labels]
   assert M.rank(values)>=3
   indices.append(len(kernel_cases));kernel_cases.append(dict(actual_S4_index=si,physical_R3_basis=rb,
     all_actual_joint_middle_rows=values,positive_three_minor=positive_three_minor(M,values,labels)))
  assert len(local)==(7 if j==4 else 35)
  row['all_physical_R3_case_indices']=indices;prefix['low_J_R3_negative']+=1;contexts.append(row)
 assert len(contexts)==len(seen)==11811
 assert dict(prefix)==dict(J7_exceeds_d6=9990,J6_requires_d7=1395,J6_generated=84,J5_with_E6=120,J5_requires_d7=192,low_J_R3_negative=30)
 assert len(kernel_cases)==238 and len(domains)==360
 assert len({r['actual_S4_index']for r in domains})==204
 # Actual Cartan controls and full image membership tables used by C++.
 cartans=[[64,128],[64,129],[64,132]];pencils=read(H.parent/'pencil_capacity18/data.json')
 pencilmap={tuple(r['points']):r for r in pencils['pencils']}
 physical_planes={tuple(sorted(M.span([a,b]))):[a,b]for a,b in combinations(M.span(M.WB)-{0},2)if M.rank([a,b])==2}
 assert len(physical_planes)==35
 low={key for key in physical_planes if pencilmap[tuple(key[1:])]['rank']<=7}
 assert low=={tuple(sorted(M.span(E)))for E in cartans}
 assert all(pencilmap[tuple(key[1:])]['rank']>=8 for key in physical_planes if key not in low)
 payload=['360'];cartan_data=[]
 for E in cartans:
  pts=[E[0],E[1],E[0]^E[1]];coords=[sum(M.dot(v,w)<<j for j,w in enumerate(M.WB))for v in pts]
  payload.append(' '.join(map(str,coords)));images=[]
  for v in pts:
   Nv=M.span(T[v]);assert len(Nv)==16 and M.rank(T[v])==4
   assert all(not M.dot(c,u)for c in Nv for u in E)
   flags=[int(c in Nv)for c in range(256)];payload.append(' '.join(map(str,flags)))
   images.append(dict(actual_point=v,full_actual_matrix_rows=[T[v][1<<i]for i in range(8)],full_image_points=sorted(Nv)))
  cartan_data.append(dict(physical_E_basis=E,point_order=pts,middle_W_point_coordinates=coords,all3_actual_tight_matrix_images=images))
 for d in domains:
  payload.append(f"{d['context']} {len(d['codes'])} {d['NI']}");payload.append(' '.join(map(str,d['S'])))
  payload.append(' '.join(map(str,d['actual_middle_E_S_row_targets'])))
  payload.extend(' '.join(map(str,v))for v in zip(d['codes'],d['full_first_lifts'],d['middle_W_columns'],d['full_first_lift_S_dual_evaluations']))
  payload.append(' '.join(map(str,d['all64_full_C_readouts'])))
 with tempfile.TemporaryDirectory(prefix='sl3_H6_dependent_G_complete_')as td:
  exe=Path(td)/'cover';subprocess.run(['g++','-O3','-std=c++17',str(H/'dependent_product_cover.cpp'),'-o',str(exe)],capture_output=True,text=True,check=True)
  p=subprocess.run([str(exe)],input='\n'.join(payload)+'\n',capture_output=True,text=True,check=True,timeout=600)
 stream=[json.loads(l)for l in p.stdout.splitlines()];assert len(stream)==361 and [r['context']for r in stream[:-1]]==list(range(360))
 totals=stream[-1];assert totals==dict(complete_E6_domains=360,all_seven_multisets=8054073,rank6_profiles=282099,
  zero_middle_variants=743595,Cartan_point_floor_profiles=34653,full_first_tight_domain_profiles=24237,
  full_C_tight_domain_profiles=3978,tight_compatible_lambdas=105228,exact_middle_E_linear_survivors=828)
 target=sum(T[a][b]<<(32*i+8*j)for i,a in enumerate(M.UNITS)for j,b in enumerate(M.NB));controls=[];cache={};nc=Counter()
 for record in stream[:-1]:
  d=domains[record['context']];base,L=F.fixed(d['S']);assert len(record['examples'])==record['exact_middle_E_linear_survivors']
  assert record['positive_middle_E_functionals']or not record['tight_compatible_lambdas']
  for ex in record['examples']:
   choice=ex['provided_point_indices'];codes=[d['codes'][j-1]if j else 0 for j in choice];assert M.rank(codes)==6
   selected=[]
   for i,v in enumerate(codes):
    if M.rank([codes[k]for k in selected]+[v])>len(selected):selected.append(i)
   assert len(selected)==6;solve=F.codec([codes[i]for i in selected]);extra=next(i for i in range(7)if i not in selected)
   relation=(1<<extra)^sum((solve(codes[extra])>>i&1)<<j for i,j in enumerate(selected));assert relation==ex['relation_word']
   ell=[sum((solve(1<<j)>>i&1)<<j for j in range(6))for i in range(6)]
   cc=[0]*7
   for i,e in zip(selected,ell):cc[i]=d['all64_full_C_readouts'][e]
   cc=[c^(ex['lambda']if relation>>i&1 else 0)for i,c in enumerate(cc)]
   aa=[d['full_first_lifts'][j-1]if j else 0 for j in choice]
   key=(record['context'],tuple(sorted(set((a,c)for a,c in zip(aa,cc)if a))))
   generators=list(base)
   for a,c in zip(aa,cc):generators.extend(F.ac(a,c))
   if key not in cache:cache[key]=M.positive(generators,[target])[0]
   f=cache[key];assert M.dot(f,target)and all(not M.dot(f,v)for v in generators)
   controls.append(dict(context=record['context'],**ex,all7_full_first_lifts=aa,all7_full_original_C_covectors=cc,positive_full_middle_N_functional=f))
   nc[(d['actual_J_dimension'],d['NI'],relation.bit_count())]+=1
 assert len(controls)==828 and len(cache)==198
 assert len({domains[c['context']]['actual_S4_index']for c in controls})==18
 frame=read(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_point8_P4H4_two_two_obstruction18/data.json')
 transports=frame['all28_actual_simultaneous_normalizations'];assert len(transports)==28;tc=0;dc=0
 for r in transports:
  imgs=r['full_original_input_images'];inv=r['full_original_input_inverse_images'];dual=r['full_original_covector_forward_images']
  assert M.lin(imgs,r['actual_SEM_point'])==64 and all(M.lin(inv,imgs[i])==1<<i for i in range(8))
  for a in range(256):
   for i in range(8):assert M.dot(M.lin(dual,a),imgs[i])==M.dot(a,1<<i);dc+=1
  for i,j,k in product(range(8),repeat=3):assert M.dot(T[imgs[i]][imgs[j]],imgs[k])==M.dot(T[1<<i][1<<j],1<<k);tc+=1
 assert tc==14336 and dc==57344
 graph=load('H6_dependent_full_graph',H/'dependency_graph.py').compute(pins);assert not graph['errors'],graph['errors']
 assert graph['all_transitive_shortcuts_redundant']
 return dict(scope='Precise mu1 H6/fullAHrank4 is impossible under dependent original G provided products, every P support',
  source_sha256=sha(H/'verify.py'),mathematical_specification_sha256=sha(H/'README.md'),immutable_dependencies=pins,
  original_provided_product_dependence_explicit=True,no_independent_G_negative_premise=True,
  general_full_outside_identity=identity,all11811_actual_S4_domains=contexts,complete_actual_S4_spectrum={str(k):v for k,v in census.items()},
  complete_provided_pair_span_prefix=dict(prefix),all238_positive_physical_R3_kernel_cases=kernel_cases,
  all105_nonzero_actual_rankone_matrices=r1,all360_complete_provided_F6_domains=domains,
  all35_physical_E_planes=[list(k)for k in sorted(physical_planes)],all3_actual_Cartan_data=cartan_data,
  all360_complete_original_multiset_parameter_streams=stream[:-1],complete_multiset_and_parameter_census=totals,
  all828_original_controls_and_positive_fullN_functionals=controls,distinct_fullN_necessities=198,
  complete_surviving_control_relation_census={str(k):v for k,v in nc.items()},
  all28_actual_full_input_covector_transports=transports,trace_transport_coefficients=tc,full_dual_pairings=dc,
  zero_and_repeated_provided_products_and_one_full_shared_lambda_retained=True,
  tight_first_domain_affine_hull_only_enlarges_original_allowed_set=True,
  complete_dependent_G_H6_exclusion=True,whole_H6_excluded=False,formal_pending=True,production_admitted=False,
  full_schema_resolved_dependency_graph=graph,global_rank_claim=None,extension_field_rank_claim=None,certified_interval=[18,19])
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 r=dict(status='COMPLETE_PRECISE_MU1_H6_DEPENDENT_ORIGINAL_G_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),
  mathematical_specification_sha256=sha(H/'README.md'),actual_S4_domains=11811,
  complete_provided_pair_span_prefix=d['complete_provided_pair_span_prefix'],physical_R3_cases=238,
  original_F6_domains=360,complete_multiset_and_parameter_census=d['complete_multiset_and_parameter_census'],
  positive_fullN_controls=828,dependent_case_only=True,formal_pending=True,production_admitted=False,
  whole_H6_excluded=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(r,preflight_only=True),indent=2));return
 if a.freeze:assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 r['data_sha256']=sha(H/'data.json')
 if a.freeze:(H/'verification.json').write_text(json.dumps(r,indent=2)+'\n')
 print(json.dumps(r,indent=2))
if __name__=='__main__':main()

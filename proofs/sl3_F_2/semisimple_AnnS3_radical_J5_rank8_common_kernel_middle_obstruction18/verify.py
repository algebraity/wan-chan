"""Complete actual J5 rank-eight and shared original H-middle obstruction."""
from pathlib import Path
from itertools import combinations, product
from collections import Counter, defaultdict
import argparse, hashlib, importlib.util, json, time

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
ACTUAL='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py'
ACTUAL_SHA='09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b'
GRAPH_SHA='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128]
NB=[2,8,16,32]
UNITS=[1<<i for i in range(8)]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()&1
def lin(bs,word):
 v=0
 for i,b in enumerate(bs):
  if word>>i&1:v^=b
 return v
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def pivots(vs):
 p={}
 for v in vs:
  while v:
   k=v.bit_length()-1
   if k in p:v^=p[k]
   else:p[k]=v;break
 return p
def rank(vs):return len(pivots(vs))
def rem(p,v):
 for k in sorted(p,reverse=True):
  if v>>k&1:v^=p[k]
 return v
def physical(space,start=()):
 bs=list(start);s=span(bs)
 for v in sorted(space):
  if v not in s:bs.append(v);s=span(bs)
 assert s==set(space)
 return bs
def ann(bs):return {v for v in range(256)if all(not dot(a,v)for a in bs)}
def positive(points,candidate):
 p=pivots(points);v=next(v for v in candidate if rem(p,v));z=rem(p,v)
 f=1<<(z.bit_length()-1)
 for k in sorted(p):
  if dot(f,p[k]):f^=1<<k
 assert dot(f,v)==1 and all(not dot(f,a)for a in points)
 return [f,v]
def all_S3():
 axes=[1,2,4,8,16,32,128];seen=set();out=[]
 for ps in combinations(range(7),3):
  free=[(i,j)for i,p in enumerate(ps)for j in range(p+1,7)if j not in ps]
  for word in range(1<<len(free)):
   rows=[1<<p for p in ps]
   for k,(i,j)in enumerate(free):
    if word>>k&1:rows[i]|=1<<j
   S=[lin(axes,v)for v in rows];key=tuple(sorted(span(S)))
   assert key not in seen and len(key)==8;seen.add(key);out.append((key,S))
 assert len(out)==11811==(127*126*124)//(7*6*4)
 return sorted(out)
def restricted_expression(points,columns):
 chosen=[]
 for v in sorted(points):
  if rank(chosen+[v])>len(chosen):chosen.append(v)
 assert len(chosen)==7
 p={}
 for i,v in enumerate(chosen):
  tag=1<<i
  while v:
   k=v.bit_length()-1
   if k in p:v^=p[k][0];tag^=p[k][1]
   else:p[k]=(v,tag);break
  assert v
 words=[]
 for original in columns:
  v=original;tag=0
  while v:
   k=v.bit_length()-1;assert k in p;v^=p[k][0];tag^=p[k][1]
  assert lin(chosen,tag)==original;words.append(tag)
 cc=[sum((v>>i&1)<<k for k,v in enumerate(words))for i in range(7)]
 assert all(cc) and [lin(chosen,sum((c>>k&1)<<i for i,c in enumerate(cc)))for k in range(8)]==columns
 return dict(original_provided_first_middle_basis=chosen,all7_full_third_covectors=cc,
             all8_actual_slice_readouts=words,all128_actual_coefficients_reconstructed=True)
def cover(columns,R1,allow_positive):
 p=pivots(columns);J=[p[k]for k in sorted(p,reverse=True)];assert len(J)==5
 groups=defaultdict(list)
 for point in R1:groups[rem(p,point)].append(point)
 inside=groups.pop(0,[]);assert rank(inside)<5
 zero=dict(kind='POINT_CARDINALITY',points=len(inside))if len(inside)<5 else dict(kind='POSITIVE_PROPER_SPAN',functional_and_target=positive(inside,J))
 lc=Counter();lp=[];pc=Counter();pp=[];generated=[]
 for q in sorted(groups):
  pts=inside+groups[q];lc['occupied_quotient_lines']+=1
  if len(pts)<6:lc['point_cardinality_failures']+=1
  else:
   f,v=positive(pts,J+[groups[q][0]]);lp.append([q,f,v]);lc['positive_proper_span_failures']+=1
 for q,r in combinations(sorted(groups),2):
  t=q^r
  if t in groups and t<r:continue
  pc['potentially_generated_quotient_planes']+=1
  pts=inside+groups[q]+groups[r]+groups.get(t,[])
  if len(pts)<7:pc['point_cardinality_failures']+=1;continue
  candidate=J+[groups[q][0],groups[r][0]];assert rank(candidate)==7
  if allow_positive and rank(pts)==7:
   expr=restricted_expression(pts,columns)
   generated.append(dict(quotient_directions=[q,r],all_contained_rankone_points=sorted(pts),positive_actual_rank7_expression=expr))
   pc['positive_rankone_generated_seven_spaces']+=1
  else:
   f,v=positive(pts,candidate);pp.append([q,r,f,v]);pc['positive_proper_span_failures']+=1
 assert lc['occupied_quotient_lines']==lc['point_cardinality_failures']+lc['positive_proper_span_failures']
 assert pc['potentially_generated_quotient_planes']==pc['point_cardinality_failures']+pc['positive_proper_span_failures']+len(generated)
 return dict(actual_J_basis=J,all_rankone_points_inside_J=inside,actual_J_not_generated=zero,
             complete_quotient_line_census=dict(lc),all_positive_quotient_line_functionals=lp,
             complete_quotient_plane_census=dict(pc),all_positive_quotient_plane_functionals=pp,
             all_positive_generated_seven_space_controls=generated,
             all225_rankone_points_reduced=True,quotient_planes_with_less_than_two_occupied_classes_cannot_generate=True)
def middle_witness(T,K):
 kb=physical(K,[64]);assert len(kb)==3
 labels=[[a,q]for a in UNITS for q in kb]
 rows=[sum(dot(T[a][w],q)<<j for j,w in enumerate(WB))for a,q in labels]
 assert rank(rows)==4
 indices=[];chosen=[]
 for i,v in enumerate(rows):
  if rank(chosen+[v])>len(chosen):chosen.append(v);indices.append(i)
  if len(chosen)==4:break
 assert len(chosen)==rank(chosen)==4
 individual=[dict(actual_third_input=q,individual_middle_W_rank=rank(sum(dot(T[a][w],q)<<j for j,w in enumerate(WB))for a in UNITS))for q in sorted(K)]
 assert all(r['individual_middle_W_rank']==(0 if r['actual_third_input']in(0,64)else 2)for r in individual)
 return dict(full_physical_K_basis=kb,all24_physical_first_third_row_labels=labels,all24_actual_middle_W_covectors=rows,
             joint_middle_W_image_rank=4,positive_four_minor=dict(row_indices=indices,physical_row_labels=[labels[i]for i in indices],all4_middle_columns=True,literal_rows=chosen),
             all8_individual_kernel_slice_controls=individual)
def transports(M,T):
 bs=[M.matrix_rows(v)for v in [2,4,8,32,64,128,17,272]]
 def matrix(v):return tuple(lin([b[j]for b in bs],v)for j in range(3))
 coordinates={matrix(v):v for v in range(256)}
 gl=[M.matrix_rows(v)for v in range(512)if rank(M.matrix_rows(v))==3];assert len(gl)==168
 centers={v for v in range(1,256)if M.multiply(matrix(v),matrix(v))==matrix(v)and rank(T[v])==4};assert len(centers)==28
 out={}
 for g in gl:
  inv=next(v for v in gl if M.multiply(g,v)==(1,2,4))
  images=[coordinates[M.multiply(M.multiply(g,b),inv)]for b in bs]
  back=[coordinates[M.multiply(M.multiply(inv,b),g)]for b in bs];x=lin(back,64)
  if x in out:continue
  dual=[sum((back[j]>>i&1)<<j for j in range(8))for i in range(8)]
  assert x in centers and lin(images,x)==64 and all(lin(back,lin(images,v))==v for v in range(256))
  assert all(dot(lin(dual,a),images[j])==dot(a,1<<j)for a in range(256)for j in range(8))
  assert all(dot(T[images[i]][images[j]],images[k])==dot(T[1<<i][1<<j],1<<k)for i,j,k in product(range(8),repeat=3))
  assert {lin(images,v)for v in range(256)if not T[x][v]}==span(WB)
  out[x]=dict(actual_semisimple_center=x,physical_input_images=images,inverse_input_images=back,full_covector_dual_images=dual)
 assert set(out)==centers
 return [out[x]for x in sorted(out)]
def compute():
 pins={ACTUAL:ACTUAL_SHA,str((HERE/'dependency_graph.py').relative_to(ROOT)):GRAPH_SHA}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 M=load('J5_rank8_sparse_actual',ROOT/ACTUAL);T,_=M.actual();N=span(NB);W=span(WB)
 assert {v for v in range(256)if not T[64][v]}==W and ann(WB)==N
 assert all(dot(T[a][b],c)==dot(T[b][c],a)==dot(T[c][a],b)for a,b,c in product(UNITS,repeat=3))
 R1=[sum(b<<(4*i)for i in range(4)if a>>i&1)for a in range(1,16)for b in range(1,16)];assert len(set(R1))==225
 domains=[];negative=[];controls=[];spectrum=Counter();nc=Counter();cc=Counter();nlines=Counter();clines=Counter()
 for index,(key,S)in enumerate(all_S3()):
  ab=physical(ann(S),[64])[1:];assert len(ab)==4
  columns=[sum(dot(T[a][w],1<<k)<<(4*i+j)for i,a in enumerate(ab)for j,w in enumerate(WB))for k in range(8)]
  j=rank(columns);ni=rank(set(key)&N);spectrum['J'+str(j)]+=1
  domains.append(dict(full_S_basis=S,actual_third_slice_image_rank=j,S_N_intersection_dimension=ni))
  if j!=5:continue
  assert ni in(2,3)
  outputs=[T[a][w]for a in ab for w in WB];qp=pivots(outputs);Q=[qp[k]for k in sorted(qp,reverse=True)];K=ann(Q)
  assert rank(Q)==5 and len(K)==8 and K&W=={0,64}
  row=dict(original_S3_index=index,full_original_S_basis=S,S_N_intersection_dimension=ni,
           physical_AnnS_mod_x_basis=ab,physical_middle_W_basis=WB,all8_actual_full_third_slice_matrices=columns,
           all16_actual_full_output_covectors=outputs,actual_full_Q_basis=Q,actual_full_Q_annihilator=sorted(K),
           complete_rankone_containing_space_cover=cover(columns,R1,ni==3),actual_common_kernel_joint_middle=middle_witness(T,K))
  cv=row['complete_rankone_containing_space_cover']
  if ni==2:
   assert not cv['all_positive_generated_seven_space_controls'];negative.append(row);nc.update(cv['complete_quotient_plane_census']);nlines.update(cv['complete_quotient_line_census'])
   row.update(actual_ordinary_restriction_rank_lower=8,same_original_G_at_most8_forces_all8_provided_pairs_independent=True,
              same_original_full_CG_span_is_actual_Q=True,H_at_most5_full_A_rank3_zero_relation_middle_rank_upper=2,
              actual_joint_middle_rank4_contradicts_original_H_middle_span2=True)
  else:
   assert len(cv['all_positive_generated_seven_space_controls'])==8;controls.append(row);cc.update(cv['complete_quotient_plane_census']);clines.update(cv['complete_quotient_line_census'])
   row.update(actual_rank8_claim=False,actual_rank7_positive_controls=True,near_five_original_factor_exclusion_not_claimed=True)
 assert len(domains)==11811 and spectrum==dict(J7=11502,J6=246,J5=62,J4=1)
 assert len(negative)==56 and len(controls)==6
 assert nc==dict(potentially_generated_quotient_planes=838110,point_cardinality_failures=817990,positive_proper_span_failures=20120)
 assert cc==dict(potentially_generated_quotient_planes=71364,point_cardinality_failures=59640,positive_proper_span_failures=11676,positive_rankone_generated_seven_spaces=48)
 maps=transports(M,T);graph=load('J5_rank8_complete_provenance',HERE/'dependency_graph.py').compute(pins)
 assert not graph['errors']and graph['all_transitive_shortcuts_redundant']
 out=dict(scope='Actual56 S3 contexts with J5 and dim(S intersect N)=2: ordinary restriction rank>=8 and same-original H<=5/fullAHrank3/G<=8 zero-H-middle-relation obstruction. Six S-contained-in-N controls explicitly have rank7 expressions.',
          source_sha256=sha(HERE/'verify.py'),mathematical_specification_sha256=sha(HERE/'README.md'),immutable_dependencies=pins,
          mathematical_negative_predecessor_packages=[],actual_helper_used_only_for_literal_matrix_trace=True,
          all11811_actual_original_S3_domains=domains,complete_actual_third_image_census=dict(spectrum),all225_rankone_matrices=R1,
          all56_actual_rank8_and_common_kernel_obstructions=negative,all6_actual_rank7_positive_controls=controls,
          complete_negative_quotient_plane_census=dict(nc),complete_negative_quotient_line_census=dict(nlines),
          complete_control_quotient_plane_census=dict(cc),complete_control_quotient_line_census=dict(clines),
          actual_restriction_coefficients_reconstructed=11811*128,
          all28_actual_simultaneous_input_covector_transports=maps,transport_actual_trace_coefficients=14336,transport_full_dual_pairings=57344,
          generic_same_H_middle_span_argument_written_before_code=True,all_original_H_factors_shared_across_entire_K_pencil=True,
          full_CG_readout_independence_derived_from_actual_rank8=True,all_original_hidden_full_lifts_zeros_and_repetitions_retained=True,
          original_H_zero_relation_supplied_in_precise_near_five_by_third_x=True,
          no_P4_P5_outside_expansion_point_floor_or_paired_slack_premise=True,
          six_N_contained_J5_not_negative=True,other_J_ranks_and_whole_H5_not_excluded=True,
          full_schema_resolved_dependency_graph=graph,formal_pending=True,production_admitted=False,solver_calls=0,
          global_rank_claim=None,extension_field_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out));return out
def main():
 ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');ap.add_argument('--preflight',action='store_true');a=ap.parse_args();st=time.monotonic();d=compute()
 result=dict(status='ACTUAL56_J5_RANK8_AND_SAME_ORIGINAL_H_COMMON_KERNEL_MIDDLE_OBSTRUCTION_PASS',source_sha256=sha(HERE/'verify.py'),
             mathematical_specification_sha256=sha(HERE/'README.md'),actual_S3_domains=11811,actual_J5_domains=62,actual_rank8_negative_domains=56,
             actual_rank7_positive_control_domains=6,complete_negative_quotient_plane_census=d['complete_negative_quotient_plane_census'],
             complete_control_quotient_plane_census=d['complete_control_quotient_plane_census'],formal_pending=True,production_admitted=False,global_rank_claim=None,seconds=time.monotonic()-st)
 if a.preflight:assert not a.freeze;print(json.dumps(dict(result,preflight_only=True),indent=2));return
 if a.freeze:assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 result['data_sha256']=sha(HERE/'data.json')
 if a.freeze:(HERE/'verification.json').write_text(json.dumps(result,indent=2)+'\n')
 print(json.dumps(result,indent=2))
if __name__=='__main__':main()

"""Complete original K6/R2 first-U2/third-W2 obstruction, all physical c."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58')}
HP='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
LP='de70c5f83aaa764d3aa2bc6e9bcc4148ac8c9b6ffab3229b15688b49e377d2e6'
WB=[1,4,64,128];VQ=[1,4,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 v=0
 for z in vs:v^=z
 return v
def lin(bs,z):return xor(b for i,b in enumerate(bs)if z>>i&1)
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def rank(vs):
 p={}
 for v in vs:
  while v:
   j=v.bit_length()-1
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def basis(vs):
 out=[]
 for v in sorted(set(vs)):
  if rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c,n=2):return xor(c<<(3*i)for i in range(n)if a>>i&1)
def minor(vs,r):
 ii=[]
 for i,v in enumerate(vs):
  if rank([vs[j]for j in ii]+[v])>len(ii):ii.append(i)
  if len(ii)==r:break
 assert len(ii)==r
 jj=[];rows=[]
 for j in range(8):
  row=sum((vs[i]>>j&1)<<k for k,i in enumerate(ii))
  if rank(rows+[row])>len(rows):jj.append(j);rows.append(row)
  if len(jj)==r:break
 assert len(jj)==r
 sq=[sum((vs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii];assert rank(sq)==r
 return[ii,jj,sq]
def separate(S,v):
 assert v not in S
 z=next(z for z in range(1,64)if dot(z,v)and all(not dot(z,w)for w in S))
 assert dot(z,v)and all(not dot(z,w)for w in S)
 return z

def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';gp=H/'dependency_graph.py';lp=P/'original_middle_span_deficit/README.md'
 pins.update({str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP,str(lp.relative_to(ROOT)):LP})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('K6_two_two_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 table=load('K6_two_two_actual',hp).actual();D=span(VQ);N=span([2,8,16,32]);W=span(WB)
 planes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(D-{0},2)})
 smallr1={outer(a,c)for a,c in product(range(1,4),range(1,8))}
 bigr1={outer(a,c,4)for a,c in product(range(1,16),range(1,8))};assert len(bigr1)==105
 geometry={}
 for beta in sorted(D-{0}):
  ub=[]
  for u in sorted(w for w in W if not dot(beta,w)):
   if rank([64]+ub+[u])>len(ub)+1:ub.append(u)
  assert len(ub)==2
  vals=[table[u][w]for u,w in product(ub,VQ)]
  rows=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];K0=span(rows)
  spaces=sorted({tuple(sorted(span(list(K0)+[p])))for p in smallr1-K0 if rank(span(list(K0)+[p])&smallr1)==4})
  assert len(K0)==8 and len(spaces)==3
  geometry[beta]=dict(physical_U_mod_x_basis=ub,actual_small_full_middle_columns=vals,all8_actual_small_pair_rows=rows,
    all_three_complete_provided_pair_four_spaces=[list(s)for s in spaces])
 contexts=[];gamma_cases=[];basis_cases=[];frames=[];cnt=Counter();finalc=Counter();relc=Counter()
 fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));gg=geometry[beta];ab=list(gg['physical_U_mod_x_basis'])
  for a in g['physical_AnnS_mod_x_basis']:
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4 and all(not dot(a,s)for a in ab+[64]for s in S)
  tb=g['physical_T_basis'];assert rank(tb)==3 and 64 not in span(tb)
  mx=[table[a][64]for a in ab];Q=span(mx)
  assert len(Q)==4 and Q<=N and mx[:2]==[0,0]
  p2=span(sum((v>>j&1)<<i for i,v in enumerate(mx))for j in range(8));assert p2=={0,4,8,12}
  third=[table[a][w]for a,w in product(ab,WB)];tr=rank(third);assert tr in(5,7)
  ci=len(contexts);cr=dict(physical_context_index=ci,prior_fullcross_physical_geometry_index=gi,
   full_original_AH_S_basis=g['full_original_AH_S_basis'],beta=beta,actual_odd_c_W_coordinates=g['original_c_W_coordinates'],
   physical_first_AnnS_mod_x_basis=ab,physical_T_basis=tb,actual_middle_x_full_third_columns=mx,
   intrinsic_first_P2_kernel={str(z):z for z in sorted(p2)},intrinsic_full_Q2_basis=basis(Q),
   original_K_first_U_rank2_forces_first_AnnS4=True,same_original_Mx_rank2_forces_full_CK4=True,
   all16_actual_full_third_columns=third,actual_full_third_rank=tr)
  contexts.append(cr);cnt['all_actual_S_c_contexts']+=1
  if tr==7:
   cr.update(reason='positive_actual_third_rank7_above_original_K4_plus_R2_upper6',positive_actual_seven_minor=minor(third,7));cnt['positive_actual_third_rank7_contexts']+=1;continue
  assert span(third)==span(list(Q)+list(D));cr['reason']='retained_rank5_full_third_context';cnt['retained_actual_third_rank5_contexts']+=1
  for Gamma0 in planes:
   Gamma=set(Gamma0);t0s={t for t in span(tb)-{0}if all(not dot(c,t)for c in Gamma)};assert len(t0s)==1;t0=next(iter(t0s))
   Jcols=[table[a][t0]for a in ab];J=span(Jcols);jr=rank(Jcols);assert jr in(2,3,4)
   gc=dict(physical_context_index=ci,full_even_third_W_plane=list(Gamma0),physical_T0_nonzero_input=t0,
    all4_actual_full_middle_columns=Jcols,actual_R_only_full_middle_rank=jr,beta_in_Gamma=(beta in Gamma))
   gamma_cases.append(gc);cnt['all_rank5_context_Gamma_cases']+=1
   if jr>2:
    gc.update(reason='positive_actual_R_only_rank_above_two_original_slots',positive_actual_middle_minor=minor(Jcols,jr));cnt['positive_R_only_rank'+str(jr)+'_Gamma_cases']+=1;continue
   assert beta in Gamma;gc['reason']='minimal_original_R2_full_middle_basis_domain';cnt['retained_R_only_rank2_Gamma_cases']+=1
   for bb0 in combinations(sorted(J-{0}),2):
    bb=list(bb0);bc=dict(physical_context_index=ci,full_even_third_W_plane=list(Gamma0),full_original_B_R=bb)
    basis_cases.append(bc);cnt['all_original_R2_full_middle_bases']+=1
    if any(b in N for b in bb):
     bc.update(reason='original_G_middle_factor_vanishes_on_selected_W',original_R_slot=next(j for j,b in enumerate(bb)if b in N));cnt['positive_R_middle_W_zero_bases']+=1;continue
    bc['reason']='retained_original_R2_full_middle_basis';cnt['retained_original_R2_middle_bases']+=1
    coords={lin(bb,z):z for z in range(4)};aa=[sum((coords[v]>>j&1)<<i for i,v in enumerate(Jcols))for j in range(2)]
    assert rank(aa)==2 and all(Jcols[i]==xor(b for a,b in zip(aa,bb)if a>>i&1)for i in range(4))
    cc_choices=sorted(c for c in D if dot(c,t0));assert len(cc_choices)==4
    for cc0 in product(cc_choices,repeat=2):
     cc=list(cc0);ps=[outer(a&3,sum(dot(c,w)<<j for j,w in enumerate(VQ)))for a,c in zip(aa,cc)]
     residual=[v^xor(p for p,b in zip(ps,bb)if b>>j&1)for j,v in enumerate(gg['all8_actual_small_pair_rows'])]
     cases=[];kept=[]
     for PP0 in gg['all_three_complete_provided_pair_four_spaces']:
      PP=set(PP0);eligible=sorted(p for p in PP&smallr1 if any(p==outer(a,z)for a,z in product(range(1,4),range(1,8))if lin(VQ,z)in Gamma));EE=span(eligible)
      pc=dict(provided_small_pair_space=PP0,all_eligible_nonzero_original_K_rankone_points=eligible)
      if any(p not in PP for p in ps):
       j=next(j for j,p in enumerate(ps)if p not in PP);pc.update(reason='positive_original_R_small_product_outside_provided_four_space',original_R_slot=j,separating_functional6=separate(PP,ps[j]))
      elif any(v not in EE for v in residual):
       j=next(j for j,v in enumerate(residual)if v not in EE);pc.update(reason='positive_actual_residual_row_outside_all_eligible_K_product_span',full_middle_coordinate=j,separating_functional6=separate(EE,residual[j]))
      else:pc['reason']='retained_complete_original_small_pair_domain';kept.append(len(cases))
      cases.append(pc)
     fr=dict(original_R_frame_index=len(frames),physical_context_index=ci,full_even_third_W_plane=list(Gamma0),physical_T0_nonzero_input=t0,
      full_original_B_R=bb,original_A_R_AnnS_coordinates=aa,original_C_R_W_representatives=cc,
      original_R_small_products=ps,all_three_complete_original_small_pair_cases=cases)
     frames.append(fr);cnt['all_original_R2_restriction_frames']+=1
     if not kept:
      fr['reason']='positive_no_original_provided_small_pair_domain';cnt['positive_no_original_small_pair_domain_frames']+=1;continue
     cnt['retained_original_small_pair_frames']+=1
     cols=[table[a][t]^xor(b for av,b,c in zip(aa,bb,cc)if(av>>i&1)and dot(c,t))for i,a in enumerate(ab)for t in tb]
     ro=rank(cols);LB=basis(bb+cols);assert len(LB)==5 and ro in(4,5)
     fr.update(all12_actual_R_subtracted_K_full_middle_columns=cols,actual_K_pair_rank=ro,
      complete_original_BR_plus_JK_rank5_basis=LB,necessary_original_K_provided_pair_rank_upper4=4)
     if ro==5:
      fr.update(reason='positive_actual_K_pair_rank5_above_original_middle_deficit_upper4',positive_actual_five_minor=minor(cols,5));cnt['positive_actual_pair_rank5_middle_deficit_frames']+=1;continue
     rows=[sum((v>>j&1)<<i for i,v in enumerate(cols))for j in range(8)];PS=span(rows);points=sorted(PS&bigr1);pr=rank(points);finalc[len(points),pr]+=1
     fr.update(all8_actual_pair_image_rows=rows,complete_actual_pair_four_space=sorted(PS),all_nonzero_actual_rankone_points=points,rankone_point_span_rank=pr)
     if pr<4:
      assert pr==3;fr['reason']='complete_actual_rankone_points_do_not_generate_required_four_space';cnt['positive_complete_rankone_generation_frames']+=1;continue
     assert len(points)==5 and pr==4
     relation=[z for z in range(1,32)if not lin(points,z)];assert len(relation)==1 and relation[0].bit_count()==3
     fr.update(reason='rankone_triangle_and_two_independent_points_need7_original_zero_sum_slots_above6',unique_original_five_point_relation=relation[0],positive_original_zero_sum_spanning_slot_lower7=7)
     relc[relation[0].bit_count()]+=1;cnt['positive_triangle_plus_two_six_slot_parity_frames']+=1
 assert cnt=={'all_actual_S_c_contexts':1152,'positive_actual_third_rank7_contexts':1092,'retained_actual_third_rank5_contexts':60,
  'all_rank5_context_Gamma_cases':420,'positive_R_only_rank3_Gamma_cases':216,'positive_R_only_rank4_Gamma_cases':72,'retained_R_only_rank2_Gamma_cases':132,
  'all_original_R2_full_middle_bases':396,'positive_R_middle_W_zero_bases':192,'retained_original_R2_middle_bases':204,
  'all_original_R2_restriction_frames':3264,'positive_no_original_small_pair_domain_frames':288,'retained_original_small_pair_frames':2976,
  'positive_actual_pair_rank5_middle_deficit_frames':2544,'positive_complete_rankone_generation_frames':312,'positive_triangle_plus_two_six_slot_parity_frames':120},cnt
 assert finalc=={(4,3):192,(5,3):120,(5,4):120} and relc=={3:120}
 calibration=Counter()
 for six in product(range(6),repeat=6):
  ps=[[0,1,2,3,4,8][j]for j in six]
  if not xor(ps):
   r=rank(ps);assert r<4;calibration[r]+=1
 subsets=[dict(original_K_slots=list(k),original_R_slots=sorted(set(range(8))-set(k)))for k in combinations(range(8),6)];assert len(subsets)==28
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 out=dict(scope='Generic originalK6/R2 first-U rank2 and third-W plane2 impossible in preciseP3H5active22. No selected Bpoint or Hcount premise.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all7_actual_small_U_geometries={str(k):v for k,v in geometry.items()},
  all1152_separate_original_S_c_contexts=contexts,all420_complete_original_Gamma_T0_cases=gamma_cases,
  all396_complete_original_R2_middle_basis_cases=basis_cases,all3264_complete_original_R2_restriction_frames=frames,
  complete_original_obstruction_census=dict(cnt),final_actual_rankone_point_census=[dict(points=p,span_rank=r,count=n)for(p,r),n in sorted(finalc.items())],
  all46656_ordered_triangle_plus_two_six_slot_zero_sum_rank_census={str(k):v for k,v in sorted(calibration.items())},
  all28_original_K6_R2_index_subsets=subsets,actual_simultaneous_transport_coefficients=cells,
  full_original_R_middle_read_only_from_same_minimal_full_middle_matrix=True,
  all_original_R_first_S_shifts_and8_full_R_third_N_parameters_free=True,
  no_original_R_full_third_rank_assumption=True,all_original_K_zero_products_and_repetitions_retained=True,
  no_actual_c_contexts_merged=True,full_schema_resolved_dependency_graph=graph,solver_calls=0,
  generic_original_K6_two_first_third_plane_excluded=True,whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,
  formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized'
 return out

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 g=d['full_schema_resolved_dependency_graph'];out=dict(status='GENERIC_ORIGINAL_K6_TWO_FIRST_THIRD_PLANE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  actual_S_c_contexts=1152,positive_rank7_contexts=1092,complete_Gamma_T0_cases=420,complete_original_R2_frames=3264,
  positive_actual_pair_rank5_frames=2544,complete_rankone_generation_failures=312,positive_triangle_plus_two_parity_failures=120,
  dependency_JSON_vertices=g['data_nodes'],file_pins=g['unique_file_pins'],seconds=time.monotonic()-st,
  generic_original_K6_two_first_third_plane_excluded=True,whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

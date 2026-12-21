"""Complete original K6/R2 first-U-line obstruction with full actual-c cover."""
from pathlib import Path
from itertools import combinations,permutations,product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
PACKAGES={
 PRE+'G_rank7_form18':('d3f36ae2780fcd07ccef694b8a3bca38c8608362624e43592043fc3458103032','33013a9f1b9e4fc567c70b14523fe3aa765201818e4434d8294dc50cea0369e1'),
 PRE+'G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 PRE+'full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 PRE+'paired_point_lower18':('f4f8ba7e3c8e6f6e6ba6c244bc3eadb17a97ac0b0226647f7b35957a3c70473e','6305722ef8c0c8b0b5f0250edca1167b211b1895c44e6f8b8a7b84852460ccc6')}
HP='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695'
GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
LP='de70c5f83aaa764d3aa2bc6e9bcc4148ac8c9b6ffab3229b15688b49e377d2e6'
WB=[1,4,64,128];VQ=[1,4,128]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(tag,p):
 s=importlib.util.spec_from_file_location(tag,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()&1
def xor(vs):
 v=0
 for w in vs:v^=w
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
 for v in vs:
  if rank(out+[v])>len(out):out.append(v)
 return out
def outer(a,c,width=3,n=2):return xor(c<<(width*i)for i in range(n)if a>>i&1)
def separator(space,target,width):
 assert target not in space
 w=next(w for w in range(1,1<<width)if dot(w,target)and all(not dot(w,v)for v in space))
 assert dot(w,target)==1 and all(not dot(w,v)for v in space)
 return w
def minor(vs,r,width=8):
 ii=[]
 for i,v in enumerate(vs):
  if rank([vs[j]for j in ii]+[v])>len(ii):ii.append(i)
  if len(ii)==r:break
 assert len(ii)==r
 jj=[];rows=[]
 for j in range(width):
  row=sum((vs[i]>>j&1)<<k for k,i in enumerate(ii))
  if rank(rows+[row])>len(rows):jj.append(j);rows.append(row)
  if len(jj)==r:break
 assert len(jj)==r
 square=[sum((vs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]
 assert rank(square)==r
 return[ii,jj,square]

def local_cover(table):
 D=span(VQ);W=span(WB);r1={outer(a,c)for a,c in product(range(1,4),range(1,8))}
 calibrations=[];local=[];groups=defaultdict(list);counts=Counter();allubs={}
 for beta in sorted(D-{0}):
  ub=[];ss={0,64}
  for u in sorted(v for v in W if not dot(beta,v)):
   if u not in ss:ub.append(u);ss=span([64]+ub)
  allubs[beta]=ub;ims=[table[u][w]for u,w in product(ub,VQ)]
  rows=[sum((v>>j&1)<<k for k,v in enumerate(ims))for j in range(8)];K=span(rows)
  spaces=sorted({tuple(sorted(span(list(K)+[p])))for p in r1-K if rank(span(list(K)+[p])&r1)==4})
  assert len(spaces)==3 and len(K)==8
  for rho in(1,2,3):
   qco=next(z for z in(1,2,3)if not dot(rho,z));q=lin(ub,qco);Dq=span(table[q][w]for w in WB)
   assert len(Dq)==4 and Dq<=D;cr=[]
   for S in spaces:
    E={outer(rho,c)for c in range(8)if outer(rho,c)in S};er=rank(E);assert er<=2
    rec=dict(provided_small_pair_space=list(S),complete_common_first_intersection=sorted(E),common_first_rank=er)
    if er==2:
     image=span(lin(ims,f)for f in range(64)if all(not dot(f,e)for e in E))
     assert image==Dq;rec['actual_full_middle_quotient_image']=sorted(image)
    cr.append(rec)
   qcols=[table[q][1<<j]for j in range(8)];xcols=[table[q^64][1<<j]for j in range(8)];ranks=[rank(qcols),rank(xcols)]
   calibration=dict(beta=beta,rho_U=rho,physical_U_mod_x_basis=ub,physical_q=q,q_U_coordinates=qco,
    actual_Dq_plane=sorted(Dq),all_three_small_common_first_quotients=cr,
    actual_rank_q=ranks[0],actual_rank_q_plus_x=ranks[1],forced_original_A_G_q_weight=2,
    necessary_paired_first_lower=sum(ranks)//2-2)
   counts['all_beta_rho_cases']+=1
   if sum(ranks)>8:
    assert sum(ranks)//2-2>2;calibration['reason']='positive_paired_first_required_weight_above2'
    calibration['positive_actual_q_rank_minor']=minor(qcols,ranks[0]);calibration['positive_actual_q_plus_x_rank_minor']=minor(xcols,ranks[1]);counts['positive_paired_A_beta_rho_failures']+=1;calibrations.append(calibration);continue
   assert sum(ranks)==8;calibration['reason']='retained_complete_original_R2_basis_domain';calibrations.append(calibration)
   for bb in combinations(sorted(Dq-{0}),2):
    options=[cc for cc in permutations(sorted(Dq-{0}),2)if all(table[q][w]==xor(c for b,c in zip(bb,cc)if dot(b,w))for w in WB)]
    assert len(options)==1;cc=options[0];assert span(cc)==Dq
    for au in product([a for a in(1,2,3)if dot(a,qco)],repeat=2):
     ps=[outer(a,sum(dot(c,w)<<j for j,w in enumerate(VQ)))for a,c in zip(au,cc)]
     residual=[v^xor(p for p,b in zip(ps,bb)if b>>j&1)for j,v in enumerate(rows)];attempts=[];kept=[]
     for rec in cr:
      S=set(rec['provided_small_pair_space']);E=set(rec['complete_common_first_intersection']);a=dict(provided_small_pair_space=sorted(S))
      if any(p not in S for p in ps):
       j=next(j for j,p in enumerate(ps)if p not in S);a.update(reason='positive_original_R_product_outside_provided_space',original_R_slot=j,positive_linear_functional6=separator(S,ps[j],6))
      elif rec['common_first_rank']<2:a.update(reason='provided_active_common_first_rank_below2',complete_common_first_intersection=sorted(E))
      elif any(v not in E for v in residual):
       j=next(j for j,v in enumerate(residual)if v not in E);a.update(reason='positive_actual_R_subtracted_row_outside_common_first_plane',full_middle_coordinate=j,positive_linear_functional6=separator(E,residual[j],6))
      else:a.update(reason='retained_complete_original_pair_domain',active_product_plane=sorted(E));kept.append(a)
      attempts.append(a)
     li=len(local);r=dict(original_local_R2_index=li,beta=beta,rho_U=rho,physical_q=q,physical_U_mod_x_basis=ub,
      full_original_B_R=list(bb),full_original_C_R=list(cc),original_A_R_U_coordinates=list(au),
      original_R_small_products=ps,all_three_original_pair_domain_cases=attempts,retained=bool(kept))
     local.append(r);counts['all_local_R2_profiles']+=1
     if kept:groups[beta].append(li);counts['retained_complete_local_R2_profiles']+=1
     else:counts['positive_no_permitted_common_first_pair_domain']+=1
 assert counts=={'all_beta_rho_cases':21,'positive_paired_A_beta_rho_failures':12,'all_local_R2_profiles':108,'retained_complete_local_R2_profiles':90,'positive_no_permitted_common_first_pair_domain':18}
 return calibrations,local,groups,allubs,counts

def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';gp=H/'dependency_graph.py';lp=P/'original_middle_span_deficit/README.md'
 pins.update({str(hp.relative_to(ROOT)):HP,str(gp.relative_to(ROOT)):GP,str(lp.relative_to(ROOT)):LP})
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('generic_K6_line_graph',gp).compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 table=load('generic_K6_line_actual',hp).actual();D=span(VQ);N=span([2,8,16,32])
 calibrations,locals,groups,ubs,localcounts=local_cover(table)
 fc=read(P/(PRE+'full_cross_form18')/'data.json')['all7840_full_original_S_c_physical_geometries']
 contexts=[];families=[];thirdfail=[];afterthird=[];counts=Counter();thirdranks=Counter();pointc=Counter()
 rankone={outer(a,c,3,3)for a,c in product(range(1,8),repeat=2)};assert len(rankone)==49
 parity=Counter()
 for six in product(range(5),repeat=6):
  ps=[0 if z==0 else 1<<(z-1)for z in six]
  if not xor(ps):
   r=rank(ps);assert r<=3;parity[r]+=1
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));ab=list(ubs[beta])
  for a in g['physical_AnnS_mod_x_basis']:
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4 and all(not dot(s,a)for s in S for a in [64]+ab)
  tb=g['physical_T_basis'];assert len(tb)==3 and rank(tb)==3 and 64 not in span(tb)
  mx=[table[a][64]for a in ab];assert rank(mx)==2 and all(not table[u][64]for u in ab[:2])
  ci=len(contexts);contexts.append(dict(physical_context_index=ci,prior_fullcross_physical_geometry_index=gi,
   full_original_AH_S_basis=g['full_original_AH_S_basis'],beta=beta,original_odd_c_W_coordinates=g['original_c_W_coordinates'],
   physical_U_mod_x_basis=ab[:2],physical_first_AnnS_mod_x_basis=ab,physical_T_basis=tb,
   actual_middle_x_full_third_columns=mx,actual_Mx_rank2=2,provided_original_K_first_AnnS_rank3=3,
   necessary_original_full_C_K_span_upper5=5))
  for li in groups[beta]:
   l=locals[li];bb=l['full_original_B_R'];cc=l['full_original_C_R'];au=l['original_A_R_U_coordinates'];families.append([ci,li])
   for z0,z1 in product(range(4),repeat=2):
    aa=[a|((z0>>j&1)<<2)|((z1>>j&1)<<3)for j,a in enumerate(au)];control=[ci,li,z0,z1]
    columns=[table[a][w]^xor(c for av,b,c in zip(aa,bb,cc)if(av>>i&1)and dot(b,w))for i,a in enumerate(ab)for w in WB]
    r=rank(columns);thirdranks[r]+=1;counts['all_complete_original_first_controls']+=1
    if r>5:
     thirdfail.append([control,minor(columns,6)]);counts['positive_actual_full_third_rank6_obstructions']+=1;continue
    old=[table[a][t]^xor(b for av,b,c in zip(aa,bb,cc)if(av>>i&1)and dot(c,t))for i,a in enumerate(ab)for t in tb]
    Jbasis=basis(bb+old);assert len(Jbasis)==5 and all(v in span(Jbasis)for v in bb+old)
    ro=rank(old);assert ro in(4,5)
    rec=dict(original_control=control,original_A_R_AnnS_coordinates=aa,all12_actual_K_full_middle_columns=old,
     actual_K_middle_rank=ro,joined_original_BR_and_J_K_rank5=5,complete_joined_middle_span_basis5=Jbasis,
     necessary_provided_original_K_pair_rank_upper4=4)
    if ro==5:
     rec['reason']='positive_actual_K_pair_rank5_above_original_BG7_deficit_upper4';rec['positive_actual_five_minor']=minor(old,5)
     counts['positive_actual_full_middle_rank5_deficit_obstructions']+=1
    else:
     q=l['physical_q'];u=next(a for i,a in enumerate(ab[:2])if l['rho_U']>>i&1);fb=[u]+ab[2:];assert rank([q]+fb)==4
     aco={lin(ab,z):z for z in range(16)}
     def residual(a,t):return table[a][t]^xor(b for av,b,c in zip(aa,bb,cc)if dot(av,aco[a])and dot(c,t))
     assert all(not residual(q,t)for t in span(tb))
     values=[residual(a,t)for a,t in product(fb,tb)];rows=[sum((v>>j&1)<<i for i,v in enumerate(values))for j in range(8)]
     SS=span(rows);assert len(SS)==16;points=sorted(SS&rankone);pr=rank(points);pointc[len(points),pr]+=1
     rec.update(physical_first_AnnS_mod_q_basis=fb,all8_actual_K_pair_image_rows=rows,complete_actual_pair_four_space=sorted(SS),
      all_nonzero_rankone_points=points,rankone_point_span_rank=pr)
     if pr<4:
      rec['reason']='complete_actual_rankone_points_fail_to_generate_provided_four_space';counts['positive_complete_rankone_generation_obstructions']+=1
     else:
      assert len(points)==pr==4;rec['reason']='four_independent_rankone_points_need8_original_zero_sum_terms_above6'
      counts['positive_four_point_six_slot_parity_obstructions']+=1
    afterthird.append(rec)
 assert len(contexts)==1152 and len(families)==13920
 assert counts=={'all_complete_original_first_controls':222720,'positive_actual_full_third_rank6_obstructions':211200,
  'positive_actual_full_middle_rank5_deficit_obstructions':8928,'positive_complete_rankone_generation_obstructions':2532,
  'positive_four_point_six_slot_parity_obstructions':60},counts
 assert len(afterthird)==11520 and len(thirdfail)==211200
 bg=read(P/(PRE+'G_rank7_form18')/'data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert dot(table[fw[i]][fw[j]],fw[k])==dot(table[1<<i][1<<j],1<<k);cells+=1
 assert cells==14336
 out=dict(scope='Generic originalG6/R2 nonzero common first-U-line impossible insidepreciseP3H5active22; no third-Wrank/Hcount/selectedBvalue premise.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  all21_complete_original_beta_rho_quotient_and_paired_cases=calibrations,
  all108_complete_original_local_R2_profiles=locals,complete_local_domain_census=dict(localcounts),
  all1152_separate_original_S_c_physical_contexts=contexts,
  all13920_complete_original_first_families=families,first_family_schema=['physical_context_index','original_local_R2_index'],
  every_first_family_keeps_all16_completing_word_pairs=True,
  all211200_positive_actual_full_third_six_minors=thirdfail,
  full_third_minor_schema=['original_control_context_local_word0_word1','selected_columns_coordinate_rows_literal_binary_square'],
  all11520_original_remaining_controls_with_positive_middle_rank_or_rankone_parity_obstruction=afterthird,
  complete_obstruction_census=dict(counts),actual_full_third_rank_census={str(k):v for k,v in sorted(thirdranks.items())},
  final_pair_rankone_point_census=[dict(points=p,span_rank=r,count=n)for(p,r),n in sorted(pointc.items())],
  all15625_ordered_four_point_six_slot_zero_sum_rank_census={str(k):v for k,v in sorted(parity.items())},
  full_original_R_B_and_C_fixed_only_by_quotient_then_separate_minimal_full_third_matrix=True,
  all_original_R_first_S_shifts_and_invisible_K_lifts_retained=True,
  no_full_original_K_third_W_rank_or_selected_point_or_H_count_premise=True,
  actual_c_contexts_not_merged_by_equal_S=True,no_first_weight4_or_CWrank3_filter=True,
  original_K_all_ones_pair_relation_preserves_zeros_and_repetitions=True,
  actual_transport_coefficients=cells,generic_original_K6_first_U_line_excluded=True,
  whole_selected_B9_excluded=False,whole_P3H5_branch_excluded=False,
  full_schema_resolved_dependency_graph=graph,solver_calls=0,formal_pending=True,
  production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
 assert out==json.loads(json.dumps(out)),'Complete payload must be JSON normalized'
 return out

def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='GENERIC_ORIGINAL_G6_R2_FIRST_U_LINE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),
  complete_original_S_c_contexts=1152,complete_original_first_controls=222720,
  positive_actual_six_minors=211200,positive_middle_rank5_minors=8928,
  complete_rankone_generation_failures=2532,positive_six_slot_parity_failures=60,
  seconds=time.monotonic()-tick,generic_original_K6_first_U_line_excluded=True,
  whole_selected_B9_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

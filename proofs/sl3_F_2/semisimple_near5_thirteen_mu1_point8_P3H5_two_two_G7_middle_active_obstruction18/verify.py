"""Exactly seven original G middle factors active at x: full original-lift obstruction."""
from pathlib import Path
from itertools import product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PRE='semisimple_near5_thirteen_mu1_point8_P3H5_two_two_'
FC='98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef';FS='aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'
HP='332e1a8391148f034a7e509e5b2a43f55f26a00e79f7456f5d13d36e5d900695';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
WB=[1,4,64,128];DB=[1,4,128];NB=[2,8,16,32]
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def read(p):return json.loads(Path(p).read_text())
def load(n,p):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def xor(vs):
 s=0
 for v in vs:s^=v
 return s
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,z):return xor(v for j,v in enumerate(bs)if z>>j&1)
def span(bs):
 s={0}
 for v in bs:s.update(v^w for w in tuple(s))
 return s
def rank(bs):
 p={}
 for v in bs:
  while v:
   j=v&-v
   if j in p:v^=p[j]
   else:p[j]=v;break
 return len(p)
def basis(vs):
 b=[]
 for v in sorted(set(vs)):
  if rank(b+[v])>len(b):b.append(v)
 return b
def minor(vs,r):
 ii=[]
 for i,v in enumerate(vs):
  if rank([vs[j]for j in ii]+[v])>len(ii):ii.append(i)
  if len(ii)==r:break
 assert len(ii)==r
 jj=[];rows=[]
 for j in range(8):
  z=sum((vs[i]>>j&1)<<k for k,i in enumerate(ii))
  if rank(rows+[z])>len(rows):jj.append(j);rows.append(z)
  if len(jj)==r:break
 assert len(jj)==r
 sq=[sum((vs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii];assert rank(sq)==r
 return[ii,jj,sq]
def outer(a,c):return xor(c<<(3*i)for i in range(4)if a>>i&1)
def factor(p):
 rows=[p>>(3*i)&7 for i in range(4)];c=next(v for v in rows if v);a=sum((v!=0)<<j for j,v in enumerate(rows));assert all(v in(0,c)for v in rows)and outer(a,c)==p;return[a,c]
def solve(rows):
 piv={}
 for ri,(v,b)in enumerate(rows):
  mask=1<<ri
  while v:
   k=v&-v
   if k in piv:w,c,z=piv[k];v^=w;b^=c;mask^=z
   else:piv[k]=(v,b,mask);break
  if not v and b:return None,mask
 out=0
 for k,(v,b,m)in sorted(piv.items(),reverse=True):
  if dot(v,out)^b:out^=k
 assert all(dot(v,out)==b for v,b in rows)
 return out,None
def compute():
 fp=P/(PRE+'full_cross_form18');hp=P/(PRE+'own_point8_H4_R_domain18')/'independent_audit.py';gp=H/'dependency_graph.py'
 pins={str(p.relative_to(ROOT)):h for p,h in((fp/'data.json',FC),(fp/'verify.py',FS),(hp,HP),(gp,GP))}
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 graph=load('G8primary_graph',gp).compute(pins);assert not graph['errors']and graph['all_transitive_shortcuts_redundant']
 im=load('G8primary_actual',hp).actual();fc=read(fp/'data.json')['all7840_full_original_S_c_physical_geometries'];W=span(WB);D=span(DB);N=span(NB)
 r1=sorted(outer(a,c)for a,c in product(range(1,16),range(1,8)));assert len(set(r1))==105
 smallr1={sum(c<<(3*i)for i in range(2)if a>>i&1)for a,c in product(range(1,4),range(1,8))};smallgeos={}
 for beta0 in sorted(D-{0}):
  ub=[]
  for u in sorted(w for w in W if not dot(beta0,w)):
   if rank([64]+ub+[u])>len(ub)+1:ub.append(u)
  vals=[im[u][w]for u,w in product(ub,DB)];rows=[sum((v>>j&1)<<i for i,v in enumerate(vals))for j in range(8)];k0=span(rows)
  assert len(ub)==2 and len(k0)==8 and rank(k0&smallr1)==2
  spaces=sorted({tuple(sorted(span(list(k0)+[p])))for p in smallr1-k0 if rank(span(list(k0)+[p])&smallr1)==4});assert len(spaces)==3
  common=[]
  for sp0 in spaces:
   for rho in range(1,4):
    pts=sorted(set(sp0)&{sum(c<<(3*i)for i in range(2)if rho>>i&1)for c in range(8)});assert rank(pts)<=2
    common.append(dict(provided_small_four_space=list(sp0),nonzero_first_U_line=rho,complete_common_first_intersection=pts,intersection_rank=rank(pts)))
  smallgeos[beta0]=dict(beta=beta0,physical_U_mod_x_basis=ub,all6_actual_small_full_middle_columns=vals,actual_small_opposite_image_basis=basis(k0),all_three_complete_provided_pair_four_spaces=[list(z)for z in spaces],all9_complete_common_first_intersection_bounds=common)
 contexts=[];profiles=[];certs=[];census=Counter();relc=Counter();r1c=Counter();middle_readouts=0
 formW={sum(dot(v,w)<<j for j,w in enumerate(WB)):v for v in span(WB)};assert len(formW)==16
 for gi,g in enumerate(fc):
  if g['reason']!='retained_complete_original_pair_space_and_kernel_domain':continue
  S=span(g['full_original_AH_S_basis']);beta=next(b for b in D-{0}if any((b^n)in S for n in N));ab=[]
  for u in sorted(w for w in W if not dot(beta,w)):
   if rank([64]+ab+[u])>len(ab)+1:ab.append(u)
  assert len(ab)==2
  for a in g['physical_AnnS_mod_x_basis']:
   if rank([64]+ab+[a])>len(ab)+1:ab.append(a)
  assert len(ab)==4 and all(not dot(a,s)for a in ab+[64]for s in S)
  tb=g['physical_T_basis'];assert rank(tb)==3 and span(tb)|{t^64 for t in span(tb)}==W
  mx=[im[a][64]for a in ab];p2=span(sum((v>>j&1)<<i for i,v in enumerate(mx))for j in range(8));assert p2=={0,4,8,12}and rank(mx)==2 and mx[:2]==[0,0]
  third=[im[a][w]for a,w in product(ab,WB)];tr=rank(third);assert tr in(5,7)
  ci=len(contexts);ct=dict(physical_context_index=ci,prior_fullcross_physical_geometry_index=gi,full_original_AH_S_basis=g['full_original_AH_S_basis'],beta=beta,actual_odd_c_W_coordinates=g['original_c_W_coordinates'],physical_first_AnnS_mod_x_basis=ab,physical_T_basis=tb,actual_middle_x_full_third_columns=mx,all16_actual_full_third_columns=third,actual_full_third_rank=tr);contexts.append(ct);census['all1152_original_physical_contexts']+=1
  if tr==7:
   ct.update(reason='positive_actual_full_third7_above_original_G8_upper6',positive_actual_seven_minor=minor(third,7));census['positive_actual_third7_contexts']+=1;continue
  tensor=[im[a][t]for a,t in product(ab,tb)];actualrows=[sum((v>>b&1)<<j for j,v in enumerate(tensor))for b in range(8)];K=span(actualrows);assert len(K)==32
  groups=defaultdict(list)
  for p in r1:groups[min(p^k for k in K)].append(p)
  inside=groups.pop(0,[]);assert rank(inside)<5
  extensions=[];fail=[]
  for q,pts in sorted(groups.items()):
   ps=sorted(inside+pts);rr=rank(ps)
   if rr==6:extensions.append((sorted(span(list(K)+[q])),ps))
   else:assert rr<6;fail.append(dict(nonzero_coset=q,all_rankone_points=ps,rankone_span_dimension=rr))
  assert len(extensions)==1;pairspace,points=extensions[0];assert span(points)==set(pairspace)
  relations=[z for z in range(1,1<<len(points))if not lin(points,z)];weights=sorted(z.bit_count()for z in relations);r1c[len(points)]+=1
  ct.update(actual_full_middle_tensor_columns=tensor,all8_actual_opposite_image_rows=actualrows,actual_full_middle_image_rank=5,all_rankone_points_in_actual_image=inside,complete_failed_rankone_cosets=fail,unique_complete_provided_pair_six_space=pairspace,all_nonzero_rankone_points=points,all_nonzero_rankone_relation_words=relations)
  if len(points)==7:
   assert weights==[3]and rank([points[j]for j in range(7)if relations[0]>>j&1])==2
   ct.update(reason='original_seven_K_zero_sum_span_at_most4_plus_single_R_below6',minimum_zero_sum_K_spanning_five_slot_count=9);census['seven_rankone_point_triangle_parity_contexts']+=1;continue
  assert len(points)==8 and weights==[3,6,7];census['eight_rankone_point_exception_contexts']+=1
  ct['reason']='complete_original_circuit_profiles_then_actual_full_C_N_inconsistency'
  sequences=[]
  for z in relations:
   supp=[points[j]for j in range(8)if z>>j&1];r=rank(supp);cost=z.bit_count()+2*max(0,5-r);relc[str(z.bit_count())+'_'+str(r)+'_'+str(cost)]+=1
   if z.bit_count()==3:assert cost==9
   elif z.bit_count()==7:
    assert r==6
    for p in [0]+points:sequences.append(('seven_circuit_K_R_arbitrary',supp+[p]))
   else:
    assert z.bit_count()==6 and r==5;outside=[p for p in points if p not in span(supp)];assert len(outside)==2
    for p in outside:sequences.append(('six_circuit_zero_K_R_outside',supp+[0,p]))
  assert len(sequences)==11
  csection={sum(dot(v,t)<<j for j,t in enumerate(tb)):v for v in D};assert len(csection)==8
  for kind,ps in sequences:
   assert len(ps)==8 and xor(ps[:7])==0 and rank(ps)==6
   pairs=[factor(p)if p else None for p in ps]
   zeroforms=[[a,c]for a,c in product(range(16),range(8))if not a or not c]if 0 in ps else[None]
   assert len(zeroforms)==(23 if 0 in ps else 1)
   for zero in zeroforms:
    fs=[zero if p is None else p for p in pairs];aa=[p[0]for p in fs];cc=[csection[p[1]]for p in fs];assert rank(aa)==4
    small=[xor(sum(dot(c,w)<<k for k,w in enumerate(DB))<<(3*j)for j in range(2)if a>>j&1)for a,c in zip(aa,cc)];assert rank(small)==4
    eq=[sum((p>>j&1)<<i for i,p in enumerate(ps))for j in range(12)];ker=[z for z in range(1,256)if not lin(ps,z)];kb=basis(ker);assert len(ker)==3 and len(kb)==2 and 127 in ker
    bx=next(z for z in range(4)if lin(kb,z)==127);baseB=[0]*8
    for b in range(8):
     sol,fail=solve([(v,actualrows[b]>>j&1)for j,v in enumerate(eq)]);assert fail is None
     for i in range(8):baseB[i]|=(sol>>i&1)<<b
    assert all(not dot(b,64)for b in baseB)
    assert all(im[a][t]==xor(baseB[j]for j in range(8)if (aa[j]>>i&1)and dot(cc[j],t))for i,a in enumerate(ab)for t in tb)
    assert all(im[a][w]==xor(baseB[j]for j in range(8)if (aa[j]>>i&1)and dot(cc[j],w))for i,a in enumerate(ab[:2])for w in DB);middle_readouts+=48
    pi=len(profiles);pr=dict(profile_index=pi,physical_context_index=ci,original_eight_slot_pair_profile=ps,profile_type=kind,zero_product_effective_orientation=zero,original_first_AnnS_words=aa,original_third_W_representatives=cc,particular_full_original_middle_columns=baseB,complete_original_pair_kernel_basis=kb,original_middle_parameter_own_bits=bx,actual_small_pair_rank=4);profiles.append(pr)
    for z0,z1 in product(range(16),repeat=2):
     if (z0>>2&1)!=(bx&1)or(z1>>2&1)!=(bx>>1&1):continue
     l0,l1=formW[z0],formW[z1];BB=[baseB[i]^(l0 if kb[0]>>i&1 else 0)^(l1 if kb[1]>>i&1 else 0)for i in range(8)]
     assert [dot(b,64)for b in BB]==[1]*7+[0]and rank(sum(dot(b,w)<<j for j,w in enumerate(WB))for b in BB)==4
     equations=[]
     for aidx,a in enumerate(ab):
      for w in WB:
       for k in range(8):
        const=xor((aa[i]>>aidx&1)*dot(BB[i],w)*(cc[i]>>k&1)for i in range(8))
        coeff=xor(1<<(4*i+j)for i in range(8)if aa[i]>>aidx&1 and dot(BB[i],w)for j,n in enumerate(NB)if n>>k&1)
        equations.append((coeff,(im[a][w]>>k&1)^const))
     sol,mask=solve(equations);assert sol is None and mask is not None
     assert xor(equations[j][0]for j in range(128)if mask>>j&1)==0 and xor(equations[j][1]for j in range(128)if mask>>j&1)==1
     certs.append(dict(profile_index=pi,original_middle_W_parameter_words=[z0,z1],positive_original_equation_XOR_mask=mask,coefficient_rank=rank(v for v,b in equations)));census['positive_original_full_C_N_systems']+=1;census[kind+'_systems']+=1
 assert len(contexts)==1152 and census['positive_actual_third7_contexts']==1092 and census['seven_rankone_point_triangle_parity_contexts']==48 and census['eight_rankone_point_exception_contexts']==12
 assert r1c=={7:48,8:12}and len(profiles)==924 and len(certs)==59136 and census['seven_circuit_K_R_arbitrary_systems']==23808 and census['six_circuit_zero_K_R_outside_systems']==35328
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 return dict(scope='Precise point8 P3H5 active22 original G8 cannot have exactly seven full B_j(x)=1. No selected Bpoint or Hcount premise. No wholebranch/global claim.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,full_schema_resolved_dependency_graph=graph,all1152_complete_original_physical_contexts=contexts,all105_nonzero_rankone_four_by_three_points=r1,all7_actual_small_pair_four_space_and_common_first_domains=list(smallgeos.values()),all8_exact_original_single_R_slot_permutations=[dict(original_R_slot=r,original_K_slots=[j for j in range(8)if j!=r],simultaneous_original_G_slot_permutation=[j for j in range(8)if j!=r]+[r])for r in range(8)],complete_original_domain_census=dict(census),complete_eight_point_relation_weight_rank_cost_census=dict(relc),rankone_point_census={str(k):v for k,v in sorted(r1c.items())},all924_complete_original_effective_factor_profiles=profiles,all59136_positive_original_full_third_lift_inconsistency_certificates=certs,all23_effective_zero_product_orientations_retained=True,original_full_middle_affine_pair_kernel_parameter_forms=2,all64_middle_W_parameter_choices_after_original_own_bits=True,all32_original_full_third_N_bits_independent=True,all_full_first_S_shifts_and_full_middle_N_parameter_lifts_retained=True,all_actual_small_full_middle_readout_coefficients=middle_readouts,all_actual_centers_covered_by_pinned_simultaneous_transports=True,no_selected_B_point_or_Hcount_premise=True,no_full_R_third_rank_assumption=True,generic_original_G7_seven_middle_active_excluded=True,whole_selected_B_point_excluded=False,whole_P3H5_branch_excluded=False,solver_calls=0,formal_pending=True,production_admitted=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute();assert d==json.loads(json.dumps(d)),'NoncanonicalJSONbeforefreeze'
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='COMPLETE_ORIGINAL_G7_SEVEN_MIDDLE_ACTIVE_FULL_COEFFICIENT_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),complete_original_physical_contexts=1152,positive_actual_third7_contexts=1092,triangle_parity_contexts=48,eight_point_exception_contexts=12,complete_original_effective_factor_profiles=924,positive128equation32variable_original_C_N_certificates=59136,seconds=time.monotonic()-st,generic_original_G7_seven_middle_active_excluded=True,selected_B_point_or_Hcount_premise=False,whole_P3H5_branch_excluded=False,formal_pending=True,production_admitted=False,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

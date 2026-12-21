"""Complete original R4 full-middle/AnnS/third-W necessary domain, no scratch imports."""
from pathlib import Path
from itertools import product,combinations,combinations_with_replacement
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_form18':('eb26cbe51afdfc6ca0cfa9693ac776d172cbfe3466d37058c560917ce127b58d','888772ae0e5cb4b89af81d1b5ba5b71dd73735b6106adcaad503abdc990d0134'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point7_D_remainders_obstruction18':('0ddb2cc7f89bc6adbf52752f7e66da54997614a935064bbfd1fde0ca023e474a','38b5210f62dc1d06860178df60c58c79b835ea4cd83d08cdf8ad82a601b10e60'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_pair_form18':('b435b07b40d1af614d591112efa5b9996d1ea5ddc549584dd6ec61149ff665f9','c006a58f5e34a721baca0a9bf1efc008b0cb91d10d3ce886947be49cd3910ce3'),
 'alternating_2x3x3_rankone_extensions_F2':('585abb21b6439ffe52a38c199eec14ca8c68bed9e0c51e6b30deacfb1218189f','df147894e5e78054cb0b611be7507fbfe3ca468cade9cdc4e099b150878123ae')}
HP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def load(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 bs=[];s={0}
 for v in sorted(vs):
  if v not in s:bs.append(v);s|={v^w for w in tuple(s)}
 return bs
def rank(vs):return len(basis(vs))
def lin(vs,z):
 r=0
 for i,v in enumerate(vs):
  if z>>i&1:r^=v
 return r
def pair(a,c,n):return sum(((a>>i)&1)*((c>>j)&1)<<(n*i+j)for i in range(4)for j in range(n))
def contradiction(eq):
 ps={}
 for i,(row,rhs)in enumerate(eq):
  mask=1<<i
  while row:
   p=row&-row
   if p in ps:r,h,m=ps[p];row^=r;rhs^=h;mask^=m
   else:ps[p]=row,rhs,mask;break
  else:
   if rhs:
    rr=0;hh=0
    for j,(r,h)in enumerate(eq):
     if mask>>j&1:rr^=r;hh^=h
    assert rr==0 and hh==1;return mask
 return None

def affine(eq,n):
 ps={}
 for row,rhs in eq:
  while row:
   p=row&-row
   if p in ps:r,h=ps[p];row^=r;rhs^=h
   else:ps[p]=row,rhs;break
  else:
   if rhs:return None
 def solution(free,inhom):
  v=free
  for p,(row,h)in sorted(ps.items(),reverse=True):
   if dot(row,v)^(h if inhom else 0):v^=p
  return v
 base=solution(0,True);gens=[solution(1<<j,False)for j in range(n)if 1<<j not in ps]
 assert rank(gens)==len(gens)==n-len(ps)
 assert all(dot(r,base)==h for r,h in eq)and all(not dot(r,g)for r,h in eq for g in gens)
 return base,gens

def separation(E,ro):
 witness=next((v,f)for v in sorted(E)for f in range(1,256)if dot(v,f)and all(not dot(z,f)for z in ro))
 assert witness[0]in E and dot(*witness)==1;return dict(vector_outside_rankone_span=witness[0],separating_functional=witness[1],all_rankone_pairings_zero=True,vector_pairing_one=True)

def large_minor(images):
 cols=[]
 for j,c in enumerate(images):
  if rank([images[i]for i in cols]+[c])>len(cols):cols.append(j)
  if len(cols)==5:break
 assert len(cols)==5
 rows=next(rs for rs in combinations(range(8),5)if rank(sum(((images[c]>>r)&1)<<j for j,c in enumerate(cols))for r in rs)==5)
 entries=[[images[c]>>r&1 for c in cols]for r in rows]
 return dict(opposite_input_pair_indices=cols,full_middle_coordinate_indices=list(rows),positive_5_by_5_actual_entries=entries,determinant_one=True)

def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 A=load('h3_domain_actual',hp);DG=load('h3_domain_graph',gp);graph=DG.compute(pins);assert not graph['errors']and graph['all_transitive_shortcuts_redundant']
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json')
 geoms={tuple(g['full_original_AH_S_basis']):g for g in fd['all7840_full_original_S_c_physical_geometries']};assert len(geoms)==980
 byS={}
 for g in fd['all7840_full_original_S_c_physical_geometries']:
  if g['reason']=='retained_complete_original_pair_space_and_kernel_domain':byS.setdefault(tuple(sorted(span(g['full_original_AH_S_basis']))),[]).append(g)
 wb=[1,4,64,128];vq=[1,4,128];W=span(wb);D=span(vq)
 planes=sorted({tuple(sorted(span([a,b])))for a,b in combinations(W-{0},2)if 64 not in span([a,b])});assert len(planes)==28
 rankones={pair(a,c,2)for a,c in product(range(1,16),range(1,4))};factor2={pair(a,c,2):(a,c)for a,c in product(range(1,16),range(1,4))};assert len(rankones)==45
 geometry=[];census=Counter();frames=[];seen=set();A_bad=[];A_families=[]
 def add_frame(gi,aa,bb,cw,stratum,extra):
  key=gi,tuple(aa),tuple(bb),tuple(cw)
  if key in seen:return
  seen.add(key);r=geometry[gi];ab=r['physical_first_AnnS_mod_x_basis'];tb=r['physical_third_T0_basis'];S=span(r['full_original_AH_S_basis'])
  assert all(not dot(b,64)for b in bb)and rank(bb)>=3
  assert all(A.tau(a,1<<j,t)==sum((aa[i]>>k&1)*dot(bb[i],1<<j)*dot(lin(vq,cw[i]),t)for i in range(4))%2 for k,a in enumerate(ab)for j,t in product(range(8),tb))
  frames.append(dict(original_R_frame_index=len(frames),actual_geometry_index=gi,stratum=stratum,full_original_AH_S_basis=r['full_original_AH_S_basis'],physical_first_AnnS_mod_x_basis=ab,physical_third_T0_basis=tb,full_original_B_R=bb,original_A_R_AnnS_coordinates=aa,original_C_R_W_codes=cw,all_original_A_R_full_S_shifts_free=True,all_original_C_R_full_N_shifts_free=True,**extra))
  census['complete_R_frames_'+stratum]+=1
 for S0,g in geoms.items():
  S=span(S0);ab=g['physical_AnnS_mod_x_basis'];assert len(ab)==4
  beta=next(z for z in D-{0}if any(all(dot(z,w)==dot(s,w)for w in W)for s in S));U={u for u in W if not dot(beta,u)};ub=[];us={0,64}
  for u in sorted(U):
   if u not in us:ub.append(u);us=span([64]+ub)
  assert len(ub)==2;firstcoords={lin([64]+ab,z):z>>1 for z in range(32)};uv=[firstcoords[u]for u in ub]
  smallcols=[A.image(u,w)for u,w in product(ub,vq)];smallrows=[sum(((im>>j)&1)<<k for k,im in enumerate(smallcols))for j in range(8)];smallK=span(smallrows);assert len(smallK)==8
  for T0 in planes:
   gi=len(geometry);tb=basis(T0);gamma=next(z for z in D-{0}if all(not dot(z,t)for t in T0));gcode=sum(dot(gamma,w)<<j for j,w in enumerate(vq))
   images=[A.image(a,t)for a,t in product(ab,tb)];rows=[sum(((im>>j)&1)<<k for k,im in enumerate(images))for j in range(8)];K=span(rows);r=rank(rows);ro=K&rankones
   possible=[z for z in byS.get(tuple(sorted(S)),[])if set(T0)<=span(z['physical_T_basis'])]
   rec=dict(actual_geometry_index=gi,full_original_AH_S_basis=list(S0),physical_first_AnnS_mod_x_basis=ab,physical_third_T0_basis=tb,physical_beta=beta,physical_gamma=gamma,physical_U_mod_x_basis=ub,actual_full_middle_image_basis=basis(images),actual_projected_middle_pair_rows8=rows,actual_middle_rank=r,all_rankone_points_in_actual_image=sorted(ro),intrinsic_rankone_span_rank=rank(ro),permitted_original_odd_c_W_choices=sorted(z['original_c_W_coordinates']for z in possible))
   geometry.append(rec);census['all_physical_geometries']+=1
   if not possible:rec['reason']='excluded_by_reviewed_complete_fullcross_S_c_domain';census[rec['reason']]+=1;continue
   if r>4:rec.update(reason='positive_middle_flattening_rank_above_four',positive_rank5_minor=large_minor(images));census[rec['reason']]+=1;continue
   if r==4:
    if rank(ro)<4:rec.update(reason='minimal_four_pair_image_not_rankone_generated',positive_separation=separation(K,ro));census[rec['reason']]+=1;continue
    extensions={tuple(sorted(K)):ro}
   else:
    assert r in(2,3)and rank(ro)<r
    cosets={}
    for p in rankones-K:cosets.setdefault(tuple(sorted(span(list(K)+[p]))),p)
    extensions={};failed=[]
    for E,p in sorted(cosets.items()):
     ros=set(E)&rankones
     if rank(ros)==r+1:extensions[E]=ros
     else:failed.append(dict(extra_rankone_coset_representative=p,rankone_points=sorted(ros),positive_separation=separation(set(E),ros)))
    rec['all_failed_one_rankone_coset_extensions']=failed
    if not extensions:rec['reason']='no_rankone_generated_r_plus_one_extension';census[rec['reason']]+=1;continue
   rec['reason']='retained_complete_original_R_pair_domain';rec['all_rankone_generated_pair_extensions']=[dict(full_pair_space=list(E),all_rankone_points=sorted(ros))for E,ros in sorted(extensions.items())];census['retained_geometry_rank_'+str(r)]+=1
   if r in(3,4):
    for E,ros in sorted(extensions.items()):
     for ps in combinations(sorted(ros),4):
      if rank(ps)!=4:continue
      census['rank3_rank4_independent_R_pair_bases']+=1;coord={lin(ps,z):z for z in range(16)};masks=[coord[row]for row in rows];bb=[sum(((m>>i)&1)<<j for j,m in enumerate(masks))for i in range(4)];assert rank(bb)==r
      aa,cc=map(list,zip(*(factor2[p]for p in ps)));au=[sum(dot(a,u)<<j for j,u in enumerate(uv))for a in aa]
      lifts=[[code for code in range(8)if sum(dot(lin(vq,code),t)<<j for j,t in enumerate(tb))==c]for c in cc];assert all(len(z)==2 for z in lifts)
      for cw in product(*lifts):
       census['rank3_rank4_all_C_W_lift_profiles']+=1;res=[]
       for i,j in product(range(2),range(3)):
        rr=0
        for a,c,b in zip(au,cw,bb):
         if a>>i&1 and c>>j&1:rr^=b
        res.append(smallcols[3*i+j]^rr)
       nz=set(res)-{0}
       if len(nz)>1:continue
       if nz:
        pattern=sum(bool(z)<<j for j,z in enumerate(res));rho=next((a for a in range(1,4)if pair(a,gcode,3)==pattern),None)
        if rho is None:continue
       else:rho=0
       rp=[pair(a,c,3)for a,c in zip(au,cw)];p=pair(rho,gcode,3)if rho else 0
       if rank(rp+[p])!=4:continue
       if span(bb)<=D:census['rank3_rank4_full_B_R_in_D_predecessor_excludes']+=1;continue
       add_frame(gi,aa,bb,list(cw),'middle_rank_'+str(r),dict(positive_original_R_pair_basis=list(ps),known_original_R_A_U_coordinates=au,small_residual_rho_U=rho))
   else:
    assert r==2 and gamma==beta;J=span(images);assert len(J)==4 and len(J&D)==2
    small_r1={pair(a,c,3)for a,c in product(range(1,4),range(1,8))};small_factors={pair(a,c,3):(a,c)for a,c in product(range(1,4),range(1,8))}
    small_ext={}
    for p0 in range(1,64):
     E=span(list(smallK)+[p0])
     if len(E)==16 and rank(E&small_r1)==4:small_ext[tuple(sorted(E))]=sorted(E&small_r1)
    assert len(small_ext)==3;zero=[(0,c)for c in range(8)]+[(a,0)for a in range(1,4)];assert len(zero)==11
    for E,ros in sorted(small_ext.items()):
     for rho in range(1,4):
      p=pair(rho,gcode,3);assert p in smallK
      for ps in combinations_with_replacement([0]+ros,4):
       if rank([p]+list(ps))!=4:continue
       census['rank2_p_plus_R_small_pair_rank4_profiles']+=1;pre={}
       for z in range(32):pre.setdefault(lin([p]+list(ps),z),z)
       masks=[pre[row]>>1 for row in smallrows];baseB=[sum(((m>>i)&1)<<j for j,m in enumerate(masks))for i in range(4)];BJ=span(baseB);assert len(BJ)==4 and BJ<=D
       F=span(list(BJ)+list(J))
       if len(F)!=8:census['rank2_actual_J_plus_D_quotient_rank_above3']+=1;continue
       lam=next(z for z in range(1,16)if lin(ps,z)in(0,p));assert[z for z in range(16)if lin(ps,z)in(0,p)]==[0,lam]
       choices=[zero if z==0 else[small_factors[z]]for z in ps]
       for n in sorted(F-BJ):
        bb=[b^(n if lam>>i&1 else 0)for i,b in enumerate(baseB)];assert span(bb)==F and all(not dot(b,64)for b in bb)
        if any(not any(dot(b,w)for w in wb)for b in bb):census['rank2_original_R_B_W_zero']+=1;continue
        Fb=basis(BJ)+[n];jc={lin(Fb,z):z for z in range(8)};absB=[jc[b]for b in bb]
        for fc in product(*choices):
         au,cw=map(list,zip(*fc));ct=[sum(dot(lin(vq,c),t)<<k for k,t in enumerate(tb))for c in cw];eq=[]
         for i,j,k in product(range(4),range(3),range(2)):
          target=jc[A.image(ab[i],tb[k])]>>j&1;row=sum(1<<(4*t+i)for t in range(4)if absB[t]>>j&1 and ct[t]>>k&1);eq.append((row,target))
         for t,k in product(range(4),range(2)):eq.append((uv[k]<<(4*t),au[t]>>k&1))
         sol=affine(eq,16)
         if sol is None:
          cert=contradiction(eq);assert cert;census['rank2_actual_A_AnnS_lift_systems_inconsistent']+=1
          A_bad.append(dict(actual_geometry_index=gi,full_original_B_R=bb,original_A_R_U_coordinates=au,original_C_R_W_codes=cw,positive_32_equation_XOR_mask=cert));continue
         base,gens=sol;assert len(gens)<=4;census['rank2_complete_A_AnnS_affine_families']+=1
         ai=len(A_families);A_families.append(dict(actual_geometry_index=gi,full_original_B_R=bb,original_A_R_U_coordinates=au,original_C_R_W_codes=cw,base16=base,all_generators16=gens,exact_nullity=len(gens),literal_equations=[list(e)for e in eq]))
         for choice in range(1<<len(gens)):
          af=base^lin(gens,choice);aa=[af>>(4*i)&15 for i in range(4)]
          add_frame(gi,aa,bb,cw,'middle_rank_2',dict(original_small_R_pair_multiset=list(ps),active_original_small_pair=p,original_R_quotient_relation_word=lam,original_middle_D_parts=baseB,original_middle_extra_vector=n,complete_A_affine_family_index=ai,complete_A_affine_choice=choice))
 assert len(geometry)==27440 and len(frames)==41436
 assert census['complete_R_frames_middle_rank_2']==12384 and census['complete_R_frames_middle_rank_3']+census['complete_R_frames_middle_rank_4']==29052
 assert len(A_bad)==71208 and len(A_families)==4608
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tau(fw[i],fw[j],fw[k])==A.tau(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete necessary original R domain for selectedB7 H3G4 rho different beta, no negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,complete_census=dict(census),all27440_actual_R_only_geometry_contexts=geometry,all41436_complete_original_R_frames=frames,all71208_positive_inconsistent_original_A_lift_systems=A_bad,all4608_complete_original_A_lift_affine_families=A_families,all_original_A_R_S_lifts_and_all16_original_C_R_N_lifts_free=True,rank2_zero_product_factor_orientations=11,rank2_zero_and_repeated_products_retained=True,actual_transport_coefficients=cells,full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B7_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])

def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_B7_H3_DISTINCT_COMPLETE_ORIGINAL_R_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),complete_original_R_frames=41436,rank2_original_zero_orientations=11,positive_A_lift_inconsistencies=71208,seconds=time.monotonic()-st,selected_B7_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

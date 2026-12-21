"""Complete necessary B6 original R6 full A/B and affine C_N lift domain."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter,defaultdict
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_form18':('5adbf006dc4edebfb206e2ff4c9dd214b9a1c704b86a308a8e9a8e0199a6a38b','20dfd22dd90c65768a846daec2bf240608f962814abcf096b8484585442e571b'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_own_point6_C_rank18':('0d42d6f60a7fd5095accade320f411098cf728c3d950076f7be5f6224b3390b5','d137fa635140f56a8bea543358a50d2cab9b4e109fd1a8d8ee37584cb0f86b99'),
 'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18':('98bfdc4d92e0b8160325f60db724ac462794c9164010b508449c5415e2bf06ef','aaadedb7bbadb7aac9a0914dbb9ec459914829fe79b8a08cdb51dd588eabde58')}
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef';GP='24863c504b5ced04d8acb531131d74f44fd374a554eb3a64598900c3b767fd79'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()&1
def span(bs):
 s={0}
 for b in bs:s|={v^b for v in tuple(s)}
 return s
def basis(vs):
 out=[]
 for v in vs:
  for b in out:v=min(v,v^b)
  if v:out.append(v);out.sort(reverse=True)
 return out
def lin(bs,z):
 out=0
 for i,b in enumerate(bs):
  if z>>i&1:out^=b
 return out
def coords(bs):return{lin(bs,z):z for z in range(1<<len(bs))}
def pair(a,c):return sum(((a>>i)&1)*((c>>j)&1)<<(3*i+j)for i in range(4)for j in range(3))
def factors(p):
 j=next(j for j in range(3)if any(p>>(3*i+j)&1 for i in range(4)));a=sum((p>>(3*i+j)&1)<<i for i in range(4));i=next(i for i in range(4)if a>>i&1);c=p>>(3*i)&7;assert pair(a,c)==p
 return a,c
def full_reconstruct(ps,rows):
 co=coords(ps)
 if len(co)!=64 or any(row not in co for row in rows):return None
 return[sum(((co[row]>>i)&1)<<j for j,row in enumerate(rows))for i in range(6)]
def affine_rank(eq):
 piv={}
 for row,rhs in eq:
  while row:
   j=row.bit_length()-1
   if j in piv:r,h=piv[j];row^=r;rhs^=h
   else:piv[j]=(row,rhs);break
  else:assert not rhs
 return len(piv)
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';gp=H/'dependency_graph.py';pins[str(hp.relative_to(ROOT))]=HP;pins[str(gp.relative_to(ROOT))]=GP
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 sp=importlib.util.spec_from_file_location('R6_lifts_graph',gp);DG=importlib.util.module_from_spec(sp);sp.loader.exec_module(DG);graph=DG.compute(pins);assert not graph['errors'],graph['errors'];assert graph['all_transitive_shortcuts_redundant']
 sp=importlib.util.spec_from_file_location('R6_lifts_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 def im(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
 fd=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_full_cross_form18/data.json');gs=[g for g in fd['all7840_full_original_S_c_physical_geometries']if g['reason']=='retained_complete_original_pair_space_and_kernel_domain'and g['actual_effective_pair_image_rank']==5];assert len(gs)==240
 newbyL=defaultdict(list)
 for ni,g in enumerate(gs):newbyL[tuple(sorted(span(g['original_C_L_plane_basis'])))].append((ni,g))
 wb=[1,4,64,128];vq=[1,4,128];W=span(wb);D=span(vq);N={n for n in range(256)if all(not dot(n,w)for w in wb)};nb=basis(N);assert len(nb)==4
 dmap={sum(dot(d,w)<<i for i,w in enumerate(wb)):d for d in D};assert len(dmap)==8
 def wcode(a):return sum(dot(a,w)<<i for i,w in enumerate(wb))
 tally=Counter();dependent=[];frames=[];geo=[];history=hashlib.sha256()
 def reject(*xs):history.update((json.dumps(xs,separators=(',',':'))+'\n').encode())
 for gi,g in enumerate(gs):
  before=Counter(tally);ab,tb=g['physical_AnnS_mod_x_basis'],g['physical_T_basis'];S=span(g['full_original_AH_S_basis']);an=span([64]+ab);w=next(u for u in sorted(W)if u not in an);wco=coords([64]+tb)
  cWcodes=[sum(dot(c,wco[u]>>1)<<i for i,u in enumerate(wb))for c in range(8)]
  L=span(g['original_C_L_plane_basis']);Q=span(im(64,u)for u in range(256)if all(not dot(l,u)for l in L));assert len(Q)==4
  news=newbyL[tuple(sorted(Q))];rows=[sum(A.tr(a,1<<j,t)<<(3*i+k)for i,a in enumerate(ab)for k,t in enumerate(tb))for j in range(8)];zbase=[im(w,t)for t in tb]
  for ei,ex in enumerate(g['complete_admissible_rankone_extensions']):
   tally['extensions']+=1
   for ps in combinations(ex['all_nonzero_rankone_points'],6):
    tally['six_subsets']+=1
    if len(basis(ps))!=6:reject(gi,ei,ps,'old_dependent');continue
    bs=full_reconstruct(ps,rows);assert bs is not None and len(basis(bs))==5 and D<=span(bs)
    if any(not wcode(b)for b in bs):reject(gi,ei,ps,'old_B_R_W_zero');continue
    aa,cc=map(list,zip(*(factors(p)for p in ps)));cw=[cWcodes[c]for c in cc];assert all(cw)
    tally['old_bases_with_live_B']+=1
    for bits in range(64):
     tally['first_W_profiles']+=1
     z=[zbase[k]^lin(bs,sum(((bits>>i)&1)*((cc[i]>>k)&1)<<i for i in range(6)))for k in range(3)];zz=span(list(Q)+z)
     if len(zz)>8:reject(gi,ei,ps,bits,'residual_Q_rank_above3');continue
     compatible=[(ni,ng)for ni,ng in news if zz<=span(ng['full_original_AH_S_basis'])]
     if not compatible:reject(gi,ei,ps,bits,'no_new_actual_S_c');continue
     tally['residual_first_profiles_retained']+=1
     for ni,ng in compatible:
      tally['reciprocal_geometries_tried']+=1;nab,ntb=ng['physical_AnnS_mod_x_basis'],ng['physical_T_basis']
      nc=[sum(dot(c,wco[t]>>1)<<k for k,t in enumerate(ntb))for c in cc];np=[pair(sum(dot(b,u)<<j for j,u in enumerate(nab)),c)for b,c in zip(bs,nc)];r=len(basis(np));assert r in(4,5,6);tally['reciprocal_pair_rank_'+str(r)]+=1
      if r<6:
       rel=next(k for k in range(1,64)if not lin(np,k));assert rel and not lin(np,rel)
       dependent.append(dict(old_geometry_index=gi,old_extension_index=ei,old_original_six_pair_basis=list(ps),original_A_R_w_bits=bits,new_geometry_index=ni,six_original_reciprocal_pair_products=np,nonzero_original_six_slot_relation=rel,actual_reciprocal_pair_rank=r));continue
      nr=[sum(A.tr(b,1<<j,t)<<(3*i+k)for i,b in enumerate(nab)for k,t in enumerate(ntb))for j in range(8)];afull=full_reconstruct(np,nr);assert afull is not None;tally['new_pair_bases']+=1
      assert all(sum(dot(a,u)<<j for j,u in enumerate(ab))==ac for a,ac in zip(afull,aa));assert all(dot(a,w)==(bits>>i&1)and not dot(a,64)for i,a in enumerate(afull))
      assert len(basis(afull))==5 and D<=span(afull);tally['reciprocal_compatible_bases']+=1
      U={u for u in W if all(not dot(s,u)for s in S)};assert len(U)==8;ub=[];ss={0,64}
      for u in sorted(U):
       if u not in ss:ub.append(u);ss=span([64]+ub)
      assert len(ub)==2
      pab=[sum(dot(a,u)*dot(b,v)<<(3*j+k)for j,u in enumerate(ub)for k,v in enumerate(vq))for a,b in zip(afull,bs)];pr=len(basis(pab));assert pr in(4,5);kb=basis(k for k in range(64)if not lin(pab,k));assert len(kb)==6-pr
      ds=[dmap[c]for c in cw];packed=sum(d<<(8*i)for i,d in enumerate(ds));gens=[sum((n if k>>i&1 else 0)<<(8*i)for i in range(6))for k,n in product(kb,nb)];assert len(basis(gens))==4*(6-pr)
      eq=[]
      for i,c in enumerate(cw):
       for j,u in enumerate(wb):eq.append((u<<(8*i),(c>>j)&1))
      for u,v,j in product(ub,vq,range(8)):
       eq.append((sum(dot(a,u)*dot(b,v)<<(8*i+j)for i,(a,b)in enumerate(zip(afull,bs))),A.tr(u,v,1<<j)))
      er=affine_rank(eq);assert er==48-len(gens);assert all(dot(row,packed)==rhs for row,rhs in eq);assert all(not dot(row,gen)for row,rhs in eq for gen in gens)
      az=sum((not wcode(a))<<i for i,a in enumerate(afull));assert az.bit_count()in(1,2);tally['A_R_W_zero_count_'+str(az.bit_count())]+=1;tally['AB_U_W_pair_rank_'+str(pr)]+=1;tally['full_C_equation_rank_'+str(er)]+=1
      frames.append(dict(old_geometry_index=gi,old_extension_index=ei,new_geometry_index=ni,old_full_original_S_basis=g['full_original_AH_S_basis'],old_original_c_W=g['original_c_W_coordinates'],new_full_original_S_basis=ng['full_original_AH_S_basis'],new_active_C_W_line=ng['original_c_W_coordinates'],old_original_R_six_pair_basis=list(ps),old_physical_free_input_w=w,original_A_R_w_bits=bits,full_reconstructed_original_A_R=afull,full_reconstructed_original_B_R=bs,original_C_R_W_codes=cw,original_A_R_W_zero_word=az,positive_old_pair_basis=list(ps),positive_new_pair_basis=np,
       original_R_U_W_AB_pair_columns=pab,original_R_U_mod_x_basis=ub,original_R_W_mod_x_basis=vq,AB_pair_rank=pr,complete_six_slot_AB_kernel_basis=kb,unique_original_C_D_parts=ds,complete_full_C_family_base48=packed,complete_full_C_family_generators48=gens,all72_literal_full_C_equations=[list(e)for e in eq],full48_variable_equation_rank=er,full_affine_parameter_count=len(gens),full_local_C_lift_family_size=1<<len(gens)))
  geo.append(dict(old_geometry_index=gi,complete_counter_increment=dict(tally-before)))
 expected={'extensions':468,'six_subsets':89526,'old_bases_with_live_B':2298,'first_W_profiles':147072,'residual_first_profiles_retained':1812,'reciprocal_geometries_tried':7020,'reciprocal_pair_rank_4':4896,'reciprocal_pair_rank_5':1152,'reciprocal_pair_rank_6':972,'new_pair_bases':972,'reciprocal_compatible_bases':972,'A_R_W_zero_count_2':900,'A_R_W_zero_count_1':72,'AB_U_W_pair_rank_4':900,'AB_U_W_pair_rank_5':72,'full_C_equation_rank_40':900,'full_C_equation_rank_44':72};assert tally==expected,tally
 assert len(frames)==972 and len(dependent)==6048
 bg=read(P/'semisimple_near5_thirteen_mu1_point8_P3H5_two_two_G_rank7_form18/data.json');cells=0
 for tr in bg['all28_actual_simultaneous_transports']:
  fw=tr['full_input_forward_images8'];assert lin(fw,64)==tr['SEM_center']
  for i,j,k in product(range(8),repeat=3):assert A.tr(fw[i],fw[j],fw[k])==A.tr(1<<i,1<<j,1<<k);cells+=1
 assert cells==14336
 return dict(scope='Complete necessary972 local original R6 fullA/B reconstructions and exact full C_N affine lifts at B6; no full18term expression or branch negative.',source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,
  complete_census=dict(tally),all240_old_geometry_complete_counter_records=geo,all6048_positive_original_reciprocal_dependence_certificates=dependent,all972_complete_original_R_full_lift_families=frames,complete_rejected_candidate_history_digest=history.hexdigest(),actual_transport_coefficients=cells,
  no_original_A_R_W_live_filter=True,no_colored_or_independent_alpha_equals_c_filter=True,actual_reciprocal_T_used_for_full_A_reconstruction=True,full_original_C_N_affine_families_exhaustive_for_R_only_block=True,all_other_original_H_I_K_equations_pending=True,
  full_schema_resolved_dependency_graph=graph,graph_vertices_are_JSON_payloads_not_all_theorem_premises=True,solver_calls=0,formal_pending=True,selected_B6_excluded=False,whole_P3H5_branch_excluded=False,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='PRECISE_P3H5_TWO_TWO_B6_COMPLETE_ORIGINAL_R_LIFT_DOMAIN_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),complete_full_original_R_frames=972,local_C_parameter_counts={'8':900,'4':72},seconds=time.monotonic()-st,selected_B6_excluded=False,formal_pending=True,global_rank_claim=None)
 if args.freeze:(H/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

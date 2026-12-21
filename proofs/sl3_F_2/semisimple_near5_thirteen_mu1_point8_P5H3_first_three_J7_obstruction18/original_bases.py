"""All same-original ten-bases and direct full middle-N XOR obstructions."""
from itertools import combinations
from collections import Counter
import hashlib,json,struct
def compute(F,contexts,geometry,calibrations,catalog,first,im):
 WB=geometry['physical_W_basis'];NB=geometry['physical_N_basis'];EV=[1<<i for i in range(8)];betas=geometry['all7_even_selected_beta_values'];EB=geometry['all7_physical_E_bases'];BE=geometry['all7_middle_W_to_E_coordinate_maps'];wc={F.lin(WB,v):v for v in range(16)}
 def tensor(a,b,c):
  bb=sum(F.dot(b,n)<<j for j,n in enumerate(NB));row=sum(c<<(8*j)for j in range(4)if bb>>j&1)
  return sum(row<<(32*i)for i in range(8)if a>>i&1)
 target=sum(im[1<<i][n]<<(32*i+8*j)for i in range(8)for j,n in enumerate(NB))
 M=[im[64][1<<j]for j in range(8)]
 AC=[sum(tensor(a,1<<j,M[j])for j in range(8))for a in EV]+[sum(tensor(M[j],1<<j,c)for j in range(8))for c in EV]
 NNN=[tensor(a,n,c)for a in NB for n in NB for c in NB]
 counts=Counter();rankcounts=Counter();Bcounts=Counter();records=[];dependencies=[];readouts=hashlib.sha256();maskhash=hashlib.sha256()
 for ci,(ctx,cat,ff)in enumerate(zip(contexts,catalog,first)):
  assert ctx['full_original_AH_S_basis']==cat['S_basis']==ff['S_basis'];J=ctx['actual_third_image_basis20'];cols=ctx['all8_actual_third_slice_matrices20'];ab=ctx['physical_AnnS_mod_x_basis'];zs=ctx['physical_missing_first_inputs'];duals=ctx['full_original_first_covector_dual_basis'];S=ctx['full_original_AH_S_basis']
  broad=[tensor(s,n,c)for s in S for n in NB for c in EV]
  for ei,bi,m1,m2,pa,pb in ff['all_retained_original_F_map_pairs']:
   points=cat['all_extension_R1_points'][ei];eb=list(J)
   for p in points:
    if F.rank(eb+[p])>len(eb):eb.append(p)
   assert len(eb)==10;_,encode,_=F.solver(eb);codes=[encode(p)for p in points];fac=[]
   for p in points:
    b=next((p>>(4*i))&15 for i in range(5)if(p>>(4*i))&15);a=sum(int(bool((p>>(4*i))&15))<<i for i in range(5));assert p==sum(b<<(4*i)for i in range(5)if a>>i&1);fac.append([a,b])
   values=[]
   for h,par,mask in[(0,pa,m1),(1,pb,m2)]:
    images=[par&7,(par>>3)&7,(par>>6)&7];known=ctx['all7_beta_two_known_first_maps'][bi][h];vals=[F.lin(known,c&127)^F.lin(images,c>>7)for c in codes]
    assert sum(1<<i for i,(_,b)in enumerate(fac)if BE[bi][b]and vals[i]in(0,BE[bi][b]))==mask;values.append(vals)
   ids=[i for i in range(len(points))if(m1&m2)>>i&1];assert len(ids)>=10 and F.rank([points[i]for i in ids])==10
   fullas={}
   for i in ids:
    a,b=fac[i];assert BE[bi][b]and all(values[h][i]in(0,BE[bi][b])for h in range(2));aword=(a<<1)|(int(values[0][i]==BE[bi][b])<<6)|(int(values[1][i]==BE[bi][b])<<7);aa=F.lin(duals,aword)
    assert not F.dot(aa,64)and[F.dot(aa,y)for y in ab]==[(a>>k)&1 for k in range(5)]and all(F.dot(aa,zs[h])==int(values[h][i]==BE[bi][b])for h in range(2));fullas[i]=aa
   for idx in combinations(ids,10):
    counts['all_common_ten_subsets']+=1;ps=[points[i]for i in idx];rk,solve,relations=F.solver(ps)
    base=dict(original_S_index=ci,provided_P10_index=ei,original_selected_beta=betas[bi],original_first_F_parameters=[pa,pb],original_basis_rankone_point_indices=list(idx))
    if rk!=10:
     assert relations and F.lin(ps,relations[0])==0;dependencies.append(dict(**base,positive_original_pair_dependence_word=relations[0]));counts['positive_original_pair_dependence_words']+=1;continue
    counts['independent_original_G10_bases']+=1;As=[fullas[i]for i in idx];Bs=[fac[i][1]for i in idx];g=sum((b>>2)&1 for b in Bs);Bcounts[g]+=1
    cwords=[solve(col)for col in cols];assert all(F.lin(ps,v)==col for v,col in zip(cwords,cols));Cs=[sum(((cwords[j]>>i)&1)<<j for j in range(8))for i in range(10)]
    assert all(not F.dot(c,64)for c in Cs)and F.rank(Cs)==7 and F.rank(As)==7
    for h in range(2):
     for e in EB[bi]:
      out=0
      for a,b,c in zip(As,Bs,Cs):
       if F.dot(a,zs[h])and F.dot(b,wc[e]):out^=c
      assert out==im[zs[h]][e]
    literal=[tensor(a,n,c)for a,c in zip(As,Cs)for n in NB]+AC+NNN+broad;assert len(literal)==184
    piv=F.pivots(literal);res=F.rem(target,piv);assert res,'A full original-factor superspace survived'
    f=1<<(res.bit_length()-1)
    for k in sorted(piv):
     if F.dot(f,piv[k]):f^=1<<k
    assert F.dot(f,target)==1 and all(F.dot(f,col)==0 for col in literal)
    counts['direct_original_full_middle_N_XOR_obstructions']+=1;rankcounts[(g,len(piv))]+=1;maskhash.update(f.to_bytes(32,'little'));readouts.update(json.dumps([ci,ei,bi,list(idx),As,Bs,Cs],separators=(',',':')).encode())
    records.append(dict(**base,selected_own_B_point_reporting_only=g,full_original_A_G=As,original_B_G_W_coordinates=Bs,full_original_C_G=Cs,positive_actual_256_equation_XOR_mask=f,coefficient_rank=len(piv),direct_generator_pairing_checks=184,positive_actual_target_pairing=1))
 assert counts=={'all_common_ten_subsets':7260,'positive_original_pair_dependence_words':4578,'independent_original_G10_bases':2682,'direct_original_full_middle_N_XOR_obstructions':2682}
 assert rankcounts=={(5,154):1116,(5,150):1080,(6,165):168,(6,161):168,(6,150):150}
 return dict(complete_original_ten_basis_census=dict(counts),selected_B_point_reporting_census={str(k):v for k,v in Bcounts.items()},full_middle_N_rank_census={str(k):v for k,v in rankcounts.items()},actual_middle_N_target256=target,all_positive_original_pair_dependence_words=dependencies,all2682_full_original_controls_and_positive_equation_XOR_obstructions=records,actual_full_factor_readout_stream_sha256=readouts.hexdigest(),direct_equation_XOR_stream_sha256=maskhash.hexdigest(),all_original_full_middle_N_lifts_retained=True,all_original_first_S_shifts_retained=True,original_A_or_C_live_budget_cut_used=False,paired_point_floor_used=False,own_selected_point_guard_used=False,zero_mu_or_near5_reorientation_used=False)

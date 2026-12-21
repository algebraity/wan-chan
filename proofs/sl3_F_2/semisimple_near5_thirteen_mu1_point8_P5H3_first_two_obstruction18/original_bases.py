"""Complete original ten-basis readouts and positive final support witnesses."""
from itertools import combinations
from collections import Counter
import hashlib,json,struct
def compute(F,contexts,geometry,calibrations,catalog,first,im):
 WB=geometry['physical_W_basis'];W=F.span(WB);N=F.span(geometry['physical_N_basis']);betas=geometry['all7_even_selected_beta_values'];EB=geometry['all7_physical_E_bases'];BE=geometry['all7_middle_W_to_E_coordinate_maps'];wc={F.lin(WB,v):v for v in range(16)}
 point={r['actual_W_point']:r for r in calibrations['all15_actual_W_point_matrix_floors']};counts=Counter();Bcounts=Counter();records=[];dep=hashlib.sha256();readouts=hashlib.sha256();paircases=[];allbasiscount=0
 for ci,(ctx,cat,ff)in enumerate(zip(contexts,catalog,first)):
  assert ctx['full_original_AH_S_basis']==cat['S_basis']==ff['S_basis'];J=ctx['actual_third_image_basis20'];cols=ctx['all8_actual_third_slice_matrices20'];ab=ctx['physical_AnnS_mod_x_basis'];zs=ctx['physical_missing_first_inputs'];duals=ctx['full_original_first_covector_dual_basis']
  for ei,bi,m1,m2,pa,pb in ff['all_retained_original_F_map_pairs']:
   points=cat['all_extension_R1_points'][ei];eb=list(J)
   for p in points:
    if F.rank(eb+[p])>len(eb):eb.append(p)
   assert len(eb)==10;_,encode,_=F.solver(eb);codes=[encode(p)for p in points];fac=[]
   for p in points:
    b=next((p>>(4*i))&15 for i in range(5)if(p>>(4*i))&15);a=sum(int(bool((p>>(4*i))&15))<<i for i in range(5));assert p==sum(b<<(4*i)for i in range(5)if a>>i&1);fac.append([a,b])
   values=[]
   for h,par,mask in [(0,pa,m1),(1,pb,m2)]:
    images=[par&7,(par>>3)&7,(par>>6)&7];known=ctx['all7_beta_two_known_first_maps'][bi][h];vals=[F.lin(known,c&127)^F.lin(images,c>>7)for c in codes];actual=sum(1<<i for i,(_,b)in enumerate(fac)if BE[bi][b]and vals[i]in(0,BE[bi][b]));assert actual==mask;values.append(vals)
   ids=[i for i in range(len(points))if(m1&m2)>>i&1];assert len(ids)in(12,13,14);assert F.rank([points[i]for i in ids])==10
   fullas={}
   for i in ids:
    a,b=fac[i];assert BE[bi][b]and values[0][i]in(0,BE[bi][b])and values[1][i]in(0,BE[bi][b]);aword=(a<<1)|(int(values[0][i]==BE[bi][b])<<6)|(int(values[1][i]==BE[bi][b])<<7);aa=F.lin(duals,aword)
    assert not F.dot(aa,64)and[F.dot(aa,y)for y in ab]==[(a>>k)&1 for k in range(5)];assert all(F.dot(aa,zs[h])==int(values[h][i]==BE[bi][b])for h in range(2));fullas[i]=aa
   for idx in combinations(ids,10):
    counts['all_common_ten_subsets']+=1;ps=[points[i]for i in idx];rk,solve,relations=F.solver(ps)
    if rk!=10:
     assert relations and F.lin(ps,relations[0])==0;dep.update(struct.pack('<3H10BH',ci,ei,bi,*idx,relations[0]));counts['positive_original_pair_dependence_words']+=1;continue
    counts['independent_original_G10_bases']+=1;allbasiscount+=1;As=[fullas[i]for i in idx];Bs=[fac[i][1]for i in idx];g=sum((b>>2)&1 for b in Bs);Bcounts[g]+=1
    base=dict(original_S_index=ci,provided_P10_index=ei,original_selected_beta=betas[bi],original_first_F_parameters=[pa,pb],original_basis_rankone_point_indices=list(idx),selected_own_B_point=g)
    azeros=[i for i,a in enumerate(As)if all(not F.dot(a,w)for w in WB)];alive=10-len(azeros)
    if alive<6:
     assert len(azeros)>=5;counts['original_A_live13_zero_budget_failures']+=1;records.append(dict(**base,positive_obstruction='ORIGINAL_A_G_AT_LEAST_FIVE_ZEROS_PLUS_ONE_H_ZERO',original_A_G_W_zero_indices=azeros,original_A_G_W_live=alive));continue
    cwords=[solve(col)for col in cols];assert all(F.lin(ps,v)==col for v,col in zip(cwords,cols));Cs=[sum(((cwords[j]>>i)&1)<<j for j in range(8))for i in range(10)];assert all(not F.dot(c,64)for c in Cs)and F.rank(Cs)==7 and F.rank(As)==7
    readouts.update(json.dumps([ci,ei,bi,list(idx),As,Bs,Cs],separators=(',',':')).encode())
    czeros=[i for i,c in enumerate(Cs)if all(not F.dot(c,w)for w in WB)];clive=10-len(czeros)
    if clive<5:
     assert len(czeros)>=6;counts['original_C_live13_zero_budget_failures']+=1;records.append(dict(**base,positive_obstruction='ORIGINAL_C_G_AT_LEAST_SIX_W_ZERO_COLUMNS',original_C_G_W_zero_indices=czeros,original_C_G_W_live=clive));continue
    # Direct actual central restriction identities for every final control.
    for h in range(2):
     for e in EB[bi]:
      out=0
      for a,b,c in zip(As,Bs,Cs):
       if F.dot(a,zs[h])and F.dot(b,wc[e]):out^=c
      assert out==im[zs[h]][e]
    found=None
    for q in ctx['physical_U_mod_x_pair_representatives']:
     aa=sum(F.dot(a,q)for a in As);cc=sum(F.dot(c,q)for c in Cs);actual=point[q]['rank']+point[q^64]['rank'];ap=5+2*aa;cp=8+2*cc
     if ap<actual or cp<actual:
      found=dict(**base,positive_obstruction='BASIC_ACTUAL_PAIRED_MATRIX_RANK_FLOOR',physical_q=q,physical_q_plus_x=q^64,actual_rank_pair=[point[q]['rank'],point[q^64]['rank']],original_A_G_q_weight=aa,original_C_G_q_weight=cc,forced_original_A_pair_weight=ap,forced_original_C_pair_weight=cp,positive_gap=actual-min(ap,cp));break
    assert found is not None,'Every original basis must have a proved obstruction'
    counts['basic_actual_paired_matrix_floor_failures']+=1;records.append(found);paircases.append(found)
 assert counts['all_common_ten_subsets']==102036 and counts['positive_original_pair_dependence_words']==74058 and allbasiscount==len(records)==27978
 assert sum(counts[k]for k in('original_A_live13_zero_budget_failures','original_C_live13_zero_budget_failures','basic_actual_paired_matrix_floor_failures'))==27978
 assert counts['original_A_live13_zero_budget_failures']==25998 and counts['original_C_live13_zero_budget_failures']==1800
 assert len(paircases)==180 and Bcounts=={4:19620,5:8028,6:330}
 return dict(complete_original_ten_basis_census=dict(counts),selected_B_point_before_cut_census={str(k):v for k,v in Bcounts.items()},positive_dependent_pair_word_stream_sha256=dep.hexdigest(),actual_original_full_A_BW_C_readout_stream_sha256=readouts.hexdigest(),all27978_original_ten_basis_positive_obstructions=records,all180_basic_actual_paired_matrix_floor_witnesses=paircases,all_original_projected_pairs_zero_and_repetitions_excluded_by_actual_lower10_not_assumed=True,all_original_full_middle_N_lifts_remain_free=True,new_P5_or_self_word_slack_used=False,own_selected_point5_orientation_or_zero_mu_transfer_used=False,selected_lower8_guard_used=False)

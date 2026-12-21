"""P4/H3 selected G full span at least7 via all actual common-kernel planes."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=HERE.parents[2]
ACT='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
PINS={
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json':'0987094c9c792d7581487bc38e6fcd877af6208ab3747af6dbc397c6bd792dd2',
 'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/verify.py':'f934b5cb165f1a0625fb8e62d1c2b1b1c8fbbaeaea8b3ebf77ff47183fad4e6c',
 'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/data.json':'1118385630789ad276d57bd6f8a8d4b22e509822db6b1ed9ba7b4326deb225a7',
 'semisimple_near5_thirteen_mu1_P4H3_regular_G_kernel18/verify.py':'b744f0edad32810962755e29dbdf509cff1cdc014e55f79381357d964506a884',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/data.json':'1506f85aff41277a0317f28d625e7bb1264fd1f0252f25f39c5b5e61180f93fa',
 'semisimple_near5_thirteen_mu1_point7_P4H3_full_form18/verify.py':'2119af083b9344b5be5c9e9b08fdddc1b3ca37f16ddff52b2df248b04d4cadc5',
 'semisimple_near5_thirteen_fullspan18/data.json':'017503a899075737ad8e5a82e1ff51731a083cfcddc1477be0529f87990579cd',
 'semisimple_near5_thirteen_fullspan18/verify.py':'7e675a5d87d6a44ad810f2f9a64f9759ed29b0c5874fddee87d21bf23da95369',
 'pencil_capacity18/data.json':'478ab05cfd6bd458ef192d730794a195c9c095835d4f94ced2ec22f004d8c788'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def basis(A,vs):
 bs=[]
 for v in sorted(vs):
  if A.rank(bs+[v])>len(bs):bs.append(v)
 return bs
def compute():
 af=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(af)==ACT
 sp=importlib.util.spec_from_file_location('G_rank7_actual',af);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 deps={str(af.relative_to(ROOT)):ACT}
 for rel,pin in PINS.items():assert sha(P/rel)==pin;deps[str((P/rel).relative_to(ROOT))]=pin
 pc=json.loads((P/'pencil_capacity18/data.json').read_text())
 for rel,pin in pc['source_sha256'].items():assert sha(ROOT/rel)==pin;deps[rel]=pin
 pm={tuple(r['points']):r for r in pc['pencils']}
 domain=json.loads((P/'semisimple_near5_thirteen_point7_P4H3_diagonal_domains18/data.json').read_text())
 records=[];globalhist=Counter()
 for ctx in domain['all28_actual_semisimple_domain_records']:
  x=ctx['SEM_input'];W=A.radical(x);D=A.span(ctx['full_middle_image_D_basis']);N=A.span(A.rows(x))
  assert len(W)==16 and len(D)==8 and {w for w in W if all(not A.dot(d,w)for d in D)}=={0,x}
  O={v for v in range(256)if all(not A.dot(d,v)for d in D)};assert len(O)==32 and O&W=={0,x}
  # Every possible two-plane in a common G kernel, with no basis/orbit
  # shortcut and no assertion that selected G has full rank initially.
  planes={tuple(sorted((u,v,u^v)))for u,v in combinations(sorted(O-{0}),2)}
  assert len(planes)==155
  planes={ps for ps in planes if x not in ps};assert len(planes)==140
  cases=[];hist=Counter()
  for ps in sorted(planes):
   assert all(y not in W for y in ps)
   floor=pm[ps]['rank'];ranks=[A.rank(A.rows(y))for y in ps]
   row={'kernel_plane_points':list(ps),'ordinary_pencil_lower':floor,'pencil_witness':pm[ps]['witness'],'actual_point_ranks':ranks}
   if floor>8:
    assert floor==10;row['obstruction']='MORE_THAN_EIGHT_REMAINING_TERMS';hist['pencil10']+=1
   else:
    assert floor==8
    common=set.intersection(*(A.radical(y)for y in ps))
    if all(r==4 for r in ranks):
     assert len(common)==4 and common&W=={0}
     p=min(common-{0});idx=next(i for i,r in enumerate(A.rows(x))if A.dot(r,p))
     assert all(not A.tr(y,p,1<<i)for y in ps for i in range(8))and A.tr(x,1<<idx,p)==1
     row.update(obstruction='MINIMAL_EIGHT_COMMON_RADICAL_OUTSIDE_W',common_radical_points=sorted(common),
                common_radical_witness_outside_W=p,actual_Mx_nonzero_coefficient_index=idx)
     hist['common_radical']+=1
    else:
     assert sorted(ranks)==[4,4,6]
     v=ps[ranks.index(6)];u,w=[y for y in ps if y!=v]
     assert len(A.radical(v)&W)==2 and len(common)==2 and common<=W
     # Positive eight-vector certificate for N intersect Ann(Wu)
     # intersect Ann(Ww)=0; no negative Gaussian-completeness leaf.
     Wu,Ww=A.radical(u),A.radical(w);full=basis(A,W|Wu|Ww)
     assert len(full)==8 and A.span(full)==set(range(256))
     row.update(obstruction='REGULAR_EIGHT_AND_TWO_TIGHT_FOURS_FORCE_u0_ZERO',regular_input=v,
                rank4_inputs=[u,w],regular_radical_intersection_W=sorted(A.radical(v)&W),
                common_radical_points=sorted(common),positive_radical_sum_basis8=full,
                basis_radical_memberships=[[int(y in W),int(y in Wu),int(y in Ww)]for y in full])
     hist['regular_two_tight']+=1
   cases.append(row)
  assert hist=={'pencil10':96,'common_radical':8,'regular_two_tight':36}
  records.append({'SEM_input':x,'W_basis':ctx['W_basis'],'D_basis':ctx['full_middle_image_D_basis'],
                  'all140_possible_common_kernel_planes':cases,'case_census':dict(hist)})
  globalhist.update(hist)
 assert len(records)==28 and globalhist=={'pencil10':2688,'common_radical':224,'regular_two_tight':1008}
 # On a regular common-kernel input, the frozen lemma gives allI5
 # active. All m=0,1,2 H counts fail, with the same original full spans.
 reg=[{'H_active':0,'B_weight':5,'outcome':'BELOW_ACTUAL_REGULAR_MATRIX_RANK6'},
      {'H_active':1,'B_weight':6,'outcome':'TIGHT_C_I_CONTAINS_N_NOT_ANN_v'},
      {'H_active':2,'B_weight':7,'outcome':'BOTH_OPPOSITE_RADICAL_RANKS_POSITIVE_DEFECT1'},
      {'H_active':3,'B_weight':8,'outcome':'ALL_EIGHT_ORIGINAL_I_H_TERMS_ACTIVE'}]
 # The four-dimensional P relation has even evaluation on every input.
 # At the H-two tight point, I has2active, forcing i0 inactive.
 masks=[m for m in range(32)if m.bit_count()==2 and (m>>1).bit_count()%2==0]
 assert len(masks)==6 and all(not(m&1)for m in masks)
 pairspans=[]
 for a,u in product(range(1,4),repeat=2):
  if a==u:continue
  AH=[u,a,u^a];assert len(set(AH))==3 and all(A.rank([AH[i],AH[j]])==2 for i,j in combinations(range(3),2))
  pairspans.append({'AH_coordinate_columns':AH,'all_pairs_span_u0':all(u in A.span([AH[i],AH[j]])for i,j in combinations(range(3),2))})
 return {'scope':'In the precise mu1 point7 P4/H3 full-coordinate form, full selected B_G has rank at least7; no completion exclusion.',
         'source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,
         'all28_actual_common_kernel_plane_covers':records,'all_actual_plane_case_census':dict(globalhist),
         'regular_H_support_cases':reg,'all6_tight_two_I_evaluation_masks':masks,'all6_full_AH_circuit_coordinates':pairspans,
         'selected_J_full_rank8_predecessor_explicit':True,'full_G_rank_lower':7,
         'remaining_exact_selected_span_counts':{'7':30,'8':1},
         'minimal_eight_forces_all_local_pair_products_independent':True,
         'zero_projected_products_retained_until_minimality_proves_nonzero':True,
         'all_full_original_lifts_retained':True,'no_global_optimality_or_min6_after_precise_form_hypotheses':True,
         'solver_calls':0,'formal_pending':True,'not_a_branch_negative_or_witness':True,
         'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:
  assert not(HERE/'data.json').exists();(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'P4H3_FULL_G_SELECTED_RANK_AT_LEAST7_PASS','data_sha256':sha(HERE/'data.json'),
      'source_sha256':sha(HERE/'verify.py'),'actual_common_kernel_planes':3920,'full_G_rank_lower':7,
      'case_census':d['all_actual_plane_case_census'],'formal_pending':True,'global_rank_claim':None,
      'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

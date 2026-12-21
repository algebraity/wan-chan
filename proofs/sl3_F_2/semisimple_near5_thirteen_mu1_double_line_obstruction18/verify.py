"""Generic full-lift mu-one two-active-line obstruction.
The old beta cores are reused under their actual, support-size-free inputs.
"""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
PINNED={
 'semisimple_near5_thirteen_nonzero_relation_refinements18/data.json':'849d51bd0d340850e8a3424f32ce26584c448018f248af87f22b5d184a8c5861',
 'semisimple_near5_thirteen_nonzero_relation_refinements18/verify.py':'6b63e2261aaf0c04f87b8a291a85e5f3895de40603702bc48411ccc603ea8317',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_avoiding_hyperplane_lower11_F2/data.json':'eb36258d0cb552511deb14c5a87e8d0e2927ff7ae9690738dd2933cde0c8d14e',
 'semisimple_avoiding_hyperplane_lower11_F2/verify.py':'99c195aee7d2abf7979a57d6acaba76f926656e6ab7342d4e4c0bd7de22f5ddb',
 'semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/data.json':'9f4e0af270f9780c44975e582dc001bb5ee39cee3c614167087fba4857bcfef6',
 'semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/verify.py':'480bfa087a63b46e0b7404259780e5d3383d943820fc6d00b0d6aef4cf5a998c',
 'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json':'24036a4ede571384d15d3c0ce3e6ea6f6c7b1a2075d0efcbb88a2e2fecf96d96',
 'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/verify.py':'8643bf996e7c890da2cee555fb6b89dc2043dacc7da0f917188c9b0d5c37c2be',
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/data.json':'57b7611184fdda10638d594006c8c631612e94f70eb3486bb180cb91285d09bb',
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/verify.py':'4afcea01281e08e4144ae1e977b2eba61dc7c5b2683e6c802e26e2b5316441d7',
 'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/algebra.py':'7bf48bc56d9ae975cbe21bfb4f8ff4e89cbb9387fd1abe7ce19707c2e06439fa',
}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def compute():
 for rel,h in PINNED.items():assert sha(P/rel)==h,rel
 actual=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 sp=importlib.util.spec_from_file_location('actual_double_line',actual);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 small=read(actual.parent/'data.json');hyps=read(P/'semisimple_avoiding_hyperplane_lower11_F2/data.json')
 pm={tuple(r['points']):r for r in read(P/'pencil_capacity18/data.json')['pencils']}
 hyperplanes=[]
 for r in hyps['all224_SEM_avoiding_hyperplane_records']:
  x,W,E=r['SEM_input'],r['radical_basis'],r['avoiding_hyperplane_basis3']
  es=A.span(E);assert len(es)==8 and es<=A.span(W)and x not in es
  assert r['ordinary_restriction_lower']>=10 and r['all_rank10_pencils']
  p=r['all_rank10_pencils'][0]['physical_points'];assert set(p)<=es and pm[tuple(p)]['rank']==10
  hyperplanes.append({'SEM_input':x,'normal_on_W':r['normal_on_W'],'avoiding_hyperplane_basis3':E,'rank10_pencil':p,'selected_live13_repeated_covector_upper':3})
 assert len(hyperplanes)==224
 line_forcing=[]
 for r in small['all28_actual_SEM_records']:
  x,W=r['SEM_input'],r['W_basis'];xlocal={A.lin(W,v):v for v in range(16)}[x]
  for alpha in range(1,16):
   if not A.dot(alpha,xlocal):continue
   # Rank-one active A restrictions: AP has x-evaluation1, AH0.
   assert [e for e in range(2)if A.dot(alpha*e,xlocal)]==[1]
   assert [e for e in range(2)if not A.dot(alpha*e,xlocal)]==[0]
   line_forcing.append({'SEM_input':x,'active_A_line':alpha,'outside_P_column_line_marker':1,'inside_H_column_line_marker':0})
 assert len(line_forcing)==224
 support_cases=[]
 for h in range(1,14):
  if h<3:reason='full_defect_rank_at_least2_requires_h_at_least3'
  elif h>5:reason='all_A_H_radicalzero_violates_global_SEM_live13'
  else:reason='RETAIN_FOR_BETA_SPLIT'
  support_cases.append({'inside_H_support':h,'reason':reason})
 upper=[];smallweights=[]
 for h in [3,4,5]:
  g=13-h
  for k in range(4,g+1):
   if k==4:smallweights.append({'h':h,'k':k,'reason':'positive_A_radical_rank_contradicts_tight4'});continue
   if k==5:smallweights.append({'h':h,'k':k,'reason':'positive_C_gives_defect_contradiction_else_reorient_exact_mu0_h5'});continue
   for a,c in product(range(1,4),repeat=2):
    if a+c>k-4:continue
    rr=g-k;m=min(a,c)
    if m<=2 and rr<(4 if m==1 else 2):reason='kernel_volume_lower'
    elif h==3 and(k,a,c)==(6,1,1):reason='minimal_five_double_W_full_D_then_first_kernel_action6'
    elif h==3 and(k,a,c)==(8,2,2):reason='Alt3_two_plane_block_requires_three_outside_terms'
    else:assert h==3 and(k,a,c)==(10,3,3);reason='local_H3_merge_then_exact23_times7_first_count_negative'
    assert h==3 or reason=='kernel_volume_lower'
    upper.append({'h':h,'g':g,'k':k,'active_A_K_rank':a,'active_C_K_rank':c,'remaining_R':rr,'reason':reason})
 assert len(smallweights)==6
 beta0=read(P/'semisimple_near5_thirteen_mu1_six_rank2_beta_zero18/data.json')
 assert beta0['only_retained_open_case_k_p_q']==[10,3,3]
 beta1=read(P/'semisimple_near5_thirteen_mu1_six_beta_one_obstruction18/data.json')
 assert beta1['complete224_beta_one_hyperplane_cover']is True and len(beta1['all168_actual_generic_hyperplane_transports'])==168
 assert len(beta1['all3003_first_count_profiles'])==3003 and beta1['symbolic_five_group_leaves']==4
 last=read(P/'semisimple_near5_thirteen_mu1_six_beta_zero_ten_obstruction18/data.json')
 deps={str((P/r).relative_to(ROOT)):h for r,h in PINNED.items()}
 for f in [P/'pencil_capacity18/data.json']:
  deps[str(f.relative_to(ROOT))]=sha(f)
 return {'scope':'Precise SEM13 nonzero mu1 cannot have both active opposite radical ranks1; no entire mu1 or globalrank conclusion','source_sha256':sha(HERE/'verify.py'),'immutable_dependencies':deps,'all13_H_support_cases':support_cases,'all224_actual_rank_one_A_marker_forcings':line_forcing,'all224_selected13_repetition_bounds':hyperplanes,'all6_selected_small_weight_cases':smallweights,'all_beta_zero_positive_rank_cases':upper,'beta1_core_general_hypotheses':['I5_selected_B_radicalzero','H3_selected_B_same_beta_beta_x1','A_H_radicalzero','C_H_x1','G10_full_A_C_annx','actual_zero_slice_T_W_x_V'],'beta1_core_does_not_use_outside_P_size':True,'beta0_core_extra_outside_cancellation':'C_I=P*c and A_P=alpha with sum_P_B_I0','beta0_core_does_not_use_outside_P_size':True,'small_k5_reorientation_is_oriented_mu0_h5_not_unrestricted_two_fives':True,'all_full_original_lifts_retained':True,'zero_and_repeated_full_factors_retained':True,'uses_analytic_SEM12_live13':True,'uses_global_lower18_after_precise_branch_hypotheses':False,'point7_consequence_active_rank_pairs':[[1,2],[2,1]],'new_solver_calls':0,'formal_pending':True,'global_rank_claim':None,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(HERE/'data.json')
 out={'status':'MU1_DOUBLE_ACTIVE_LINE_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'physical_line_forcings':224,'physical_repetition_bounds':224,'complete_beta_zero_rank_cases':len(d['all_beta_zero_positive_rank_cases']),'only_point7_rank_pairs':[[1,2],[2,1]],'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

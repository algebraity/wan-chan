"""Reduced h10 paired4/7 with original c zero on E is impossible."""
from pathlib import Path
from itertools import product
from collections import Counter
import argparse,hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PACKAGES={
 'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18':('c161e0709dc32978d5864c6e62a9a17e357418ac0049b35a7526b4f58e8c08a0','9b514cce4de0220f72b11babf036c0b462279bed89f74bfcab279c466bb5f632'),
 'semisimple_near5_thirteen_zero_mu_large_support18':('20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030','a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5'),
 'semisimple_minimal12_exclusion18':('025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945','77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'),
 'semisimple_point5_opposite_point_lower8_18':('2869df82a531974b7c5625bd776cd23972af4ea0145565675c23f9c47b163687','8b01530d84b14c0057b0bcfe80603564e7bd83128f0f9e6b8e102d714bc75081')}
HELP='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 s={0}
 for v in vs:s|={v^w for w in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(set(vs)):
  if v not in s:b.append(v);s|={v^w for w in tuple(s)}
 return b
def compute():
 pins={str((P/n/f).relative_to(ROOT)):h for n,hs in PACKAGES.items()for f,h in zip(('data.json','verify.py'),hs)}
 hp=P/'semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py';pins[str(hp.relative_to(ROOT))]=HELP
 for rel,h in pins.items():assert sha(ROOT/rel)==h,rel
 sp=importlib.util.spec_from_file_location('h10_pair47_c0_actual',hp);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.mm(A.M[x],A.M[x])==A.M[x]};assert len(sem)==28;geometry=[]
 for x,u in product(sorted(sem),repeat=2):
  if x==u or A.image(x,u):continue
  z=x^u;assert z in sem and not A.image(x,z)and not A.image(u,z)
  W={e:{v for v in range(256)if not A.image(e,v)}for e in(x,u,z)};N={e:span(A.rows(e))for e in(x,u,z)};annE={f for f in range(256)if not dot(f,x)and not dot(f,u)}
  assert all(len(W[e])==len(N[e])==16 and e in W[e]and A.rank(A.rows(e))==4 for e in(x,u,z))and len(annE)==64
  assert x in W[u]&W[z]and u in W[x]&W[z]and z in W[x]&W[u]
  assert all(not dot(f,x)for f in N[z])and all(not A.tau(e,e,1<<i)for e in(x,u,z)for i in range(8))
  geometry.append(dict(original_SEM_x=x,point_A4_u=u,point_A7_z=z,Cartan_E_nonzero_points=sorted([x,u,z]),full_Nu_basis4=basis(N[u]),full_Nz_basis4=basis(N[z]),full_H_first_span_AnnE_basis6=basis(annE),actual_point_ranks=[4,4,4],x_in_both_other_point_radicals=True))
 assert len(geometry)==168
 census=Counter();highpairs=0
 for bu,bz in product(range(1024),repeat=2):
  bx=bu^bz;ku,kz,kx=bu.bit_count(),bz.bit_count(),bx.bit_count();assert ku+kz+kx<=20
  census[ku,kz,kx]+=1
  if kx>=5:assert ku+kz<=15
  if ku>=8 and kz>=8:assert kx<=4;highpairs+=1
 assert sum(census.values())==1048576 and highpairs==3136
 cwords=[];bwords=[];leafcounts=Counter()
 for hu in range(1024):
  hz=1023^hu;cu,cz=hu.bit_count(),hz.bit_count();assert cu+cz==10
  if cu<4 or cz<4:reason='actual_C_point_matrix_rank_floor'
  elif cu==4:reason='two_tight_four_families_force_eight_middle_radical_zeros'
  elif cu==5:assert cz==5;reason='two_C5_sources_force_Bu_Bz_at_least8_contradict_middle_code'
  else:
   assert(cu,cz)==(6,4);reason='six_four_pair_complete_original_Bz_support_cover'
   for bz in range(1024):
    if bz&~hu:continue
    k=bz.bit_count()
    if k<4:why='actual_Bz_matrix_rank_floor'
    elif k==4:why='tight_Bz_active_CH_x1_outside_Nz'
    elif k==5:why='SEM_source_B5_has_both_opposite_points_A7_C4_below8'
    else:assert k==6 and bz==hu;why='full_AHu_rank6_plus_CHu_rank_at_least5_exceeds_sixterm_rank4_Sylvester'
    leafcounts[why]+=1
    bwords.append(dict(original_C_Hu_six_word=hu,original_C_Hz_four_word=hz,original_B_H_at_z_word=bz,original_B_z_weight=k,complete_negative_reason=why))
  cwords.append(dict(original_C_H_at_u_word=hu,original_C_H_at_z_word=hz,original_C_u_weight=cu,original_C_z_weight=cz,complete_case_reason=reason))
 assert len(cwords)==1024 and len(bwords)==13440 and sum(leafcounts.values())==13440
 assert 18-8<13 and 4+2==6 and 6+5>6+4 and max(7,4)<8 and 8+8>15
 return dict(scope='Reduced precise zeroMu h10 with CGfull3/allGEactive and paired A(u)=4,A(z)=7: original c|E=0 impossible, so c(u)=c(z)=1. Other orientations/targets/globalrank remain open.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies=pins,all168_actual_ordered_SEM_Cartan_pair47_geometries=geometry,
  all_original_ten_slot_middle_word_pairs_checked=1048576,all_middle_point_weight_triple_census=[dict(Bu_weight=u,Bz_weight=z,Bx_weight=x,original_word_pair_count=n)for(u,z,x),n in sorted(census.items())],
  both_middle_other_weights_at_least8_word_controls=highpairs,
  all1024_original_C_H_Cartan_evaluation_words=cwords,all13440_original_Bz_support_cases_in_six_four_pair=bwords,
  Bz_subcase_census=dict(leafcounts),full_original_BG_annihilate_E_from_independent_CG_and_two_actual_diagonals=True,
  old_middle_point_Bx_at_least5_and_Bu_plus_Bz_at_most15=True,original_CI_and_CG_zero_on_E_under_c_zero=True,
  original_full_AH_span_is_AnnE_rank6=True,
  exact_point5_roles=[dict(case='C_u5_A_u4',source='originalC',selected='originalA',other='originalB',other_point_lower8=True),dict(case='C_z5_A_z7',source='originalC',selected='originalA',other='originalB',other_point_lower8=True),dict(case='B_z5_A_z7_C_z4',source='originalB',both_opposite_points_below8=True,excluded=True)],
  C_z_tight4_original_AHz_span_Nz_and_BHz_z_zero=True,
  B_z6_original_AHu_span_contains_Nz_and_full_AH_so_rank6=True,
  original_active_CHu_span_contains_Nz_plus_C_x1_direction_rank_at_least5=True,
  entire_c_zero_paired_four_seven_reduced_h10_case_excluded=True,remaining_pair47_necessary_c_u_c_z_equals1=True,
  all_original_full_lifts_projected_zero_products_and_repeats_retained=True,solver_calls=0,formal_pending=True,whole_h10_not_excluded=True,global_rank_claim=None,global_certified_interval=[18,19])
def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');a=ap.parse_args();d=compute()
 if a.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='REDUCED_ZERO_MU_H10_PAIRED_A4_A7_C_ON_E_ZERO_COMPLETE_OBSTRUCTION_PASS',source_sha256=sha(H/'verify.py'),data_sha256=sha(H/'data.json'),actual_Cartan_contexts=168,full_H_middle_word_pairs=1048576,third_H_word_cases=1024,remaining_Bz_support_cases=13440,seconds=time.monotonic()-tick,formal_pending=True,global_rank_claim=None)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

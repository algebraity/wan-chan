"""Original full-factor C-zero near-five transfer in reduced zero-mu h10."""
from pathlib import Path
from itertools import product
import argparse
import hashlib
import importlib.util
import json
import time

H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
PINS={
 'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/data.json':'c161e0709dc32978d5864c6e62a9a17e357418ac0049b35a7526b4f58e8c08a0',
 'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/verify.py':'9b514cce4de0220f72b11babf036c0b462279bed89f74bfcab279c466bb5f632',
 'semisimple_near5_thirteen_zero_mu_large_support18/data.json':'20709a6741392e58b544d5f8d75631f05fe22d6ff797b9239805d80f25504030',
 'semisimple_near5_thirteen_zero_mu_large_support18/verify.py':'a9b06311fe9683a0e369aa55188f41ab7076c6d1298215f16d559d49187967b5',
 'semisimple_near5_thirteen_zero_mu_small_support18/data.json':'e4fddf21e71f38719601e2906dec467624ba6d908bd8c25902f5538668d8160c',
 'semisimple_near5_thirteen_zero_mu_small_support18/verify.py':'baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/data.json':'c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb',
 'semisimple_near5_thirteen_zero_mu_point9_obstruction18/verify.py':'26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75',
 'semisimple_minimal12_exclusion18/data.json':'025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945',
 'semisimple_minimal12_exclusion18/verify.py':'77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389',
 'semisimple_Cartan_cross_kernel_obstruction_F2/data.json':'218407f0e56842c8418bf6d8cddc428ec029333b38dbc0012ae3861a4d207023',
 'semisimple_Cartan_cross_kernel_obstruction_F2/verify.py':'342c4a7babd1c57b9ff4c2b42a8920b90e2f0c49a41233d8d042ffc894e7ada1',
 'sem12_three_FLAG4_obstruction18/independent_audit.py':'12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'}


def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def read(p):return json.loads(p.read_text())
def dot(a,b):return(a&b).bit_count()%2
def span(vs):
 out={0}
 for v in vs:out|={v^w for w in tuple(out)}
 return out
def lin(vs,w):
 out=0
 for i,v in enumerate(vs):
  if w>>i&1:out^=v
 return out


def compute():
 for rel,pin in PINS.items():assert sha(P/rel)==pin,rel
 hp=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
 spec=importlib.util.spec_from_file_location('h10_Czero_actual',hp)
 A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 old=read(P/'semisimple_near5_thirteen_zero_mu_point10_reduced_frontier18/data.json')
 cartan={(r['SEM_x'],r['SEM_z']):r for r in read(P/'semisimple_Cartan_cross_kernel_obstruction_F2/data.json')['all168_actual_ordered_Cartan_records']}
 rows=[];kept=rejected=words=0;centers=set();planes=set()
 for sr in old['all28_actual_frontier_records']:
  x=sr['SEM_input'];centers.add(x);Wx=A.radical(x)
  for er in sr['all3_Cartan_plane_domain_reductions']:
   E=er['Cartan_E_points'];others=er['other_SEM_inputs']
   assert set(E)=={x,*others}and others[0]^others[1]==x
   planes.add((x,tuple(E)))
   for dr in er['retained_full_CG_domains15']:
    C=dr['full_CG_three_space_basis'];S=span(C)
    assert len(C)==3 and len(S)==8 and all(not dot(c,e)for c,e in product(C,E))
    assert [w for w in range(8)if not lin(C,w)]==[0]
    for z in others:
     assert(x,z)in cartan and z in Wx and x in A.radical(z)
     Wz=A.radical(z)
     allowed=all(not dot(c,w)for c,w in product(C,Wz))
     witness=None
     if allowed:kept+=1
     else:
      rejected+=1;witness=next([c,w]for c,w in product(C,sorted(Wz))if dot(c,w))
     for word in range(8):
      assert (lin(C,word)==0)==(word==0);words+=1
     rows.append(dict(SEM_x=x,Cartan_E_points=E,target_A5_point=z,
      full_CG_space_basis=C,possible_C_zero_orientation=allowed,
      positive_C_zero_failure_evaluation=witness,
      all_original_BG_annihilate_E_from_two_actual_diagonal_slices=True,
      C_zero_target_is_zero_mu_selected_C13=True,
      target_B_support_contained_in_original_H10=True))
 assert len(centers)==28 and len(planes)==84 and len(rows)==2520
 assert kept==504 and rejected==2016 and words==20160
 return dict(scope='Reduced precise zero-mu h10, all3 G active on Cartan E and CG full rank3: C-zero A5 orientation at other SEM point transfers to precise mu1. B-zero and A4/7 alternatives remain open.',
  source_sha256=sha(H/'verify.py'),immutable_dependencies={str((P/p).relative_to(ROOT)):h for p,h in PINS.items()},
  all2520_full_output_domain_target_records=rows,possible_C_zero_domain_target_pairs=504,
  excluded_C_zero_domain_target_pairs=2016,full_CG_relation_word_controls=20160,
  all_original_G_B_columns_annihilate_full_E=True,
  target_zero_mu_third_weight_cases=[dict(weight=8,conclusion='REVIEWED_PRECISE_MU1_TRANSFER'),
   dict(weight=9,conclusion='REVIEWED_COMPLETE_POINT9_OBSTRUCTION'),
   dict(weight=10,conclusion='ORIGINAL_H10_CARTAN_CODE_OBSTRUCTION')],
  H10_code_premises=dict(full_A_rank=6,B_Wx_code_rank=4,C_Wz_code_rank=4,
   B_z_all_one=True,C_x_all_one=True,full_cross_restriction_H_only=True),
  all_original_full_factors_retained=True,mu1_target_remains_open=True,
  all45_output_domains_remain_in_other_orientations=True,
  whole_h10_not_excluded=True,solver_calls=0,formal_pending=True,
  global_rank_claim=None,global_certified_interval=[18,19])


def main():
 tick=time.monotonic();ap=argparse.ArgumentParser();ap.add_argument('--freeze',action='store_true');args=ap.parse_args();d=compute()
 if args.freeze:
  assert not(H/'data.json').exists();(H/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==read(H/'data.json')
 out=dict(status='ZERO_MU_H10_C_ZERO_CARTAN_NEAR5_ORIENTATION_MU1_TRANSFER_PASS',
  data_sha256=sha(H/'data.json'),source_sha256=sha(H/'verify.py'),domain_target_pairs=2520,
  possible_C_zero_pairs=504,other_C_zero_pairs_excluded=2016,solver_calls=0,
  formal_pending=True,global_rank_claim=None,seconds=time.monotonic()-tick)
 (H/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))


if __name__=='__main__':main()

"""Original full outside-line bit at the h10 FLAG kernel is forced one."""
from pathlib import Path
from itertools import product
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('actual_h10_flag_kernel',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def basis(vs):
 bs=[];ss={0}
 for v in sorted(vs):
  if v not in ss:bs.append(v);ss|={a^v for a in tuple(ss)}
 return bs
def compute():
 par=P/'semisimple_near5_thirteen_zero_mu_point10_domains18/data.json';d=json.loads(par.read_text());assert sha(par)=='774bcabf338b5f0e2815a028d963307139c7942bd79ab24ca5c7918f67a37d57'
 records=[]
 for r in d['all28_actual_SEM_records']:
  x=r['SEM_input'];W=r['W_basis'];wx=A.span(W)
  for e in r['all7_active_kernel_planes']:
   if e['plane_type']!='FLAG_REG':continue
   f=next(v for v in e['points']if v!=x and not any(A.mul(A.mat(v),A.mat(v))))
   z=x^f;wf=A.radical(f);wz=A.radical(z);ee={0,x,f,z}
   assert A.rank(A.rows(f))==4 and A.rank(A.rows(z))==6 and wz==ee and wz<=wf
   retained=[c for c in e['all31_full_CG_superspaces']if not c['excluded_by_original_five_support']]
   assert len(retained)==15 and all(not A.dot(c,f)for a in retained for c in a['full_CG_three_space_basis'])
   nx={c for c in range(256)if all(not A.dot(c,w)for w in wx)}
   nf={c for c in range(256)if all(not A.dot(c,w)for w in wf)}
   nz={c for c in range(256)if all(not A.dot(c,w)for w in wz)}
   assert len(nx)==len(nf)==16 and len(nz)==64 and nf<=nz
   records.append({'SEM_input':x,'FLAG_input':f,'regular_partner':z,'active_kernel_plane_basis':[x,f],'FLAG_radical_basis':basis(wf),'regular_radical_basis':basis(wz),'Ann_FLAG_basis':basis(nf),'Ann_regular_basis':basis(nz),'retained_full_CG_domains_annihilate_FLAG':15,'full_BH_rank_from_AnnWx_and_radical_rank':8,'contradictory_BH_rank_upper_if_c_FLAG_zero':6})
 assert len(records)==84
 weights=[n for n in range(11)if n>=4 and 10-n>=6];assert weights==[4]
 frames=[];checks=0
 for p in range(1,32):
  rowbasis=basis({r for r in range(32)if not A.dot(r,p)});assert len(rowbasis)==4
  cols=[sum((row>>i&1)<<j for j,row in enumerate(rowbasis))for i in range(5)]
  assert A.rank(cols)==4 and {m for m in range(32)if A.lin(cols,m)==0}=={0,p}
  masks=[]
  for m in range(32):
   zero=A.lin(cols,m&p)==0;uniform=(m&p)in(0,p);assert zero==uniform
   if zero:masks.append(m)
   checks+=1
  frames.append({'outside_kernel':p,'generic_rank4_five_column_map':cols,'all32_factor_evaluation_masks_uniform_on_kernel_support':masks})
 return {'scope':'Precisezero-mu h10 FLAG active kernel plane forcesoutsidec_FLAG1 andoriginalA_I_FLAGuniformonP; no wholebranchnegative.','source_sha256':sha(Path(__file__)),'immutable_dependencies':{str(ACT.relative_to(ROOT)):sha(ACT),str(par.relative_to(ROOT)):sha(par),str((par.parent/'verify.py').relative_to(ROOT)):sha(par.parent/'verify.py')},'all84_actual_FLAG_kernel_planes':records,'only_weight_if_C_H_pair_partition_has_ranks4_6':weights,'all31_generic_outside_kernel_maps_including_units':frames,'kernel_marker_truthcases':checks,'forced_outside_common_line_at_FLAG':1,'outside_P_unit_not_silently_excluded':True,'all_full_factor_lifts_retained':True,'uses_global_optimality':False,'whole_zero_mu_h10_excluded':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19]}
def main():
 st=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM13_ZERO_MU_H10_FLAG_KERNEL_OUTSIDE_LINE_BIT1_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_FLAG_kernel_planes':84,'generic_outside_kernel_maps_including_units':31,'kernel_marker_truthcases':992,'forced_outside_common_c_at_FLAG':1,'whole_h10_excluded':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

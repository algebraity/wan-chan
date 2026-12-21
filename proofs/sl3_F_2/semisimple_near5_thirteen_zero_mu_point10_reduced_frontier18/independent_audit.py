"""Independent exact physical frontier-set audit, Agent2."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,time
H=Path(__file__).resolve().parent;P=H.parent;ROOT=H.parents[2]
DPIN='c161e0709dc32978d5864c6e62a9a17e357418ac0049b35a7526b4f58e8c08a0'
VPIN='9b514cce4de0220f72b11babf036c0b462279bed89f74bfcab279c466bb5f632'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 st=time.monotonic();assert sha(H/'data.json')==DPIN and sha(H/'verify.py')==VPIN
 d=json.loads((H/'data.json').read_text())
 for rel,pin in d['immutable_dependencies'].items():assert sha(ROOT/rel)==pin,rel
 f=P/'semisimple_near5_thirteen_zero_mu_small_support18/verify.py'
 assert sha(f)=='baec63b5f498c328e509b35940f75537366ce588ff19524b6b9b5ff852fcebbb'
 sp=importlib.util.spec_from_file_location('frontier45_independent_actual',f);A=importlib.util.module_from_spec(sp);sp.loader.exec_module(A)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.lin(A.BS,x),A.lin(A.BS,x))==A.lin(A.BS,x)}
 assert sem=={r['SEM_input']for r in d['all28_actual_frontier_records']}and len(sem)==28
 retained=transferred=member=0
 for rec in d['all28_actual_frontier_records']:
  x=rec['SEM_input'];Wx={w for w in range(256)if not A.image(x,w)};annx={c for c in range(256)if not A.dot(c,x)}
  expectedE={tuple(sorted((x,u,x^u)))for u in sem if u!=x and u in Wx}
  ers=rec['all3_Cartan_plane_domain_reductions'];assert len(expectedE)==len(ers)==3
  assert {tuple(r['Cartan_E_points'])for r in ers}==expectedE
  for er in ers:
   u,z=er['other_SEM_inputs'];assert u^z==x and sorted([x,u,z])==er['Cartan_E_points']
   DE=A.span(A.image(e,w)for e,w in product([x,u],A.basis(Wx)))
   assert len(DE)==4
   expected={tuple(sorted(A.span(list(DE)+[c])))for c in annx-DE};assert len(expected)==31
   keep={s for s in expected if all(not A.dot(c,u)for c in s)};move=expected-keep
   assert len(keep)==15 and len(move)==16
   ks={tuple(sorted(A.span(r['full_CG_three_space_basis'])))for r in er['retained_full_CG_domains15']}
   ms={tuple(sorted(A.span(r['full_CG_three_space_basis'])))for r in er['domains16_transferred_to_precise_mu1']}
   assert ks==keep and ms==move and not(ks&ms)
   for r in er['retained_full_CG_domains15']:
    S=A.span(r['full_CG_three_space_basis']);assert len(S)==8 and r['remaining_first_G_E_active']==[True]*3 and r['all_full_CG_columns_independent']
    assert DE<=S<=annx and all(not A.dot(c,e)for c in S for e in [x,u,z]);retained+=1
   for r in er['domains16_transferred_to_precise_mu1']:
    S=A.span(r['full_CG_three_space_basis']);w=r['nonzero_full_S_point_evaluation_witness']
    assert len(S)==8 and DE<=S<=annx and w in S and A.dot(w,u)==A.dot(w,z)==1
    transferred+=1
   for S in expected:
    assert all(not A.dot(c,x)for c in S);member+=len(S)
 assert retained==1260 and transferred==1344
 expectedcases=[]
 for n in range(1,5):
  ww=[n+3,8-n]
  expectedcases.append({'I_u_active':n,'paired_A_weights':ww,'if_S_not_annE':
    'TIGHT4_CONTRADICTION_FULL_ACTIVE_C_POINT_NONZERO'if 4 in ww else'NEAR5_FORCES_PRECISE_MU1'})
 assert expectedcases==d['three_active_G_all_paired_point_cases']
 out={'status':'INDEPENDENT_H10_MU1_OR_45_FRONTIER_PASS','subject_data_sha256':DPIN,'subject_source_sha256':VPIN,
      'audit_source_sha256':sha(H/'independent_audit.py'),'actual_SEM_inputs':28,'actual_Cartan_planes':84,
      'complete_full_three_spaces':2604,'retained':retained,'transferred':transferred,'full_covector_memberships':member,
      'rank3_and_three_active_hypotheses_explicit':True,'mu1_target_open':True,'seconds':time.monotonic()-st}
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

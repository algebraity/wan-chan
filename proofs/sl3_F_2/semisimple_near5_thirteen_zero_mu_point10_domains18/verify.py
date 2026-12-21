"""Actual full three-space cover for zero-mu h10; fixed-five support bounds."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
ACT=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
APIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
s=importlib.util.spec_from_file_location('literal_actual_h10_domains',ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def rank(vs):
 ps={}
 for v in vs:
  while v:
   k=(v&-v).bit_length()-1
   if k in ps:v^=ps[k]
   else:ps[k]=v;break
 return len(ps)
def basis(vs):
 out=[];ss={0}
 for v in sorted(vs):
  if v not in ss:out.append(v);ss|={q^v for q in tuple(ss)}
 return out
def image(a,b):return sum(A.tr(a,b,1<<j)<<j for j in range(8))
def minor(rs,r):
 if r==0:return {'row_indices':[],'column_indices':[]}
 for ii in combinations(range(len(rs)),r):
  for jj in combinations(range(4),r):
   vs=[sum((rs[i]>>j&1)<<k for k,j in enumerate(jj))for i in ii]
   if rank(vs)==r:return {'row_indices':list(ii),'column_indices':list(jj)}
 raise AssertionError('no positive minor')
def compute():
 assert sha(ACT)==APIN
 dd=json.loads((P/'minimal_restriction_live18/data.json').read_text());sem=[r for r in dd['directions']if r['type']=='semisimple_rank_four'];assert len(sem)==28
 records=[];tot=Counter();hist=Counter()
 for sr in sem:
  x=sr['x'];W=sr['radical_basis'];ws=A.span(W);assert ws==A.radical(x)and rank(W)==4
  O=[]
  for v in range(1,256):
   if v not in A.span(W+O):O.append(v)
  assert len(O)==4 and rank(W+O)==8
  ax={q for q in range(256)if not A.dot(q,x)};assert len(ax)==128
  planes={tuple(sorted((x,u,x^u)))for u in ws-{0,x}};assert len(planes)==7
  er=[];kinds=Counter()
  for ps in sorted(planes):
   u=min(set(ps)-{x});z=x^u;E=[x,u]
   D=basis([image(a,b)for a,b in product(E,W)]);assert len(D)==2 and A.span(D)<=ax
   ds=A.span(D);spaces={tuple(sorted(A.span(D+[q])))for q in ax-ds};assert len(spaces)==31
   rr=[rank(A.rows(v))for v in (u,z)]
   kind='SEM_SEM'if rr==[4,4]else'REG_REG'if rr==[6,6]else'FLAG_REG'
   if kind=='FLAG_REG':assert any(not any(A.mul(A.mat(v),A.mat(v)))for v in(u,z))
   kinds[kind]+=1;cases=[]
   for ss in sorted(spaces):
    S=basis(ss);assert len(S)==3 and ds<=set(ss)<=ax
    K={v for v in range(256)if all(not A.dot(c,v)for c in S)};assert len(K)==32 and x in K
    L=[]
    for v in sorted(K):
     if v not in A.span([x]+L):L.append(v)
    assert len(L)==4 and A.span([x]+L)==K
    matrices=[]
    for a in (x,u,z):
     matrices.append([sum(A.tr(a,b,c)<<j for j,c in enumerate(L))for b in O])
    rx,ru,rz=[rank(m)for m in matrices];lower=ru+rz
    good=[n for n in range(6)if n>=ru and 5-n>=rz]
    assert bool(good)==(lower<=5)
    if kind=='FLAG_REG':
     f=next(v for v in(u,z)if not any(A.mul(A.mat(v),A.mat(v))))
     assert bool(good)==all(not A.dot(c,f)for c in S)
    # Five outside first factors all evaluate1 at x. Their supports at
    # u and x+u partition all five slots; arbitrary lifts remain free.
    tot['rejected'if not good else'retained']+=1
    hist[(kind,rx,ru,rz)]+=1
    cases.append({'full_CG_three_space_basis':S,'third_input_basis4_complement_x_in_kerS':L,'matrix_rows4_at_x_u_xplusu':matrices,'matrix_ranks':[rx,ru,rz],'positive_rank_minors':[minor(m,r)for m,r in zip(matrices,(rx,ru,rz))],'disjoint_support_length_lower':lower,'possible_five_slot_u_support_sizes':good,'excluded_by_original_five_support':not bool(good)})
   survivors=sum(not c['excluded_by_original_five_support']for c in cases)
   assert survivors=={'FLAG_REG':15,'SEM_SEM':31,'REG_REG':0}[kind]
   er.append({'points':list(ps),'chosen_u':u,'point_ranks_at_u_xplusu':rr,'plane_type':kind,'full_partial_output_image_basis2':D,'all31_full_CG_superspaces':cases,'retained_spaces':survivors})
  assert kinds=={'FLAG_REG':3,'SEM_SEM':3,'REG_REG':1}
  records.append({'SEM_input':x,'W_basis':W,'middle_input_basis4_complement_W':O,'all7_active_kernel_planes':er})
 assert tot=={'rejected':2212,'retained':3864}
 deps={str(ACT.relative_to(ROOT)):APIN}
 for name in ['semisimple_near5_thirteen_zero_mu_large_support18','minimal_restriction_live18']:
  for fn in (['data.json','verify.py']if name.endswith('large_support18')else['data.json']):
   q=P/name/fn;deps[str(q.relative_to(ROOT))]=sha(q)
 return {'scope':'Precise zero-mu SEM13 opposite h10: complete31 full CG domains per active kernel plane; fixed original outside five support excludes2212/6076 domains, remaining3864 open.','source_sha256':sha(Path(__file__)),'immutable_dependencies':deps,'all28_actual_SEM_records':records,'actual_kernel_plane_cases':196,'full_three_space_domain_cases':6076,'rejected_domain_cases':2212,'retained_domain_cases':3864,'canonical_rejected_domains':79,'canonical_retained_domains':138,'rank_profile_census':[{'plane_type':k[0],'matrix_ranks':list(k[1:]),'count':v}for k,v in sorted(hist.items())],'all_full_factor_lifts_zero_restrictions_repeats_retained':True,'uses_original_A_I_x_all_one':True,'generic_action_pencil_rank_not_assumed':True,'whole_zero_mu_h10_excluded':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19]}
def main():
 t=time.monotonic();p=argparse.ArgumentParser();p.add_argument('--freeze',action='store_true');a=p.parse_args();d=compute()
 if a.freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM13_ZERO_MU_H10_FULL31_DOMAINS_AND_FIXED_FIVE_SUPPORT_COVER_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'active_kernel_planes':196,'full_domain_cases':6076,'rejected':2212,'retained_open':3864,'whole_zero_mu_h10_excluded':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-t}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

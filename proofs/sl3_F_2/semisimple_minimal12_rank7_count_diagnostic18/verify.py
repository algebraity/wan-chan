"""Complete count-only rank-seven profile diagnostic; no solver or tensor witness."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,hashlib,json,subprocess,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER)
A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():
 names=['pencil_capacity18/data.json','minimal_restriction_live18/data.json',
        'flag_near5_exclusion18/data.json','rank4_tight_frames18/frames.json',
        'semisimple_minimal12_rank7_Ulive18/data.json',
        'semisimple_minimal12_rank7_selected_Ulive10_18/data.json']
 return {str((P/n).relative_to(ROOT)):sha(P/n)for n in names}|{
   str(HELPER.relative_to(ROOT)):HELPER_PIN,
   str((HERE/'count.cpp').relative_to(ROOT)):sha(HERE/'count.cpp')}
def compute():
 assert sha(HELPER)==HELPER_PIN
 W=[1,4,64,128];coord={A.lin(W,u):u for u in range(16)}
 assert len(coord)==16 and coord[64]==4
 pm={tuple(r['points']):r for r in json.loads((P/'pencil_capacity18/data.json').read_text())['pencils']}
 ps=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)})
 assert len(ps)==35
 floor=[A.rank(A.rows(A.lin(W,v)))for v in range(1,16)]
 flags=[v for v in range(1,16)if not any(A.mul(A.mat(A.lin(W,v)),A.mat(A.lin(W,v))))]
 assert flags==[1,2,7]
 rows=[floor];plane_records=[]
 for p in ps:
  z=[q for q in range(1,16)if all(not A.dot(q,v)for v in p)];assert len(z)==3
  phys=tuple(sorted(A.lin(W,v)for v in p));pr=pm[phys]
  rows.append([pr['rank']]+z)
  plane_records.append({'local_points':list(p),'physical_points':list(phys),'zero_covectors':z,
                        'lower':pr['rank'],'witness':pr['witness']})
 text='\n'.join(' '.join(map(str,r))for r in rows)+'\n'
 scratch=ROOT/'.work/literature_recovery';scratch.mkdir(exist_ok=True)
 binary=scratch/'sem12_rank7_complete_count_replay'
 subprocess.run(['g++','-std=c++17','-O2',str(HERE/'count.cpp'),'-o',str(binary)],check=True,capture_output=True)
 result=subprocess.run([str(binary)],input=text,text=True,capture_output=True,check=True)
 c=json.loads(result.stdout)
 assert c['all_own6_compositions']==1585584
 assert [c[k]for k in ['point_failures','pencil_failures','FLAG5_failures','point_pencil_survivors','conditional_noFLAG5_survivors']]==[1552631,32100,585,853,268]
 base=sorted(c['all_point_pencil_codes']);codes=sorted(c['all_conditional_codes'])
 assert len(base)==len({tuple(z)for z in base})==853
 assert len(codes)==len({tuple(z)for z in codes})==268 and all(z in base for z in codes)
 digest=hashlib.sha256(json.dumps(codes,separators=(',',':')).encode()).hexdigest()
 assert digest=='6fbc7e73771fcadfc28520004b19d164533662c008b8e96d75396f9ef6128528'
 for ns in codes:
  assert len(ns)==15 and sum(ns)==12 and sum(n for q,n in enumerate(ns,1)if q&4)==6
  assert all(sum(n*A.dot(q,v)for q,n in enumerate(ns,1))>=floor[v-1]for v in range(1,16))
  assert all(sum(n*A.dot(q,v)for q,n in enumerate(ns,1))!=5 for v in flags)
  assert all(12-sum(ns[q-1]for q in p['zero_covectors'])>=p['lower']for p in plane_records)
 geom=json.loads((P/'semisimple_minimal12_rank7_Ulive18/data.json').read_text())['all336_actual_rank7_geometry_records']
 canonical=[r for r in geom if r['sem_input']==64];assert len(canonical)==12
 us=sorted({tuple(sorted(A.span(r['U_basis'])-{0}))for r in canonical});assert len(us)==6
 kernels=[]
 for r in canonical:
  u=tuple(sorted(A.span(r['U_basis'])-{0}));v=r['rank7_kernel_input'];sq=A.mul(A.mat(v),A.mat(v))
  kernels.append({'kernel_input':v,'type':'FLAG'if not any(sq)else'SEM','U_index':us.index(u)})
 assert Counter(k['type']for k in kernels)=={'FLAG':6,'SEM':6}
 survivors=[];hist=Counter();peru=[Counter()for u in us]
 for index,ns in enumerate(codes):
  live=[sum(n for q,n in enumerate(ns,1)if any(A.dot(q,coord[v])for v in u))for u in us]
  good=[i for i,l in enumerate(live)if l>=10]
  hist[len(good)]+=1
  for h,l in zip(peru,live):h[l]+=1
  survivors.append({'code_index':index,'selected_U_live_all6':live,'possible_U_indices':good,
                    'possible_rank7_kernel_inputs':[k['kernel_input']for k in kernels if k['U_index']in good]})
 assert hist=={0:85,1:48,2:114,4:21}
 assert all(h=={8:115,9:93,10:52,11:8}for h in peru)
 # Actual transport covers every SEM input, preserving the global FLAG set.
 frame=next(r for r in json.loads((P/'rank4_tight_frames18/frames.json').read_text())['cases']if r['x']==64)
 trans=frame['point_transport_witnesses'];assert len(trans)==28
 sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 allflags={x for x in range(1,256)if not any(A.mul(A.mat(x),A.mat(x)))}
 assert {r['point']for r in trans}==sems
 for r in trans:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,w)for w in A.span(W)}==A.radical(r['point'])
  assert {A.lin(im,f)for f in allflags}==allflags
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 return {'scope':'Complete necessary selected-own6 count diagnostic; no full tensor realization or rank7-wide exclusion.',
         'dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'canonical_SEM_input':64,'W_basis':W,
         'point_floors15':floor,'all35_actual_pencil_records':plane_records,'FLAG_locals':flags,
         'complete_own6_multisets':1585584,'point_failures':1552631,'pencil_failures':32100,
         'all853_point_pencil_codes':base,'additional_conditional_FLAG5_failures':585,
         'all268_conditional_codes':codes,'conditional_code_digest':digest,
         'all6_candidate_U_points':list(map(list,us)),'all12_rank7_kernel_records':kernels,
         'all268_selected_pencil_filters':survivors,
         'possible_U_count_histogram':{str(k):v for k,v in sorted(hist.items())},
         'per_U_selected_live_histograms':[{str(k):v for k,v in sorted(h.items())}for h in peru],
         'all28_actual_normalizations':trans,'uses_analytic_universal_noFLAG5':True,
         'uses_reviewed_selected_U_live10':True,'fullrank8_branch_excluded':False,
         'rank7_branch_excluded':False,'solver_calls':0,'global_minimum_six_assumed':False}
def main():
 st=time.monotonic();d=compute()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'COMPLETE_SEM12_POINT6_RANK7_COUNT_DIAGNOSTIC_PASS',
      'data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'CXX_source_sha256':sha(HERE/'count.cpp'),
      'all_own6_multisets':1585584,'point_pencil_codes':853,'conditional_noFLAG5_codes':268,
      'codes_with_no_possible_rank7_kernel':85,'codes_with_at_least_one_possible_kernel':183,
      'candidate_U_survivors_each':60,'surviving_ordered_code_U_pairs':360,
      'actual_SEM_transports':28,'actual_tensor_transport_cells':14336,
      'uses_analytic_noFLAG5':True,'uses_reviewed_selected_Ulive10':True,
      'fullrank8_branch_excluded':False,'rank7_branch_excluded':False,
      'tensor_witness_claim':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

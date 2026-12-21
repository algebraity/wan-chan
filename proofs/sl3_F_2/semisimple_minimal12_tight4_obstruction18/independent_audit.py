"""Independent complete outside-plane cover and literal bilinear separators."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,json,hashlib,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DPIN='35b576438e273b056cec5ebc34c67633fabeb3ab0192f68942c1e82c4e6b701b'
SPIN='4447b24c0958d730da29d62b38d3c1aa5e20dc2cbc82d48d4fb47ff6447c8da6'
COVER=P/'semisimple_minimal12_tight4_restriction_cover18'
CPIN='f174cf3f3ec2fcb7e0904041cbe704e936bf9652ceed0c9b0748496c887d06bd'
CSPIN='d93b0423701f147cf83d58b54813d73c08f39269fec28364aa92e13d47a3c895'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
W=[1,4,64,128];ANN=[2,8,16,32]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def app(bs,v):
 r=0
 for i,b in enumerate(bs):
  if v>>i&1:r^=b
 return r
def span(bs):
 s={0}
 for b in bs:s|={x^b for x in tuple(s)}
 return s
def dual_product(hrows,a,c):
 # Evaluate a^T H c as a bilinear matrix pairing, independently of the
 # primary packed outer-product generator construction.
 hc=sum(dot(r,c)<<i for i,r in enumerate(hrows))
 return dot(a,hc)

def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DPIN and sha(HERE/'verify.py')==SPIN
 assert sha(COVER/'data.json')==CPIN and sha(COVER/'verify.py')==CSPIN and sha(GP)==GPIN
 G=module('independent_actual',GP);data=json.loads((HERE/'data.json').read_text());cover=json.loads((COVER/'data.json').read_text())
 assert data['dependencies']=={str((COVER/'data.json').relative_to(ROOT)):CPIN,str((COVER/'verify.py').relative_to(ROOT)):CSPIN}
 assert data['source_sha256']==SPIN and data['x']==64 and data['W']==W and data['AnnW']==ANN
 allplanes=[p for p in combinations(range(1,16),3)if p[0]^p[1]^p[2]==0]
 assert len(allplanes)==35
 planes=[p for p in allplanes if any(dot(q,4)for q in p)]
 assert len(planes)==28 and [list(p)for p in planes]==data['planes_W4']
 # All allowable dimension-one quotient images are covered too. A quotient
 # line not annihilating x has its sole nonzero q among these eight inputs.
 lines=[q for q in range(1,16)if dot(q,4)];assert len(lines)==8
 linecovers={q:[i for i,p in enumerate(planes)if q in p]for q in lines}
 assert all(len(v)==7 for v in linecovers.values())
 domains=[]
 ann=span(ANN);assert ann=={a for a in range(256)if all(not dot(a,w)for w in span(W))}
 for p in planes:
  bs=ANN+[app(W,p[0]),app(W,p[1])];full=span(bs)
  preimage={v for v in range(256)if sum(dot(v,w)<<i for i,w in enumerate(W))in{0,*p}}
  assert len(full)==64 and full==preimage and ann<=full
  assert any(dot(v,64)for v in full)
  domains.append(bs)
 cores=[cover['all18_local_algorithms'][i]for i in cover['six_core_indices']]
 assert len(cores)==6 and data['core_source_indices']==cover['six_core_indices']==list(range(6))
 targets=[[G.tr(z,1<<i,1<<j)for j in range(8)]for z in ANN for i in range(8)]
 targetrows=[targets[8*k:8*k+8]for k in range(4)]
 packed=[sum(b<<(8*i+j)for i,row in enumerate(mm)for j,b in enumerate(row))for mm in targetrows]
 assert packed==data['targets64']
 local_matrices=[[[G.tr(w,1<<i,1<<j)for j in range(8)]for i in range(8)]for w in W]
 local=0
 for c in cores:
  assert len(c['A_full'])==len(c['C_full'])==len(c['B_W'])==12
  assert all(not dot(a,64)for a in c['A_full']+c['C_full'])
  for k,w in enumerate(W):
   for i,j in product(range(8),repeat=2):
    got=sum(dot(q,1<<k)*dot(a,1<<i)*dot(z,1<<j)for q,a,z in zip(c['B_W'],c['A_full'],c['C_full']))%2
    assert got==local_matrices[k][i][j];local+=1
 records=data['separators'];assert len(records)==4704
 expected=set(product(range(6),range(28),range(28)))
 observed={(r['core_index'],r['A_plane_index'],r['C_plane_index'])for r in records}
 assert observed==expected and len(observed)==len(records)
 count=0;hist=Counter()
 for r in records:
  ci,ai,ki=r['core_index'],r['A_plane_index'],r['C_plane_index'];h=r['separator64'];zi=r['target_Z_index']
  assert 0<h<1<<64 and 0<=zi<4
  hr=[h>>(8*i)&255 for i in range(8)];c=cores[ci]
  assert all(dual_product(hr,a,z)==0 for a,z in zip(c['A_full'],c['C_full']))
  assert all(dual_product(hr,a,z)==0 for a,z in product(domains[ai],domains[ki]))
  target=targetrows[zi]
  assert sum(dot(hr[i],sum(target[i][j]<<j for j in range(8)))for i in range(8))%2==1
  for mm in local_matrices:
   assert sum(dot(hr[i],sum(mm[i][j]<<j for j in range(8)))for i in range(8))%2==0
  count+=12+36+1+4;hist[str(zi)]+=1
 assert count==249312 and dict(hist)==data['target_index_histogram']
 report={'status':'INDEPENDENT_SEM12_TIGHT4_FULL_COMPLETION_OBSTRUCTION_PASS','data_sha256':DPIN,'primary_source_sha256':SPIN,
         'audit_sha256':sha(Path(__file__)),'prerequisite_data_sha256':CPIN,'actual_helper_sha256':GPIN,
         'all_binary_quotient_two_planes':35,'admissible_quotient_two_planes':28,'rank5_quotient_lines':8,
         'each_rank5_line_extensions':7,'full_plane_preimage_membership_checks':28*256,
         'genuine_local_cores':6,'actual_local_coefficients_checked':local,
         'complete_ordered_cases_as_SET':4704,'literal_separator_evaluations':count,'target_index_histogram':dict(hist),
         'all48_selected_full_lifts_retained':True,'outside_rank5_and_rank6_spans_covered':True,
         'outside_zero_and_repeated_columns_retained':True,'all_six_outside_factors_relaxed':True,
         'uses_global_lower18':False,'uses_noFLAG5':False,'uses_min6':False,'solver_calls':0,
         'SEM12_selected_point4_excluded_pending_formal':True,'SEM12_all_point_weights_excluded':False,
         'global_rank19_claim':False,'formal_pending':True,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

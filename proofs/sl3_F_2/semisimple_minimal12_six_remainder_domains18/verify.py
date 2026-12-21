"""All actual fixed D3 images and complete full five-space remainder cover."""
from pathlib import Path
from itertools import product,combinations
import json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;P=HERE.parent;ROOT=P.parents[1]
BS=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def dot(a,b):return(a&b).bit_count()%2
def lin(bs,u):
 z=0
 for i,b in enumerate(bs):
  if u>>i&1:z^=b
 return z
def span(bs):
 s={0}
 for b in bs:s|={z^b for z in tuple(s)}
 return s
def basis(vs):
 b=[];s={0}
 for v in sorted(vs):
  if v not in s:b.append(v);s|={z^v for z in tuple(s)}
 return b
def mul(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1)for k in range(3))%2)<<(3*i+j)for i,j in product(range(3),repeat=2))
def tr(a):return(a&273).bit_count()%2
def tau(a,b,c):
 a,b,c=(lin(BS,u)for u in(a,b,c));return tr(mul(mul(a,b)^mul(b,a),c))
def cov(a,b):return sum(tau(a,b,1<<i)<<i for i in range(8))
def build():
 names=['semisimple_minimal12_six_remainder_ranks18/data.json','semisimple_minimal12_six_remainder_ranks18/verify.py','semisimple_minimal12_active_lines18/data.json','minimal_restriction_live18/data.json'];deps={str((P/n).relative_to(ROOT)):sha(P/n)for n in names}
 src=json.loads((P/'semisimple_minimal12_six_remainder_ranks18/data.json').read_text());records=[]
 pairs=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)});assert len(pairs)==35
 assert all(sum(p in ps for ps in pairs)==7 for p in range(1,16))
 for r in src['all28_actual_SEM_records']:
  x=r['SEM_input'];wb=r['W_basis'];W=span(wb);D=span([cov(a,b)for a,b in product(wb,repeat=2)]);db=basis(D);N={v for v in range(256)if all(not dot(v,w)for w in W)};nb=basis(N)
  assert len(D)==8 and len(N)==16 and D&N=={0};ax={v for v in range(256)if not dot(v,x)};assert span(db+nb)==ax and len(ax)==128
  assert len({sum(dot(d,w)<<i for i,w in enumerate(wb))for d in D})==8
  ims=[]
  for z in r['all7_active_line_kernels']:
   hb=z['H_basis'];cs=[cov(a,b)for a,b in product(wb,hb)];assert span(cs)==D
   ims.append({'active_line_W4':z['active_line_W4'],'H_basis':hb,'all12_full_output_covectors':cs,'image_basis':basis(cs)})
  domains=[]
  for ps in pairs:
   eb=[lin(nb,v)for v in ps[:2]];E=span(eb);S=span(db+eb);assert len(S)==32 and D<=S and S&N==E and S<=ax
   domains.append({'N_plane_local_points':list(ps),'E_full_basis':eb,'full_five_space_basis':db+eb,'full_five_space_vectors':sorted(S)})
  assert len({tuple(v['full_five_space_vectors'])for v in domains})==35
  records.append({'SEM_input':x,'W_basis':wb,'fixed_actual_D3_basis':db,'AnnW_basis':nb,'all7_full_image_checks':ims,'all35_full_remainder_domains':domains})
 assert len(records)==28
 return {'scope':'AllSEM12own6fullRspansequalD3plusAnnWsubspaceofdimatmost2;complete35five-spacedomainsincludingranks3and4','dependencies':deps,'source_sha256':sha(HERE/'verify.py'),'all28_actual_SEM_records':records,'all35_coordinate_two_planes':list(map(list,pairs)),'full_remainder_rank_range':[3,5],'uses_noFLAG5':False,'uses_global_lower18':False,'global_minimum_six_assumed':False,'solver_calls':0}
def main():
 st=time.monotonic();d=build()
 if '--freeze'in sys.argv:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==json.loads((HERE/'data.json').read_text())
 out={'status':'SEM12_POINT6_COMPLETE_FULL_REMAINDER_DOMAINS_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'actual_SEM_inputs':28,'all_actual_partial_images':196,'full_output_covector_checks':2352,'domains_each_opposite':35,'actual_five_space_records':980,'full_remainder_rank_range':[3,5],'uses_noFLAG5':False,'uses_global_lower18':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""4704 literal matrix-space separators; no solver or negative rank oracle."""
from pathlib import Path
from itertools import combinations,product
from collections import Counter
import importlib.util,json,hashlib,time,sys
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent;COVER=P/'semisimple_minimal12_tight4_restriction_cover18'
sp=importlib.util.spec_from_file_location('core_helpers',COVER/'verify.py');B=importlib.util.module_from_spec(sp);sp.loader.exec_module(B);A=B.A;dot=B.dot

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():return {str(p.relative_to(ROOT)):sha(p)for p in [COVER/'data.json',COVER/'verify.py']}
def planes():
 allp=sorted({tuple(sorted((a,b,a^b)))for a,b in combinations(range(1,16),2)});assert len(allp)==35
 ps=[list(p) for p in allp if any(q>>2&1 for q in p)];assert len(ps)==28
 assert all(B.rank(p)==2 for p in allp)
 return ps

def dual(gs,t):
 # Only certificate generation uses elimination. The final check is literal.
 eq=[(g,0)for g in gs]+[(t,1)];pp={};mask=(1<<64)-1
 for rr,rhs in eq:
  z=rr|(rhs<<64)
  while z&mask:
   j=((z&mask)&-(z&mask)).bit_length()-1
   if j not in pp:pp[j]=z;break
   z^=pp[j]
  if z==1<<64:return None
 sol=0
 for j in sorted(pp,reverse=True):
  r=pp[j]
  if dot(r&mask,sol)^((r>>64)&1):sol|=1<<j
 assert all(not dot(g,sol)for g in gs)and dot(t,sol)
 return sol

def main():
 st=time.monotonic();freeze='--freeze'in sys.argv;old=None if freeze else json.loads((HERE/'data.json').read_text());cover=json.loads((COVER/'data.json').read_text());cores=[cover['all18_local_algorithms'][i]for i in cover['six_core_indices']];assert len(cores)==6;ps=planes();targets=[sum(A.tau(z,1<<i,1<<j)<<(8*i+j)for i,j in product(range(8),repeat=2))for z in B.Z];actualW=[sum(A.tau(w,1<<i,1<<j)<<(8*i+j)for i,j in product(range(8),repeat=2))for w in A.W];out=[];hist=Counter();checks=0;at=0
 for ci,c in enumerate(cores):
  ee=[B.outer(a,z,8)for a,z in zip(c['A_full'],c['C_full'])];assert B.rank(ee)==12
  assert all(sum(dot(q,1<<i)*dot(a,1<<j)*dot(z,1<<k)for q,a,z in zip(c['B_W'],c['A_full'],c['C_full']))%2==A.tau(w,1<<j,1<<k)for i,w in enumerate(A.W)for j,k in product(range(8),repeat=2))
  for ai,pa in enumerate(ps):
   da=B.Z+[B.app(A.W,pa[0]),B.app(A.W,pa[1])];assert B.rank(da)==6
   for ki,pc in enumerate(ps):
    dc=B.Z+[B.app(A.W,pc[0]),B.app(A.W,pc[1])];assert B.rank(dc)==6;gs=ee+[B.outer(a,z,8)for a,z in product(da,dc)]
    if freeze:
     zs=[(zi,dual(gs,t))for zi,t in enumerate(targets)];zi,h=next((zi,h)for zi,h in zs if h is not None);r={'core_index':ci,'A_plane_index':ai,'C_plane_index':ki,'target_Z_index':zi,'separator64':h}
    else:r=old['separators'][at];assert (r['core_index'],r['A_plane_index'],r['C_plane_index'])==(ci,ai,ki)
    zi,h=r['target_Z_index'],r['separator64'];assert 0<=zi<4 and 0<h<1<<64
    assert all(not dot(h,g)for g in gs)and dot(h,targets[zi]);assert all(not dot(h,t)for t in actualW);checks+=len(gs)+1+4;hist[zi]+=1;out.append(r);at+=1
 assert at==4704
 d={'scope':'Actualr<=18SEMradical-live12andownpoint4impossible; noFLAG5/min6/nonzero assumption','dependencies':deps(),'source_sha256':sha(HERE/'verify.py'),'x':64,'W':A.W,'AnnW':B.Z,'planes_W4':ps,'core_source_indices':cover['six_core_indices'],'targets64':targets,'separators':out,'target_index_histogram':{str(k):v for k,v in sorted(hist.items())}}
 if freeze:(HERE/'data.json').write_text(json.dumps(d,indent=2)+'\n')
 else:assert d==old
 report={'status':'SEM12_TIGHT4_OBSTRUCTION_PASS','data_sha256':sha(HERE/'data.json'),'source_sha256':sha(HERE/'verify.py'),'prerequisite_data_sha256':sha(COVER/'data.json'),'genuine_local_cores':6,'outside_plane_choices_each':28,'complete_separators':4704,'literal_scalar_checks':checks,'selected_J_extension_bits_retained':48,'outside_full_factors_free':True,'uses_global_lower18':False,'uses_noFLAG5':False,'global_minimum_six_assumed':False,'solver_calls':0,'formal_pending':True,'seconds':time.monotonic()-st};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

"""Finite data and genuine19 controls for the regular slack orientations."""
import hashlib
import importlib.util
import json
from pathlib import Path

HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('packed',HERE.parent/'cross_mode_directions18/independent_audit.py')
C=importlib.util.module_from_spec(s);s.loader.exec_module(C)


def main():
 source=HERE.parent/'plane65_capacity13_18/data.json'
 planes=json.loads(source.read_text())['planes']
 gramrows=[sum(C.trace(C.multiply(a,b))<<j for j,b in enumerate(C.BASIS)) for a in C.BASIS]
 gram=lambda a:sum(C.dot(v,a)<<i for i,v in enumerate(gramrows))
 pack=lambda xs:sum(int(q)<<i for i,q in enumerate(xs))
 paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
 controls=[];triggers={8:0,9:0}
 for p in paths:
  terms=[(pack(t['a']),pack(t['b']),gram(pack(t['c']))) for t in json.loads(p.read_text())['terms']]
  assert all(sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2==C.TAU[i][j][k] for i in range(8) for j in range(8) for k in range(8))
  records=[]
  for R in planes:
   for ma in range(3):
    for mb in range(ma+1,3):
     mc=3-ma-mb
     for x in R:
      I={t for t,a in enumerate(terms) if C.dot(a[ma],x)}
      for y in R:
       J={t for t,a in enumerate(terms) if C.dot(a[mb],y)}
       if len(I)==len(J)==8 and not I&J:
        live=sum(any(C.dot(a[mc],z) for z in R) for a in terms)
        assert live>=14  # genuine19 controls only; theorem uses18
        records.append({'plane':R,'modes':[ma,mb,mc],'points':[x,y],'third_live':live})
  controls.append({'path':str(p.relative_to(ROOT)),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'actual512_verified':True,'larger_length19_control_only':True,'disjoint_eight_triggers':records})
 kernel_checks=[]
 for u in range(1,4):
  for v in range(1,4):
   if u==v:continue
   pp=[x for x in range(1,4) if not C.dot(u,x)];qq=[x for x in range(1,4) if not C.dot(v,x)];zz=[x for x in range(1,4) if C.dot(u,x) and C.dot(v,x)]
   assert len(pp)==len(qq)==len(zz)==1 and len(set(pp+qq+zz))==3
   kernel_checks.append([u,v,pp[0],qq[0],zz[0]])
 data={'status':'PROPOSED_REGULAR_DISJOINT_EIGHTS18_DATA','term_limit':18,'source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'planes':planes,'clauses':[{'plane':R,'modes':[a,b,3-a-b],'points':[x,y],'third_live_bound':14} for R in planes for a in range(3) for b in range(a+1,3) for x in R for y in R],'kernel_checks':kernel_checks,'formalization_status':'PENDING','admitted':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'REGULAR_DISJOINT_EIGHTS18_FINITE_CONTROLS_PASSED','clauses':216,'known19_all_mode_controls':len(paths)*3,'controls':controls,'data_sha256':hashlib.sha256((HERE/'data.json').read_bytes()).hexdigest(),'global_lower19_claimed':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k!='controls'},indent=2))



if __name__=='__main__':main()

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
   for x in R:
    for m in range(3):
     active=[t for t in terms if C.dot(t[m],x)];w=len(active)
     if w not in (8,9):continue
     other=[h for h in range(3) if h!=m]
     ranks=[C.span_rank([C.dot(t[h],R[0])+2*C.dot(t[h],R[1]) for t in active]) for h in other]
     assert min(ranks)>=1 and sum(ranks)<=w-6
     kernels={str(h):[y for y in R if all(not C.dot(t[h],y) for t in active)] for h in other}
     if w==8:
      assert ranks==[1,1]
      assert all(len(kernels[str(h)])==1 and C.span_rank([t[h] for t in active])==7 for h in other)
     else:assert any(r==1 for r in ranks)
     triggers[w]+=1;records.append({'direction':x,'mode':m,'weight':w,'opposite_ranks':ranks,'kernel_choices':kernels})
  controls.append({'path':str(p.relative_to(ROOT)),'sha256':hashlib.sha256(p.read_bytes()).hexdigest(),'actual512_verified':True,'triggers':records})
 data={'status':'PROPOSED_REGULAR_TWO_SLACK18_DATA','term_limit':18,'source_sha256':hashlib.sha256(source.read_bytes()).hexdigest(),'planes':planes,'positions':[{'direction':x,'mode':m,'kernel_choices':R} for R in planes for x in R for m in range(3)],'rank_choices_at8':[(b,c) for b in (1,2) for c in (1,2) if b+c<=2],'rank_choices_at9':[(b,c) for b in (1,2) for c in (1,2) if b+c<=3],'formalization_status':'PENDING','admitted':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'REGULAR_TWO_SLACK18_FINITE_CONTROLS_PASSED','positions':72,'trigger_counts':triggers,'known19_all_mode_controls':len(paths)*3,'controls':controls,'data_sha256':hashlib.sha256((HERE/'data.json').read_bytes()).hexdigest(),'global_lower19_claimed':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps({k:v for k,v in report.items() if k!='controls'},indent=2))


if __name__=='__main__':main()

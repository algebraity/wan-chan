"""Independent exact weighted-cover checker; no optimizer or solver."""
import hashlib
import importlib.util
import json
from fractions import Fraction as Fr
from pathlib import Path

HERE=Path(__file__).resolve().parent
s=importlib.util.spec_from_file_location('actual',HERE.parent/'cross_mode_directions18/independent_audit.py')
C=importlib.util.module_from_spec(s);s.loader.exec_module(C)


def main():
 data=json.loads((HERE/'certificate.json').read_text())
 sp=HERE.parent/'plane65_colored_live13_query/relaxation_certificate.json'
 pp=HERE.parent/'pencil_capacity18/data.json'
 fp=HERE.parent/'plane65_capacity13_18/data.json'
 for p,key in ((sp,'source_relaxation_sha256'),(pp,'pencil_source_sha256'),(fp,'floor13_source_sha256')):
  assert hashlib.sha256(p.read_bytes()).hexdigest()==data[key]
 models=json.loads(sp.read_text())['records'];floor=json.loads(fp.read_text())
 pencils={tuple(r['points']):r for r in json.loads(pp.read_text())['pencils']}
 assert len(pencils)==10795
 R13={tuple(R) for R in floor['planes']};regular=set(floor['directions'])
 pf=lambda x:max(C.RANK[x],8 if x in regular else 0)
 checked=[]
 for r in data['records']:
  src=next(m for m in models if m['counts']==r['counts']);mode=r['mode']-1
  assert r['inside']==[t[mode] for t in src['physical_opposite_terms'][:13]]
  assert len(r['inside'])==13
  x,y=r['basis_R'];quota={int(u):q for u,q in r['quotas'].items()};mu={int(u):Fr(v) for u,v in r['color_multipliers'].items()}
  assert sum(quota.values())==5 and sorted(quota.values())==[1,4]
  color=lambda p:C.dot(p,x)+2*C.dot(p,y)
  actualquota={}
  for t in src['physical_opposite_terms'][13:]:actualquota[color(t[mode])]=actualquota.get(color(t[mode]),0)+1
  assert actualquota==quota
  cons=[]
  for c in r['constraints']:
   S=c['vectors'];lam=Fr(c['multiplier']);assert lam>=0
   if c['type']=='point':assert len(S)==1;bound=pf(S[0])
   else:
    assert len(S)==3 and S[0]^S[1]^S[2]==0
    bound=max(pencils[tuple(S)]['rank'],(sum(pf(v) for v in S)+1)//2,13 if tuple(S) in R13 else 0)
   assert bound==c['bound']
   deficit=bound-sum(any(C.dot(p,v) for v in S) for p in r['inside'])
   assert deficit==c['deficit'] and deficit>0
   cons.append((S,deficit,lam))
  allowed=[p for p in range(1,256) if color(p) in quota];assert len(allowed)==128
  assert all(sum(lam*int(any(C.dot(p,v) for v in S)) for S,d,lam in cons)<=mu[color(p)] for p in allowed)
  margin=sum(lam*d for S,d,lam in cons)-sum(Fr(q)*mu[u] for u,q in quota.items())
  assert margin==Fr(r['positive_contradiction_margin']) and margin>0
  checked.append({'counts':r['counts'],'mode':r['mode'],'constraints':len(cons),'positive_margin':str(margin),'allowed_points_checked':128})
 assert len(checked)==12
 report={'status':'ALL_TWELVE_FIXED_INSIDE_REPAIR_OBSTRUCTIONS_EXACTLY_VERIFIED','records':checked,'finite_covector_checks':1536,'solver_used':False,'global_rank_claim':None,'certificate_sha256':hashlib.sha256((HERE/'certificate.json').read_bytes()).hexdigest()}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))


if __name__=='__main__':main()

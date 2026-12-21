"""Actual geometry and exact nineteen-term controls for conditional live floors."""
from pathlib import Path
import hashlib, importlib.util, json, collections
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
p=ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py'
s=importlib.util.spec_from_file_location('ActualMatrix',p)
Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
T=Q.T;dot=Q.dot
PENCIL=ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json'
P={tuple(q['points']):q for q in json.loads(PENCIL.read_text())['pencils']}
def contraction(x):return [sum((sum(T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
def pack(v):return sum(int(q)<<i for i,q in enumerate(v))
def main():
 data=[]
 for x in range(1,256):
  rows=contraction(x);d=Q.rank(rows)
  W=[y for y in range(256) if all(not dot(row,y) for row in rows)]
  assert x in W and d in (4,6)
  wb=Q.basis(W)
  if d==4:
   X=Q.actual(x)
   flag=Q.mul(X,X)==0
   rho=13 if flag else 12
   typ='flag' if flag else 'semisimple_rank_four'
   source='existing_actual_centralizer_bound'
   witness=None
  else:
   points=tuple(y for y in W if y)
   assert len(points)==3
   q=P[points];rho=q['rank'];witness=q['witness'];typ='plane65' if rho==9 else 'other_rank_six'
   source=str(PENCIL.relative_to(ROOT))
   assert rho in (8,9)
  assert 19<rho+2*d
  data.append({'x':x,'slice_rank':d,'radical_basis':wb,'type':typ,'restriction_rank_lower':rho,'opposite_live_if_tight':rho+1,'restriction_source':source,'pencil_witness':witness})
 assert collections.Counter(q['type'] for q in data)=={'flag':21,'semisimple_rank_four':28,'other_rank_six':182,'plane65':24}
 gram=[sum(Q.tr(Q.mul(a,b))<<j for j,b in enumerate(Q.MAT)) for a in Q.MAT]
 paths=[ROOT/'data/D19_F2.json']+sorted((ROOT/'results/sl3_F_2/upper_neighborhood_20261013/witnesses').glob('walk_r19_job*.json'))
 reports=[];triggers=collections.Counter();extra=collections.Counter()
 for path in paths:
  terms=[]
  for term in json.loads(path.read_text())['terms']:
   c=pack(term['c'])
   terms.append([pack(term['a']),pack(term['b']),sum(dot(g,c)<<i for i,g in enumerate(gram))])
  assert len(terms)==19
  assert all(T[i][j][k]==sum((a>>i&1)*(b>>j&1)*(c>>k&1) for a,b,c in terms)%2 for i in range(8) for j in range(8) for k in range(8))
  local=0
  for q in data:
   x=q['x'];d=q['slice_rank'];wb=q['radical_basis'];rho=q['restriction_rank_lower']
   weights=[sum(dot(t[m],x) for t in terms) for m in range(3)]
   live=[sum(any(dot(t[m],w) for w in wb) for t in terms) for m in range(3)]
   assert all(w>=d for w in weights) and all(l>=rho for l in live)
   for m in range(3):
    opp=[z for z in range(3) if z!=m]
    if weights[m]==d:
     assert all(live[z]>=rho+1 for z in opp)
     for t in terms:
      if dot(t[m],x):assert all(not dot(t[z],w) for z in opp for w in wb)
     triggers[q['type']]+=1;local+=1
    if weights[m]+rho>len(terms):
     assert all(live[z]>=rho+1 for z in opp)
    if q['type']=='flag' and weights[m]>=6:
     # Weight-six length19 observations are outside the stated length18 scope.
     holds=all(live[z]>=14 for z in opp)
     extra[(weights[m],holds)]+=1
  reports.append({'path':str(path.relative_to(ROOT)),'sha256':sha(path),'all512_actual_cells_checked':True,'tight_implication_triggers':local})
 (HERE/'data.json').write_text(json.dumps({'term_limit_tight':19,'term_limit_flag_slack':18,'flag_weight_trigger':6,'flag_both_opposite_live_lower':14,'generic_active_weight_criterion':'rho + weight > r','directions':data,'inherited_pencil_source_sha256':sha(PENCIL)},indent=2)+'\n')
 out={'status':'ACTUAL_GEOMETRY_AND_NINETEEN_TERM_CONTROLS_VERIFIED','direction_types':dict(collections.Counter(q['type'] for q in data)),'tight_triggers_by_type':dict(triggers),'controls':reports,'longer_flag_slack_observations':{str(k):v for k,v in extra.items()},'new_global_bound':False,'generic_and_actual_stronger_theorem_compiled':True,'full_packet_admission_pending':True,'verifier_sha256':sha(Path(__file__))}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps({k:v for k,v in out.items() if k!='controls'},indent=2))
if __name__=='__main__':main()

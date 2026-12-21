"""Independent exact geometry and all-moments replay for orbit65 capacity at length18."""
from fractions import Fraction as Q
from itertools import combinations
from math import comb
from pathlib import Path
import hashlib,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(ROOT/'code/search/packets'))
from verify_floor_chain import IndependentGeometry

def span(vs):
 s={0}
 for v in vs:s|={x^v for x in s}
 return frozenset(s-{0})
def main():
 start=time.time();G=IndependentGeometry();data=json.loads((HERE/'certificate.json').read_text());W=frozenset(data['W']);assert G.orbit_of[W]==65 and G.rank[65]==9
 orbit=sorted([sorted(P) for P,i in G.orbit_of.items() if i==65]);assert len(orbit)==8 and data['orbit_planes']==orbit
 Us={span(list(W)+[v]) for v in range(1,256) if v not in W};assert len(Us)==63 and {frozenset(r['U']) for r in data['extensions']}==Us
 for r in data['extensions']:
  U=frozenset(r['U']);actual=[{'points':sorted(P),'orbit':G.orbit_of[P],'rank':G.rank[G.orbit_of[P]]} for P in G.planes_in(U)];assert actual==r['planes']
  assert sorted(p['rank'] for p in actual)==[9]+[10]*6 and r['sum_pencil_ranks']==69 and r['live_lower_bound']==12
 n=9;eq=[[1]*10];be=[64];ub=[[-1]+[0]*9];bu=[-1]
 def K(j,i):return sum((-1)**h*comb(i,h)*comb(n-i,j-h) for h in range(j+1))
 for j in range(1,10):ub.append([-K(j,i) for i in range(10)]);bu.append(0)
 for k in range(10):ub.append([int(i<=k) for i in range(10)]);bu.append(1 if k<3 else 64)
 assert data['system']=={'eq_rows':eq,'eq_rhs':be,'ub_rows':ub,'ub_rhs':bu}
 lam=list(map(Q,data['farkas']['lambda']));mu=list(map(Q,data['farkas']['mu']));assert len(lam)==20 and len(mu)==1 and min(lam)>=0
 lhs=[sum(q*r[i] for q,r in zip(lam,ub))+mu[0] for i in range(10)];margin=sum(q*b for q,b in zip(lam,bu))+mu[0]*64;assert min(lhs)>=0 and margin<0
 assert 64*(9+1)>2**9
 files=[HERE/'certificate.json',ROOT/'code/search/packets/pencil_ranks.json'];report={'status':'EXACT_RATIONAL_AND_GEOMETRY_VERIFIED','pencil_planes':len(orbit),'extensions':63,'rank_profile':[9]+[10]*6,'pencil_sum':69,'local_live_floor':12,'hamming_inequality':[64*10,2**9],'farkas_margin':str(margin),'full_V_margin':str(4*margin),'source_sha256':{str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in files},'seconds':round(time.time()-start,3)};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print('EXACT VERIFIED: orbit65 plane live>=10 at length18; margin',margin,';',round(time.time()-start,3),'seconds')
if __name__=='__main__':main()

"""Agent4 audit of the complete actual stabilizer and whole-term transports."""
from pathlib import Path
from itertools import product
import json,hashlib,re,ast,importlib.util,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2];B=P.parent/'flag_near5_twelve_first_code18'
DATA='fc23e30a242f5f342b10d38a705d6bf1040ccc0662e9868cb7da65b9d776d1b4'
SOURCE='9448d277be39348e0193cc467d7e41b7a3c33d2112c8c652bdf55a07f74cee88'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
gp=P.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',gp);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def xor(xs):
 r=0
 for x in xs:r^=x
 return r
def app(b,x):return xor(v for i,v in enumerate(b) if x>>i&1)
def dot(a,b):return (a&b).bit_count()%2
def pull(h,q):return sum(dot(q,v)<<i for i,v in enumerate(h))
def tau(a,b,c):return G.tau(G.matrix(a),G.matrix(b),G.matrix(c))
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==SOURCE
 assert sha(gp)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());c=json.loads((B/'data.json').read_text());pins=d['dependencies']
 assert pins['first_cover_data_sha256']==sha(B/'data.json') and pins['first_cover_verifier_sha256']==sha(B/'verify.py') and pins['first_query_source_sha256']==sha(B/'query.py')
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';assert sha(ap)==pins['actual_aut_data_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1))
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];coords={app(W,i):i for i in range(16)}
 assert d['W_basis']==W and d['opposite_quotient_input_basis']==Q
 expected={i for i,h in enumerate(aut) if h[0]==1};records=d['stabilizer'];ids=[r['automorphism_index'] for r in records]
 assert len(ids)==len(set(ids))==len(expected)==16 and set(ids)==expected
 actions={};tensorcells=qidentities=oppositeidentities=inversechecks=0
 for r in records:
  i,j=r['automorphism_index'],r['inverse_automorphism_index'];h,hi=aut[i],aut[j]
  assert r['basis_images']==h and r['inverse_basis_images']==hi and j in expected
  assert all(app(h,app(hi,v))==app(hi,app(h,v))==v for v in range(256));inversechecks+=256
  for a,b,z in product(range(8),repeat=3):assert tau(h[a],h[b],h[z])==tau(1<<a,1<<b,1<<z);tensorcells+=1
  wcols=[coords[app(h,v)] for v in W];assert wcols==r['W_coordinate_images']
  action=[sum(dot(q,v)<<i for i,v in enumerate(wcols)) for q in range(16)]
  assert action==r['W_covector_action'] and len(set(action))==16;actions[i]=action
  for q,v in product(range(16),repeat=2):assert dot(action[q],v)==dot(q,coords[app(h,app(W,v))]);qidentities+=1
  ni=[app(h,q)>>1 for q in Q];nc=[pull(h,q)>>1 for q in Q]
  assert ni==r['quotient_input_images'] and nc==r['quotient_covector_basis_images']
  assert len({app(ni,v) for v in range(128)})==128
  for v in range(128):
   p=pull(h,v<<1);assert not(p&1) and app(nc,v)==p>>1
   assert pull(hi,p)==v<<1
   for q in Q:assert dot(p,q)==dot(v<<1,app(h,q));oppositeidentities+=1
 lookup={tuple(s['fixed_first']):s['index'] for s in c['survivors']};orbits=[]
 for rep in (0,6,8):
  f=c['survivors'][rep]['fixed_first'];orb={lookup[tuple(sorted(actions[i][q] for q in f))] for i in ids};orbits.append(orb)
 assert list(map(len,orbits))==[8,8,4] and set.union(*orbits)==set(range(20))
 assert all(not(orbits[i]&orbits[j]) for i in range(3) for j in range(i))
 assert [(r['representative'],set(r['cases'])) for r in d['orbits']]==list(zip((0,6,8),orbits))
 for r in d['orbits']:
  base=c['survivors'][r['representative']]
  assert (r['nvars'],r['clauses'],r['cnf_sha256'])==(base['nvars'],base['clauses'],base['cnf_sha256'])
 covers=d['all20_case_transports'];assert [r['case'] for r in covers]==list(range(20))
 for r in covers:
  case,rep,i,j=r['case'],r['representative'],r['automorphism_index'],r['inverse_automorphism_index']
  assert rep in (0,6,8) and case in orbits[(0,6,8).index(rep)] and j==records[ids.index(i)]['inverse_automorphism_index']
  order=r['whole_term_permutation'];assert sorted(order)==list(range(13))
  f=c['survivors'][rep]['fixed_first'];target=c['survivors'][case]['fixed_first']
  assert [actions[i][f[k]] for k in order]==target
  inverse=[order.index(k) for k in range(13)];assert [actions[j][target[k]] for k in inverse]==f
 report={'status':'INDEPENDENT_COMPLETE_TWENTY_TO_THREE_ACTUAL_TRANSPORT_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'audit_sha256':sha(Path(__file__)),
   'actual_stabilizer':16,'actual_tensor_cells':tensorcells,'full_input_inverse_checks':inversechecks,'selected_covector_identities':qidentities,
   'opposite_full_covector_evaluation_identities':oppositeidentities,'whole_term_transport_witnesses':20,'inverse_whole_term_transports':20,
   'representatives':[0,6,8],'orbit_sizes':[8,8,4],'all_182_opposite_bits_remain_free':True,'primary_verifier_imported':False,
   'solver_outcomes_used':False,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

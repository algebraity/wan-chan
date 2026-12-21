"""Complete actual-tensor three-orbit transport; no solver."""
from pathlib import Path
from itertools import product
import json,hashlib,re,ast,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent/'flag_near5_twelve_first_code18'
DATA='fc23e30a242f5f342b10d38a705d6bf1040ccc0662e9868cb7da65b9d776d1b4'
MAT=[2,4,8,32,64,128,17,272]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(B,x):
 y=0
 for i,v in enumerate(B):
  if x>>i&1:y^=v
 return y
def dot(a,b):return (a&b).bit_count()&1
def pull(H,q):return sum(dot(q,v)<<i for i,v in enumerate(H))
def mm(a,b):return sum((sum((a>>(3*i+k)&1)*(b>>(3*k+j)&1) for k in range(3))&1)<<(3*i+j) for i,j in product(range(3),repeat=2))
def tau(x,y,z):
 a,b,c=(app(MAT,p) for p in (x,y,z));m=mm(a,mm(b,c)^mm(c,b));return (m^(m>>4)^(m>>8))&1
def coeff(qs,us,vs,a,b,c):return sum(dot(q,a)*dot(u,b)*dot(v,c) for q,u,v in zip(qs,us,vs))%2
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA;D=json.loads((HERE/'data.json').read_text());C=json.loads((P/'data.json').read_text());dep=D['dependencies']
 assert sha(P/'data.json')==dep['first_cover_data_sha256'] and sha(P/'verify.py')==dep['first_cover_verifier_sha256'] and sha(P/'query.py')==dep['first_query_source_sha256']
 ap=ROOT/'lean/Sl3RankComp/AutData.lean';assert sha(ap)==dep['actual_aut_data_sha256']
 aut=ast.literal_eval(re.search(r'def autImgs\s*:\s*List \(List (?:Nat|ℕ)\)\s*:=\s*(\[.*\])',ap.read_text()).group(1));assert len(aut)==336
 W=[1,2,32,64];Q=[2,4,8,16,32,64,128];assert D['W_basis']==W and D['opposite_quotient_input_basis']==Q
 coords={app(W,v):v for v in range(16)};expected={i for i,h in enumerate(aut) if app(h,1)==1};records=D['stabilizer'];assert len(expected)==16 and {r['automorphism_index'] for r in records}==expected
 lookup={r['automorphism_index']:r for r in records};cells=inverses=couplings=0
 basis=[1<<i for i in range(8)]
 for r in records:
  h=r['basis_images'];hi=r['inverse_basis_images'];assert h==aut[r['automorphism_index']] and hi==aut[r['inverse_automorphism_index']]
  for v in range(256):assert app(h,app(hi,v))==app(hi,app(h,v))==v;inverses+=1
  for i,j,k in product(range(8),repeat=3):assert tau(h[i],h[j],h[k])==tau(basis[i],basis[j],basis[k]);cells+=1
  local=[coords[app(h,v)] for v in W];assert local==r['W_coordinate_images']
  assert [sum(dot(q,v)<<i for i,v in enumerate(local)) for q in range(16)]==r['W_covector_action']
  assert [app(h,v)>>1 for v in Q]==r['quotient_input_images'] and [pull(h,v)>>1 for v in Q]==r['quotient_covector_basis_images']
  assert len({app(r['quotient_input_images'],v) for v in range(128)})==128
  for b in range(128):
   pulled=pull(h,b<<1);assert not(pulled&1)
   for i,v in enumerate(Q):assert dot(pulled,v)==dot(b<<1,app(h,v));couplings+=1
 orb=D['orbits'];assert [r['representative'] for r in orb]==[0,6,8] and sorted(len(r['cases']) for r in orb)==[4,8,8]
 qs={tuple(s['fixed_first']):s['index'] for s in C['survivors']}
 for r in orb:
  rep=C['survivors'][r['representative']];actual=set()
  for h in records:actual.add(qs[tuple(sorted(h['W_covector_action'][q] for q in rep['fixed_first']))])
  assert actual==set(r['cases']) and r['cnf_sha256']==rep['cnf_sha256'] and (r['nvars'],r['clauses'])==(rep['nvars'],rep['clauses'])
 covers=D['all20_case_transports'];assert [r['case'] for r in covers]==list(range(20));modelcells=0
 for r in covers:
  source=C['survivors'][r['representative']];target=C['survivors'][r['case']];h=lookup[r['automorphism_index']];assert r['inverse_automorphism_index']==h['inverse_automorphism_index']
  order=r['whole_term_permutation'];assert sorted(order)==list(range(13));transformed=[h['W_covector_action'][q] for q in source['fixed_first']]
  assert [transformed[t] for t in order]==target['fixed_first']
  # Full coefficient identity on a fixed-family synthetic control after the
  #actual simultaneous input pullback and the same whole-term permutation.
  uu=source['synthetic_control']['second'];vv=source['synthetic_control']['third'];hu=[pull(h['basis_images'],u<<1)>>1 for u in uu];hv=[pull(h['basis_images'],v<<1)>>1 for v in vv]
  for a,b,c in product(range(1,16),range(128),range(128)):
   # Test basis opposite inputs only; their full7×7 cell tensor determines all.
   if b not in (1,2,4,8,16,32,64) or c not in (1,2,4,8,16,32,64):continue
   left=coeff(target['fixed_first'],[hu[t] for t in order],[hv[t] for t in order],a,b,c)
   right=coeff(source['fixed_first'],uu,vv,app(h['W_coordinate_images'],a),app(h['quotient_input_images'],b),app(h['quotient_input_images'],c))
   assert left==right;modelcells+=1
 report={'status':'COMPLETE_MIDDLE12_THREE_ACTUAL_ORBITS_PASS','data_sha256':DATA,'source_sha256':sha(Path(__file__)),'actual_stabilizer':16,'actual_tensor_cells':cells,'inverse_full_input_checks':inverses,'full_annx_factor_couplings':couplings,'all_twenty_whole_term_transports':20,'orbits':[r['cases'] for r in orb],'representatives':[0,6,8],'synthetic_transported_coefficient_cells':modelcells,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

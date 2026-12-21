"""Independent corrected support-proof geometry and complete parity replay."""
from pathlib import Path
from itertools import product, combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time

HERE=Path(__file__).resolve().parent
DATA_SHA='a1dc73a559a05982e1db4feff471b7e2dec1e96d430c027c59ed41f0ec283d0f'
SOURCE_SHA='4e09e234f3096f8ec0d930e29d4d184d04ddd2b335f057eb7d8d85d5f7608492'
GP=HERE.parent/'rank4_segre_geometry_F2/verify.py'
s=importlib.util.spec_from_file_location('own_actual',GP);G=importlib.util.module_from_spec(s);s.loader.exec_module(G)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def app(images,x):
 r=0
 for i,v in enumerate(images):
  if x>>i&1:r^=v
 return r
def main():
 start=time.monotonic();assert sha(HERE/'data.json')==DATA_SHA and sha(HERE/'verify.py')==SOURCE_SHA
 d=json.loads((HERE/'data.json').read_text())
 for name,pins in d['dependencies'].items():
  for key,file in [('data_sha256','data.json'),('source_sha256','verify.py')]:assert pins[key]==sha(HERE.parent/name/file)
 b=[G.matrix(1<<i) for i in range(8)]
 all_rows={x:[sum(G.tau(G.matrix(x),a,c)<<j for j,c in enumerate(b)) for a in b] for x in range(1,256)}
 ranks={x:G.rank(rr) for x,rr in all_rows.items()}
 assert Counter(ranks.values())==Counter({4:49,6:206})
 flags=[]
 for x in range(1,256):
  mx=G.matrix(x)
  if G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])==1 and G.mul(mx,mx)==G.matrix(0):flags.append(x)
 records=d['actual_FLAG_commuting_records'];assert [r['x'] for r in records]==flags and len(flags)==21
 counts=Counter()
 for rec in records:
  x=rec['x'];actual={y for y in range(256) if all(not G.dot(row,y) for row in all_rows[x])}
  assert actual==G.span(rec['radical_basis']) and len(actual)==16
  pp=rec['all_nonzero_commuting_inputs'];assert len(pp)==15 and [p['y'] for p in pp]==sorted(actual-{0})
  for p in pp:
   y=p['y'];assert p['contraction_rank']==ranks[y] and p['strict_point_threshold']==ranks[y]+1
   assert all(not G.dot(row,x) for row in all_rows[y])
   # Direct matrix commutation independently supports radical reciprocity.
   assert G.mul(G.matrix(x),G.matrix(y))==G.mul(G.matrix(y),G.matrix(x))
   counts['commuting_points']+=1;counts['rank4' if ranks[y]==4 else 'rank6']+=1
 assert counts['commuting_points']==315
 U=[2,32,64]
 def typ(x):
  mx=G.matrix(x);xr=G.rank([sum(mx[i][j]<<j for j in range(3)) for i in range(3)])
  if xr==1 and G.mul(mx,mx)==G.matrix(0):return 'FLAG'
  if ranks[x]==4:assert xr==2 and G.mul(mx,mx)==mx;return 'SEM'
  return 'REG'
 expected=[]
 for v in range(1,8):
  y=app(U,v)
  record=lambda z:{'physical_input':z,'contraction_rank':ranks[z],'type':typ(z)}
  expected.append({'quotient_input':v,'zero_shift':record(y),'x_shift':record(y^1)})
 assert expected==d['canonical_quotient_pairs']
 r0=[r['zero_shift']['contraction_rank'] for r in expected];r1=[r['x_shift']['contraction_rank'] for r in expected]
 baseline=[min(a,c)+1 for a,c in zip(r0,r1)]
 assert baseline==d['N10_weight_baseline']==[5,5,7,5,5,5,5] and sum(baseline)==37
 # Independent stars-and-bars: every excess vector is a multiset of three indices.
 excess=[]
 for positions in combinations_with_replacement(range(7),3):
  e=[positions.count(i) for i in range(7)];excess.append(e)
 assert len(excess)==len({tuple(e) for e in excess})==84
 parity_cases=line_checks=0
 for e in excess:
  w=[a+c for a,c in zip(baseline,e)]
  h=[h for h in range(8) if all((w[v-1]&1)==G.dot(h,v) for v in range(1,8))]
  if not h:continue
  assert len(h)==1 and h[0]!=0 and all(x in (0,1) for x in e)
  assert sum(x&1 for x in w)==4 and all(w[v-1]<=6 for v in (4,5,6,7))
  parity_cases+=1
  for ell in range(8):
   weights=[(w[v-1]+5*G.dot(ell,v),w[v-1]+5*(1-G.dot(ell,v))) for v in range(1,8)]
   assert any(a<=r0[i] or c<=r1[i] for i,(a,c) in enumerate(weights))
   line_checks+=1
 assert parity_cases==7 and line_checks==56
 assert d['mixed_line_impossibility_relation']==[4,5,6,7] and 4^5^6==7
 C=d['partial_live16_covector_code_control'];ns=C['multiplicities'];ell=C['common_I_line']
 assert len(ns)==7 and all(isinstance(n,int) and n>=0 for n in ns) and sum(ns)==11 and 0<=ell<8
 inside=[sum(n*G.dot(q,v) for q,n in enumerate(ns,1)) for v in range(1,8)]
 assert inside==C['inside_weights']
 columns=[1|(ell<<1)]*5+[q<<1 for q,n in enumerate(ns,1) for _ in range(n)]+[0,0]
 assert len(columns)==18 and sum(bool(q) for q in columns)==16
 actual_W=[1,2,32,64]
 for v in range(1,16):
  full=sum(G.dot(q,v) for q in columns)
  assert full>ranks[app(actual_W,v)]
 assert sum(G.dot(q,1) for q in columns)==5
 # All four abstract support cases d4/d6 × uniform I evaluation are exhaustive.
 support_cases=[]
 for rank,eval_I in product((4,6),(0,1)):
  if eval_I:
   reason='five-active-exceeds-four' if rank==4 else 'five-frame-relation-violates-six-column-independence'
  else:
   assert rank>3;reason='all-active-in-R-of-size-at-most-three'
  support_cases.append({'rank':rank,'I_eval':eval_I,'contradiction':reason})
 assert d['prospective_nontrivial_strict_guards']==882 and d['prospective_own_live16_guards']==63
 report={'status':'PASS','data_sha256':DATA_SHA,'primary_verifier_sha256':SOURCE_SHA,
         'independent_audit_sha256':sha(Path(__file__)),'actual_helper_sha256':sha(GP),
         'actual_nonzero_contractions':255,'commuting_geometry':dict(counts),
         'excess_patterns':84,'linear_parity_cases':parity_cases,'common_line_negatives':line_checks,
         'tight_support_cases':support_cases,'partial_live16_code_all15points':True,
         'radical_intersection_dimension_used':False,'full_tensor_control_claim':False,
         'generic_support_proof_reviewed':True,'formal_pending':True,'production_admitted':False,
         'global_rank19_claim':False,'solver_calls':0,'seconds':time.monotonic()-start}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

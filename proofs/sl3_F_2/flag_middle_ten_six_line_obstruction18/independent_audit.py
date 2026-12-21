"""Independent seven-line, full-domain, transport and Boolean minor proof replay."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
DATA='4595c2c3042fbbb340b077e73150ccf86543f91e34a3c5a15616285e4ca3d3b5'
VERIFY='41e8d4789da36c3cb7ad0df35f8e45c7a355b744ebb7faf604a05f063d114f8b'
MP=P.parent/'flag_middle_ten_minor_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(MP)=='00b40af389a31cd12810a029dad75322b9d2a09eceb1195b1c0f0983d4ac9449'
s=importlib.util.spec_from_file_location('independent_minor_algebra',MP);M=importlib.util.module_from_spec(s);s.loader.exec_module(M)
G=M.G;dot=M.dot;app=M.app;span=M.span
def pull(B,c):return sum(dot(c,b)<<i for i,b in enumerate(B))
def cap_check(rec,sets,flags,first,floors):
 c=rec['capacity_failure']
 if c is None:return None,0
 caps=M.capacities({'U':sets,'V':sets})['U'];kind=c['kind']
 if kind=='FLAG_ACTIVITY_CAPACITY':
  assert c['local'] in [r['local'] for r in flags]
  f=next(r for r in flags if r['local']==c['local'])
  n=sum(any(any(dot(b,w) for w in f['radical_basis']) for b in ds) for t,ds in enumerate(sets) if dot(first[t],f['local']))
  assert c['cap']==n<2;return kind,0
 assert c['mode'] in ('U','V') and c['caps']==caps
 if kind=='LIVE_CAPACITY':assert caps['live']<11;return kind,0
 assert kind=='ALL_LINES_FAIL' and [r['line'] for r in c['failures']]==list(range(8))
 for r in c['failures']:assert 1<=r['input']<=7 and caps['point'][r['input']-1]<floors[r['input'],r['line']]
 return kind,8
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==VERIFY
 assert sha(M.GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());assert d['verifier_sha256']==VERIFY and d['first_code_index']==5
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 cover=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());first=d['fixed_first'];assert first==cover['survivors'][5]['fixed_first']
 geo=M.geometry();tight=[(u,rad) for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r]
 near=[u for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r+1];assert not near
 flagged=[]
 for u,y,r,rad in geo:
  X=G.matrix(y)
  if all(v==0 for row in G.mul(X,X) for v in row) and sum(dot(q,u) for q in first)==6:flagged.append(u)
 flags=d['flags'];assert [r['local'] for r in flags]==flagged==[2,3,5]
 options=[]
 for f in flags:
  u,y,r,rad=next(row for row in geo if row[0]==f['local'])
  B=f['radical_basis'];assert f['physical']==y and f['rank']==r==4 and G.rank(B)==4 and span(B)==rad and 1 in rad
  xcoords=[v for v in range(16) if app(B,v)==1];assert len(xcoords)==1
  opts=[v for v in range(1,16) if not dot(v,xcoords[0])];assert len(opts)==7;options.append(opts)
 # Full covector sets, with no use of primary line/domain helpers.
 base=[{c for c in range(0,256,2) if all(not dot(c,w) for u,rad in tight if dot(q,u) for w in rad)} for q in first]
 choices=d['mode_choices'];assert len(choices)==343 and [r['index'] for r in choices]==list(range(343))
 assert [tuple(r['line_masks']) for r in choices]==list(product(*options))
 allsets=[];captypes=Counter();linefails=0;floors={(v,e):M.point_floor(v,e) for v,e in product(range(1,8),range(8))}
 for rec in choices:
  sets=[]
  for t,B in enumerate(rec['domains']):
   assert 0<=t<13 and G.rank(B)==len(B)
   expected={c for c in base[t] if all(not dot(first[t],f['local']) or sum(dot(c,w)<<j for j,w in enumerate(f['radical_basis'])) in (0,ell) for f,ell in zip(flags,rec['line_masks']))}
   assert span(B)==expected;sets.append(expected)
  assert len(sets)==13
  kind,n=cap_check(rec,sets,flags,first,floors);captypes[kind or 'SURVIVES']+=1;linefails+=n;allsets.append(sets)
 surviving=[i for i,r in enumerate(choices) if r['capacity_failure'] is None]
 assert surviving==d['surviving_mode_indices'] and len(surviving)==252
 sets=[allsets[i] for i in surviving];bases=[choices[i]['domains'] for i in surviving]
 assert len({tuple(tuple(sorted(x)) for x in ds) for ds in sets})==252
 # Full actual transports. Domain equality checks every allowed full covector,
 # not only projected line representatives or a chosen lift.
 stabs=d['actual_stabilizer'];assert len(stabs)==4 and len({h['automorphism_index'] for h in stabs})==4
 coverh={h['automorphism_index']:h for h in cover['stabilizer']};autcells=qchecks=domainchecks=linechecks=lineidentities=0;actions={}
 for rec in stabs:
  h=coverh[rec['automorphism_index']];B=h['basis_images'];order=rec['whole_term_permutation']
  assert sorted(order)==list(range(13)) and G.rank(B)==8 and B[0]==1
  Wimages=[]
  Wlookup={app(M.W,c):c for c in range(16)}
  for w in M.W:
   hw=app(B,w);assert hw in Wlookup;Wimages.append(Wlookup[hw])
  transformed=[sum(dot(q,c)<<i for i,c in enumerate(Wimages)) for q in first]
  assert [transformed[t] for t in order]==first
  for i,j,k in product(range(8),repeat=3):
   assert G.tau(G.matrix(B[i]),G.matrix(B[j]),G.matrix(B[k]))==G.tau(G.matrix(1<<i),G.matrix(1<<j),G.matrix(1<<k));autcells+=1
  cp={c:pull(B,c) for c in range(0,256,2)}
  assert all(v&1==0 for v in cp.values()) and len(set(cp.values()))==128
  for c in range(128):
   assert cp[c<<1]==app(h['quotient_covector_basis_images'],c)<<1
   for j,q in enumerate(M.Q):assert dot(cp[c<<1],q)==dot(c<<1,app(B,q));qchecks+=1
  lines=[sum(dot(1|(ell<<1),c)<<i for i,c in enumerate(Wimages)) for ell in range(8)]
  assert all(c&1 for c in lines) and len(set(lines))==8;linechecks+=8
  for ell,w in product(range(8),range(16)):
   assert dot(lines[ell],w)==dot(1|(ell<<1),app(Wimages,w));lineidentities+=1
  action=rec['mode_choice_action'];assert sorted(action)==list(range(252));actions[rec['automorphism_index']]=action
  for i,j in enumerate(action):
   for t in range(13):
    assert {cp[c] for c in sets[i][order[t]]}==sets[j][t];domainchecks+=1
 # Every negative pair has a literal bilinear separator on all generators.
 T=sum(G.tau(G.matrix(M.W[k]),G.matrix(M.Q[i]),G.matrix(M.Q[j]))<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 for k,i,j in product(range(4),range(7),range(7)):assert (T>>(49*k+7*i+j)&1)==(T>>(49*k+7*j+i)&1)
 pool=d['separator_pool'];assert len(pool)==582 and all(0<h<1<<196 and dot(h,T) for h in pool)
 table=d['pair_separator_table'];assert len(table)==252 and all(len(r)==252 for r in table)
 mask49=(1<<49)-1
 local=[[0]*13 for _ in pool]
 for j,h in enumerate(pool):
  parts=[(h>>(49*k))&mask49 for k in range(4)]
  local[j]=[app(parts,q) for q in first]
 # Products are cached by their two full seven-coordinate vectors only.
 outer={(a,b):M.outer(a,b) for a,b in product(range(128),repeat=2)}
 pairings=0;negative=0;positive=set()
 for a,b in product(range(252),repeat=2):
  idx=table[a][b]
  if idx==-1:positive.add((a,b));continue
  assert type(idx) is int and 0<=idx<len(pool);negative+=1
  for t,(ba,bb) in enumerate(zip(bases[a],bases[b])):
   h=local[idx][t]
   for c,e in product(ba,bb):
    assert not dot(h,outer[c>>1,e>>1]);pairings+=1
 assert negative==57148 and len(positive)==6356
 leaves=d['product_leaves'];leafpairs=[tuple(r['pair']) for r in leaves];assert len(leafpairs)==len(set(leafpairs))==846 and set(leafpairs)<=positive
 witnesses=d['positive_pair_cover'];assert len(witnesses)==6356 and {tuple(r['source']) for r in witnesses}==positive
 for rec in witnesses:
  rep=tuple(rec['representative']);src=tuple(rec['source']);assert rep in leafpairs and type(rec['swap']) is bool
  assert rec['automorphism_index'] in actions;act=actions[rec['automorphism_index']];a,b=rep
  if rec['swap']:a,b=b,a
  assert (act[a],act[b])==src
 # Invoke only our separately frozen independent affine/monomial checker.
 # Neither the current primary verifier nor its primary helper is imported.
 rounds=Counter()
 for leaf in leaves:
  a,b=leaf['pair'];dom={name:[{'basis_covectors8':B} for B in bases[i]] for name,i in (('U',a),('V',b))}
  labels,gs=M.generators(first,dom);M.minor_proof(labels,gs,T,leaf['certificate']);rounds[len(leaf['certificate']['rounds'])]+=1
 orbit=next(r for r in cover['orbits'] if r['representative']==5);assert orbit['cases']==[5,9,25,35]
 report={'status':'INDEPENDENT_COMPLETE_REP5_FULL_LINE_DOMAIN_TRANSPORT_AND_MINOR_PASS','data_sha256':DATA,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'single_mode_choices':343,'per_radical_nonzero_line_options':[7,7,7],'full_slot_domain_sets_checked':343*13,'capacity_histogram':dict(captypes),'all_eight_commonline_failures_checked':linefails,
  'surviving_mode_choices':252,'ordered_pairs':252**2,'negative_separator_pairs':negative,'generator_separator_pairings':pairings,'positive_pairs':len(positive),'product_leaves':846,
  'actual_aut_cells':autcells,'full_7coordinate_covector_identities':qchecks,'full_slot_domain_transport_equalities':domainchecks,'all_commonline_values_transported':linechecks,'full_W_commonline_transport_identities':lineidentities,
  'complete_pair_transport_witnesses':len(witnesses),'opposite_swap_target_symmetry_cells':196,'minor_round_histogram':dict(rounds),**{k:v for k,v in M.COUNTS.items() if k not in ('capacity_line_failures','domain_sets','separator_pairings')},'actual_orbit_first_lists':orbit['cases'],
  'all_full_affine_preimages_retained':True,'all_initial_tight_slice_domains_included':True,'separate_boolean_monomial_representation':True,'boolean_square_scope_F2_only':True,
  'primary_verifier_imported':False,'solver_calls':0,'formal_pending':True,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

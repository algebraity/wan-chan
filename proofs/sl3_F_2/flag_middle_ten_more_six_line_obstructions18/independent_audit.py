"""Independent complete line covers and Boolean product proofs for 1,2,26."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util,json,hashlib,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
DATA='b8e9fab65e2acf19d2e440d4cd5cdbbae08086f63e17d07bdcd68f44d8dd2309'
VERIFY='4fc8864d89fcccd88be716e4c5a91241149e46d6538c09ccede655c7454dbe6a'
HP=P.parent/'flag_middle_ten_six_line_obstruction18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(HP)=='252ecf6c20070632ea850766e2158fe5edb5364766e9e6e7537e0c42979839dd'
s=importlib.util.spec_from_file_location('independent_line_helpers',HP);H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
M=H.M;G=H.G;app=H.app;span=H.span;dot=H.dot;pull=H.pull
def canonical_basis(values):
 p={}
 for v in sorted(values):
  while v:
   b=v.bit_length()-1
   if b in p:v^=p[b]
   else:p[b]=v;break
 return [p[b] for b in sorted(p)]
def transports(stabs,cover,first,sets):
 n=len(sets);hs={h['automorphism_index']:h for h in cover['stabilizer']};actions={};counts=Counter()
 assert len(stabs) in (2,4) and len({r['automorphism_index'] for r in stabs})==len(stabs)
 for rec in stabs:
  h=hs[rec['automorphism_index']];B=h['basis_images'];order=rec['whole_term_permutation'];assert sorted(order)==list(range(13)) and G.rank(B)==8 and B[0]==1
  Wlookup={app(M.W,c):c for c in range(16)};WI=[Wlookup[app(B,w)] for w in M.W]
  qs=[sum(dot(q,w)<<i for i,w in enumerate(WI)) for q in first];assert [qs[t] for t in order]==first
  for i,j,k in product(range(8),repeat=3):
   assert G.tau(G.matrix(B[i]),G.matrix(B[j]),G.matrix(B[k]))==G.tau(G.matrix(1<<i),G.matrix(1<<j),G.matrix(1<<k));counts['actual_aut_cells']+=1
  cp={c:pull(B,c) for c in range(0,256,2)};assert all(c&1==0 for c in cp.values()) and len(set(cp.values()))==128
  for c in range(128):
   assert cp[c<<1]==app(h['quotient_covector_basis_images'],c)<<1
   for q in M.Q:assert dot(cp[c<<1],q)==dot(c<<1,app(B,q));counts['full_covector_identities']+=1
  lines=[sum(dot(1|(ell<<1),w)<<i for i,w in enumerate(WI)) for ell in range(8)]
  assert all(v&1 for v in lines) and len(set(lines))==8
  for ell,w in product(range(8),range(16)):
   assert dot(lines[ell],w)==dot(1|(ell<<1),app(WI,w));counts['commonline_W_identities']+=1
  action=rec['mode_choice_action'];assert sorted(action)==list(range(n));actions[rec['automorphism_index']]=action
  for a,b in enumerate(action):
   for t in range(13):assert {cp[c] for c in sets[a][order[t]]}==sets[b][t];counts['full_slot_domain_transport_equalities']+=1
 return actions,counts
def main():
 st=time.monotonic();assert sha(P/'data.json')==DATA and sha(P/'verify.py')==VERIFY
 assert sha(M.GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 d=json.loads((P/'data.json').read_text());assert d['verifier_sha256']==VERIFY and [r['index'] for r in d['cases']]==[1,2,26]
 for name,pin in d['dependencies'].items():assert sha(ROOT/name)==pin
 cover=json.loads((P.parent/'flag_minimal_live13_middle_ten_codes18/data.json').read_text());geo=M.geometry()
 T=sum(G.tau(G.matrix(M.W[k]),G.matrix(M.Q[i]),G.matrix(M.Q[j]))<<(49*k+7*i+j) for k,i,j in product(range(4),range(7),range(7)))
 for k,i,j in product(range(4),range(7),range(7)):assert(T>>(49*k+7*i+j)&1)==(T>>(49*k+7*j+i)&1)
 floors={(v,e):M.point_floor(v,e) for v,e in product(range(1,8),range(8))};outer={(a,b):M.outer(a,b) for a,b in product(range(128),repeat=2)}
 summaries=[];orbitcases=[]
 for case in d['cases']:
  index=case['index'];first=case['fixed_first'];assert first==cover['survivors'][index]['fixed_first']
  tight=[(u,rad) for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r]
  near=[u for u,y,r,rad in geo if sum(dot(q,u) for q in first)==r+1]
  flags=[];options=[]
  for u,y,r,rad in geo:
   X=G.matrix(y)
   if all(v==0 for row in G.mul(X,X) for v in row) and sum(dot(q,u) for q in first)==6:
    B=canonical_basis(rad);assert G.rank(B)==4 and span(B)==rad and 1 in rad
    coords=[v for v in range(16) if app(B,v)==1];assert len(coords)==1
    opts=[a for a in range(1,16) if not dot(a,coords[0])];assert len(opts)==7
    options.append(opts);flags.append({'local':u,'physical':y,'rank':r,'radical_basis':B})
  assert len(flags)==3
  base=[{c for c in range(0,256,2) if all(not dot(c,w) for u,rad in tight if dot(q,u) for w in rad)} for q in first]
  modes=case['mode_choices'];assert len(modes)==343 and [r['index'] for r in modes]==list(range(343))
  assert [tuple(r['line_masks']) for r in modes]==list(product(*options))
  allsets=[];captypes=Counter();linefails=0
  for rec in modes:
   sets=[];assert len(rec['domains'])==13
   for t,B in enumerate(rec['domains']):
    assert G.rank(B)==len(B)
    expected={c for c in base[t] if all(not dot(first[t],f['local']) or sum(dot(c,w)<<j for j,w in enumerate(f['radical_basis'])) in(0,ell) for f,ell in zip(flags,rec['line_masks']))}
    assert span(B)==expected;sets.append(expected)
   kind,num=H.cap_check(rec,sets,flags,first,floors);captypes[kind or 'SURVIVES']+=1;linefails+=num;allsets.append(sets)
  surviving=[i for i,r in enumerate(modes) if r['capacity_failure'] is None]
  assert surviving==case['surviving_mode_indices'] and len(surviving)=={1:130,2:0,26:132}[index]
  orbit=next(r['cases'] for r in cover['orbits'] if r['representative']==index);orbitcases+=orbit
  summary={'index':index,'line_inputs':[r['local'] for r in flags],'single_mode_choices':343,'full_slot_domains_checked':4459,'capacity_histogram':dict(captypes),'all_commonline_failures':linefails,
   'near_slice_choices_omitted':near,'capacity_survivors':len(surviving),'actual_orbit_first_lists':orbit}
  if not surviving:
   assert case['pair_separator_table']==case['product_leaves']==case['positive_pair_cover']==[]
   summary['complete_single_mode_capacity_obstruction']=True;summaries.append(summary);continue
  sets=[allsets[i] for i in surviving];bases=[modes[i]['domains'] for i in surviving];n=len(sets)
  assert len({tuple(tuple(sorted(x)) for x in ds) for ds in sets})==n
  actions,transportcounts=transports(case['actual_stabilizer'],cover,first,sets)
  pool=case['separator_pool'];assert all(0<h<1<<196 and dot(h,T) for h in pool)
  parts=[[(h>>(49*k))&((1<<49)-1) for k in range(4)] for h in pool];slot=[[app(part,q) for q in first] for part in parts]
  table=case['pair_separator_table'];assert len(table)==n and all(len(r)==n for r in table)
  positives=set();negative=pairings=0
  for a,b in product(range(n),repeat=2):
   idx=table[a][b]
   if idx==-1:positives.add((a,b));continue
   assert type(idx) is int and 0<=idx<len(pool);negative+=1
   for t,(A,B) in enumerate(zip(bases[a],bases[b])):
    for c,e in product(A,B):assert not dot(slot[idx][t],outer[c>>1,e>>1]);pairings+=1
  assert len(positives)=={1:736,26:40}[index] and negative=={1:16164,26:17384}[index]
  leaves=case['product_leaves'];reps=[tuple(r['pair']) for r in leaves];assert len(reps)==len(set(reps))=={1:196,26:10}[index] and set(reps)<=positives
  witnesses=case['positive_pair_cover'];assert len(witnesses)==len(positives) and {tuple(r['source']) for r in witnesses}==positives
  for rec in witnesses:
   a,b=rec['representative'];assert (a,b) in reps and type(rec['swap']) is bool and rec['automorphism_index'] in actions
   if rec['swap']:a,b=b,a
   action=actions[rec['automorphism_index']];assert (action[a],action[b])==tuple(rec['source'])
  rounds=Counter();before=dict(M.COUNTS)
  for leaf in leaves:
   a,b=leaf['pair'];dom={name:[{'basis_covectors8':B} for B in bases[i]] for name,i in (('U',a),('V',b))}
   labels,gs=M.generators(first,dom);M.minor_proof(labels,gs,T,leaf['certificate']);rounds[len(leaf['certificate']['rounds'])]+=1
  delta={k:M.COUNTS[k]-before[k] for k in M.COUNTS if k not in ('capacity_line_failures','domain_sets','separator_pairings')}
  summary.update(ordered_pairs=n*n,negative_separator_pairs=negative,generator_separator_pairings=pairings,positive_pairs=len(positives),product_leaves=len(leaves),
   pair_transport_witnesses=len(witnesses),minor_round_histogram=dict(rounds),**dict(transportcounts),**delta);summaries.append(summary)
 assert len(orbitcases)==len(set(orbitcases))==20
 report={'status':'INDEPENDENT_COMPLETE_CLASSES1_2_26_LINE_AFFINE_AND_MINOR_PASS','data_sha256':DATA,'primary_verifier_sha256':VERIFY,'audit_sha256':sha(Path(__file__)),
  'cases':summaries,'total_product_leaves':206,'complete_actual_first_lists':sorted(orbitcases),'full_covectors_and_affine_preimages_retained':True,
  'near_constraints_not_inserted_into_domains':True,'separate_boolean_monomial_representation':True,'field_scope':'F2 only; Boolean squares explicit',
  'primary_verifier_imported':False,'formal_pending':True,'solver_calls':0,'global_rank19_claim':False,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

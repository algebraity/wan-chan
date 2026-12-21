"""Complete full-radical-line/product obstruction; static finite identities only."""
from pathlib import Path
from itertools import product
from collections import defaultdict,Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent
ROOT=next(p for p in HERE.parents if (p/'lean/Sl3RankComp/PencilData.lean').is_file())
P=ROOT/'proofs/sl3_F_2'
s=importlib.util.spec_from_file_location('minor_helpers',P/'flag_middle_ten_minor_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V)
FIRST=[]
def select_case(index):
 global FIRST
 assert index in (1,2,26)
 FIRST=V.C['survivors'][index]['fixed_first']
TARGET=V.target()
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def deps():return {**V.dependencies(),str((P/'flag_middle_ten_minor_obstruction18/verify.py').relative_to(ROOT)):sha(P/'flag_middle_ten_minor_obstruction18/verify.py'),str((P/'flag_slack_lines18/data.json').relative_to(ROOT)):sha(P/'flag_slack_lines18/data.json'),str((P/'flag_slack_lines18/verify.py').relative_to(ROOT)):sha(P/'flag_slack_lines18/verify.py')}
def flags():return [r for r in V.D.GEOMETRY if r['local'] in [2,3,4,5] and sum(V.parity(q,r['local']) for q in FIRST)==6]
def options(rad):
 xs={V.D.B.lin(rad,v):v for v in range(16)};xx=xs[1];out=[]
 for a in range(1,16):
  if not V.parity(a,xx):out.append({'mask':a,'kernel_inputs':V.D.basis([V.D.B.lin(rad,v) for v in range(16) if not V.parity(a,v)])})
 assert len(out)==7 and all(len(r['kernel_inputs'])==3 for r in out);return out

def all_modes():
 ff=flags();assert len(ff)==3;out=[];base=V.D.branch_domains(FIRST,0)
 for ch in product(*[options(r['radical_basis']) for r in ff]):
  ds=[]
  for t,q in enumerate(FIRST):
   kk=[1]
   for f,c in zip(ff,ch):
    if V.parity(q,f['local']):kk+=c['kernel_inputs']
   ds.append(V.D.basis([b for b in V.D.span(base['U'][t]['basis_covectors8']) if all(not V.parity(b,k) for k in kk)]))
  dom={name:[{'basis_covectors8':d} for d in ds] for name in ('U','V')};bad=V.capacity_certificate(dom)
  if bad is None:
   for f in ff:
    cap=sum(any(any(V.parity(b,w) for w in f['radical_basis']) for b in ds[t]) for t,q in enumerate(FIRST) if V.parity(q,f['local']))
    if cap<2:bad={'kind':'FLAG_ACTIVITY_CAPACITY','local':f['local'],'cap':cap};break
  out.append({'index':len(out),'line_masks':[c['mask'] for c in ch],'domains':ds,'capacity_failure':bad})
 return out

def dom_pair(modes,surv,a,b):return {name:[{'basis_covectors8':ds} for ds in modes[surv[i]]['domains']] for name,i in [('U',a),('V',b)]}
def key(ds):return tuple(tuple(sorted(V.D.span(b))) for b in ds)
def actual_stabs(modes,surv):
 lookup={key(modes[i]['domains']):j for j,i in enumerate(surv)};out=[]
 for h in V.C['stabilizer']:
  qs=[h['W_covector_action'][q] for q in FIRST]
  if sorted(qs)!=FIRST:continue
  avail=defaultdict(list)
  for t,q in enumerate(qs):avail[q].append(t)
  order=[avail[q].pop(0) for q in FIRST];act=[]
  for ii in surv:
   r=modes[ii];ds=[[V.D.B.lin(h['quotient_covector_basis_images'],b>>1)<<1 for b in r['domains'][t]] for t in order];act.append(lookup[key(ds)])
  assert sorted(act)==list(range(len(surv)))
  out.append({'automorphism_index':h['automorphism_index'],'whole_term_permutation':order,'mode_choice_action':act})
 assert len(out) in (2,4);return out

def make_leaf(dom):
 labels,gs=V.generators(FIRST,dom);eq=V.equations(gs,TARGET);sy=V.row_system(eq,len(gs));sb=V.check_system(eq,sy);es=V.entries(labels,sb);n=len(sy['free']);rs=[]
 for _ in range(8):
  ls=V.find_linear(V.minors(es,n),n);assert ls;rd={'free':n,'linear_consequences':ls};rs.append(rd)
  if ls[0]['row']==1:break
  ss=V.row_system([a['row'] for a in ls],n);sub=V.check_system([a['row'] for a in ls],ss);rd['substitution']=ss;es=[[V.xors(sub,e) for e in row] for row in es];n=len(ss['free'])
 else:raise AssertionError('No contradiction')
 return {'affine_system':sy,'rounds':rs}
def check_leaf(dom,leaf):
 labels,gs=V.generators(FIRST,dom);sy=leaf['affine_system'];assert sy['n']==len(gs);sb=V.check_system(V.equations(gs,TARGET),sy);es=V.entries(labels,sb);n=len(sy['free']);polys=0;lx=0
 for j,rd in enumerate(leaf['rounds']):
  assert rd['free']==n;ms=V.minors(es,n);polys+=len(ms);ls=rd['linear_consequences'];assert ls
  for a in ls:
   assert 0<a['row']<1<<(n+1) and 0<a['minor_mask']<1<<5733;assert V.xors(ms,a['minor_mask'])==a['row'];lx+=1
  if any(a['row']==1 for a in ls):assert j==len(leaf['rounds'])-1 and 'substitution' not in rd;return polys,lx
  ss=rd['substitution'];assert ss['n']==n;sub=V.check_system([a['row'] for a in ls],ss);es=[[V.xors(sub,e) for e in row] for row in es];n=len(ss['free'])
 raise AssertionError('Missing constant one')
def actual_checks(stabs):
 count=0;qs=0
 for st in stabs:
  h=next(h for h in V.C['stabilizer'] if h['automorphism_index']==st['automorphism_index']);B=h['basis_images']
  for i,j,k in product(range(8),repeat=3):
   out=0
   for a,b,c in product(range(8),repeat=3):out^=(B[i]>>a&1)*(B[j]>>b&1)*(B[k]>>c&1)*V.D.G.T[a][b][c]
   assert out==V.D.G.T[i][j][k];count+=1
  for q in range(128):
   c=V.D.B.lin(h['quotient_covector_basis_images'],q)<<1
   for b in V.D.B.Q:assert V.parity(c,b)==V.parity(q<<1,V.D.B.lin(B,b));qs+=1
 return count,qs

def main():
 st=time.monotonic();d=json.loads((HERE/'data.json').read_text());assert d['dependencies']==deps() and d['verifier_sha256']==sha(HERE/'verify.py');assert [r['index'] for r in d['cases']]==[1,2,26];reports=[]
 for case in d['cases']:
  index=case['index'];select_case(index);assert case['fixed_first']==FIRST
  modes=all_modes();assert modes==case['mode_choices'] and len(modes)==343;surv=[r['index'] for r in modes if r['capacity_failure'] is None];assert surv==case['surviving_mode_indices'];assert len(surv)=={1:130,2:0,26:132}[index]
  if not surv:
   assert index==2 and case['pair_separator_table']==[] and case['product_leaves']==[] and case['positive_pair_cover']==[]
   reports.append({'index':index,'single_mode_choices':343,'capacity_survivors':0,'kind':'COMPLETE_SINGLE_MODE_CAPACITY_OBSTRUCTION'});continue
  stabs=actual_stabs(modes,surv);assert stabs==case['actual_stabilizer'];actualcells,qs=actual_checks(stabs);n=len(surv)
  tab=case['pair_separator_table'];pool=case['separator_pool'];assert len(tab)==n and all(len(r)==n for r in tab);assert all(0<h<1<<196 for h in pool);positive=set();negs=pairings=0
  for a in range(n):
   for b in range(n):
    j=tab[a][b]
    if j==-1:positive.add((a,b));continue
    assert 0<=j<len(pool);h=pool[j];assert V.parity(h,TARGET);_,gs=V.generators(FIRST,dom_pair(modes,surv,a,b));assert all(not V.parity(h,g) for g in gs);negs+=1;pairings+=len(gs)
  assert len(positive)=={1:736,26:40}[index]
  reps=[tuple(r['pair']) for r in case['product_leaves']];assert len(reps)==len(set(reps)) and set(reps)<=positive
  covers=case['positive_pair_cover'];assert len(covers)==len(positive) and {tuple(r['source']) for r in covers}==positive
  for r in covers:
   rep=tuple(r['representative']);src=tuple(r['source']);assert rep in reps;h=next(h for h in stabs if h['automorphism_index']==r['automorphism_index']);a,b=rep
   if r['swap']:a,b=b,a
   assert (h['mode_choice_action'][a],h['mode_choice_action'][b])==src
  poly=lin=0;rounds=Counter()
  for r in case['product_leaves']:
   a,b=r['pair'];pc,lc=check_leaf(dom_pair(modes,surv,a,b),r['certificate']);poly+=pc;lin+=lc;rounds[len(r['certificate']['rounds'])]+=1
  reports.append({'index':index,'single_mode_choices':343,'capacity_survivors':n,'ordered_pairs':n*n,'linear_negative_pairs':negs,'separator_pool':len(pool),'generator_separator_pairings':pairings,'positive_pairs':len(positive),'product_representatives':len(reps),'minor_polynomials':poly,'linear_xor_identities':lin,'round_histogram':dict(rounds),'actual_aut_cells':actualcells,'full_covector_action_checks':qs})
 report={'status':'COMPLETE_THREE_MORE_MIDDLE10_OBSTRUCTIONS_PASS','scope':'Only first-code representatives1,2,26; no global bound','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(HERE/'verify.py'),'cases':reports,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

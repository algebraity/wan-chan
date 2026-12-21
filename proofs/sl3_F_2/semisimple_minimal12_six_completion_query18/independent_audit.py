"""Agent4 independent geometry, affine-factor and full512 circuit audit; no solver."""
from pathlib import Path
from itertools import product
from collections import Counter
import importlib.util, json, hashlib, time

HERE=Path(__file__).resolve().parent; ROOT=HERE.parents[2]; P=HERE.parent
QUERY='c19d92e231389e45dc1c5ac28c5fa533f9293f1d992757ed653f7a501725e20e'
INPUT='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
VERIFY='34f53e6ef8eea26acfa3f2f6ece897a3dd406cea7da9c52583cff529afbc468c'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HELPER_PIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path); m=importlib.util.module_from_spec(s); s.loader.exec_module(m); return m
A=module('independent_actual',HELPER); Q=module('subject_query',HERE/'query.py')
def tensor(ts):
 out=0
 for a,b,c in ts:
  block=0
  for j in range(8):
   if (b>>j)&1: block|=c<<(8*j)
  for i in range(8):
   if (a>>i)&1: out^=block<<(64*i)
 return out
def pull(c,images): return sum(A.dot(c,u)<<i for i,u in enumerate(images))
def actual_target(): return sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k) for i,j,k in product(range(8),repeat=3))

def geometry(d):
 W=[1,4,64,128]; N=[2,8,16,32]
 assert d['W_basis']==W and d['AnnW_basis']==N and A.span(W)==A.radical(64)
 assert A.span(N)=={c for c in range(256)if all(not A.dot(c,w)for w in W)}
 assert d['actual_tau512']==actual_target()==tensor(d['actual_tau19_terms'])
 D=A.span([sum(A.tr(u,v,1<<i)<<i for i in range(8))for u,v in product(W,repeat=2)])
 Y={y for y in A.span(W)-{0,64}if A.rank(A.rows(y))==4}; assert len(Y)==9
 domains={r['y']:r for r in d['exact_remainder_spans9']}; anns={r['y']:r for r in d['full_annihilator_bases9']}
 assert len(domains)==len(anns)==9 and set(domains)==set(anns)==Y
 coord={A.lin(W,u):u for u in range(16)}
 for y in Y:
  S={a^b for a,b in product(D,A.span(A.rows(y)))}
  assert len(domains[y]['basis'])==A.rank(domains[y]['basis'])==5 and A.span(domains[y]['basis'])==S
  assert len(anns[y]['basis'])==A.rank(anns[y]['basis'])==7
  assert A.span(anns[y]['basis'])=={c for c in range(256)if not A.dot(c,y)}
 expected={(a,y)for y in Y for a in range(1,16)if not(a&4)and not A.dot(a,coord[y])}
 pairs=[(r['line_W4'],r['y'])for r in d['coupled_line_opposite_span_choices27']]
 assert len(pairs)==len(set(pairs))==27 and set(pairs)==expected
 acts=d['actual_stabilizers12']; assert len(acts)==12 and len({tuple(r['images'])for r in acts})==12
 for r in acts:
  im,iv=r['images'],r['inverse_images']
  assert len(im)==len(iv)==8 and A.rank(im)==A.rank(iv)==8 and A.lin(im,64)==64
  assert all(A.lin(im,A.lin(iv,1<<j))==A.lin(iv,A.lin(im,1<<j))==1<<j for j in range(8))
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  act=[sum(A.dot(A.lin(W,a),A.lin(im,w))<<j for j,w in enumerate(W))for a in range(16)]
  assert act==r['W_covector_action'] and {act[a]for a in range(16)}==set(range(16))
  assert {(act[a],A.lin(iv,y))for a,y in pairs}==set(pairs)
  for y in Y:
   yy=A.lin(iv,y)
   assert {pull(c,im)for c in A.span(domains[y]['basis'])}==A.span(domains[yy]['basis'])
   assert {pull(c,im)for c in A.span(anns[y]['basis'])}==A.span(anns[yy]['basis'])
 # An explicit group check is extra calibration; completeness uses the literal268 witnesses.
 assert {tuple(A.lin(u['images'],v)for v in r['images'])for u,r in product(acts,repeat=2)}=={tuple(r['images'])for r in acts}
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 norms=d['all28_actual_SEM_normalizations']; assert len(norms)==28 and {r['point']for r in norms}==sem
 flags={x for x in range(1,256)if A.rank(A.rows(x))==4 and not any(A.mul(A.mat(x),A.mat(x)))}
 for r in norms:
  im=r['images']; assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  assert {A.lin(im,f)for f in flags}==flags
 counts=json.loads((P/'semisimple_minimal12_rank7_count_diagnostic18/data.json').read_text())
 full={tuple(c)for c in counts['all268_conditional_codes']}; assert len(full)==268
 reps=d['representatives40']; assert len(reps)==40 and [r['index']for r in reps]==list(range(40))
 assert len({tuple(r['counts15'])for r in reps})==40
 for r in reps:
  assert tuple(r['counts15'])in full
  assert r['first_W12']==[a for a,n in enumerate(r['counts15'],1)for _ in range(n)]
  assert len(r['first_W12'])==12 and sum(bool(a&4)for a in r['first_W12'])==6
 rows=d['all268_profile_transports']; assert len(rows)==268 and {tuple(r['source_counts15'])for r in rows}==full
 for r in rows:
  c=r['source_counts15']; first=[a for a,n in enumerate(c,1)for _ in range(n)]
  pm=r['whole18_term_permutation']; assert len(pm)==18 and set(pm)==set(range(18))and pm[12:]==list(range(12,18))
  act=acts[r['actual_stabilizer_index']]['W_covector_action']; rep=reps[r['representative_index']]
  assert [act[first[pm[j]]]for j in range(12)]==rep['first_W12']
  assert r['representative_counts15']==rep['counts15']
 assert {r['representative_index']for r in rows}==set(range(40))
 assert d['complete_case_count']==29160 and d['factor_coordinates_each']==276 and d['actual_equations_each']==512
 assert d['uses_analytic_universal_noFLAG5'] is True and d['formal_coverage_pending'] is True
 return pairs,domains,anns

def layout(d,rep,a,y,c,z,domains,anns):
 N=[2,8,16,32]; W=[1,4,64,128]; out=[]
 for t in range(18):
  if t<12:
   q=d['representatives40'][rep]['first_W12'][t]
   bs=(N+[A.lin(W,a)],N,N+[A.lin(W,c)])if q&4 else(domains[z]['basis'],N,domains[y]['basis'])
   offs=(0,A.lin(W,q),0)
  else: bs=(anns[y]['basis'],N,anns[z]['basis']);offs=(0,0,0)
  out.append([{'basis':list(v),'offset8':b}for v,b in zip(bs,offs)])
 return out

class Replay:
 """Separate ordered netlist reconstruction and full-equivalence clause audit."""
 def __init__(self,q): self.q=q; self.n=1; self.g=0; self.at=1; self.freeids=[]; assert q.clauses[0]==(1,)
 def fresh(self): self.n+=1; return self.n
 def free(self): v=self.fresh(); self.freeids.append(v); return v
 def op(self,kind,a,b):
  # Simplification obtained by the complete truth function on the underlying atoms.
  atoms=sorted({abs(v)for v in (a,b)if abs(v)!=1})
  if len(atoms)<2:
   vals=[]
   for mask in range(1<<len(atoms)):
    m={1:True,**{v:bool(mask>>i&1)for i,v in enumerate(atoms)}}
    x,y=(m[abs(v)]==(v>0)for v in(a,b));vals.append(x^y if kind=='XOR'else x and y)
   for literal in (-1,1,a,-a,b,-b):
    if all((({1:True,**{v:bool(mask>>i&1)for i,v in enumerate(atoms)}}[abs(literal)]==(literal>0))==val)for mask,val in enumerate(vals)):return literal
  v=self.fresh(); assert self.q.gates[self.g]==(kind,v,a,b);self.g+=1
  expected=[(a,b,-v),(-a,-b,-v),(a,-b,v),(-a,b,v)]if kind=='XOR'else[(-a,-b,v),(a,-v),(b,-v)]
  assert self.q.clauses[self.at:self.at+len(expected)]==expected;self.at+=len(expected);return v
 def xor(self,a,b):return self.op('XOR',a,b)
 def mul(self,a,b):return self.op('AND',a,b)
 def sum(self,ls):
  z=-1
  for l in ls:z=self.xor(z,l)
  return z
 def check(self,L):
  raw=[]
  for term in L:
   tt=[]
   for f in term:
    ids=[self.free()for _ in f['basis']]
    tt.append([self.sum(([1]if f['offset8']>>i&1 else[])+[v for v,b in zip(ids,f['basis'])if b>>i&1])for i in range(8)])
   raw.append(tt)
  assert raw==self.q.raw_literals and self.freeids==self.q.coefficient_variables and len(self.freeids)==276
  pair=[[[self.mul(a[i],c[k])for k in range(8)]for i in range(8)]for a,b,c in raw]
  outs=[self.sum([self.mul(pair[t][i][k],raw[t][1][j])for t in range(18)])for i,j,k in product(range(8),repeat=3)]
  assert outs==self.q.output_literals and self.n==self.q.nvars and self.g==len(self.q.gates)
  assert self.at==self.q.equation_clause_start and self.q.clauses[self.at:]==[(v if self.q.target>>i&1 else-v,)for i,v in enumerate(outs)]

def terms(L,bits):
 out=[];at=0
 for term in L:
  tt=[]
  for f in term:
   v=f['offset8']
   for b in f['basis']:
    if bits>>at&1:v^=b
    at+=1
   tt.append(v)
  out.append(tuple(tt))
 assert at==276; return out
def control(q,L,bits):
 ts=terms(L,bits); target=tensor(ts); m={1:True};m.update({v:bool(bits>>i&1)for i,v in enumerate(q.coefficient_variables)})
 for kind,v,a,b in q.gates:
  av=m[abs(a)]==(a>0);bv=m[abs(b)]==(b>0);m[v]=(av!=bv)if kind=='XOR'else all((av,bv))
 assert set(m)==set(range(1,q.nvars+1)) and m==q.intended_model(bits)
 val=lambda v:m[abs(v)]==(v>0)
 assert [tuple(sum(int(val(l))<<i for i,l in enumerate(f))for f in t)for t in q.raw_literals]==ts
 cs=q.clauses[:q.equation_clause_start]+[(v if target>>i&1 else-v,)for i,v in enumerate(q.output_literals)]
 assert all(any(val(v)for v in c)for c in cs)
 assert sum(val(v)<<i for i,v in enumerate(q.output_literals))==target
 syn=Q.retarget(q,target); assert syn.target_is_actual is False and syn.clauses==cs
 assert Q.verify_model(syn,m,include_hash=False)['terms']==ts
 return len(cs)

def truth_tables():
 # Every signed-input equivalence and output polarity, independently by assignments.
 n=0
 for sa,sb in product((-1,1),repeat=2):
  a,b=2*sa,3*sb
  for kind in ('XOR','AND'):
   cs=[(a,b,-4),(-a,-b,-4),(a,-b,4),(-a,b,4)]if kind=='XOR'else[(-a,-b,4),(a,-4),(b,-4)]
   for x,y,z in product((False,True),repeat=3):
    m={2:x,3:y,4:z}; av=x==(sa>0);bv=y==(sb>0)
    assert all(any(m[abs(l)]==(l>0)for l in c)for c in cs)==(z==(av^bv if kind=='XOR'else av and bv));n+=1
 return n

def main():
 st=time.monotonic(); assert sha(HERE/'query.py')==QUERY and sha(HERE/'input.json')==INPUT and sha(HERE/'verify.py')==VERIFY and sha(HELPER)==HELPER_PIN
 d=json.loads((HERE/'input.json').read_text());assert d['query_source_sha256']==QUERY
 for name,h in d['dependencies'].items():assert sha(ROOT/name)==h
 pairs,domains,anns=geometry(d); layoutchecks=0
 for rep in range(40):
  for (a,y),(c,z)in product(pairs,repeat=2):
   L=layout(d,rep,a,y,c,z,domains,anns)
   assert L==Q.factor_layout(rep,a,y,c,z,d) and sum(len(f['basis'])for t in L for f in t)==276;layoutchecks+=1
 print('GEOMETRY_AND_ALL_LAYOUTS_PASS',layoutchecks,flush=True)
 cls=0;models=0; hashes=[];ranges=[]
 for i,((a,y),(c,z))in enumerate(product(pairs,repeat=2)):
  rep=i%40;L=layout(d,rep,a,y,c,z,domains,anns);q=Q.encode_case(rep,a,y,c,z);assert q.target_is_actual and q.target==d['actual_tau512']
  Replay(q).check(L)
  # Mixed free assignments are independent of primary allzero/allone controls.
  bits=int.from_bytes(hashlib.sha512(('Agent4-mixed-'+str(i)).encode()).digest(),'little')&((1<<276)-1)
  cls+=control(q,L,bits);models+=1
  if i<40:
   cls+=control(q,L,0)+control(q,L,(1<<276)-1);models+=2
  hashes.append({'rep':rep,'A':i//27,'C':i%27,'cnf_sha256':q.cnf_hash()});ranges.append((q.nvars,len(q.clauses)))
  if (i+1)%100==0:print('INDEPENDENT_MIXED_CONTROLS',i+1,'SECONDS',round(time.monotonic()-st,2),flush=True)
 q,m=Q.generic_tau19_control();assert q.target_is_actual and q.target==d['actual_tau512']and len(q.coefficient_variables)==456
 val=lambda v:m[abs(v)]==(v>0)
 assert all(any(val(v)for v in cs)for cs in q.clauses)
 decoded=[tuple(sum(val(v)<<i for i,v in enumerate(raw))for raw in t)for t in q.raw_literals]
 assert decoded==[tuple(t)for t in d['actual_tau19_terms']]and tensor(decoded)==actual_target()
 assert any(not any(val(v)for v in cs)for cs in Q.retarget(q,q.target^1).clauses)
 out={'status':'INDEPENDENT_FULL512_SEM12_POINT6_ENCODER_PASS','input_sha256':INPUT,'query_source_sha256':QUERY,'primary_verifier_sha256':VERIFY,'audit_source_sha256':sha(HERE/'independent_audit.py'),'actual_helper_sha256':HELPER_PIN,'actual_normalizations':28,'actual_stabilizers':12,'full_profile_transports':268,'representatives':40,'all_factor_layouts_checked':layoutchecks,'ordered_line_domain_pairs_checked':729,'ordered_complete_netlists_checked':729,'free_factor_bits_each':276,'selected_J_free_lift_bits':48,'actual_equations_each':512,'signed_gate_truth_rows':truth_tables(),'mixed_synthetic_models':729,'additional_zero_one_models':80,'synthetic_full_CNF_models':models,'synthetic_CNF_clauses_checked':cls,'actual_generic19_control':{'variables':q.nvars,'clauses':len(q.clauses),'full512':True},'sample_actual_instance_hashes':hashes,'sample_variable_range':[min(r[0]for r in ranges),max(r[0]for r in ranges)],'sample_clause_range':[min(r[1]for r in ranges),max(r[1]for r in ranges)],'all268_profiles_used_not183_rank7_filter':True,'independent_opposite_full_lifts':True,'requires_analytic_noFLAG5_only_in_count_cover':True,'synthetic_controls_are_actual18_witnesses':False,'solver_calls':0,'formal_coverage_pending':True,'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items()if k!='sample_actual_instance_hashes'},indent=2))
if __name__=='__main__':main()

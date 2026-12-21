"""Complete full-domain DAG checker for balanced SEM13 odd-profile subcovers.

The public checker is reusable for any fixed canonical profile; the main
manifest claims only its explicitly listed odd profile orbits.
"""
from pathlib import Path
from itertools import product
from functools import lru_cache
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(n,p):
 s=importlib.util.spec_from_file_location(n,ROOT/p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
@lru_cache(None)
def context():
 G=module('odd_complete_rank4_domains','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/verify.py')
 _,N,F,D,P,A=G.load()
 V=module('odd_full384_static_leaves','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/verify.py')
 assert sha(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/verify.py')=='89638c28d1839c5e9cd17a2d70156a537cc79188236ea0074f5ba7a6247d7971'
 assert sha(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/data.json')=='1b89e5707e251f6f59770574559b347dca88f744244fd1544ec1d86c41f75e24'
 assert sha(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/verify.py')=='aa17836664b5641c68b218cb5fa263574d27ed864d165e5b9d2ece288b3a2f07'
 assert sha(ROOT/'proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_full_output_subcover18/data.json')=='ebf4943e4f093f99aa1b63ed53f9a71f28aa2b5707d76ec9f7e56402d2da52de'
 return G,N,F,D,P,A,V
@lru_cache(None)
def load():
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 return (d,)+context()
def initial_domains(profile):
 G,N,F,D,P,A,V=context();assert 0<=profile<309
 _,_,ds,_,_=F.system(profile);ds=tuple(map(tuple,ds));return ds,ds
def constraints_for(profile):
 G,N,F,D,P,A,V=context();first=D['selected_profiles309'][profile]
 weights={v:sum(P.dot(q,v)for q in first)for v in range(1,16)};out=[]
 for v in range(1,16):
  rho=D['point_floors15'][v-1]
  if weights[v]==rho+1:out.append(('NEAR_REGULAR'if rho==6 else'NEAR_RANK4',v))
 for v in range(1,16):
  if D['point_floors15'][v-1]==4 and weights[v]in(6,7):out.append(('RANK4_SIX'if weights[v]==6 else'RANK4_SEVEN',v))
 return out
@lru_cache(None)
def spaces(v):
 G,N,F,D,P,A,V=context();W=D['W_basis'];y=P.lin(W,v);rad=P.span(F.basis(A.radical(y)))
 ax=frozenset(c for c in range(256)if not P.dot(c,64))
 ann=frozenset(c for c in ax if all(not P.dot(c,w)for w in rad))
 assert 64 in rad and A.rank(A.rows(y))==D['point_floors15'][v-1]
 if len(rad)==4:assert len(ann)==64;return ann,(),()
 assert len(rad)==len(ann)==16
 _,reps=N.near_spaces(v);lines=tuple(frozenset(ann|{c^r for c in ann})for r in reps)
 ys=sorted({min(y,y^64)for y in rad if y not in(0,64)})
 planes=tuple(frozenset(c for c in ax if not P.dot(c,y))for y in ys)
 assert len(lines)==len(set(lines))==len(planes)==len(set(planes))==7
 assert all(len(s)==32 for s in lines)and all(len(s)==64 for s in planes)
 assert set().union(*lines)==set(ax)
 return ann,lines,planes
@lru_cache(None)
def intersect(bs,upper):
 G,N,F,D,P,A,V=context();return tuple(F.basis(P.span(bs)&upper))
def full_children(profile,da,dc,kind,v):
 G,N,F,D,P,A,V=context();first=D['selected_profiles309'][profile];ann,lines,planes=spaces(v)
 ax=frozenset(c for c in range(256)if not P.dot(c,64))
 if kind=='NEAR_REGULAR':uppers=[(ann,ax),(ax,ann)]
 elif kind=='NEAR_RANK4':uppers=[(ann,line)for line in lines]+[(line,ann)for line in lines]
 elif kind=='RANK4_SIX':uppers=list(product(lines,repeat=2))
 else:
  assert kind=='RANK4_SEVEN'
  uppers=[(line,plane)for line,plane in product(lines,planes)]+[(plane,line)for line,plane in product(lines,planes)]
 assert len(uppers)=={'NEAR_REGULAR':2,'NEAR_RANK4':14,'RANK4_SIX':49,'RANK4_SEVEN':98}[kind]
 out=[]
 for au,cu in uppers:
  aa=list(da);cc=list(dc)
  for t,q in enumerate(first):
   if P.dot(q,v):aa[t]=intersect(tuple(da[t]),au);cc[t]=intersect(tuple(dc[t]),cu)
  out.append((tuple(aa),tuple(cc)))
 return out
def check_dag(profile,da,dc,constraints,nodes,root,counters,extra_leaf_checker=None):
 """Check every exact child cover and every static leaf; never accept unknowns.

 `da`/`dc` are the actual starting full-factor bases, and `constraints` is
 the complete necessary fixed-profile constraint list. All child pointers
 are strictly backward; repeated pointers must have identical full context.
 The optional callback(profile,da,dc,node,counters) must check a separately
 frozen static leaf and return True; without a callback all extra leaves fail.
 Public functions use only frozen common dependencies, so a caller may pin
 this source without depending on the odd-result manifest or its conclusion.
 """
 G,N,F,D,P,A,V=context();assert 0<=profile<309
 da,dc=tuple(map(tuple,da)),tuple(map(tuple,dc));cons=[tuple(v)for v in constraints]
 assert cons==constraints_for(profile)and type(root)is int and 0<=root<len(nodes)
 assert len(nodes)>0;contexts={};W=D['W_basis'];flag=set(D['FLAG_locals'])
 def visit(nodeid,aa,cc,left):
  assert type(nodeid)is int and 0<=nodeid<len(nodes);key=aa,cc,left
  if nodeid in contexts:assert contexts[nodeid]==key;return
  contexts[nodeid]=key;node=nodes[nodeid];counters['dag_nodes_checked']+=1
  if'split_constraint_index'in node:
   j=node['split_constraint_index'];assert j in left and node['constraint']==list(cons[j])
   pairs=full_children(profile,aa,cc,*cons[j]);unique=[];lookup={};which=[]
   for pair in pairs:
    if pair not in lookup:lookup[pair]=len(unique);unique.append(pair)
    which.append(lookup[pair])
   assert node['all_choice_to_unique_child']==which and len(node['unique_children'])==len(unique)
   counters['complete_'+cons[j][0]+'_splits']+=1;counters['original_full_domain_choices_checked']+=len(pairs)
   remaining=tuple(k for k in left if k!=j)
   for child,(ad,cd)in zip(node['unique_children'],unique):
    assert type(child)is int and 0<=child<nodeid
    visit(child,ad,cd,remaining)
   return
  kind=node['leaf']
  if kind=='UPPER_DOMAIN_LIVE_CAP':
   mode,v=node['mode'],node['radical_local'];assert mode in(0,1)and 1<=v<16 and D['point_floors15'][v-1]==4
   rad=A.radical(P.lin(W,v));ds=aa if mode==0 else cc
   possible=sum(any(P.dot(c,w)for c in bs for w in rad)for bs in ds);needed=9 if v in flag else 8
   assert node['maximum_inside_live']==possible<needed==node['necessary_inside_live'];counters[kind]+=1;return
  if kind=='UPPER_DOMAIN_REGULAR_POINT_CAP':
   mode=node['mode'];assert mode in(0,1)and node['physical_input']==133 and A.rank(A.rows(133))==A.rank(A.rows(197))==6
   ds=aa if mode==0 else cc;possible=sum(any(P.dot(c,133)for c in bs)for bs in ds)
   assert node['maximum_inside_weight']==possible<node['necessary_inside_weight']==9;counters[kind]+=1;return
  if kind=='FULL384_CONSTANT_ONE':
   counters[kind]+=1;V.check_full(profile,0,aa,cc,node['certificate'],counters);return
  if kind in('LINEAR_TARGET','MINOR_CONSTANT_ONE'):
   assert 'split_point'not in node
   N.check_tree(profile,aa,cc,node,0,counters);return
  assert extra_leaf_checker is not None,'unknown or unauthorized extra leaf'
  assert extra_leaf_checker(profile,aa,cc,node,counters) is True
  counters['external_static_leaves_checked']+=1
 visit(root,da,dc,tuple(range(len(cons))))
 assert len(contexts)==len(nodes),'unreachable or extra certificate nodes'
 return {'unique_DAG_nodes':len(contexts),'complete':True}
def geometry():
 d,G,N,F,D,P,A,V=load();geo=V.geometry();firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
 maps=[]
 for a in N.load()[0]['actual_automorphisms12']:
  wi=a['W_images_local'];maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in firsts])
 transports=d['profile_transports30'];reps=d['representative_profiles'];assert reps==[144,152,160,163,165]
 members=[r['profile']for r in transports];assert len(members)==len(set(members))==30 and sorted(members)==d['excluded_profiles30']
 for r in transports:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative']
  assert rep in reps and 0<=aut<12 and maps[aut][j]==rep
 assert Counter(r['representative']for r in transports)=={rep:6 for rep in reps}
 assert all(P.xor(firsts[j])!=0 for j in members)
 old=d['old_disjoint_profiles261'];assert len(old)==len(set(old))==261 and not set(old)&set(members)
 assert len(set(range(309))-set(old)-set(members))==18
 # Every domain and capacity uses the actual full radical, not an arbitrary
 # quotient congruence. The displayed polynomial frame identity is generic.
 for ix in reps:
  assert sum(P.dot(q,4)for q in firsts[ix])==10
  for kind,v in constraints_for(ix):
   y=P.lin(D['W_basis'],v);assert 64 in A.radical(y)
   if kind!='NEAR_REGULAR':assert A.rank(A.rows(y))==4
   spaces(v)
 return dict(geo,additional_odd_profiles=30,old_disjoint_profiles=261,combined_profiles=291,remaining_profiles=18)
def main():
 st=time.monotonic();d,G,N,F,D,P,A,V=load();keep={n:sha(HERE/n)for n in['data.json','certificates.json']}
 assert sha(HERE/'certificates.json')==d['certificates_sha256'];geo=geometry()
 certificates=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in certificates]==d['representative_profiles'];counts=Counter();byprofile=[]
 for r in certificates:
  ix=r['profile'];local=Counter();check_dag(ix,*initial_domains(ix),r['constraints'],r['nodes'],r['root'],local);counts.update(local);byprofile.append({'profile':ix,'counters':dict(local)})
 for p,h in keep.items():assert sha(HERE/p)==h
 out={'status':'COMPLETE_ODD30_BALANCED_SEM13_STATIC_SUBCOVER_PASS_LEAN_PENDING','data_sha256':sha(HERE/'data.json'),'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/'certificates.json'),'geometry':geo,'representatives':d['representative_profiles'],'exact_new_profiles':d['excluded_profiles30'],'counters':dict(counts),'by_profile':byprofile,'uses_analytic_SEM13_FLAG14_live_floors':True,'uses_reviewed_balanced_REG_inside9':True,'all_full_lifts_zero_products_repeats_retained':True,'all_full_preimage_converses_inherited_from_static_checkers':True,'all168_outside_frames_covered':True,'all_duplicate_children_identical_full_domains':True,'all_DAG_pointers_backward_and_full_context_checked':True,'only_F2_polynomial_scope':True,'solver_calls':0,'formal_pending':True,'whole_balanced_or_global_rank_claim':False,'seconds':time.monotonic()-st}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

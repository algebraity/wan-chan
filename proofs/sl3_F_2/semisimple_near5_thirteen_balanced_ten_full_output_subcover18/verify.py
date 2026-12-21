"""Static frame-independent full-output certificates for a partial SEM13 cover.

No CDCL history or solver is used. All affine preimages are complete, all
ordinary products (including zero) satisfy the displayed minor equations.
"""
from pathlib import Path
from itertools import product,combinations
from functools import lru_cache
from collections import Counter
import argparse,hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent
ROOT=HERE.parents[2]
REPRESENTATIVES=[24,25,142,143]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,ROOT/path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
@lru_cache(maxsize=1)
def load():
 d=json.loads((HERE/'data.json').read_text());assert d['verifier_sha256']==sha(Path(__file__))
 for p,h in d['dependencies'].items():assert sha(ROOT/p)==h,p
 G=module('full_output_FLAG_domains','proofs/sl3_F_2/semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/verify.py')
 _,N,F,D,P,A=G.load()
 Q=module('full_output_normal_query','proofs/sl3_F_2/semisimple_near5_thirteen_ten_completion_query18/query.py')
 assert Q.load_input()==D
 return d,G,N,F,D,P,A,Q

def geometry():
 d,G,N,F,D,P,A,Q=load();geo=G.geometry();lookup={tuple(f):i for i,f in enumerate(D['selected_profiles309'])}
 maps=[]
 for a in N.load()[0]['actual_automorphisms12']:
  wi=a['W_images_local'];maps.append([lookup[tuple(sorted(sum(P.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in D['selected_profiles309']])
 assert d['representative_profiles']==REPRESENTATIVES;members=[]
 for r in d['profile_transports30']:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative']
  assert rep in REPRESENTATIVES and 0<=aut<12 and maps[aut][j]==rep;members.append(j)
 assert len(members)==len(set(members))==30 and sorted(members)==d['excluded_profiles30']
 previous=set(F.load()[0]['excluded_profiles60'])|set(N.load()[0]['excluded_profiles24'])|set(G.load()[0]['excluded_profiles78'])
 assert len(previous)==162 and not(previous&set(members))
 normal=D['canonical_outside_normal_form'];ann=normal['AnnW_basis'];W=D['W_basis']
 assert len(ann)==4 and P.span(ann)=={c for c in range(256)if all(not P.dot(c,w)for w in W)}
 assert all(sum(P.dot(W[i],W[j])<<j for j in range(4))==1<<i for i in range(4))
 for ix in REPRESENTATIVES:
  for f in G.flag_points(ix):
   v=P.lin(W,f);assert not any(A.mul(A.mat(v),A.mat(v)))and A.rank(A.rows(v))==4 and 64 in A.radical(v)
 # With at least one outer input in W every frame-dependent Q term vanishes.
 # Check the stronger literal affine identity, for every retained cell/frame.
 origin=outside_affine(0)
 for frame in range(168):
  assert all(not P.dot(u,w)for u in normal['all168_binary_fiveframe_records'][frame]['canonical_u_columns5']for w in W)
  current=outside_affine(frame)
  assert all(current[64*i+8*j+k]==origin[64*i+8*j+k]for i,j,k in retained_cells())
 return dict(geo,additional_full_output_profiles=30,all_disjoint_profiles_excluded=192,remaining_profiles=117)

@lru_cache(maxsize=1)
def retained_cells():
 d,G,N,F,D,P,A,Q=load();space=P.span(D['W_basis'])
 cells=[(i,j,k)for i,j,k in product(range(8),repeat=3)if(1<<i)in space or(1<<k)in space]
 assert len(cells)==384
 return cells

@lru_cache(maxsize=168)
def outside_affine(frame):
 """Expand original five triples, check cancellation of every quadratic cell."""
 d,G,N,F,D,P,A,Q=load();assert 0<=frame<168
 expr=Q.factor_expressions(0,frame)[13:]
 mixed={(i,j):15+t for t,(i,j)in enumerate(combinations(range(1,15),2))};out=[]
 for i,j,k in product(range(8),repeat=3):
  poly=0
  for aa,bb,cc in expr:
   assert bb[j]in(0,1)and aa[i].bit_length()<=15 and cc[k].bit_length()<=15
   if bb[j]:poly^=P.product_poly(aa[i],cc[k],mixed)
  assert poly.bit_length()<=15,('uncancelled outside quadratic',frame,i,j,k)
  out.append(poly)
 return out

def layout(ix,frame,da,dc):
 d,G,N,F,D,P,A,Q=load();rows,n,offsets=N.system(ix,da,dc);ar,bad=P.affine(rows,n)
 assert ar is not None and bad is None
 values,free=ar;nf=len(free);m=nf+66
 ann=D['canonical_outside_normal_form']['AnnW_basis'];bs=[]
 for t,q in enumerate(D['selected_profiles309'][ix]):
  origin=P.lin(D['W_basis'],q)
  bs.append([((origin>>j)&1)^sum(1<<(nf+4*t+r+1)for r,b in enumerate(ann)if b>>j&1)for j in range(8)])
 outs=[P.compose(v,[1<<(nf+52+j+1)for j in range(14)])for v in outside_affine(frame)]
 xi=[]
 for off,aa,cc in zip(offsets,da,dc):
  nc=len(cc)
  xi.append([P.xor(values[off+nc*u+v]for u,a in enumerate(aa)for v,c in enumerate(cc)if(a>>i&1)and(c>>k&1))for i,k in product(range(8),repeat=2)])
 return values,bs,outs,xi,m,offsets,free

def polynomial_rows(values,bs,outs,xi,m,da,dc,offsets):
 d,G,N,F,D,P,A,Q=load();mixed={(i,j):m+1+t for t,(i,j)in enumerate(combinations(range(1,m+1),2))}
 polys=N.minors(values,m,da,dc,offsets)
 for i,j,k in retained_cells():
  r=64*i+8*j+k
  polys.append(outs[r]^((D['actual_tau512']>>r)&1)^P.xor(P.product_poly(bs[t][j],xi[t][8*i+k],mixed)for t in range(13)))
 return polys

def substitute(state,subs):
 d,G,N,F,D,P,A,Q=load();values,bs,outs,xi=state
 return ([P.compose(v,subs)for v in values],[[P.compose(v,subs)for v in f]for f in bs],
         [P.compose(v,subs)for v in outs],[[P.compose(v,subs)for v in mat]for mat in xi])

def full_certificate(ix,frame,da,dc):
 d,G,N,F,D,P,A,Q=load();values,bs,outs,xi,m,offsets,free=layout(ix,frame,da,dc)
 state=(values,bs,outs,xi);out={'initial_free':free,'rounds':[]}
 for _ in range(16):
  polys=polynomial_rows(*state,m,da,dc,offsets);ls,conf=P.linear_minor_witnesses(polys,m)
  record={'parameters':m,'polynomial_count':len(polys)}
  if conf is not None:
   out['rounds'].append(dict(record,constant_one_hint=conf));return out
  assert ls,('unresolved full output',ix,frame,m)
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ar,bad=P.affine(eq,m)
  assert ar is not None and bad is None
  subs,free=ar;out['rounds'].append(dict(record,linear_consequences=ls,remaining_free=free))
  state=substitute(state,subs);assert len(free)<m;m=len(free)
 raise AssertionError('full output round limit')

def check_full(ix,frame,da,dc,cert,counters):
 d,G,N,F,D,P,A,Q=load();values,bs,outs,xi,m,offsets,free=layout(ix,frame,da,dc)
 assert cert['initial_free']==free;state=(values,bs,outs,xi)
 for ri,r in enumerate(cert['rounds']):
  assert r['parameters']==m;polys=polynomial_rows(*state,m,da,dc,offsets);assert r['polynomial_count']==len(polys)
  counters['full_polynomial_rounds']+=1;counters['full_polynomial_rows']+=len(polys)
  if 'constant_one_hint'in r:
   assert ri==len(cert['rounds'])-1 and P.witness_xor(polys,r['constant_one_hint'])==1
   counters['full_output_constant_one']+=1;return
  ls=r['linear_consequences'];assert ls
  for v in ls:
   row=int(v['linear'],16);assert row and row.bit_length()<=m+1 and P.witness_xor(polys,v['hint'])==row
  counters['full_affine_consequences']+=len(ls)
  eq=[(int(v['linear'],16)>>1)|((int(v['linear'],16)&1)<<m)for v in ls];ar,bad=P.affine(eq,m)
  assert ar is not None and bad is None
  subs,free=ar;assert free==r['remaining_free']and len(free)<m
  state=substitute(state,subs);m=len(free)
 raise AssertionError('missing full-output contradiction')

def build_tree(ix,da,dc,stage):
 d,G,N,F,D,P,A,Q=load();cert=N.certificate(ix,da,dc)
 if cert is not None:return cert
 flags=G.flag_points(ix)
 if stage<len(flags):
  f=flags[stage]
  return {'split_FLAG_point':f,'children':[build_tree(ix,*G.refine(ix,da,dc,f,la,lc),stage+1)for la,lc in product(range(7),repeat=2)]}
 return {'leaf':'FULL_OUTPUT_FRAME_INDEPENDENT','certificate':full_certificate(ix,0,da,dc)}

def check_tree(ix,da,dc,node,stage,counters):
 d,G,N,F,D,P,A,Q=load()
 if 'split_FLAG_point'in node:
  flags=G.flag_points(ix);assert stage<len(flags)and node['split_FLAG_point']==flags[stage]and len(node['children'])==49
  counters['tree_nodes']+=1;counters['complete_forty_nine_way_splits']+=1
  for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
   check_tree(ix,*G.refine(ix,da,dc,flags[stage],la,lc),child,stage+1,counters)
  return
 if node['leaf']=='FULL_OUTPUT_FRAME_INDEPENDENT':
  assert stage==len(G.flag_points(ix))
  counters['tree_nodes']+=1;counters['full_output_terminal_domains']+=1
  counters['outside_frame_domains_covered']+=168
  check_full(ix,0,da,dc,node['certificate'],counters)
  return
 assert 'split_point'not in node;N.check_tree(ix,da,dc,node,0,counters)

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--generate',action='store_true');args=ap.parse_args()
 st=time.monotonic();d,G,N,F,D,P,A,Q=load();geo=geometry()
 if args.generate:
  assert not(HERE/'certificates.json').exists();records=[]
  for ix in REPRESENTATIVES:
   _,_,ds,_,_=F.system(ix);records.append({'profile':ix,'FLAG_six_points':G.flag_points(ix),'root':build_tree(ix,ds,ds,0)})
   print(json.dumps({'generated_profile':ix,'seconds':time.monotonic()-st}),flush=True)
  (HERE/'certificates.json').write_text(json.dumps(records,separators=(',',':'))+'\n')
 assert args.generate or sha(HERE/'certificates.json')==d['certificates_sha256']
 records=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in records]==REPRESENTATIVES
 counters=Counter()
 for r in records:
  ix=r['profile'];assert r['FLAG_six_points']==G.flag_points(ix)
  _,_,ds,_,_=F.system(ix);check_tree(ix,ds,ds,r['root'],0,counters)
 out={'status':'FULL_OUTPUT_STATIC_SUBCOVER30_BALANCED_SEM13_PROFILES_PASS_LEAN_PENDING','geometry':geo,
      'additional_profiles_excluded':30,'all_disjoint_profiles_excluded':192,'remaining_profiles_open':117,
      'representative_profiles':REPRESENTATIVES,'all_full_outside_frames':168,'frame_independent_tensor_cells':384,
      'initial_W_middle_tensor_cells':256,'outside_frame_cell_identities':168*384,
      'outside_parameters_shared':14,'full_inside_B_lift_bits':52,'counters':dict(counters),
      'all_full_factor_lifts_zero_products_repeats_retained':True,'exact_affine_preimage_converses':True,
      'outside_affine_cancellation_checked_symbolically':True,'solver_calls':0,'formal_pending':True,
      'complete_balanced_case_excluded':False,'global_rank_claim':None,'data_sha256':sha(HERE/'data.json'),
      'verifier_sha256':sha(Path(__file__)),'certificates_sha256':sha(HERE/'certificates.json'),'seconds':time.monotonic()-st}
 if not args.generate:(HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps(out,indent=2))
if __name__=='__main__':main()

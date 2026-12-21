"""Independent complete near trees; full rectangular domains and free converses."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='dffbc2a1aefc1b31ac2abb47cad46b9d5cab1b2c8ffc1f004d80fd5b2fba4aa6';SOURCE='fe678594c9178b9e996854015fcdf3aa58d033cf91f98f6474fdd04937dfc5e9';CERT='791e883c473f0bea2a0600b6d52b9f4ed56a79c1320f8092d2bdc1d0d5d937a3'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def mod(p,n):
 s=importlib.util.spec_from_file_location(n,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
BASE=P/'semisimple_near5_thirteen_balanced_ten_tight_subcover18/independent_audit.py'
assert sha(BASE)=='968b2073affa3b101d09dc52a2a2f0eb91639cd636408a2e388b2067c1128c75'
T=mod(BASE,'reviewed_independent_tight_domains');O=T.O;A=T.A
W=[1,4,64,128]
def basis(vs):return T.basis(vs)
@lru_cache(None)
def span(bs):return frozenset(A.span(bs))
@lru_cache(None)
def ann_radical(v):
 rad=A.radical(A.lin(W,v));return frozenset(c for c in range(256)if all(not A.dot(c,w)for w in rad))
def intersection(bs,ds):return basis(span(tuple(bs))&ds)
@lru_cache(None)
def near_domains(v):
 rad=sorted(A.radical(A.lin(W,v)));N=ann_radical(v);assert len(rad)==16 and len(N)==16
 fibres={}
 for c in range(256):
  if A.dot(c,64):continue
  r=sum(A.dot(c,w)<<i for i,w in enumerate(rad));fibres.setdefault(r,[]).append(c)
 assert len(fibres)==8 and set(fibres[0])==set(N)and all(len(cs)==16 for cs in fibres.values())
 reps=[min(fibres[r])for r in sorted(fibres)if r]
 uppers=[N|frozenset(c^rep for c in N)for rep in reps]
 assert len(reps)==7 and all(len(up)==32 and not any(A.dot(c,64)for c in up)for up in uppers)
 assert set().union(*uppers)=={c for c in range(256)if not A.dot(c,64)}
 # Every formal radical-restriction line has its whole full128-vector
 # fibre retained; zero belongs to all seven line upper spaces.
 assert all(N<=up for up in uppers)
 return N,uppers
@lru_cache(None)
def coefficient_column(q,a,c):
 ac=O.xor(c<<(8*i)for i in O.bit_indices(a))
 return O.xor(ac<<(64*h)for h in O.bit_indices(q))
TARGET=sum(A.tr(1<<i,W[h],1<<k)<<(64*h+8*i+k)for h,i,k in product(range(4),range(8),range(8)))
def equations(first,da,dc):
 columns=[];offsets=[]
 for q,aa,cc in zip(first,da,dc):
  offsets.append(len(columns));columns.extend(coefficient_column(q,a,c)for a,c in product(aa,cc))
 n=len(columns);rows=[(TARGET>>r&1)<<n for r in range(256)]
 for j,col in enumerate(columns):
  for r in O.bit_indices(col):rows[r]|=1<<j
 return rows,n,offsets
def indexed_minors(values,m,da,dc,offsets,counts):
 labels=[]
 for off,aa,cc in zip(offsets,da,dc):
  for i,j in combinations(range(len(aa)),2):
   for k,l in combinations(range(len(cc)),2):labels.append((off,len(cc),i,j,k,l))
 cache={};pc={}
 def mul(a,b):
  key=(min(a,b),max(a,b))
  if key not in pc:pc[key]=O.bool_product(*key,m)
  return pc[key]
 def at(index):
  if index not in cache:
   off,nc,i,j,k,l=labels[index]
   cache[index]=mul(values[off+nc*i+k],values[off+nc*j+l])^mul(values[off+nc*i+l],values[off+nc*j+k]);counts['raw_rectangular_minors_rebuilt']+=1
  return cache[index]
 return len(labels),at

def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','certificates.json','verification.json']}
 d=json.loads((HERE/'data.json').read_text());tight=json.loads((BASE.parent/'data.json').read_text())
 for packet in(d,tight):
  for rel,h in packet['dependencies'].items():assert sha(ROOT/rel)==h
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
 assert len(firsts)==len(lookup)==309 and D['W_basis']==W
 assert D['actual_tau512']==sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3))
 coordinates={A.lin(W,v):v for v in range(16)}
 for v in range(1,16):
  y=A.lin(W,v);assert A.rank(A.rows(y))==D['point_floors15'][v-1]
  assert A.span(A.rows(y))==set(ann_radical(v)) and 64 in A.radical(y)
 norms=D['all28_actual_SEM_normalizations'];sems={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 assert len(norms)==28 and {r['point']for r in norms}==sems
 for r in norms:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,w)for w in A.span(W)}==A.radical(r['point'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 maps=[];auts=d['actual_automorphisms12'];assert len(auts)==len({tuple(r['images'])for r in auts})==12
 for r in auts:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==64
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  wi=[coordinates[A.lin(im,w)]for w in W];assert wi==r['W_images_local']
  mp=[lookup[tuple(sorted(sum(A.dot(q,w)<<i for i,w in enumerate(wi))for q in first))]for first in firsts]
  assert len(set(mp))==309;maps.append(mp)
 transports=d['profile_transports24'];members=[r['profile']for r in transports]
 assert len(members)==len(set(members))==24 and sorted(members)==d['excluded_profiles24']
 assert set(d['representative_profiles'])=={17,20}
 for r in transports:assert r['representative']in(17,20) and 0<=r['automorphism_to_representative']<12 and maps[r['automorphism_to_representative']][r['profile']]==r['representative']
 assert Counter(r['representative']for r in transports)=={17:12,20:12}
 previous=set(tight['excluded_profiles60']);assert len(previous)==60 and not previous&set(members)
 remain=set(range(309))-previous-set(members)
 parity=Counter('even'if O.xor(firsts[i])==0 else'odd'for i in remain);assert len(remain)==225 and parity=={'even':195,'odd':30}
 certs=json.loads((HERE/'certificates.json').read_text());assert [r['profile']for r in certs]==d['representative_profiles']
 counts=Counter();rounds=Counter();dimensions=[];roots=[];near_order={}
 def visit(ix,first,da,dc,node,stage):
  counts['tree_nodes']+=1
  if'split_point'in node:
   near=near_order[ix];assert stage<len(near)and node['split_point']==near[stage]
   v=near[stage];N,uppers=near_domains(v);children=node['children'];assert len(children)==14
   counts['complete_fourteen_way_splits']+=1
   for child,(side,line)in zip(children,product(range(2),range(7))):
    aa=list(da);cc=list(dc);ad,cd=(N,uppers[line])if side==0 else(uppers[line],N)
    for j,q in enumerate(first):
     if A.dot(q,v):aa[j]=intersection(da[j],ad);cc[j]=intersection(dc[j],cd)
    visit(ix,first,aa,cc,child,stage+1)
   return
  rows,n,offs=equations(first,da,dc);dimensions.append(n);leaf=node['leaf'];counts[leaf]+=1
  if leaf=='LINEAR_TARGET':
   ids=O.hint_indices(node['hint'],256);assert O.xor(rows[i]for i in ids)==1<<n;counts['bounded_XOR_hints']+=1;return
  assert leaf=='MINOR_CONSTANT_ONE';values=O.full_affine(rows,n,node['initial_free'],counts);m=len(node['initial_free'])
  for ri,r in enumerate(node['rounds']):
   assert r['parameters']==m;nm,at=indexed_minors(values,m,da,dc,offs,counts);assert r['minor_count']==nm
   if'constant_one_hint'in r:
    assert ri==len(node['rounds'])-1
    ids=O.hint_indices(r['constant_one_hint'],nm);assert O.xor(at(i)for i in ids)==1;counts['bounded_XOR_hints']+=1;break
   assert'contradiction_hint'not in r and r['linear_consequences'];eq=[]
   for v in r['linear_consequences']:
    p=int(v['linear'],16);assert 0<p<1<<(m+1)
    ids=O.hint_indices(v['hint'],nm);assert O.xor(at(i)for i in ids)==p
    eq.append((p>>1)|((p&1)<<m));counts['bounded_XOR_hints']+=1;counts['derived_affine_minor_equations']+=1
   free=r['remaining_free'];assert len(free)<m
   sub=O.full_affine(eq,m,free,counts)
   values=[(v&1)^O.xor(sub[j]for j in O.bit_indices(v>>1))for v in values];m=len(free)
  else:raise AssertionError('missing final constant')
  rounds[len(node['rounds'])]+=1
 for record in certs:
  ix=record['profile'];first=firsts[ix];weights={v:sum(A.dot(q,v)for q in first)for v in range(1,16)}
  regular=[v for v in range(1,16)if D['point_floors15'][v-1]==6 and weights[v]==7]
  near=[v for v in range(1,16)if D['point_floors15'][v-1]==4 and weights[v]==5]
  assert not(set(near)&set(D['FLAG_locals']));near_order[ix]=near
  assert record['regular_points']==regular and len(record['roots'])==1<<len(regular)
  roots.append({'profile':ix,'regular_near_points':regular,'SEM_near_points':near,'all_zero_side_root_orientations':len(record['roots'])})
  base=T.system(first)[2]
  for mask,node in enumerate(record['roots']):
   aa=list(base);cc=list(base)
   for i,v in enumerate(regular):
    assert len(A.radical(A.lin(W,v)))==4
    selected=aa if mask>>i&1 else cc;N=ann_radical(v)
    for j,q in enumerate(first):
     if A.dot(q,v):selected[j]=intersection(selected[j],N)
   visit(ix,first,aa,cc,node,0)
 assert counts['tree_nodes']==1574 and counts['complete_fourteen_way_splits']==112 and counts['LINEAR_TARGET']==786 and counts['MINOR_CONSTANT_ONE']==676
 O.primitive_check()
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_COMPLETE24_NEAR_DOMAIN_STATIC_SUBCOVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'reused_independent_full_domain_source_sha256':sha(BASE),'actual_SEM_normalizations':28,'SEM_normalization_tensor_cells':14336,'actual_stabilizer_maps':12,'stabilizer_tensor_cells':6144,'all309_profile_permutations':12,'transported_profiles':24,'all_outside_frames_per_profile':168,'roots':roots,'complete_tree_counts':dict(counts),'minor_round_histogram':dict(rounds),'rectangular_matrix_variable_range':[min(dimensions),max(dimensions)],'remaining_profiles225_parity':dict(parity),'all_full_affine_preimages_have_converse':True,'all_full_lifts_zeros_repeats_retained':True,'Boolean_minor_scope':'F2 only','primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'complete_balanced_case_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

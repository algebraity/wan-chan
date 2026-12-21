"""Independent complete49-way FLAG6 trees and full rectangular static leaves."""
from pathlib import Path
from itertools import product
from collections import Counter
import json,hashlib,importlib.util,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='1b89e5707e251f6f59770574559b347dca88f744244fd1544ec1d86c41f75e24';SOURCE='89638c28d1839c5e9cd17a2d70156a537cc79188236ea0074f5ba7a6247d7971';CERT='7dbd81b94e5ae9a605793ac6d1ddfd9500e9c72c0ae9e15cb776f6bf61ca556e'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
HELP=P/'semisimple_near5_thirteen_balanced_ten_near_subcover18/independent_audit.py';assert sha(HELP)=='7f19c4807a799057518838cc1f93421f9ad85d4f1cd3674789e1636894d1d4a4'
s=importlib.util.spec_from_file_location('reviewed_independent_rectangular_domains',HELP);N=importlib.util.module_from_spec(s);s.loader.exec_module(N)
A=N.A;O=N.O;T=N.T;W=[1,4,64,128];REPS=[10,11,13,27,29,35,46]
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','certificates.json','verification.json']}
 d=json.loads((HERE/'data.json').read_text());near=json.loads((HELP.parent/'data.json').read_text());tight=json.loads((T.HERE/'data.json').read_text())
 for dd in(d,near,tight):
  for rel,h in dd['dependencies'].items():assert sha(ROOT/rel)==h
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
 assert D['W_basis']==W and len(firsts)==len(lookup)==309
 assert D['actual_tau512']==sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3))
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 norms=D['all28_actual_SEM_normalizations'];assert len(norms)==28 and {r['point']for r in norms}==sem
 for r in norms:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,w)for w in A.span(W)}==A.radical(r['point'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 coords={A.lin(W,v):v for v in range(16)};maps=[]
 for r in near['actual_automorphisms12']:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==64
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  wi=[coords[A.lin(im,w)]for w in W];assert wi==r['W_images_local']
  mp=[lookup[tuple(sorted(sum(A.dot(q,w)<<h for h,w in enumerate(wi))for q in first))]for first in firsts];assert len(set(mp))==309;maps.append(mp)
 assert len(maps)==12 and d['representative_profiles']==REPS
 transports=d['profile_transports78'];members=[r['profile']for r in transports]
 assert len(members)==len(set(members))==78 and sorted(members)==d['excluded_profiles78']
 for r in transports:
  j,rep,aut=r['profile'],r['representative'],r['automorphism_to_representative'];assert rep in REPS and 0<=aut<12 and maps[aut][j]==rep
 assert Counter(r['representative']for r in transports)=={10:12,11:12,13:12,27:12,29:6,35:12,46:12}
 old60=set(tight['excluded_profiles60']);old24=set(near['excluded_profiles24']);assert len(old60)==60 and len(old24)==24 and not old60&old24 and not set(members)&(old60|old24)
 remains=set(range(309))-old60-old24-set(members);assert len(remains)==147
 certs=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in certs]==REPS
 counts=Counter();rounds=Counter();roots=[];dims=[]
 def leaf(first,da,dc,node):
  assert'split_point'not in node and'split_FLAG_point'not in node
  rows,n,offs=N.equations(first,da,dc);dims.append(n);kind=node['leaf'];counts[kind]+=1
  if kind=='LINEAR_TARGET':
   ids=O.hint_indices(node['hint'],256);assert O.xor(rows[i]for i in ids)==1<<n;counts['bounded_XOR_hints']+=1;return
  assert kind=='MINOR_CONSTANT_ONE'
  values=O.full_affine(rows,n,node['initial_free'],counts);m=len(node['initial_free'])
  for ri,r in enumerate(node['rounds']):
   assert r['parameters']==m;nm,at=N.indexed_minors(values,m,da,dc,offs,counts);assert r['minor_count']==nm
   if'constant_one_hint'in r:
    assert ri==len(node['rounds'])-1
    ids=O.hint_indices(r['constant_one_hint'],nm);assert O.xor(at(i)for i in ids)==1;counts['bounded_XOR_hints']+=1;break
   assert r['linear_consequences']and'contradiction_hint'not in r;eq=[]
   for v in r['linear_consequences']:
    p=int(v['linear'],16);assert 0<p<1<<(m+1)
    ids=O.hint_indices(v['hint'],nm);assert O.xor(at(i)for i in ids)==p
    eq.append((p>>1)|((p&1)<<m));counts['bounded_XOR_hints']+=1;counts['derived_affine_minor_equations']+=1
   free=r['remaining_free'];assert len(free)<m
   sub=O.full_affine(eq,m,free,counts)
   values=[(v&1)^O.xor(sub[j]for j in O.bit_indices(v>>1))for v in values];m=len(free)
  else:raise AssertionError('missing final contradiction')
  rounds[len(node['rounds'])]+=1
 def visit(first,flags,da,dc,node,stage):
  counts['tree_nodes']+=1
  if'split_FLAG_point'not in node:return leaf(first,da,dc,node)
  assert stage<len(flags)and node['split_FLAG_point']==flags[stage]
  f=flags[stage];ann,uppers=N.near_domains(f);assert len(uppers)==7
  assert all(ann<=up and len(up)==32 for up in uppers)
  children=node['children'];assert len(children)==49;counts['complete_forty_nine_way_splits']+=1
  for child,(la,lc)in zip(children,product(range(7),repeat=2)):
   aa=list(da);cc=list(dc)
   for j,q in enumerate(first):
    if A.dot(q,f):aa[j]=N.intersection(da[j],uppers[la]);cc[j]=N.intersection(dc[j],uppers[lc])
   visit(first,flags,aa,cc,child,stage+1)
 for record in certs:
  ix=record['profile'];first=firsts[ix]
  flags=[f for f in D['FLAG_locals']if sum(A.dot(q,f)for q in first)==6]
  assert record['FLAG_six_points']==flags and flags
  for f in flags:
   v=A.lin(W,f);assert not any(A.mul(A.mat(v),A.mat(v)))and A.rank(A.rows(v))==4  and 64 in A.radical(v)
  base=T.system(first)[2];visit(first,flags,base,base,record['root'],0)
  roots.append({'profile':ix,'all_selected_FLAG_six_points':flags,'starting_domains':'only full tight plus Annx'})
 assert counts['tree_nodes']==4074 and counts['complete_forty_nine_way_splits']==83 and counts['LINEAR_TARGET']==1689 and counts['MINOR_CONSTANT_ONE']==2302
 O.primitive_check()
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_COMPLETE_FLAG6_78_BALANCED_SEM13_PROFILE_SUBCOVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'reused_independent_rectangular_source_sha256':sha(HELP),'actual_SEM_normalizations':28,'SEM_transport_tensor_cells':14336,'actual_stabilizer_maps':12,'stabilizer_tensor_cells':6144,'profile_permutations_rebuilt':12,'exact_new_profiles':78,'new_profiles_disjoint_old84':True,'remaining_profiles_open':147,'roots':roots,'complete_tree_counts':dict(counts),'minor_round_histogram':dict(rounds),'full_rectangular_variable_range':[min(dims),max(dims)],'all_full_lifts_zero_restrictions_repeats_retained':True,'all_affine_preimages_have_free_coordinate_converse':True,'only_existing_bare_FLAG13_plus_defect_used_for_lines':True,'no_new_FLAG14_marker_or_capacity_assumption':True,'Boolean_minor_scope':'F2 only','primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'complete_balanced_case_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Agent4 independent complete hard18 DAG and full512 audit.
Adapted from the separately pinned Agent2 odd30 audit, with new actual
orbit union and frame-specific full512 reconstruction. No subject imports.
Uses separately pinned flat3x3, low-pivot affine and Boolean rectangle arithmetic.
"""
from pathlib import Path
from itertools import product,combinations
from functools import lru_cache
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='4614c938e17473199a4e8737af5a64b6edc26c3bca82d138c568c052457bb8b9'
SOURCE='3d389c06dc564fcc540a724baba9f109f786eac076c1590147a331a932b65e18'
CERT='ef68e2920dea66de9fb49fb72af38fde507afd6958763ab81b8ca451beaa37d9'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
HELP=P/'semisimple_near5_thirteen_balanced_ten_full_output_subcover18/independent_audit.py'
assert sha(HELP)=='46df58aca615587be4ea550bd0b054a56b60bedc3bb7ae33b5c4a9ac51195560'
s=importlib.util.spec_from_file_location('separate_odd_arithmetic',HELP)
H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
N=H.N;A=H.A;O=H.O;T=H.T;compose=H.compose;W=[1,4,64,128]
@lru_cache(None)
def span(bs):return frozenset(A.span(bs))
@lru_cache(None)
def intersection(bs,up):return tuple(N.basis(span(bs)&up))
@lru_cache(None)
def uppers(v):
 y=A.lin(W,v);rad=A.radical(y);ax=frozenset(c for c in range(256)if not A.dot(c,64))
 ann=frozenset(c for c in ax if all(not A.dot(c,w)for w in rad))
 assert 64 in rad and y in rad
 if len(rad)==4:assert len(ann)==64;return ann,(),()
 assert len(rad)==16 and len(ann)==16
 an,lines=N.near_domains(v);assert ann==an
 cosets=sorted({min(w,w^64)for w in rad if w not in(0,64)})
 planes=tuple(frozenset(c for c in ax if not A.dot(c,w))for w in cosets)
 assert len(cosets)==len(planes)==len(set(planes))==7
 # Every restriction line and upper plane, with complete original lifts.
 assert len(lines)==len(set(lines))==7 and all(len(u)==32 for u in lines)
 assert all(len(u)==64 and ann<=u<=ax for u in planes)
 assert set().union(*lines)==set(ax)
 rb=N.basis(rad)
 restriction=lambda c:sum(A.dot(c,w)<<i for i,w in enumerate(rb))
 planeimages={frozenset(restriction(c)for c in up)for up in planes}
 assert len(planeimages)==7 and all(len(z)==4 for z in planeimages)
 return ann,tuple(lines),planes

def outside_all(normal,counts):
 ann=normal['AnnW_basis'];ax=normal['Annx_basis7'];origin=normal['a_origin']
 assert normal['SEM_input']==64 and ann==[2,8,16,32] and ax==[1,2,4,8,16,32,128] and origin==64
 assert A.span(ann)=={c for c in range(256)if all(not A.dot(c,w)for w in W)}
 assert A.span(ax)=={c for c in range(256)if not A.dot(c,64)}
 aa=[((origin>>i)&1)^sum(1<<(j+1)for j,b in enumerate(ax)if b>>i&1)for i in range(8)]
 dd=[sum(1<<(8+j)for j,b in enumerate(ax)if b>>i&1)for i in range(8)]
 frames=normal['all168_binary_fiveframe_records'];assert len(frames)==168
 expected={tuple(bs)for bs in combinations(sorted(A.span(ann)-{0}),5)if O.xor(bs)==0 and A.rank(bs)==4}
 seen=set();outs=[]
 for record in frames:
  bs,us=record['full_B_columns5'],record['canonical_u_columns5']
  assert len(bs)==len(us)==5 and len(set(bs))==5 and O.xor(bs)==0 and A.rank(bs)==4
  assert set(bs)<=A.span(ann)and tuple(sorted(bs))not in seen;seen.add(tuple(sorted(bs)))
  assert all(not A.dot(u,w)for u in us for w in W)
  assert [O.xor(b for b,u in zip(bs,us)if u>>i&1)for i in range(8)]==A.rows(64)
  terms=[]
  for b,u in zip(bs,us):
   first=[a^((u>>i)&1)for i,a in enumerate(aa)]
   third=[a^d^((u>>i)&1)for i,(a,d)in enumerate(zip(aa,dd))]
   terms.append((b,[[O.bool_product(first[i],third[k],14)for k in range(8)]for i in range(8)]))
  cells=[]
  for i,j,k in product(range(8),repeat=3):
   value=O.xor(mat[i][k]for b,mat in terms if b>>j&1)
   assert value<1<<15,('uncancelled original mixed monomial',record,i,j,k)
   cells.append(value);counts['outside_original_symbolic_cells']+=1
  outs.append(cells)
 assert seen==expected and len(expected)==168
 retained=[(i,j,k)for i,j,k in product(range(8),repeat=3)if(1<<i)in A.span(W)or(1<<k)in A.span(W)]
 assert len(retained)==384
 for cells in outs:
  for i,j,k in retained:assert cells[64*i+8*j+k]==outs[0][64*i+8*j+k];counts['all_frame_retained_affine_identities']+=1
 return outs,retained

def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','certificates.json','full512.py']}
 d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['dependencies'].items():assert sha(ROOT/rel)==h,rel
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
 assert D['W_basis']==W and len(firsts)==len(lookup)==309
 target=sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert target==D['actual_tau512']
 near=json.loads((N.HERE/'data.json').read_text());norms=D['all28_actual_SEM_normalizations']
 sem={v for v in range(1,256)if A.rank(A.rows(v))==4 and A.mul(A.mat(v),A.mat(v))==A.mat(v)}
 assert len(norms)==28 and {r['point']for r in norms}==sem
 for r in norms:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==r['point']
  assert {A.lin(im,w)for w in A.span(W)}==A.radical(r['point'])
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 coords={A.lin(W,v):v for v in range(16)};maps=[]
 for r in near['actual_automorphisms12']:
  im=r['images'];assert len(im)==A.rank(im)==8 and A.lin(im,64)==64
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  wi=[coords[A.lin(im,w)]for w in W];assert wi==r['W_images_local']
  mp=[lookup[tuple(sorted(sum(A.dot(q,w)<<h for h,w in enumerate(wi))for q in f))]for f in firsts]
  assert len(set(mp))==309;maps.append(mp)
 reps=[21,161,168,187];assert d['representative_profiles']==reps
 trs=d['profile_transports18'];members=[r['profile']for r in trs]
 assert len(members)==len(set(members))==18 and sorted(members)==d['excluded_profiles18']
 assert set(members)=={mp[ix]for mp in maps for ix in reps}
 assert Counter(r['representative']for r in trs)=={21:6,161:6,168:3,187:3}
 for r in trs:assert r['representative']in reps and 0<=r['automorphism_to_representative']<12 and maps[r['automorphism_to_representative']][r['profile']]==r['representative']
 assert all(O.xor(firsts[ix])==0 for ix in members)
 previous=set()
 for name,key in [('semisimple_near5_thirteen_balanced_ten_tight_subcover18','excluded_profiles60'),('semisimple_near5_thirteen_balanced_ten_near_subcover18','excluded_profiles24'),('semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18','excluded_profiles78'),('semisimple_near5_thirteen_balanced_ten_full_output_subcover18','excluded_profiles30'),('semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18','excluded_profiles6'),('semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18','excluded_profiles63')]:
  old=json.loads((P/name/'data.json').read_text());previous.update(old[key])
 assert len(previous)==261 and not(previous&set(members))
 odd=json.loads((P/'semisimple_near5_thirteen_balanced_ten_odd_subcover18/data.json').read_text())
 oddset=set(odd['excluded_profiles30']);assert len(oddset)==30 and not(previous&oddset)and not(set(members)&oddset)
 assert previous|oddset|set(members)==set(range(309))
 sm=json.loads((P/'semisimple_minimal12_exclusion18/data.json').read_text())
 assert sm['FLAG_master_depends_on_this_closure']is False and sm['uses_global_minimum_six']is False
 assert len(sm['all84_ownSEM_live13_instances'])==84
 assert not any('SEM13'in x for edge in sm['semantic_dependency_DAG']for x in edge)
 for v in range(1,16):
  y=A.lin(W,v);assert A.rank(A.rows(y))==D['point_floors15'][v-1]and 64 in A.radical(y)
 assert A.rank(A.rows(133))==A.rank(A.rows(197))==6 and 133^197==64
 counts=Counter();all_outside,cells=outside_all(D['canonical_outside_normal_form'],counts);outside=all_outside[0]
 roundhist=Counter();allfull=[]
 def check_W(first,da,dc,node):
  rows,n,offs=N.equations(first,da,dc);kind=node['leaf'];counts[kind]+=1
  if kind=='LINEAR_TARGET':
   ids=O.hint_indices(node['hint'],256);assert O.xor(rows[j]for j in ids)==1<<n;return
  assert kind=='MINOR_CONSTANT_ONE';values=O.full_affine(rows,n,node['initial_free'],counts);m=len(node['initial_free'])
  for ri,r in enumerate(node['rounds']):
   assert r['parameters']==m;nm,at=N.indexed_minors(values,m,da,dc,offs,counts);assert r['minor_count']==nm
   if'constant_one_hint'in r:
    assert ri==len(node['rounds'])-1;ids=O.hint_indices(r['constant_one_hint'],nm);assert O.xor(at(j)for j in ids)==1;break
   eq=[];assert r['linear_consequences']
   for z in r['linear_consequences']:
    p=int(z['linear'],16);assert 0<p<1<<(m+1);ids=O.hint_indices(z['hint'],nm);assert O.xor(at(j)for j in ids)==p
    eq.append((p>>1)|((p&1)<<m));counts['W_derived_affine_rows']+=1
   sub=O.full_affine(eq,m,r['remaining_free'],counts);assert len(r['remaining_free'])<m
   values=[compose(v,sub)for v in values];m=len(r['remaining_free'])
  else:raise AssertionError('incomplete W contradiction')
 def check_full(ix,first,da,dc,cert,frame=None):
  rows,n,offs=N.equations(first,da,dc);values=O.full_affine(rows,n,cert['initial_free'],counts);nf=len(cert['initial_free']);m=nf+66
  ann=D['canonical_outside_normal_form']['AnnW_basis']
  bs=[[((A.lin(W,q)>>j)&1)^sum(1<<(nf+4*t+r+1)for r,b in enumerate(ann)if b>>j&1)for j in range(8)]for t,q in enumerate(first)]
  source_outside=outside if frame is None else all_outside[frame]
  local_cells=cells if frame is None else list(product(range(8),repeat=3))
  ncells=len(local_cells)
  outs=[compose(v,[1<<(nf+52+j+1)for j in range(14)])for v in source_outside]
  xi=[]
  for off,aa,cc in zip(offs,da,dc):
   xi.append([O.xor(values[off+len(cc)*u+v]for u,a in enumerate(aa)for v,c in enumerate(cc)if a>>i&1 and c>>k&1)for i,k in product(range(8),repeat=2)])
  for ri,r in enumerate(cert['rounds']):
   assert r['parameters']==m;nm,minor=N.indexed_minors(values,m,da,dc,offs,counts);total=nm+ncells;assert r['polynomial_count']==total
   cache={};pc={}
   def mult(a,b):
    key=min(a,b),max(a,b)
    if key not in pc:pc[key]=O.bool_product(*key,m)
    return pc[key]
   def at(idx):
    if idx<nm:return minor(idx)
    if idx not in cache:
     i,j,k=local_cells[idx-nm];rr=64*i+8*j+k
     cache[idx]=outs[rr]^((target>>rr)&1)^O.xor(mult(bs[t][j],xi[t][8*i+k])for t in range(13));counts['full_tensor_polynomials_rebuilt']+=1
    return cache[idx]
   # Rebuild every retained physical equation at every affine round, including
   # equations not referenced by a final sparse XOR certificate.
   for j in range(nm,total):at(j)
   counts['full_polynomial_rounds']+=1
   if'constant_one_hint'in r:
    assert ri==len(cert['rounds'])-1;ids=O.hint_indices(r['constant_one_hint'],total);assert O.xor(at(j)for j in ids)==1;counts['full_constant_one']+=1;break
   eq=[];assert r['linear_consequences']
   for z in r['linear_consequences']:
    p=int(z['linear'],16);assert 0<p<1<<(m+1);ids=O.hint_indices(z['hint'],total);assert O.xor(at(j)for j in ids)==p
    eq.append((p>>1)|((p&1)<<m));counts['full_derived_affine_rows']+=1
   sub=O.full_affine(eq,m,r['remaining_free'],counts);assert len(r['remaining_free'])<m
   values=[compose(v,sub)for v in values];bs=[[compose(v,sub)for v in f]for f in bs];outs=[compose(v,sub)for v in outs];xi=[[compose(v,sub)for v in mat]for mat in xi];m=len(r['remaining_free'])
  else:raise AssertionError('incomplete full-output contradiction')
  roundhist[len(cert['rounds'])]+=1
  if frame is None:allfull.append(ix)
  else:counts['full512_frames_checked']+=1
 def constraints(first):
  weights={v:sum(A.dot(q,v)for q in first)for v in range(1,16)};out=[]
  for v in range(1,16):
   rho=A.rank(A.rows(A.lin(W,v)))
   if weights[v]==rho+1:out.append(('NEAR_REGULAR'if rho==6 else'NEAR_RANK4',v))
  for v in range(1,16):
   if A.rank(A.rows(A.lin(W,v)))==4 and weights[v]in(6,7):out.append(('RANK4_SIX'if weights[v]==6 else'RANK4_SEVEN',v))
  return out
 def children(first,aa,cc,kind,v):
  ann,lines,planes=uppers(v);ax=frozenset(c for c in range(256)if not A.dot(c,64))
  if kind=='NEAR_REGULAR':us=[(ann,ax),(ax,ann)]
  elif kind=='NEAR_RANK4':us=[(ann,line)for line in lines]+[(line,ann)for line in lines]
  elif kind=='RANK4_SIX':us=list(product(lines,repeat=2))
  else:
   assert kind=='RANK4_SEVEN';us=list(product(lines,planes))+[(plane,line)for line,plane in product(lines,planes)]
  assert len(us)=={'NEAR_REGULAR':2,'NEAR_RANK4':14,'RANK4_SIX':49,'RANK4_SEVEN':98}[kind]
  result=[]
  for au,cu in us:
   ad=list(aa);cd=list(cc)
   for j,q in enumerate(first):
    if A.dot(q,v):ad[j]=intersection(aa[j],au);cd[j]=intersection(cc[j],cu)
   result.append((tuple(ad),tuple(cd)))
  return result
 def check_dag(ix,record):
  first=firsts[ix];cons=constraints(first);nodes=record['nodes'];root=record['root'];contexts={}
  assert record['constraints']==[list(z)for z in cons]
  assert all(k=='RANK4_SIX'for k,v in cons)
  expected_nodes={21:15436,161:3606,168:36893,187:3655}
  assert len(nodes)==expected_nodes[ix]and type(root)is int and 0<=root<len(nodes)
  def visit(nid,aa,cc,left):
   assert type(nid)is int and 0<=nid<len(nodes);key=aa,cc,left
   if nid in contexts:assert contexts[nid]==key;counts['duplicate_full_context_reuses']+=1;return
   contexts[nid]=key;node=nodes[nid];counts['unique_DAG_nodes']+=1
   if'split_constraint_index'in node:
    j=node['split_constraint_index'];assert type(j)is int and j in left and node['constraint']==list(cons[j])
    full=children(first,aa,cc,*cons[j]);unique=[];lookup={};choice_map=[]
    for pair in full:
     if pair not in lookup:lookup[pair]=len(unique);unique.append(pair)
     choice_map.append(lookup[pair])
    assert node['all_choice_to_unique_child']==choice_map and len(node['unique_children'])==len(unique)
    counts['complete_'+cons[j][0]+'_splits']+=1;counts['original_domain_choices']+=len(full)
    remaining=tuple(k for k in left if k!=j)
    for child,(ad,cd)in zip(node['unique_children'],unique):
     assert type(child)is int and 0<=child<nid;visit(child,ad,cd,remaining)
    return
   assert not any(k.startswith('split_')for k in node)
   kind=node['leaf']
   if kind=='UPPER_DOMAIN_LIVE_CAP':
    mode,v=node['mode'],node['radical_local'];assert mode in(0,1)and 1<=v<16
    y=A.lin(W,v);assert A.rank(A.rows(y))==4;rad=A.radical(y)
    mm=A.mat(y);flag=not any(A.mul(mm,mm));assert flag==(v in D['FLAG_locals'])
    cap=sum(any(A.dot(c,w)for c in bs for w in rad)for bs in(aa if mode==0 else cc))
    floor=9 if flag else 8
    assert node['maximum_inside_live']==cap<floor==node['necessary_inside_live'];counts[kind]+=1;return
   if kind=='UPPER_DOMAIN_REGULAR_POINT_CAP':
    mode=node['mode'];assert mode in(0,1)and node['physical_input']==133
    cap=sum(any(A.dot(c,133)for c in bs)for bs in(aa if mode==0 else cc))
    assert node['maximum_inside_weight']==cap<node['necessary_inside_weight']==9;counts[kind]+=1;return
   if kind=='FULL384_CONSTANT_ONE':counts['full_output_terminal_domains']+=1;check_full(ix,first,aa,cc,node['certificate']);return
   if kind=='FULL512_ALL_FRAMES':
    assert ix==161 and len(node['frames'])==168
    counts['full512_terminal_domains']+=1
    for frame,cert in enumerate(node['frames']):check_full(ix,first,aa,cc,cert,frame)
    return
   assert kind in('LINEAR_TARGET','MINOR_CONSTANT_ONE');check_W(first,aa,cc,node)
  ds=tuple(map(tuple,T.system(first)[2]));visit(root,ds,ds,tuple(range(len(cons))))
  assert len(contexts)==len(nodes)
 certs=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in certs]==reps
 for r in certs:
  check_dag(r['profile'],r)
  print(json.dumps({'independently_checked_profile':r['profile'],'seconds':time.monotonic()-st}),flush=True)
 assert counts['unique_DAG_nodes']==59590 and counts['original_domain_choices']==72618
 assert counts['complete_RANK4_SIX_splits']==1482
 assert not any(counts['complete_'+k+'_splits']for k in ['NEAR_REGULAR','NEAR_RANK4','RANK4_SEVEN'])
 assert counts['LINEAR_TARGET']==12691 and counts['MINOR_CONSTANT_ONE']==41242
 assert counts['UPPER_DOMAIN_LIVE_CAP']==3754 and counts['UPPER_DOMAIN_REGULAR_POINT_CAP']==84
 assert counts['full_output_terminal_domains']==336
 assert counts['full512_terminal_domains']==1 and counts['full512_frames_checked']==168
 assert counts['full_constant_one']==504
 assert Counter(allfull)=={21:104,161:232}
 O.primitive_check()
 for name,h in keep.items():assert sha(HERE/name)==h
 out={'status':'INDEPENDENT_HARD18_BALANCED_DOMAIN_COVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'separate_arithmetic_helper_sha256':sha(HELP),'counts':dict(counts),'full_round_histogram':dict(roundhist),'full384_terminal_counts_by_profile':dict(Counter(allfull)),'new_actual_profile_orbits':18,'prior_disjoint_profiles':291,'combined_actual_profile_set':309,'remaining_profiles':0,'all_original49_domain_choices_checked':True,'every_reused_node_has_same_full_domains_and_remaining_constraints':True,'all_children_strictly_backward_and_all_nodes_reachable':True,'complete_affine_free_coordinate_converses':True,'every_full512_equation_rebuilt_for_every_frame_and_round':True,'all168_original_frames_and52_middle_lifts14_outside_bits_retained':True,'explicit_acyclic_SEM12_FLAG_masters_and_REG_inside9_dependencies':True,'zero_and_repeated_factors_retained':True,'subject_or_generic_verifiers_imported':False,'binary_polynomial_scope_only':True,'frozen_primary_math_files_unchanged':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

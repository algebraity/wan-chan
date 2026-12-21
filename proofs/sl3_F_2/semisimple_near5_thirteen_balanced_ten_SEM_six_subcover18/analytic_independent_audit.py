"""Independent SEM-six covers: actual matrices, low-pivot affine converses,
rectangular Boolean minors and frame-independent full-output equations.
This module never imports either subject verifier or trusts its cover traversal.
"""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
HELP=P/'semisimple_near5_thirteen_balanced_ten_full_output_subcover18/independent_audit.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(HELP)=='46df58aca615587be4ea550bd0b054a56b60bedc3bb7ae33b5c4a9ac51195560'
s=importlib.util.spec_from_file_location('separate_full_output_arithmetic',HELP)
H=importlib.util.module_from_spec(s);s.loader.exec_module(H)
N=H.N;A=H.A;O=H.O;T=H.T;W=[1,4,64,128];compose=H.compose
PACKETS={
 '22':('semisimple_near5_thirteen_balanced_ten_profile22_SEM_six18',
 'e669fed53e7842e0bb94f0bfaa3a03ce1da3af6591cf87c36cf612c8cfdb80f2',
 'a15d33a2cb72e7a24bd77fd6bc2bf483f0ab6a1bb042a0c00f59e6d1cd1ba284',
 'a89a44f6309a8dcc684677653413dda506b4518fa694ee5ed608538ef254e46b'),
 '63':('semisimple_near5_thirteen_balanced_ten_SEM_six_subcover18',
 '0cba4bc3f16dfd17f220bd4ae9f30b1289b53f9e638831b42a73e0f852c1e69e',
 '035fea46cdfb5ac1ce1160cab9f451e3983cd976776697fca4c30835cfef707d',
 'c5b57bf14899b73b0bdee01d1379b04f98503da4b8ed3b0267ebdd7d97ab4a17')}
def main(which):
 st=time.monotonic();name,dh,vh,ch=PACKETS[which];subject=P/name
 assert sha(subject/'data.json')==dh and sha(subject/'verify.py')==vh and sha(subject/'certificates.json')==ch
 keep={n:sha(subject/n)for n in ['data.json','verify.py','certificates.json','verification.json']}
 d=json.loads((subject/'data.json').read_text())
 for rel,h in d['dependencies'].items():assert sha(ROOT/rel)==h,rel
 smpath=P/'semisimple_minimal12_exclusion18'
 assert sha(smpath/'data.json')=='025f19b00b5b435b6971731a37b054c4b029d7df14f17a0a60a13a1c7edc9945'
 assert sha(smpath/'verify.py')=='77e204306c1af908e3ca1035d2dfb9b2da06bfa71440bd8b4a2babfd967df389'
 sm=json.loads((smpath/'data.json').read_text())
 assert sm['FLAG_master_depends_on_this_closure'] is False and sm['uses_global_minimum_six'] is False
 assert len(sm['all84_ownSEM_live13_instances'])==84
 assert all('SEM13'not in x for edge in sm['semantic_dependency_DAG']for x in edge)
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text())
 near=json.loads((N.HERE/'data.json').read_text());firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
 assert D['W_basis']==W and len(firsts)==len(lookup)==309
 target=sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert target==D['actual_tau512']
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
  mp=[lookup[tuple(sorted(sum(A.dot(q,w)<<h for h,w in enumerate(wi))for q in f))]for f in firsts]
  assert len(set(mp))==309;maps.append(mp)
 assert len(maps)==12
 reps=[22]if which=='22'else[12,18,19,33,146,151]
 assert d.get('representative_profiles',[d.get('representative_profile')])==reps
 trs=d['profile_transports6'if which=='22'else'profile_transports63']
 members=[r['profile']for r in trs];expected_size=6 if which=='22' else 63
 assert len(members)==len(set(members))==expected_size
 assert sorted(members)==d['excluded_profiles6'if which=='22'else'excluded_profiles63']
 assert set(members)=={mp[ix]for mp in maps for ix in reps}
 for r in trs:assert r['representative']in reps and 0<=r['automorphism_to_representative']<12 and maps[r['automorphism_to_representative']][r['profile']]==r['representative']
 previous=set()
 for nm,key in [('semisimple_near5_thirteen_balanced_ten_tight_subcover18','excluded_profiles60'),('semisimple_near5_thirteen_balanced_ten_near_subcover18','excluded_profiles24'),('semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18','excluded_profiles78'),('semisimple_near5_thirteen_balanced_ten_full_output_subcover18','excluded_profiles30')]:
  previous.update(json.loads((P/nm/'data.json').read_text())[key])
 assert len(previous)==192 and not(previous&set(members))
 other=json.loads((P/PACKETS['22'if which=='63'else'63'][0]/'data.json').read_text())
 othermembers=set(other['excluded_profiles6'if which=='63'else'excluded_profiles63'])
 assert not(othermembers&set(members))and len(previous|othermembers|set(members))==261
 counts=Counter();outside,cells=H.outside_polynomials(D['canonical_outside_normal_form'],counts)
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
 def check_full(ix,first,da,dc,cert):
  rows,n,offs=N.equations(first,da,dc);values=O.full_affine(rows,n,cert['initial_free'],counts);nf=len(cert['initial_free']);m=nf+66
  ann=D['canonical_outside_normal_form']['AnnW_basis']
  bs=[[((A.lin(W,q)>>j)&1)^sum(1<<(nf+4*t+r+1)for r,b in enumerate(ann)if b>>j&1)for j in range(8)]for t,q in enumerate(first)]
  outs=[compose(v,[1<<(nf+52+j+1)for j in range(14)])for v in outside]
  xi=[]
  for off,aa,cc in zip(offs,da,dc):
   xi.append([O.xor(values[off+len(cc)*u+v]for u,a in enumerate(aa)for v,c in enumerate(cc)if a>>i&1 and c>>k&1)for i,k in product(range(8),repeat=2)])
  for ri,r in enumerate(cert['rounds']):
   assert r['parameters']==m;nm,minor=N.indexed_minors(values,m,da,dc,offs,counts);total=nm+384;assert r['polynomial_count']==total
   cache={};pc={}
   def mult(a,b):
    key=min(a,b),max(a,b)
    if key not in pc:pc[key]=O.bool_product(*key,m)
    return pc[key]
   def at(idx):
    if idx<nm:return minor(idx)
    if idx not in cache:
     i,j,k=cells[idx-nm];rr=64*i+8*j+k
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
  roundhist[len(cert['rounds'])]+=1;allfull.append(ix)
 def visit(ix,first,points,da,dc,node,stage):
  counts['tree_nodes']+=1
  key='split_rank4_six_point'if which=='22'else'split_SEM_point'
  if key in node:
   assert stage<len(points)and node[key]==points[stage]and len(node['children'])==49
   f=points[stage];v=A.lin(W,f)
   assert A.rank(A.rows(v))==4 and 64 in A.radical(v)and sum(A.dot(q,f)for q in first)==6
   assert f not in D['FLAG_locals']or which=='22'
   if which=='63':assert A.mul(A.mat(v),A.mat(v))==A.mat(v)
   ann,uppers=N.near_domains(f);assert len(uppers)==7
   whole={c for c in range(256)if not A.dot(c,64)}
   assert set(ann)=={c for c in whole if all(not A.dot(c,w)for w in A.radical(v))}
   lines={tuple(sorted(set(u)-set(ann)))for u in uppers}
   assert len(lines)==7 and all(len(u)==32 for u in uppers)
   assert all(set(u)<=whole for u in uppers)
   counts['complete_forty_nine_way_splits']+=1
   counts['FLAG_splits'if f in D['FLAG_locals']else'SEM_splits']+=1
   for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
    aa=list(da);cc=list(dc)
    for j,q in enumerate(first):
     if A.dot(q,f):
      aa[j]=N.intersection(da[j],uppers[la]);cc[j]=N.intersection(dc[j],uppers[lc])
      assert A.span(aa[j])==A.span(da[j])&set(uppers[la])
      assert A.span(cc[j])==A.span(dc[j])&set(uppers[lc])
    visit(ix,first,points,aa,cc,child,stage+1)
   return
  assert not any(k.startswith('split_')for k in node)
  if node['leaf']=='FRAME_INDEPENDENT_FULL_OUTPUT':
   assert which=='63';counts['full_output_terminal_domains']+=1;check_full(ix,first,da,dc,node['certificate'])
  else:check_W(first,da,dc,node)
 raw=json.loads((subject/'certificates.json').read_text());certs=[raw]if which=='22'else raw
 assert [r['profile']for r in certs]==reps
 for r in certs:
  ix=r['profile'];first=firsts[ix]
  points=d['all_rank4_weight6_point_order']if which=='22'else d['SEM_six_point_orders'][str(ix)]
  if which=='22':
   expected=[f for f in range(1,16)if A.rank(A.rows(A.lin(W,f)))==4 and sum(A.dot(q,f)for q in first)==6]
   assert points==expected==r['all_rank4_weight6_point_order']
   assert first==d['selected_first_covectors13']
   records=[]
   for f in points:
    v=A.lin(W,f);mm=A.mat(v)
    records.append({'local':f,'physical':v,'FLAG':not any(A.mul(mm,mm)),'SEM':A.mul(mm,mm)==mm,'contraction_rank':A.rank(A.rows(v)),'selected_weight':sum(A.dot(q,f)for q in first)})
   assert records==d['physical_rank4_six_records']
  ds=T.system(first)[2]
  visit(ix,first,points,ds,ds,r['root'],0)
 if which=='22':
  assert counts['tree_nodes']==1471 and counts['complete_forty_nine_way_splits']==30 and counts['MINOR_CONSTANT_ONE']==1441
  assert counts['LINEAR_TARGET']==counts['full_output_terminal_domains']==0
 else:
  assert counts['tree_nodes']==4367 and counts['complete_forty_nine_way_splits']==89 and counts['LINEAR_TARGET']==2235 and counts['MINOR_CONSTANT_ONE']==1971
  assert counts['full_output_terminal_domains']==counts['full_constant_one']==72
  assert counts['full_derived_affine_rows']==664 and counts['full_polynomial_rounds']==120
 O.primitive_check()
 for n,h in keep.items():assert sha(subject/n)==h
 out={'status':'ANALYTIC_INDEPENDENT_SEM_SIX_COVER_PASS','subject':name,'data_sha256':dh,'primary_source_sha256':vh,'certificates_sha256':ch,'independent_source_sha256':sha(Path(__file__)),'separate_arithmetic_helper_sha256':sha(HELP),'counts':dict(counts),'full_round_histogram':dict(roundhist),'full_terminal_counts_by_profile':dict(Counter(allfull)),'new_profiles':expected_size,'old_disjoint_profiles':192,'combined_disjoint_excluded_profiles':261,'remaining_profiles_open_before_new_odd_covers':48,'all28_actual_normalizations_and_all12_actual_stabilizers_checked':True,'all_full_affine_preimages_and_free_coordinate_converses_checked':True,'all_selected_middle_lifts52_and_all_outside_shared_bits14_retained':True,'all168_outside_frames_symbolically_checked':True,'analytic_SEM12_dependency_explicit_and_acyclic':True,'zeros_and_repeated_full_factors_retained':True,'Boolean_polynomial_scope_only':True,'primary_source_data_certificates_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'complete_balanced_case_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (subject/'analytic_independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':
 ap=argparse.ArgumentParser();ap.add_argument('subject',choices=PACKETS);main(ap.parse_args().subject)

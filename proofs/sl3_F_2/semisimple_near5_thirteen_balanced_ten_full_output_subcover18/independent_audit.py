"""Independent full-output/frame cancellation and complete static tree replay."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='ebf4943e4f093f99aa1b63ed53f9a71f28aa2b5707d76ec9f7e56402d2da52de'
SOURCE='aa17836664b5641c68b218cb5fa263574d27ed864d165e5b9d2ece288b3a2f07'
CERT='32debaa02564c20c7c8e87553fd1432784ed765c56612d68fb7facfd030ad884'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
HELP=P/'semisimple_near5_thirteen_balanced_ten_near_subcover18/independent_audit.py'
assert sha(HELP)=='7f19c4807a799057518838cc1f93421f9ad85d4f1cd3674789e1636894d1d4a4'
s=importlib.util.spec_from_file_location('independent_full_output_rectangles',HELP)
N=importlib.util.module_from_spec(s);s.loader.exec_module(N)
A=N.A;O=N.O;T=N.T;W=[1,4,64,128];REPS=[24,25,142,143]
def compose(v,sub):return(v&1)^O.xor(sub[j]for j in O.bit_indices(v>>1))
def outside_polynomials(normal,counts):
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
 return outs[0],retained
def main():
 st=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','certificates.json','verification.json']}
 d=json.loads((HERE/'data.json').read_text());near=json.loads((HELP.parent/'data.json').read_text());tight=json.loads((T.HERE/'data.json').read_text());flag=json.loads((P/'semisimple_near5_thirteen_balanced_ten_FLAG_six_subcover18/data.json').read_text())
 for packet in(d,near,tight,flag):
  for rel,h in packet['dependencies'].items():assert sha(ROOT/rel)==h
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());firsts=D['selected_profiles309'];lookup={tuple(f):i for i,f in enumerate(firsts)}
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
  mp=[lookup[tuple(sorted(sum(A.dot(q,w)<<h for h,w in enumerate(wi))for q in f))]for f in firsts];assert len(set(mp))==309;maps.append(mp)
 assert len(maps)==12 and d['representative_profiles']==REPS
 transports=d['profile_transports30'];members=[r['profile']for r in transports]
 assert len(members)==len(set(members))==30 and sorted(members)==d['excluded_profiles30']
 for r in transports:assert r['representative']in REPS and 0<=r['automorphism_to_representative']<12 and maps[r['automorphism_to_representative']][r['profile']]==r['representative']
 assert Counter(r['representative']for r in transports)=={24:12,25:6,142:6,143:6}
 previous=set(tight['excluded_profiles60'])|set(near['excluded_profiles24'])|set(flag['excluded_profiles78']);assert len(previous)==162 and not(previous&set(members))
 remaining=set(range(309))-previous-set(members);assert len(remaining)==117
 counts=Counter();outside,cells=outside_polynomials(D['canonical_outside_normal_form'],counts)
 assert all(A.dot(a,b)==int(i==j)for i,a in enumerate(W)for j,b in enumerate(W))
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
 def visit(ix,first,flags,da,dc,node,stage):
  counts['tree_nodes']+=1
  if'split_FLAG_point'in node:
   assert stage<len(flags)and node['split_FLAG_point']==flags[stage]and len(node['children'])==49
   f=flags[stage];ann,uppers=N.near_domains(f);assert len(uppers)==7
   counts['complete_forty_nine_way_splits']+=1
   for child,(la,lc)in zip(node['children'],product(range(7),repeat=2)):
    aa=list(da);cc=list(dc)
    for j,q in enumerate(first):
     if A.dot(q,f):aa[j]=N.intersection(da[j],uppers[la]);cc[j]=N.intersection(dc[j],uppers[lc])
    visit(ix,first,flags,aa,cc,child,stage+1)
  elif node['leaf']=='FULL_OUTPUT_FRAME_INDEPENDENT':
   assert stage==len(flags);counts['full_output_terminal_domains']+=1;check_full(ix,first,da,dc,node['certificate'])
  else:assert'split_point'not in node;check_W(first,da,dc,node)
 certs=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in certs]==REPS
 for r in certs:
  ix=r['profile'];first=firsts[ix];flags=[f for f in D['FLAG_locals']if sum(A.dot(q,f)for q in first)==6];assert flags==r['FLAG_six_points']
  for f in flags:
   y=A.lin(W,f);assert not any(A.mul(A.mat(y),A.mat(y)))and A.rank(A.rows(y))==4 and 64 in A.radical(y)
  ds=T.system(first)[2];visit(ix,first,flags,ds,ds,r['root'],0)
 assert counts['tree_nodes']==935 and counts['complete_forty_nine_way_splits']==19 and counts['MINOR_CONSTANT_ONE']==733 and counts['LINEAR_TARGET']==165
 assert counts['full_output_terminal_domains']==counts['full_constant_one']==18 and counts['full_polynomial_rounds']==41 and counts['full_derived_affine_rows']==385
 assert Counter(allfull)=={24:1,25:1,142:7,143:9}
 O.primitive_check()
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_FULL_OUTPUT30_BALANCED_SEM13_SUBCOVER_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'independent_rectangular_source_sha256':sha(HELP),'actual_SEM_normalizations':28,'SEM_transport_cells':14336,'actual_stabilizer_maps':12,'stabilizer_tensor_cells':6144,'new_disjoint_profiles':30,'all_disjoint_profiles_excluded':192,'remaining_profiles_open':117,'outside_frames_complete':168,'outside_full_shared_parameters':14,'full_middle_lift_parameters':52,'retained_full_tensor_cells':384,'symbolic_original_outside_mixed_terms_cancel':True,'all384_outside_affine_polynomials_identical_all168_frames':True,'complete_tree_and_polynomial_counts':dict(counts),'full_output_round_histogram':dict(roundhist),'full_terminal_domain_counts_by_representative':dict(Counter(allfull)),'all_full_affine_preimages_and_free_coordinate_converses_checked':True,'all_full_factors_zeros_repeats_retained':True,'binary_polynomial_scope_only':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'complete_balanced_case_excluded':False,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

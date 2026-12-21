"""Independent sole hard161 full512 all168-frame leaf.
No subject primary verifier/layout/substitution routine is imported.
The complete other hard DAG is reviewed separately by Agent4.
"""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
import importlib.util,json,hashlib,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='4614c938e17473199a4e8737af5a64b6edc26c3bca82d138c568c052457bb8b9'
SOURCE='3d389c06dc564fcc540a724baba9f109f786eac076c1590147a331a932b65e18'
CERT='ef68e2920dea66de9fb49fb72af38fde507afd6958763ab81b8ca451beaa37d9'
FULL='5d4f21e7da791dbe2da72bb1924be205ecf6bb8cc92f264d5dbb9bc29a73ef40'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
HELP=P/'semisimple_near5_thirteen_balanced_ten_odd_subcover18/analytic_independent_audit.py'
assert sha(HELP)=='614a9a13238b6055167f80afd87b954ad65810c884a16fdc8e8664eb784115a3'
s=importlib.util.spec_from_file_location('independent_full_context_arithmetic',HELP)
I=importlib.util.module_from_spec(s);s.loader.exec_module(I)
A=I.A;N=I.N;T=I.T;O=I.O;H=I.H;W=I.W;compose=I.compose
def all_outside_polynomials(normal,counts):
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
 st=time.monotonic()
 assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE and sha(HERE/'certificates.json')==CERT and sha(HERE/'full512.py')==FULL
 keep={n:sha(HERE/n)for n in['data.json','verify.py','certificates.json','full512.py']}
 data=json.loads((HERE/'data.json').read_text())
 for rel,h in data['dependencies'].items():assert sha(ROOT/rel)==h,rel
 D=json.loads((P/'semisimple_near5_thirteen_ten_completion_query18/input.json').read_text());first=D['selected_profiles309'][161]
 target=sum(A.tr(1<<i,1<<j,1<<k)<<(64*i+8*j+k)for i,j,k in product(range(8),repeat=3));assert target==D['actual_tau512']
 certs=json.loads((HERE/'certificates.json').read_text());assert[r['profile']for r in certs]==[21,161,168,187]
 extras=[(r['profile'],i)for r in certs for i,n in enumerate(r['nodes'])if n.get('leaf')=='FULL512_ALL_FRAMES']
 assert extras==[(161,758)]
 record=next(r for r in certs if r['profile']==161);nodes=record['nodes'];targetnode=758
 cons=[('RANK4_SIX',v)for v in range(1,16)if A.rank(A.rows(A.lin(W,v)))==4 and sum(A.dot(q,v)for q in first)==6]
 assert record['constraints']==[list(z)for z in cons]
 contains=[False]*len(nodes)
 for i,n in enumerate(nodes):
  if i==targetnode:contains[i]=True
  elif 'unique_children'in n:
   assert all(type(j)is int and 0<=j<i for j in n['unique_children'])
   contains[i]=any(contains[j]for j in n['unique_children'])
 assert contains[record['root']]
 da=dc=tuple(map(tuple,T.system(first)[2]));nid=record['root'];left=tuple(range(len(cons)));path=[]
 while nid!=targetnode:
  node=nodes[nid];j=node['split_constraint_index'];assert j in left and node['constraint']==list(cons[j]);kind,v=cons[j]
  ann,lines,planes=I.uppers(v);assert len(lines)==7
  pairs=[]
  for au,cu in product(lines,repeat=2):
   aa=list(da);cc=list(dc)
   for t,q in enumerate(first):
    if A.dot(q,v):aa[t]=I.intersection(da[t],au);cc[t]=I.intersection(dc[t],cu)
   pairs.append((tuple(aa),tuple(cc)))
  unique=[];lookup={};mapping=[]
  for pair in pairs:
   if pair not in lookup:lookup[pair]=len(unique);unique.append(pair)
   mapping.append(lookup[pair])
  assert node['all_choice_to_unique_child']==mapping and len(node['unique_children'])==len(unique)
  branch=next(i for i,ch in enumerate(node['unique_children'])if contains[ch]);child=node['unique_children'][branch]
  path.append({'node':nid,'constraint_index':j,'physical_input':A.lin(W,v),'unique_child_index':branch,'child_node':child})
  da,dc=unique[branch];nid=child;left=tuple(k for k in left if k!=j)
 leaf=nodes[nid];assert leaf['leaf']=='FULL512_ALL_FRAMES'and len(leaf['frames'])==168
 context={'profile':161,'node':nid,'A_full_bases':da,'C_full_bases':dc,'remaining_constraints':left}
 contextsha=hashlib.sha256(json.dumps(context,separators=(',',':')).encode()).hexdigest()
 counts=Counter();outside,cells=all_outside_polynomials(D['canonical_outside_normal_form'],counts)
 assert len(outside)==168 and len({tuple(out)for out in outside})==168
 rows,n,offs=N.equations(first,da,dc);roundhist=Counter()
 for frame,cert in enumerate(leaf['frames']):
  values=O.full_affine(rows,n,cert['initial_free'],counts);nf=len(cert['initial_free']);m=nf+66
  ann=D['canonical_outside_normal_form']['AnnW_basis']
  bs=[[((A.lin(W,q)>>j)&1)^sum(1<<(nf+4*t+r+1)for r,b in enumerate(ann)if b>>j&1)for j in range(8)]for t,q in enumerate(first)]
  outs=[compose(v,[1<<(nf+52+j+1)for j in range(14)])for v in outside[frame]]
  xi=[]
  for off,aa,cc in zip(offs,da,dc):
   xi.append([O.xor(values[off+len(cc)*u+v]for u,a in enumerate(aa)for v,c in enumerate(cc)if a>>i&1 and c>>k&1)for i,k in product(range(8),repeat=2)])
  for ri,r in enumerate(cert['rounds']):
   assert r['parameters']==m;nm,minor=N.indexed_minors(values,m,da,dc,offs,counts);total=nm+512;assert r['polynomial_count']==total
   cache={};pc={}
   def mult(a,b):
    key=min(a,b),max(a,b)
    if key not in pc:pc[key]=O.bool_product(*key,m)
    return pc[key]
   def at(idx):
    if idx<nm:return minor(idx)
    if idx not in cache:
     rr=idx-nm;i,j,k=rr//64,(rr//8)%8,rr%8
     cache[idx]=outs[rr]^((target>>rr)&1)^O.xor(mult(bs[t][j],xi[t][8*i+k])for t in range(13));counts['full512_equations_rebuilt']+=1
    return cache[idx]
   for i in range(nm,total):at(i)
   counts['full512_rounds']+=1
   if 'constant_one_hint'in r:
    assert ri==len(cert['rounds'])-1;ids=O.hint_indices(r['constant_one_hint'],total);assert O.xor(at(j)for j in ids)==1
    counts['frames_constant_one']+=1;break
   eq=[];assert r['linear_consequences']
   for z in r['linear_consequences']:
    poly=int(z['linear'],16);assert 0<poly<1<<(m+1);ids=O.hint_indices(z['hint'],total);assert O.xor(at(j)for j in ids)==poly
    eq.append((poly>>1)|((poly&1)<<m));counts['full512_derived_affine_rows']+=1
   sub=O.full_affine(eq,m,r['remaining_free'],counts);assert len(r['remaining_free'])<m
   values=[compose(v,sub)for v in values];bs=[[compose(v,sub)for v in row]for row in bs];outs=[compose(v,sub)for v in outs];xi=[[compose(v,sub)for v in row]for row in xi];m=len(r['remaining_free'])
  else:raise AssertionError('unfinished full512 frame')
  roundhist[len(cert['rounds'])]+=1
 assert counts['frames_constant_one']==168 and counts['full512_rounds']==330 and counts['full512_derived_affine_rows']==4455
 O.primitive_check()
 for name,h in keep.items():assert sha(HERE/name)==h
 out={'status':'ANALYTIC_INDEPENDENT_HARD161_ALL168_FULL512_LEAF_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'full512_source_sha256':FULL,'certificates_sha256':CERT,'independent_source_sha256':sha(Path(__file__)),'independent_helper_sha256':sha(HELP),'profile':161,'sole_full512_terminal_node':758,'full_domain_context':context,'full_domain_context_sha256':contextsha,'independently_recovered_path':path,'all168_original_frames_retained_separately':True,'all168_outside_full512_affine_polynomials_pairwise_distinct':True,'full_target_cells_per_round':512,'all52_original_middle_lift_bits_and14_shared_outside_bits_retained':True,'complete_affine_free_coordinate_converses':True,'counts':dict(counts),'round_histogram':dict(roundhist),'all_bounded_unique_polynomial_XOR_hints_checked':True,'Boolean_F2_scope_only':True,'zero_and_repeated_original_factors_retained':True,'frozen_subject_math_files_unchanged':True,'other_hard_DAG_contexts_and_leaves_reviewed_separately':True,'global_certified_interval':[18,19],'formal_pending':True,'solver_calls':0,'seconds':time.monotonic()-st}
 (HERE/'analytic_full512_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

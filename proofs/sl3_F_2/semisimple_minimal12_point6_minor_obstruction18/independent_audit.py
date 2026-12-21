"""Agent4 complete static audit, independent affine solver and Boolean monomial layout."""
from pathlib import Path
from itertools import product,combinations
from collections import Counter
from functools import lru_cache
import importlib.util,json,hashlib,time,argparse
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='4a48a319b381d657cd8c77ddf3ab4157c3feb7c5b838c8998731a9b805932f71'
INPUT='b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44'
HELPER=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
HP='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
s=importlib.util.spec_from_file_location('packed_actual',HELPER);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def bit_indices(x):
 while x:
  b=x&-x;yield b.bit_length()-1;x-=b
def xor(xs):
 z=0
 for x in xs:z^=x
 return z
def linear_rank(vs):
 piv={}
 for v in vs:
  while v:
   p=v.bit_length()-1
   if p in piv:v^=piv[p]
   else:piv[p]=v;break
 return len(piv)
def pins():
 assert sha(HERE/'data.json')==DATA and sha(HELPER)==HP
 d=json.loads((HERE/'data.json').read_text())
 for n,h in d['frozen_files'].items():assert sha(HERE/n)==h
 for n,h in d['dependencies'].items():assert sha(ROOT/n)==h
 qpath=P/'semisimple_minimal12_six_completion_query18/input.json';assert sha(qpath)==INPUT
 q=json.loads(qpath.read_text())
 for n,h in q['dependencies'].items():assert sha(ROOT/n)==h
 return d,q
def hint_indices(h,n):
 if isinstance(h,list):
  assert h and all(type(v)is int and 0<=v<n for v in h)and len(set(h))==len(h)
  return h
 assert isinstance(h,str)and h.startswith('0x')
 mask=int(h,16);assert mask>0 and mask.bit_length()<=n
 return list(bit_indices(mask))

def full_affine(rows,n,free,stats):
 """Prescribed free coordinates; eliminate LOWEST unknown pivot and solve backwards.
 This differs from the primary highest-pivot parameterization, but reconstructs
 its unique preimage in the supplied literal free coordinates and proves converse.
 """
 assert free==sorted(set(free))and all(type(i)is int and 0<=i<n for i in free)
 mask=(1<<n)-1;unknown=mask^sum(1<<i for i in free);piv={};hs={}
 for i,original in enumerate(rows):
  assert 0<=original<1<<(n+1);r=original;h=1<<i
  while r&unknown:
   p=((r&unknown)&-(r&unknown)).bit_length()-1
   if p in piv:r^=piv[p];h^=hs[p]
   else:piv[p]=r;hs[p]=h;break
  else:assert r==0,('unaccounted affine free constraint',r,n,len(free))
 assert len(piv)==n-len(free)
 values=[0]*n
 for j,i in enumerate(free):values[i]=1<<(j+1)
 for p in sorted(piv,reverse=True):
  r=piv[p];assert xor(rows[i]for i in bit_indices(hs[p]))==r
  assert (r&unknown)&((1<<p)-1)==0 and r>>p&1
  values[p]=((r>>n)&1)^xor(values[j]for j in bit_indices((r&mask)^(1<<p)))
 for r in rows:assert xor(values[j]for j in bit_indices(r&mask))==r>>n
 assert all(values[i]==1<<(j+1)for j,i in enumerate(free))
 stats['affine_preimages']+=1;stats['derived_pivot_rows_checked']+=len(piv);stats['all_original_affine_rows_checked']+=len(rows)
 return values

def bool_product(a,b,n):
 """Different monomial encoding: mixed x_i*x_j occupies a rectangular row i*n+j.
 Constants/linears keep bits0..n; squares reduce only here via x_i*x_i=x_i.
 """
 aa,bb=a>>1,b>>1
 z=(a&b&1)^((((aa if b&1 else 0)^(bb if a&1 else 0)^(aa&bb)))<<1)
 for i in bit_indices(aa):z^=(bb&(-1<<(i+1)))<<(n+1+i*n)
 for i in bit_indices(bb):z^=(aa&(-1<<(i+1)))<<(n+1+i*n)
 return z
PAIRS=list(combinations(range(5),2))
def minor_provider(values,n,stats):
 cache={};products={}
 def mul(a,b):
  key=(min(a,b),max(a,b))
  if key not in products:products[key]=bool_product(*key,n)
  return products[key]
 def get(index):
  if index not in cache:
   t,k=divmod(index,100);ri,ci=divmod(k,10);i,j=PAIRS[ri];u,v=PAIRS[ci];off=25*t
   cache[index]=mul(values[off+5*i+u],values[off+5*j+v])^mul(values[off+5*i+v],values[off+5*j+u]);stats['distinct_raw_minors_rebuilt']+=1
  return cache[index]
 return get

def spaces(q,case):
 rep,ai,ci=case;assert 0<=rep<40 and 0<=ai<27 and 0<=ci<27
 pair=q['coupled_line_opposite_span_choices27'];a,c=pair[ai],pair[ci];first=q['representatives40'][rep]['first_W12']
 N=[2,8,16,32];W=[1,4,64,128];D={r['y']:r['basis']for r in q['exact_remainder_spans9']}
 bs=[(N+[A.lin(W,a['line_W4'])],N+[A.lin(W,c['line_W4'])])if z&4 else(D[c['y']],D[a['y']])for z in first]
 return first,bs,a,c
def common(q,case):
 first,bs,a,c=spaces(q,case)
 if a['y']!=c['y']:return None
 y=a['y'];W=[1,4,64,128];yc=next(v for v in range(16)if A.lin(W,v)==y)
 R=[i for i,z in enumerate(first)if not z&4]
 b=sum(A.dot(first[t],yc)<<i for i,t in enumerate(R))
 if b.bit_count()<2:return None
 return {'point':y,'selected_R_point_mask':b,'selected_R_W_xor':xor(first[t]for t in R)}
@lru_cache(maxsize=None)
def outer_columns(ab,cb):
 return [sum(((a>>i)&1)*c<<(8*i)for i in range(8))for a in ab for c in cb]
def system(q,case,diagonal):
 first,bs,_,_=spaces(q,case)
 rows=[A.tr(1<<i,[1,4,64,128][h],1<<k)<<300 for h,i,k in product(range(4),range(8),range(8))]
 j=0
 for z,(ab,cb)in zip(first,bs):
  for matrix in outer_columns(tuple(ab),tuple(cb)):
   for h in bit_indices(z):
    for bit in bit_indices(matrix):rows[64*h+bit]|=1<<j
   j+=1
 assert j==300
 if diagonal:
  cm=common(q,case);assert cm and not cm['selected_R_W_xor'];y=cm['point']
  for t,(z,(ab,cb))in enumerate(zip(first,bs)):
   if not z&4:rows.append(sum((A.dot(a,y)*A.dot(c,y))<<(25*t+5*i+k)for i,a in enumerate(ab)for k,c in enumerate(cb))|(1<<300))
  assert len(rows)==262
 return rows

def check_case(q,c,stats):
 case=c['case'];cm=common(q,case);leaf=c['leaf'];stats[leaf]+=1
 if leaf=='COMMON_POINT_XOR':assert cm==c['common']and cm['selected_R_W_xor'];return
 diagonal=bool(cm and not cm['selected_R_W_xor']);assert c['diagonal_all_six']==diagonal
 rows=system(q,case,diagonal)
 if leaf=='LINEAR_TARGET':
  inds=hint_indices(c['hint'],len(rows));assert xor(rows[i]for i in inds)==1<<300;stats['bounded_XOR_hints_checked']+=1;return
 assert leaf in('MINOR_CONSTANT_ONE','ACTIVE_LINE_ZERO')
 values=full_affine(rows,300,c['initial_free'],stats);n=len(c['initial_free'])
 for ri,r in enumerate(c['rounds']):
  assert r['parameter_count']==n;get=minor_provider(values,n,stats)
  if 'constant_one_hint'in r:
   assert ri==len(c['rounds'])-1 and leaf=='MINOR_CONSTANT_ONE'
   inds=hint_indices(r['constant_one_hint'],1200);assert xor(get(i)for i in inds)==1;stats['bounded_XOR_hints_checked']+=1;return
  ls=r['linear_consequences'];assert ls;eq=[]
  for row in ls:
   claimed=int(row['linear'],16);assert 0<claimed<1<<(n+1)
   inds=hint_indices(row['hint'],1200);assert xor(get(i)for i in inds)==claimed
   eq.append((claimed>>1)|((claimed&1)<<n));stats['bounded_XOR_hints_checked']+=1
  free=r['remaining_free'];assert len(free)<n
  sub=full_affine(eq,n,free,stats)
  values=[(v&1)^xor(sub[i]for i in bit_indices(v>>1))for v in values];n=len(free)
 assert leaf=='ACTIVE_LINE_ZERO'
 first=q['representatives40'][case[0]]['first_W12'];K=[i for i,z in enumerate(first)if z&4]
 assert len(K)==6 and c['zero_side']in('A','C')
 indices=[25*t+20+j for t in K for j in range(5)]if c['zero_side']=='A'else[25*t+5*j+4 for t in K for j in range(5)]
 assert len(set(indices))==30 and all(values[i]==0 for i in indices);stats['zero_line_entry_polynomials_checked']+=30

def geometry(d,q):
 cov=json.loads((HERE/'cover.json').read_text());reps=[tuple(r)for r in cov['all8964_representatives']]
 assert len(reps)==len(set(reps))==8964;setreps=set(reps)
 mappings=cov['all29160_case_transports'];assert len(mappings)==29160 and {tuple(r['case'])for r in mappings}==set(product(range(40),range(27),range(27)))
 pairs=[(r['line_W4'],r['y'])for r in q['coupled_line_opposite_span_choices27']];ix={p:i for i,p in enumerate(pairs)};W=[1,4,64,128]
 acts=q['actual_stabilizers12'];N=A.span([2,8,16,32]);domain={r['y']:A.span(r['basis'])for r in q['exact_remainder_spans9']}
 assert q['W_basis']==W and q['AnnW_basis']==[2,8,16,32]
 Y={y for y in A.span(W)-{0,64}if A.rank(A.rows(y))==4}
 assert len(ix)==27 and len(domain)==9 and set(domain)==Y
 coord={A.lin(W,u):u for u in range(16)}
 assert set(pairs)=={(a,y)for y in Y for a in range(1,16)if not a&4 and not A.dot(a,coord[y])}
 D=A.span([sum(A.tr(u,v,1<<i)<<i for i in range(8))for u,v in product(W,repeat=2)])
 for y,S in domain.items():assert S=={a^b for a,b in product(D,A.span(A.rows(y)))}and len(S)==32
 bases=[r['basis']for r in q['exact_remainder_spans9']]+[[2,8,16,32,A.lin(W,a)]for a in range(1,16)if not a&4]
 assert all(len(b)==A.rank(b)==5 for b in bases)
 assert all(linear_rank(outer_columns(tuple(a),tuple(c)))==25 for a,c in product(bases,repeat=2))
 for z in acts:
  im,iv=z['images'],z['inverse_images'];assert A.rank(im)==8 and A.lin(im,64)==64
  assert all(A.lin(im,A.lin(iv,1<<j))==1<<j for j in range(8))
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
  act=[sum(A.dot(A.lin(W,a),A.lin(im,w))<<i for i,w in enumerate(W))for a in range(16)]
  assert act==z['W_covector_action']and all(bool(act[a]&4)==bool(a&4)for a in range(16))
  pull=lambda v:sum(A.dot(v,w)<<i for i,w in enumerate(im))
  assert {pull(v)for v in N}==N
  for line,y in pairs:
   assert (act[line],A.lin(iv,y))in ix
   assert {pull(v)for v in A.span([2,8,16,32,A.lin(W,line)])}==A.span([2,8,16,32,A.lin(W,act[line])])
  for y,S in domain.items():assert {pull(v)for v in S}==domain[A.lin(iv,y)]
 assert all(A.tr(1<<i,1<<j,1<<k)==A.tr(1<<k,1<<j,1<<i)for i,j,k in product(range(8),repeat=3))
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 norms=q['all28_actual_SEM_normalizations'];assert len(norms)==28 and {r['point']for r in norms}==sem
 for r in norms:
  im=r['images'];assert A.rank(im)==8 and A.lin(im,64)==r['point']
  assert all(A.tr(im[i],im[j],im[k])==A.tr(1<<i,1<<j,1<<k)for i,j,k in product(range(8),repeat=3))
 count=json.loads((P/'semisimple_minimal12_rank7_count_diagnostic18/data.json').read_text())
 top=q['all268_profile_transports'];assert len(top)==268 and {tuple(r['source_counts15'])for r in top}==set(map(tuple,count['all268_conditional_codes']))
 for r in top:
  first=[a for a,n in enumerate(r['source_counts15'],1)for _ in range(n)];pm=r['whole18_term_permutation']
  assert len(pm)==18 and set(pm)==set(range(18))and pm[12:]==list(range(12,18))
  action=acts[r['actual_stabilizer_index']]['W_covector_action'];target=q['representatives40'][r['representative_index']]['first_W12']
  assert [action[first[pm[i]]]for i in range(12)]==target
 stabs=cov['all40_selected_profile_stabilizers'];assert len(stabs)==40;lookup={}
 for rep,ss in enumerate(stabs):
  first=q['representatives40'][rep]['first_W12']
  exact={i for i,z in enumerate(acts)if sorted(z['W_covector_action'][a]for a in first)==first}
  assert len(ss)==len(exact)and {r['actual_stabilizer_index']for r in ss}==exact
  for z in ss:
   ai=z['actual_stabilizer_index'];pm=z['whole18_term_permutation'];assert len(pm)==18 and set(pm)==set(range(18))and pm[12:]==list(range(12,18))
   assert [acts[ai]['W_covector_action'][first[pm[t]]]for t in range(12)]==first;lookup[rep,ai]=pm
 for z in mappings:
  rep,aa,cc=z['case'];rr,pa,pc=z['representative'];assert rr==rep and(rr,pa,pc)in setreps
  ai=z['actual_stabilizer_index'];assert(rep,ai)in lookup;act=acts[ai]
  move=lambda i:ix[act['W_covector_action'][pairs[i][0]],A.lin(act['inverse_images'],pairs[i][1])]
  target=(move(cc),move(aa))if z['swap_A_C']else(move(aa),move(cc));assert target==(pa,pc)
 # Complete common-point support proof calibration, including zeros outside its hypotheses.
 patterns=[]
 for a,c in product(range(64),repeat=2):
  if min(a.bit_count(),c.bit_count())<4:continue
  for b in range(64):
   if b.bit_count()<2:continue
   if a.bit_count()==4 and a&c:continue
   if c.bit_count()==4 and a&c:continue
   if a.bit_count()==5 and a&b:continue
   if c.bit_count()==5 and c&b:continue
   assert a==c==63;patterns.append([a,b,c])
 assert len(patterns)==57
 for a,c in product(range(32),repeat=2):
  if c and not any((a>>4&1)*(c>>j&1)for j in range(5)):assert not a>>4&1
 local=json.loads((HERE/'local_W_positive_control.json').read_text())['terms']
 assert all(sum(A.dot(a,1<<i)*A.dot(b,w)*A.dot(c,1<<k)for a,b,c in local)%2==A.tr(1<<i,w,1<<k)for i,w,k in product(range(8),W,range(8)))
 return {'actual_SEM_normalizations':28,'broad_profile_transports':268,'actual_automorphisms':12,'raw_case_maps':29160,'representatives':8964,'full_five_space_bases':16,'ordered_tensorproduct_basis_maps_checked':256,'common_point_support_patterns':57,'zero_row_nonzero_factor_truth_cases':1024,'local_positive_actual_cells':256}

def primitive_check():
 for a,b in product(range(16),repeat=2):
  terms=set()
  for i,j in product(bit_indices(a),bit_indices(b)):
   term=frozenset({i,j}-{0});terms.symmetric_difference_update({term})
  expected=0
  for term in terms:
   if not term:expected^=1
   elif len(term)==1:expected^=1<<next(iter(term))
   else:
    i,j=sorted(term);expected^=1<<(4+(i-1)*3+j-1)
  assert bool_product(a,b,3)==expected

def main():
 ap=argparse.ArgumentParser();ap.add_argument('--shard',type=int);a=ap.parse_args();st=time.monotonic();d,q=pins();primitive_check()
 cover=json.loads((HERE/'cover.json').read_text());setreps={tuple(r)for r in cover['all8964_representatives']}
 if a.shard is not None:
  i=a.shard;assert 0<=i<4;records=json.loads((HERE/f'certificates_shard{i}.json').read_text());assert records['shard']==i
  cs=records['cases'];assert [c['case']for c in cs]==cover['all8964_representatives'][i::4]
  stats=Counter()
  for j,c in enumerate(cs):
   check_case(q,c,stats)
   if (j+1)%200==0:print('INDEPENDENT_SHARD',i,'CASES',j+1,'SECONDS',round(time.monotonic()-st,2),flush=True)
  out={'status':'INDEPENDENT_SEM12_POINT6_STATIC_SHARD_PASS','shard':i,'audit_source_sha256':sha(Path(__file__)),'data_sha256':DATA,'certificates_sha256':sha(HERE/f'certificates_shard{i}.json'),'cases':len(cs),'statistics':dict(stats),'seconds':time.monotonic()-st}
  (HERE/f'independent_shard{i}.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2));return
 g=geometry(d,q);allcs=[];stats=Counter();total=0
 for i in range(4):
  r=json.loads((HERE/f'independent_shard{i}.json').read_text());assert r['status']=='INDEPENDENT_SEM12_POINT6_STATIC_SHARD_PASS'and r['shard']==i and r['data_sha256']==DATA and r['audit_source_sha256']==sha(Path(__file__))and r['certificates_sha256']==sha(HERE/f'certificates_shard{i}.json');total+=r['cases'];stats.update(r['statistics'])
  allcs+=json.loads((HERE/f'certificates_shard{i}.json').read_text())['cases']
 assert total==8964 and len(allcs)==len({tuple(c['case'])for c in allcs})==8964
 by={tuple(c['case']):c for c in allcs};assert set(by)==setreps
 leaves={k:stats[k]for k in d['certificate_leaf_counts']};assert leaves==d['certificate_leaf_counts']
 raw=dict(Counter(by[tuple(r['representative'])]['leaf']for r in cover['all29160_case_transports']));assert raw==d['raw_transported_leaf_counts']
 assert [{'case':list(k),'leaf':v['leaf'],'diagonal_all_six':v.get('diagonal_all_six',False)}for k,v in sorted(by.items())]==d['all8964_representative_leaf_records']
 out={'status':'INDEPENDENT_COMPLETE_SEM12_POINT6_STATIC_OBSTRUCTION_PASS','audit_source_sha256':sha(Path(__file__)),'data_sha256':DATA,'primary_proof_sha256':sha(HERE/'proof.py'),'primary_verifier_sha256':sha(HERE/'verify.py'),'cover_sha256':sha(HERE/'cover.json'),'geometry':g,'certificate_leaf_counts':leaves,'raw_transported_leaf_counts':raw,'statistics':dict(stats),'independent_affine_method':'lowest unknown pivots with supplied literal free coordinate unit bijection; all original and derived equations checked','independent_polynomial_method':'rectangular mixed-monomial encoding, independently checked against formal set products','all_XOR_indices_distinct_and_bounded':True,'all_full_slot_preimages_retained':True,'all_selected_extension_and_outside_factors_unrestricted':True,'requires_analytic_noFLAG5_only_in_count_cover':True,'extension_field_claim':False,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-st}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Complete six-subset cover: homogeneous squares, radicals, and affine minor hints."""
from pathlib import Path
import importlib.util,itertools,json,time,functools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
VP=ROOT/'proofs/sl3_F_2/six_low_rankone_minor_obstruction18/verify.py';s=importlib.util.spec_from_file_location('V',VP);V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C

def app(H,x):return V.xor(h for i,h in enumerate(H) if x>>i&1)
@functools.lru_cache(None)
def tensor(q,b,c):
 T=C.outer(q,b,c);return T,C.necessary(T)[0]
def minor_labels(slots):
 return [(sl['slot'],a,b,c,e) for sl in slots for a,b in itertools.combinations(range(len(sl['domain_basis'])),2) for c,e in itertools.combinations(range(len(sl['domain_basis'])),2)]
def affine_hint(slots,entries,m,ids):
 labels=minor_labels(slots);assert len(set(ids))==len(ids) and all(0<=i<len(labels) for i in ids)
 # Ordinary monomials: constant; linears; squares; distinct mixed products.
 mons=[(),*[(i,) for i in range(m)],*[(i,i) for i in range(m)],*itertools.combinations(range(m),2)];ix={v:i for i,v in enumerate(mons)}
 @functools.lru_cache(None)
 def prod(a,b):
  v=0;aa=[i for i in range(m+1) if a>>i&1];bb=[j for j in range(m+1) if b>>j&1]
  for i,j in itertools.product(aa,bb):v^=1<<ix[tuple(sorted(k-1 for k in (i,j) if k))]
  return v
 raw=0
 for i in ids:
  t,a,b,c,e=labels[i];sl=slots[t];d=len(sl['domain_basis']);M=[entries[j] for j in sl['coefficient_parameter_indices']];raw^=prod(M[a*d+c],M[b*d+e])^prod(M[a*d+e],M[b*d+c])
 # Reducing z_i^2=z_i is explicit and applies here over F2 only.
 linear=(raw>>1)&((1<<m)-1);squares=(raw>>(1+m))&((1<<m)-1);mixed=raw>>(1+2*m)
 assert raw==1 and linear==squares==mixed==0
 return len(ids),bool(linear)

def generators(slots,Q):
 GG=[];gc=[]
 for t,sl in enumerate(slots):
  ids=[]
  for a,b in itertools.product(sl['domain_basis'],repeat=2):ids.append(len(GG));T,c=tensor(Q[t],a,b);GG.append(T);gc.append(c)
  assert sl['coefficient_parameter_indices']==ids
 rows=[sum(gc[t][j]<<t for t in range(len(GG))) for j in range(1088)]
 return GG,rows

def check_case(d,Q,Y,stats):
 E=d['exceptional_six'];assert len(E)==len(set(E))==6 and set(E)<=set(Y);slots=d['slots']
 for t,sl in enumerate(slots):
  assert t==sl['slot'];H=C.span([y for y in Y if y not in E and C.dot(Q[t],y)]);assert sl['domain_basis']==C.basis([b for b in range(256) if all(not C.dot(b,y) for y in H)])
 GG,rows=generators(slots,Q);K,fs=V.check_rref(rows,d['source_rref_certificates'],len(GG));stats['source_rref_rows']+=len(d['source_rref_certificates']);last=None
 for r in d['square_rounds']:
  assert r['parameter_dimension']==len(K);P,labels,mons=V.minors(slots,K,len(GG));assert len(P)==r['minor_count'];L=r['pure_square_rows'];assert L
  for a in L:assert 0<a['coefficient_mask']<(1<<len(K)) and len(set(a['source_minor_indices']))==len(a['source_minor_indices']) and all(0<=i<len(P) for i in a['source_minor_indices']) and V.xor(P[i] for i in a['source_minor_indices'])==a['coefficient_mask']
  last=(K,L);KK,ff=V.check_rref([a['coefficient_mask'] for a in L],r['linear_rref_certificates'],len(K));K=[V.xor(k for i,k in enumerate(K) if z>>i&1) for z in KK];stats['raw_minor_reconstructions']+=len(P);stats['homogeneous_square_hints']+=len(L)
 Ts=[V.xor(g for i,g in enumerate(GG) if k>>i&1) for k in K]
 if d['method']=='DIRECT_RADICAL':
  x=d['contraction_input'];W=d['radical_basis'];assert 0<x<256 and len(V.rb(W))==len(W)
  if d['rank_premise']=='retained6':assert x in Y and x not in E and len(W)>=3
  else:assert d['rank_premise']=='minimum4' and len(W)>=5
  certs=d['entry_certificates'];assert {(a['matrix_row'],a['radical_vector']) for a in certs}==set(itertools.product(range(8),W)) and len(certs)==8*len(W)
  if last:
   PK,L=last;preTs=[V.xor(g for i,g in enumerate(GG) if k>>i&1) for k in PK];lin=[a['coefficient_mask'] for a in L]
   for a in certs:
    target=sum(C.dot(V.matrix(T,x)[a['matrix_row']],a['radical_vector'])<<i for i,T in enumerate(preTs));assert target==a['coefficient_mask']==V.xor(lin[i] for i in a['source_indices'])
  else:
   R=[a['coefficient_mask'] for a in d['source_rref_certificates']]
   for a in certs:
    target=sum(C.dot(V.matrix(T,x)[a['matrix_row']],a['radical_vector'])<<i for i,T in enumerate(GG));assert target==a['coefficient_mask']==V.xor(R[i] for i in a['source_indices'])
  assert all(not C.dot(row,w) for T in Ts for row in V.matrix(T,x) for w in W);stats['direct_radical_cases']+=1;stats['direct_entry_certificates']+=len(certs)
 else:
  assert d['method']=='BINARY_IMAGE_LEAF';TB=d['tensor_image_basis'];assert len(V.rb(TB))==len(TB)<=12;assert len(d['tensor_image_coordinates'])==len(Ts)
  for T,z in zip(Ts,d['tensor_image_coordinates']):assert 0<=z<1<<len(TB) and T==V.xor(t for i,t in enumerate(TB) if z>>i&1)
  leaf=d['binary_leaf'];assert [a['image_coordinates'] for a in leaf]==list(range(1<<len(TB)))
  product=[a for a in leaf if a['kind']=='AFFINE_MINOR_CONTRADICTION']
  if product:
   trows=[sum(((g>>i)&1)<<j for j,g in enumerate(GG)) for i in range(512)];FK,ff=V.check_rref(trows,d['full_tensor_rref_certificates'],len(GG));stats['full_tensor_rref_rows']+=len(d['full_tensor_rref_certificates'])
  for a in leaf:
   T=V.xor(t for i,t in enumerate(TB) if a['image_coordinates']>>i&1)
   if a['kind']=='AFFINE_MINOR_CONTRADICTION':
    base=a['particular_coefficient_mask'];assert T==V.xor(g for i,g in enumerate(GG) if base>>i&1);ent=[((base>>j)&1)|sum(((k>>j)&1)<<(i+1) for i,k in enumerate(FK)) for j in range(len(GG))];nh,bs=affine_hint(slots,ent,len(FK),a['minor_indices']);stats['affine_minor_hints']+=1;stats['selected_affine_minors']+=nh;stats['affine_hints_with_boolean_square_reduction']+=bs
   else:
    x=a['input'];assert 0<x<256;M=V.matrix(T,x)
    if a['rank_premise']=='retained6':assert x in Y and x not in E
    else:assert a['rank_premise']=='minimum4'
    if a['kind']=='RADICAL':
     W=a['radical_basis'];assert len(V.rb(W))==len(W) and len(W)>=(3 if a['rank_premise']=='retained6' else 5);assert all(not C.dot(row,w) for row in M for w in W)
    else:assert a['kind']=='RETAINED_RANK8' and a['rank_premise']=='retained6' and M==a['matrix_rows'] and len(V.rb(M))==8
    stats['binary_rank_witnesses']+=1
  stats['binary_image_cases']+=1;stats['binary_image_candidates']+=len(leaf)

def main():
 st=time.monotonic();D=json.loads((HERE/'data.json').read_text());cover=json.loads((HERE/'six_cover.json').read_text())['code_six_covers'];assert D['dependencies']=={'minor_helper':V.sha(VP),'canonical_codes':V.sha(C.CODE),'six_cover':V.sha(HERE/'six_cover.json')};codes=json.loads(C.CODE.read_text())['canonical_codes'];stats=collections.Counter()
 for ci,cc in enumerate(cover):
  Q=codes[ci]['factor_columns'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];reps=cc['representatives'];assert len({tuple(e) for e in reps})==len(reps);assert {tuple(m['source_six']) for m in cc['six_maps']}==set(itertools.combinations(Y,6)) and len(cc['six_maps'])==len(set(tuple(m['source_six']) for m in cc['six_maps']))
  G=codes[ci]['generator_rows'];rs={tuple(e) for e in reps}
  for a in cc['six_maps']:
   H=a['input_linear_images'];pi=a['coordinate_permutation'];assert len(H)==8 and len(V.rb(H))==8 and sorted(pi)==list(range(18));assert sorted(app(H,y) for y in a['source_six'])==a['representative_six'] and tuple(a['representative_six']) in rs
   for z in [1<<i for i in range(8)]:assert sum((app(G,z)>>j&1)<<pi[j] for j in range(18))==app(G,app(H,z));stats['basis_transport_identities']+=1
  cases=[d for d in D['cases'] if d['code_index']==ci];assert {tuple(d['exceptional_six']) for d in cases}==rs and len(cases)==len(rs)
  for d in cases:check_case(d,Q,Y,stats);stats['representative_cases']+=1
  stats['literal_subset_maps']+=len(cc['six_maps'])
 assert stats['representative_cases']==581 and stats['literal_subset_maps']==65892 and stats['direct_radical_cases']==526 and stats['binary_image_cases']==55 and stats['affine_minor_hints']==381 and stats['affine_hints_with_boolean_square_reduction']==0
 report={'status':'COMPLETE_SIX_EXCEPTION_RANKONE_OBSTRUCTION_PASS','data_sha256':V.sha(HERE/'data.json'),'six_cover_sha256':V.sha(HERE/'six_cover.json'),'source_sha256':V.sha(Path(__file__)),'counts':dict(stats),'selected_actual_rank4_low_count_lower_bound':7,'formal_pending':True,'global_minimum6_assumed':False,'global_rank19_claim':False,'global_interval':[18,19],'seconds':time.monotonic()-st,'solver_calls':0};print(json.dumps(report,indent=2))
if __name__=='__main__':main()

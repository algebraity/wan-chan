"""Complete five-subset transport cover and compact sparse obstruction certificates."""
from pathlib import Path
import importlib.util,itertools,json,collections,functools,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C

def lin(cols,target=0):
 B={};K=[]
 for i,g in enumerate(cols):
  v=g;m=1<<i
  while v:
   h=v.bit_length()-1
   if h not in B:B[h]=(v,m);break
   a,n=B[h];v^=a;m^=n
  if not v:K.append(m)
 v=target;m=0
 while v:
  h=v.bit_length()-1
  if h not in B:return None,K
  a,n=B[h];v^=a;m^=n
 return m,K
@functools.lru_cache(None)
def tensor(q,b,c):
 T=C.outer(q,b,c);values=C.necessary(T)[0];return T,sum(v<<i for i,v in enumerate(values))
def equation_rows(cols):
 rows=[0]*1088
 for j,c in enumerate(cols):
  while c:
   bit=c&-c;rows[bit.bit_length()-1]|=1<<j;c^=bit
 return rows
@functools.lru_cache(None)
def contract(T,x):return tuple(V.contraction(T,x))
def radical_basis(matrices):
 rr=[v for M in matrices for v in M];return C.basis([w for w in range(256) if all(not C.dot(r,w) for r in rr)])[:5]
def zero_certificates(AB,rows,rhs,G,base,x,K):
 assert len(K)==5 and len(C.basis(C.span(K)))==5
 BM=contract(base,x);GM=[contract(g,x) for g in G];certs=[]
 for i,w in itertools.product(range(8),K):
  target=sum(C.dot(m[i],w)<<j for j,m in enumerate(GM));value,cert=V.functional(AB,target);assert value==C.dot(BM[i],w);V.replay(rows,rhs,cert);certs.append({'middle_input_basis_index':i,'radical_vector':w,**cert})
 return certs

def main():
 started=time.monotonic();codes=json.loads(C.CODE.read_text())['canonical_codes'];cover=json.loads((HERE/'five_cover.json').read_text())['code_five_covers'];cases=[];stats=collections.Counter();transportchecks=0;labels=C.necessary(0)[1]
 for ci,cc in enumerate(cover):
  code=codes[ci];Q=code['factor_columns'];p=V.xor(Q);Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];wb=C.basis([w for w in range(256) if not C.dot(p,w)])
  assert {tuple(m['source_five']) for m in cc['five_maps']}==set(itertools.combinations(Y,5))
  for m in cc['five_maps']:
   H=m['input_linear_images'];pi=m['coordinate_permutation'];assert len(C.basis(C.span(H)))==8 and sorted(pi)==list(range(18));assert sorted(V.app(H,y) for y in m['source_five'])==m['representative_five'];assert m['representative_five'] in cc['representatives']
   for z in [1<<i for i in range(8)]:assert sum((V.app(code['generator_rows'],z)>>j&1)<<pi[j] for j in range(18))==V.app(code['generator_rows'],V.app(H,z));transportchecks+=1
  for cn,E in enumerate(cc['representatives']):
   slots=[];variables=[]
   for t,q in enumerate(Q):
    active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);DD=[c for c in range(256) if all(not C.dot(c,y) for y in H)];assert p in DD;rr=[];seen={0,p}
    for c in DD:
     if c not in seen:rr.append(c);seen=C.span([p]+rr)
    assert seen==set(DD);slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':DD,'domain_basis':C.basis(DD),'quotient_basis':rr});variables.extend({'slot':t,'representative':v} for v in rr)
   pc=[];pv=[]
   for t,ss in enumerate(slots):
    for i,j in itertools.combinations(range(len(ss['quotient_basis'])),2):
     v,w=ss['quotient_basis'][i],ss['quotient_basis'][j];omega=sum((C.dot(v,a)*C.dot(w,b)^C.dot(w,a)*C.dot(v,b))<<(7*k+l) for k,a in enumerate(wb) for l,b in enumerate(wb));pc.append(sum((Q[t]>>k&1)*omega<<(49*k) for k in range(8)));pv.append({'slot':t,'basis_indices':[i,j]})
   record={'code_index':ci,'exceptional_five':E,'parity_covector':p,'parity_kernel_basis':wb,'slot_domains':slots}
   if V.null(pc):
    G=[];gd=[];gc=[]
    for t,ss in enumerate(slots):
     for b,c in itertools.product(ss['domain_basis'],repeat=2):
      T,eq=tensor(Q[t],b,c);G.append(T);gc.append(eq);gd.append({'slot':t,'b':b,'c':c})
    rows=equation_rows(gc);rhs=[0]*1088;AB,bad=V.rowbasis(rows,rhs);assert not bad
    _,K0=lin(gc);TI=[V.xor(g for j,g in enumerate(G) if k>>j&1) for k in K0];possible=[]
    for x in [227,253,254,255]+list(range(1,256)):
     K=radical_basis([contract(T,x) for T in TI])
     if len(K)==5:possible=[x,K];break
    assert possible;x,K=possible;certs=zero_certificates(AB,rows,rhs,G,0,x,K)
    record.update(method='DOMAIN_MATRIX_RADICAL',domain_matrix_generator_descriptions=gd,contraction_input=x,forced_radical_basis=K,contraction_zero_certificates=certs);stats['domain_matrix_cases']+=1
   else:
    assert all(s['retained_active_inputs'] for s in slots)
    prows=[sum((col>>i&1)<<j for j,col in enumerate(pc)) for i in range(392)];PB,bad=V.rowbasis(prows,[0]*392);assert not bad;inject=[]
    for i in range(len(pc)):
     value,cert=V.functional(PB,1<<i);assert not value;V.replay(prows,[0]*392,cert);inject.append(cert)
    dc=[sum((Q[v['slot']]>>i&1)*C.dot(v['representative'],w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb)) for v in variables];drows=[sum((col>>i&1)<<j for j,col in enumerate(dc)) for i in range(56)];DK=V.null(dc);drc=C.rowcert(drows,[0]*56);pivots=[r['coefficient_mask'].bit_length()-1 for r in drc];free=[i for i in range(len(variables)) if i not in pivots]
    assert len(DK)==len(free) and len({sum((v>>i&1)<<j for j,i in enumerate(free)) for v in C.span(DK)})==1<<len(free)
    assert all(all(not(cert['coefficient_mask']>>j&1) for j in pivots if j!=pivot) for cert,pivot in zip(drc,pivots));patterns=[]
    for z in range(1,1<<len(DK)):
     km=V.xor(k for j,k in enumerate(DK) if z>>j&1);assert V.xor(g for j,g in enumerate(dc) if km>>j&1)==0;vv=[V.xor(v['representative'] for j,v in enumerate(variables) if v['slot']==t and km>>j&1) for t in range(18)];base=0;bc=0;G=[];gc=[]
     for t,v in enumerate(vv):
      if v:
       T,eq=tensor(Q[t],v,v^p);base^=T;bc^=eq;a,ac=tensor(Q[t],p,v);b,be=tensor(Q[t],v,p);G.append(a^b);gc.append(ac^be)
      else:
       for v in slots[t]['quotient_basis']:
        for b,c in [(p,v),(v,p)]:T,eq=tensor(Q[t],b,c);G.append(T);gc.append(eq)
       T,eq=tensor(Q[t],p,p);G.append(T);gc.append(eq)
     rows=equation_rows(gc);rhs=[bc>>i&1 for i in range(1088)];AB,bad=V.rowbasis(rows,rhs);pattern={'diagonal_coefficient_mask':km,'quotient_products':vv}
     if bad:
      V.replay(rows,rhs,bad);pattern.update(status='INCONSISTENT',contradiction_certificate=bad);stats['inconsistent_patterns']+=1
     else:
      mask,ker=lin(gc,bc);assert mask is not None;T=base^V.xor(g for j,g in enumerate(G) if mask>>j&1);TI=[V.xor(g for j,g in enumerate(G) if k>>j&1) for k in ker];K=radical_basis([contract(T,31)]+[contract(t,31) for t in TI]);assert len(K)==5;certs=zero_certificates(AB,rows,rhs,G,base,31,K);pattern.update(status='CONTRACTION_RADICAL_DIMENSION_FIVE',contraction_input=31,forced_radical_basis=K,contraction_zero_certificates=certs);stats['rankfloor_patterns']+=1
     patterns.append(pattern)
    record.update(method='POLAR_DIAGONAL_AFFINE',polar_variables=pv,polar_source_rows=prows,polar_injectivity_certificates=inject,diagonal_variables=variables,diagonal_source_rows=drows,diagonal_kernel_basis=DK,diagonal_rref_certificates=drc,diagonal_free_indices=free,patterns=patterns);stats['polar_injective_cases']+=1
   cases.append(record)
   if cn%40==0:print('PROGRESS',ci,cn,'seconds',time.monotonic()-started,'stats',dict(stats),flush=True)
 assert len(cases)==268 and stats=={'domain_matrix_cases':6,'polar_injective_cases':262,'inconsistent_patterns':4674,'rankfloor_patterns':960}
 data={'scope':'Both explicit classified odd factor codes require at least six physical rank4 weight6 inputs; no global min6 or rank19 claim','canonical_codes':codes,'canonical_source_sha256':V.sha(C.CODE),'five_cover_sha256':V.sha(HERE/'five_cover.json'),'necessary_equation_labels':labels,'compact_source_rows_reconstructed_from_canonical_generator_formulas':True,'cases':cases,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'COMPLETE_FIVE_EXCEPTION_INTRINSIC_OBSTRUCTION_VERIFIED','data_sha256':V.sha(HERE/'data.json'),'five_cover_sha256':V.sha(HERE/'five_cover.json'),'verifier_sha256':V.sha(Path(__file__)),'literal_exception_set_maps':sum(len(c['five_maps']) for c in cover),'basis_codeword_transport_checks':transportchecks,'representative_cases':len(cases),'pattern_statuses':dict(stats),'nonzero_diagonal_patterns':stats['inconsistent_patterns']+stats['rankfloor_patterns'],'scalar_radical_certificates':40*(stats['domain_matrix_cases']+stats['rankfloor_patterns']),'selected_rank4_low_count_lower_bound':6,'seconds':time.monotonic()-started,'formal_pending':True,'solver_calls':0,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

"""Complete sparse finite certificate generation/replay for four exceptions."""
from pathlib import Path
import hashlib,importlib.util,json,itertools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('C',ROOT/'proofs/sl3_F_2/code19_tight_domain_obstruction18/verify.py');C=importlib.util.module_from_spec(s);s.loader.exec_module(C)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xor(xs):
 v=0
 for x in xs:v^=x
 return v

def app(I,x):return xor(v for i,v in enumerate(I) if x>>i&1)
def null(cols):
 B={};K=[]
 for i,g in enumerate(cols):
  v=g;m=1<<i
  while v:
   k=v.bit_length()-1
   if k not in B:B[k]=(v,m);break
   a,n=B[k];v^=a;m^=n
  if not v:K.append(m)
 return K

def rowbasis(rows,rhs):
 B={}
 for j,(v,b) in enumerate(zip(rows,rhs)):
  ids=1<<j
  while v:
   k=v.bit_length()-1
   if k not in B:B[k]=(v,b,ids);break
   w,c,jj=B[k];v^=w;b^=c;ids^=jj
  if not v and b:return B,{'coefficient_mask':0,'rhs':1,'source_row_indices':[i for i in range(len(rows)) if ids>>i&1]}
 return B,None

def functional(B,target):
 v=target;b=0;ids=0
 while v:
  k=v.bit_length()-1;assert k in B
  a,c,jj=B[k];v^=a;b^=c;ids^=jj
 return b,{'coefficient_mask':target,'rhs':b,'source_row_indices':[i for i in range(1088) if ids>>i&1]}
def replay(rows,rhs,cert):
 ids=cert['source_row_indices'];assert xor(rows[i] for i in ids)==cert['coefficient_mask'];assert xor(rhs[i] for i in ids)==cert['rhs']
def contraction(T,x):return [sum((sum((T>>(64*i+8*j+k)&1)*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]

def main():
 codes=json.loads(C.CODE.read_text())['canonical_codes'];cover=json.loads((HERE/'quad_cover.json').read_text())['code_quad_covers'];cases=[];unhandled=[];pattern_count=0;statuses=collections.Counter()
 for ci,cc in enumerate(cover):
  code=codes[ci];Q=code['factor_columns'];Gcode=code['generator_rows'];p=xor(Q);Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];wb=C.basis([y for y in range(256) if not C.dot(p,y)])
  assert {tuple(w['source_quad']) for w in cc['quad_maps']}==set(itertools.combinations(Y,4))
  for m in cc['quad_maps']:
   H=m['input_linear_images'];pi=m['coordinate_permutation'];assert len({app(H,x) for x in range(256)})==256 and sorted(pi)==list(range(18))
   assert sorted(app(H,x) for x in m['source_quad'])==m['representative_quad']
   assert all(sum((app(Gcode,z)>>j&1)<<pi[j] for j in range(18))==app(Gcode,app(H,z)) for z in range(256))
  for E in cc['representatives']:
   slots=[];vars=[]
   for t,q in enumerate(Q):
    active=[y for y in Y if y not in E and C.dot(q,y)];assert active or (ci==1 and E==[1,3,29,225] and t in (2,5))
    H=C.span(active);D=[b for b in range(256) if all(not C.dot(b,y) for y in H)];assert p in D
    rr=[];seen={0,p}
    for b in D:
     if b not in seen:rr.append(b);seen=C.span([p]+rr)
    assert seen==set(D)
    slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'quotient_basis':rr})
    vars.extend({'slot':t,'representative':v} for v in rr)
   if ci==1 and E in ([1,3,29,225],[4,6,24,26]):
    unhandled.append({'code_index':ci,'exceptional_quad':E,'slot_domains':slots,'reason':'lost_tight_activation_and_noninjective_polar' if E==[1,3,29,225] else 'noninjective_polar'});continue
   polarcols=[];polarvars=[]
   for t,ss in enumerate(slots):
    for i,j in itertools.combinations(range(len(ss['quotient_basis'])),2):
     v,w=ss['quotient_basis'][i],ss['quotient_basis'][j]
     omega=sum((C.dot(v,a)*C.dot(w,b)^C.dot(w,a)*C.dot(v,b))<<(7*k+l) for k,a in enumerate(wb) for l,b in enumerate(wb))
     polarcols.append(sum((Q[t]>>k&1)*omega<<(49*k) for k in range(8)));polarvars.append({'slot':t,'basis_indices':[i,j]})
   prows=[sum((g>>i&1)<<j for j,g in enumerate(polarcols)) for i in range(392)]
   PB,bad=rowbasis(prows,[0]*392);assert not bad and not null(polarcols)
   pc=[]
   for i in range(len(polarcols)):
    b,c=functional(PB,1<<i);assert not b;replay(prows,[0]*392,c);pc.append(c)
   dcols=[sum((Q[v['slot']]>>i&1)*C.dot(v['representative'],w)<<(7*i+j) for i in range(8) for j,w in enumerate(wb)) for v in vars]
   drows=[sum((g>>i&1)<<j for j,g in enumerate(dcols)) for i in range(56)];DK=null(dcols);dc=C.rowcert(drows,[0]*56)
   pivots=[c['coefficient_mask'].bit_length()-1 for c in dc];free=[i for i in range(len(vars)) if i not in pivots]
   assert len(DK)==len(free) in range(1,7)
   assert len({sum((mask>>i&1)<<j for j,i in enumerate(free)) for mask in C.span(DK)})==1<<len(free)
   assert all(all(not(c['coefficient_mask']>>j&1) for j in pivots if j!=pivot) for c,pivot in zip(dc,pivots))
   patterns=[]
   for z in range(1,1<<len(DK)):
    km=xor(k for j,k in enumerate(DK) if z>>j&1);assert xor(g for j,g in enumerate(dcols) if km>>j&1)==0
    V=[xor(v['representative'] for j,v in enumerate(vars) if v['slot']==t and km>>j&1) for t in range(18)]
    base=0;AG=[];gd=[]
    for t,v in enumerate(V):
     if v:
      base^=C.outer(Q[t],v,v^p);AG.append(C.outer(Q[t],p,v)^C.outer(Q[t],v,p));gd.append({'type':'switch','slot':t,'v':v})
     else:
      for rr in slots[t]['quotient_basis']:
       AG.extend([C.outer(Q[t],p,rr),C.outer(Q[t],rr,p)]);gd.extend([{'type':'zero_left','slot':t,'v':rr},{'type':'zero_right','slot':t,'v':rr}])
      AG.append(C.outer(Q[t],p,p));gd.append({'type':'zero_pp','slot':t})
    rhs,labels=C.necessary(base);gb=[C.necessary(g)[0] for g in AG];arows=[sum(gb[t][j]<<t for t in range(len(AG))) for j in range(len(rhs))]
    AB,bad=rowbasis(arows,rhs);rec={'diagonal_coefficient_mask':km,'quotient_products':V,'affine_generator_descriptions':gd,'necessary_source_rows':arows,'necessary_source_rhs':rhs}
    if bad:
     replay(arows,rhs,bad);rec.update(status='INCONSISTENT',contradiction_certificate=bad)
    else:
     x=31;baseRows=contraction(base,x);gRows=[contraction(g,x) for g in AG];certs=[];mrows=[0]*8
     for i,j in itertools.product(range(8),repeat=2):
      target=sum((r[i]>>j&1)<<t for t,r in enumerate(gRows));b,c=functional(AB,target);replay(arows,rhs,c);val=(baseRows[i]>>j&1)^b;mrows[i]|=val<<j
      certs.append({'row':i,'column':j,'fixed_tensor_entry':val,**c})
     basis=C.basis(C.span(mrows));assert len(basis)<=2
     rec.update(status='RANK_AT_MOST_TWO',contraction_input=x,contraction_entry_certificates=certs,contraction_rows=mrows,contraction_row_basis=basis)
    patterns.append(rec);pattern_count+=1;statuses[rec['status']]+=1
   cases.append({'code_index':ci,'exceptional_quad':E,'parity_covector':p,'parity_kernel_basis':wb,'slot_domains':slots,'polar_variables':polarvars,'polar_source_rows':prows,'polar_injectivity_certificates':pc,'diagonal_variables':vars,'diagonal_source_rows':drows,'diagonal_kernel_basis':DK,'diagonal_rref_certificates':dc,'diagonal_free_indices':free,'patterns':patterns})
 assert len(cases)==111 and pattern_count==835
 out={'scope':'Code19 needs five rank-four low inputs; code20 four-exception set has two remaining orbits','canonical_codes':codes,'canonical_source_sha256':sha(C.CODE),'quad_cover_sha256':sha(HERE/'quad_cover.json'),'necessary_equation_labels':labels,'cases':cases,'unhandled_cases':unhandled,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'COMPLETE_HANDLED_FOUR_EXCEPTION_REDUCTION_VERIFIED','data_sha256':sha(HERE/'data.json'),'quad_cover_sha256':sha(HERE/'quad_cover.json'),'verifier_sha256':sha(Path(__file__)),'quad_maps':8721,'codeword_transport_checks':8721*256,'handled_representative_quads':111,'unhandled_representative_quads':2,'nonzero_diagonal_patterns':pattern_count,'pattern_statuses':dict(statuses),'no_solver_calls':True,'formal_pending':True,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

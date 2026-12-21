"""Nineteen direct equation consequences for the distinguished code20 quad."""
from pathlib import Path
import importlib.util,json,itertools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C

def evalT(T,a,b,c):return sum((T>>(64*i+8*j+k)&1)*(a>>i&1)*(b>>j&1)*(c>>k&1) for i,j,k in itertools.product(range(8),repeat=3))%2

def main():
 code=json.loads(C.CODE.read_text())['canonical_codes'][1];Q=code['factor_columns'];p=120;l=1;E=[1,3,29,225];z=V.xor(E);assert z==254
 Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];U=[u for u in range(256) if not C.dot(p,u) and not C.dot(l,u)];ub=C.basis(U);assert len(ub)==6
 assert all(not C.dot(p,e) and C.dot(l,e) for e in E) and 4 in U and 4 in Y and 4 not in E
 slots=[];G=[];desc=[]
 for t,q in enumerate(Q):
  active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);D=[b for b in range(256) if all(not C.dot(b,y) for y in H)];B=C.basis(D)
  assert len(B)==(8 if t in (2,5) else 3) and C.span([p,l])<=set(D)
  slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'domain_basis':B})
  for b,c in itertools.product(B,repeat=2):G.append(C.outer(q,b,c));desc.append({'slot':t,'b':b,'c':c})
 assert len(G)==272
 gb=[C.necessary(g)[0] for g in G];_,labels=C.necessary(0);rows=[sum(gb[t][j]<<t for t in range(len(G))) for j in range(len(labels))];RB,bad=V.rowbasis(rows,[0]*len(rows));assert not bad
 constraints=[sum(b<<i for i,b in enumerate(C.necessary(g)[0])) for g in G];K=V.null(constraints)
 images=[V.xor(g for j,g in enumerate(G) if k>>j&1) for k in K]
 T=next(t for t in images if any(evalT(t,a,b,c) for a,b,c in itertools.combinations(ub,3)))
 def matrank(x):
  M=V.contraction(T,x);rr=[sum(C.dot(V.xor(M[i] for i in range(8) if a>>i&1),b)<<j for j,b in enumerate(ub)) for a in ub];return len(C.basis(C.span(rr)))
 rad=[x for x in U if matrank(x)==0];assert rad==[0,z]
 A=sum((matrank(b)==4)<<i for i,b in enumerate(ub))
 assert all(C.dot(A,mask)==int(matrank(V.app(ub,mask))==4) for mask in range(64))
 a=next(V.app(ub,m) for m in range(1,64) if C.dot(A,m));kerA=[V.app(ub,m) for m in range(64) if not C.dot(A,m)]
 beta=lambda b,c:evalT(T,a,b,c)
 b,c=next((b,c) for b,c in itertools.product(kerA,repeat=2) if beta(b,c))
 perp=[v for v in kerA if not beta(v,b) and not beta(v,c)]
 d,e=next((d,e) for d,e in itertools.product(perp,repeat=2) if beta(d,e))
 HB=[a,b,c,d,e,z];assert len(C.basis(C.span(HB)))==6 and C.span(HB)==set(U)
 triples=list(itertools.combinations(range(6),3));hook=[evalT(T,HB[i],HB[j],HB[k]) for i,j,k in triples]
 assert [triples[i] for i,h in enumerate(hook) if h]==[(0,1,2),(0,3,4)]
 f=[sum(evalT(g,HB[i],HB[j],HB[k])<<t for t,g in enumerate(G)) for i,j,k in triples];anchor=triples.index((0,1,2));cert=[]
 for j,tri in enumerate(triples):
  if j==anchor:continue
  target=f[j]^(f[anchor] if hook[j] else 0);rhs,rr=V.functional(RB,target);assert rhs==0;V.replay(rows,[0]*len(rows),rr);cert.append({'triple_indices':list(tri),'lambda_coefficient':hook[j],**rr})
 assert len(cert)==19
 data={'scope':'Distinguished code20 four-exception branch forces a nonzero hook restriction and rank4sum','code_columns':Q,'source_code_sha256':V.sha(C.CODE),'exceptional_inputs':E,'parity_covector':p,'second_common_covector':l,'sixspace_basis':ub,'sum_input':z,'hook_input_basis':HB,'hook_nonzero_triples':[[0,1,2],[0,3,4]],'slot_domains':slots,'matrix_generators':desc,'necessary_equation_labels':labels,'necessary_source_rows':rows,'restriction_shape_certificates':cert,'lambda_anchor_triple':[0,1,2],'retained_rank6_input_for_nonzero_lambda':4,'hook_radical_elements':rad,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'DISTINGUISHED_QUAD_SIXSPACE_HOOK_SHAPE_VERIFIED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'matrix_parameters':len(G),'scalar_shape_certificates':len(cert),'hook_input_basis':HB,'hook_rank_census':dict(collections.Counter(matrank(x) for x in U if x)),'hook_radical_elements':rad,'new_required_actual_sum_rank':4,'formal_pending':True,'no_solver_calls':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

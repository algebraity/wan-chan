"""Direct32 scalar consequences of the homogeneous slot-matrix relaxation."""
from pathlib import Path
import importlib.util,json,hashlib,itertools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C

def main():
 code=json.loads(C.CODE.read_text())['canonical_codes'][1];Q=code['factor_columns'];E=[4,6,24,26];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];assert 1 in Y and 1 not in E
 slots=[];G=[];desc=[]
 for t,q in enumerate(Q):
  active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);D=[b for b in range(256) if all(not C.dot(b,y) for y in H)];B=C.basis(D)
  slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'domain_basis':B})
  for b,c in itertools.product(B,repeat=2):G.append(C.outer(q,b,c));desc.append({'slot':t,'b':b,'c':c})
 assert len(G)==156
 gb=[C.necessary(g)[0] for g in G];_,labels=C.necessary(0);rows=[sum(gb[t][j]<<t for t in range(len(G))) for j in range(len(labels))]
 B,conf=V.rowbasis(rows,[0]*len(rows));assert not conf
 constraints=[sum(v<<i for i,v in enumerate(C.necessary(g)[0])) for g in G];ker=V.null(constraints)
 tensor_images=[V.xor(g for j,g in enumerate(G) if k>>j&1) for k in ker]
 common_rows=[v for T in tensor_images for v in V.contraction(T,1)];U=C.span(common_rows);assert len(U)==16
 ann=[w for w in range(256) if all(not C.dot(v,w) for v in U)];K=C.basis(ann);assert len(K)==4 and len(C.span(K))==16
 mgen=[V.contraction(g,1) for g in G];cert=[]
 for i,k in itertools.product(range(8),K):
  target=sum(C.dot(m[i],k)<<t for t,m in enumerate(mgen));rhs,c=V.functional(B,target);assert rhs==0;V.replay(rows,[0]*len(rows),c)
  cert.append({'matrix_row':i,'kernel_vector':k,**c})
 assert len(cert)==32
 data={'scope':'Code20 regular affinequad E4/6/24/26 impossible; exact4rank4lowsetmustspecial1/3/29/225','code_columns':Q,'code_source_sha256':V.sha(C.CODE),'weight6_inputs':Y,'exceptional_set':E,'retained_slice_input':1,'required_slice_rank':6,'slot_domains':slots,'matrix_generators':desc,'necessary_equation_labels':labels,'necessary_source_rows':rows,'kernel_vectors':K,'kernel_independence_span':sorted(C.span(K)),'contraction_kernel_certificates':cert,'certified_slice_rank_upper':4,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'REGULAR_CODE20_QUAD_LINEAR_RELAXATION_EXCLUDED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'matrix_parameters':len(G),'scalar_certificates':len(cert),'kernel_vectors':K,'kernel_dimension':4,'slice_input':1,'slice_rank_required':6,'slice_rank_upper':4,'no_solver_calls':True,'formal_pending':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

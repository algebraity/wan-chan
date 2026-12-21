"""Direct domain invariance, all-ones projected kernels and even graph zero counts."""
from pathlib import Path
import importlib.util,json,itertools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C
SHAPE=ROOT/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json';PRODUCT=ROOT/'proofs/sl3_F_2/code20_special_quad_completion18/data.json';GRAPH=ROOT/'proofs/sl3_F_2/code20_special_quad_graph18/data.json'

def main():
 assert V.sha(SHAPE)=='a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d'
 assert V.sha(PRODUCT)=='d24f04c05bb1c51934d31c4b5488430b429c0dc58129c11f7b7fcb8081a2e0c6'
 assert V.sha(GRAPH)=='039dfdff7203c79832e3a9eb2d9116f6551f490c9884480ce0ba59f2be6b008f'
 D=json.loads(SHAPE.read_text());P=json.loads(PRODUCT.read_text());G=json.loads(GRAPH.read_text());Q=D['code_columns'];B=D['hook_input_basis'];E0=D['exceptional_inputs'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6 and y not in E0];assert len(Y)==16 and len(C.basis(C.span(Y)))==6
 changed=[]
 for u in Y:
  hs=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y!=u and C.dot(q,y)];H=C.span(active);DD=[d for d in range(256) if all(not C.dot(d,y) for y in H)]
   assert DD==D['slot_domains'][t]['domain_elements'];hs.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H)})
  changed.append({'omitted_input':u,'retained_rank6_input_for_nonzero_lambda':next(y for y in Y if y!=u),'slot_span_records':hs})
 r={int(k):v for k,v in P['regular_opposite_restricted_generators'].items()};kernels=[]
 for y in Y:
  I=[t for t,q in enumerate(Q) if C.dot(q,y)];assert len(I)==6 and all(t not in (2,5) for t in I);rr=[r[t] for t in I]
  assert V.xor(rr)==0 and len(C.basis(C.span(rr)))==5
  for omit in range(6):assert len(C.basis(C.span([v for j,v in enumerate(rr) if j!=omit])))==5
  kernels.append({'input':y,'active_slots':I,'projected_columns':rr,'unique_relation_mask':63,'projected_rank':5})
 coords=[next(x for x in range(64) if V.app(B,x)==y) for y in Y];assert set(coords)=={q['hook_coordinates'] for q in G['canonical_retained_graph']}
 hist=collections.Counter();maps=[]
 for a,b in itertools.product(range(64),repeat=2):
  zeros=[y for y,x in zip(Y,coords) if not C.dot(a,x) and not C.dot(b,x)];assert len(zeros)%2==0;hist[len(zeros)]+=1
  maps.append({'first_component_row':a,'second_component_row':b,'zero_inputs':zeros})
 assert dict(sorted(hist.items()))=={0:189,2:720,4:2280,6:768,8:90,10:48,16:1}
 data={'scope':'Code20 unchanged distinguished domains force even number of regular low rank4inputs; special4plusone impossible','dependency_sha256':{str(p.relative_to(ROOT)):V.sha(p) for p in (SHAPE,PRODUCT,GRAPH)},'regular_low_inputs':Y,'hook_input_basis':B,'all_one_regular_omission_domain_equalities':changed,'projected_active_rank5_kernels':kernels,'all_linear_U_to_L_zero_patterns':maps,'zero_count_histogram':dict(hist),'generic_polynomial_proof_degree_bound':3,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'REGULAR_LOW_RANK_PARITY_AND_ONE_ADDITIONAL_EXCEPTION_EXCLUSION_VERIFIED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'domain_equalities':16*18,'projected_rank5_kernels':16,'five_column_independence_checks':96,'linear_maps_checked':4096,'zero_count_histogram':dict(sorted(hist.items())),'no_singleton_zero_pattern':True,'formal_pending':True,'no_solver_calls':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

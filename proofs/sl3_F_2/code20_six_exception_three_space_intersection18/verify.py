"""Two domain-matrix static consequences contradict all91 actual space intersections."""
from pathlib import Path
import importlib.util,itertools,json,collections,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('F',ROOT/'proofs/sl3_F_2/five_low_rank4_obstruction18/verify.py');F=importlib.util.module_from_spec(s);s.loader.exec_module(F);V=F.V;C=F.C
CAPACITY=ROOT/'proofs/sl3_F_2/code20_six_exception_three_spaces18/data.json';CAP_SHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
SETUPS=[([1,3,4,6,24,26],[[2,4,6,24,26,28,30],[2,28,30,224,226,252,254]]),([1,3,44,50,206,208],[[2,28,30,224,226,252,254],[30,44,50,206,208,226,252]])]
def main():
 started=time.monotonic();assert V.sha(CAPACITY)==CAP_SHA;A=json.loads(CAPACITY.read_text());Q=A['canonical_code']['factor_columns'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];cases=[];cert_count=0
 for E,spaces in SETUPS:
  slots=[];G=[];gc=[];gd=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);D=[c for c in range(256) if all(not C.dot(c,y) for y in H)];B=C.basis(D);slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'domain_basis':B})
   for b,c in itertools.product(B,repeat=2):
    T,eq=F.tensor(q,b,c);G.append(T);gc.append(eq);gd.append({'slot':t,'b':b,'c':c})
  assert len(G)==(252 if E[2]==4 else 244);rows=F.equation_rows(gc);rhs=[0]*1088;AB,bad=V.rowbasis(rows,rhs);assert not bad;_,K0=F.lin(gc);TI=[V.xor(g for i,g in enumerate(G) if k>>i&1) for k in K0];extra=sorted(set(spaces[0]+spaces[1])-set(E));assert len(extra)==7;cert_records=[]
  for x in extra:
   rr=[r for T in TI for r in F.contract(T,x)];K=C.basis([w for w in range(256) if all(not C.dot(r,w) for r in rr)])[:3];assert len(K)==3;GM=[F.contract(g,x) for g in G];certs=[]
   for i,w in itertools.product(range(8),K):
    target=sum(C.dot(m[i],w)<<j for j,m in enumerate(GM));value,cert=V.functional(AB,target);assert not value;V.replay(rows,rhs,cert);certs.append({'middle_input_basis_index':i,'radical_vector':w,**cert});cert_count+=1
   cert_records.append({'input':x,'forced_radical_basis':K,'contraction_rank_upper_bound':5,'contraction_zero_certificates':certs})
  for U in spaces:assert len(U)==7 and len(C.basis(C.span(U)))==3 and C.span(U)=={0}|set(U)
  intersection=sorted(set(spaces[0])&set(spaces[1]));assert len(intersection)==3 and len(C.basis(C.span(intersection)))==2
  cases.append({'exceptional_six':E,'slot_domains':slots,'domain_matrix_generator_descriptions':gd,'additional_rank4_certificates':cert_records,'source_rank4_three_spaces':spaces,'source_intersection_nonzero_points':intersection,'source_intersection_dimension':2})
 actual=A['all_actual_rank4_three_spaces'];assert len(actual)==14;records=[];hist=collections.Counter()
 for i,j in itertools.combinations(range(14),2):
  intersection=sorted(set(actual[i])&set(actual[j]));assert len(intersection) in (0,1);hist[len(intersection)]+=1;records.append({'first_actual_space_index':i,'second_actual_space_index':j,'intersection_nonzero_points':intersection,'intersection_dimension':len(intersection)})
 assert hist=={1:49,0:42} and cert_count==336
 data={'scope':'Two specified exact6Code20 rank4low sets impossible by intersecting rank4three-spaces; allsixEpointsactualrank4 required','actual_fourteen_space_capacity_sha256':CAP_SHA,'canonical_code':A['canonical_code'],'necessary_equation_labels':C.necessary(0)[1],'cases':cases,'actual_rank4_three_spaces':actual,'all91_actual_pair_intersection_records':records,'actual_pair_intersection_dimension_histogram':dict(hist),'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n');report={'status':'TWO_CODE20_SIX_EXCEPTION_CASES_EXCLUDED_BY_THREE_SPACE_INTERSECTION','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'cases':2,'new_contraction_zero_certificates':cert_count,'source_three_space_intersection_dimension':2,'actual_three_space_intersection_dimension_upper_bound':1,'all_actual_space_pairs':91,'actual_intersection_dimension_histogram':dict(hist),'seconds':time.monotonic()-started,'formal_pending':True,'solver_calls':0,'global_interval':[18,19]};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

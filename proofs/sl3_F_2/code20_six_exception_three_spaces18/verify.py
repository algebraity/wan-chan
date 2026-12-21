"""Static contraction-radical certificates and complete actual14-space capacity."""
from pathlib import Path
import importlib.util,itertools,json,collections,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('F',ROOT/'proofs/sl3_F_2/five_low_rank4_obstruction18/verify.py');F=importlib.util.module_from_spec(s);s.loader.exec_module(F);V=F.V;C=F.C
s=importlib.util.spec_from_file_location('A',ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
EXCEPTIONS=[[1,4,6,24,26,44],[1,4,44,50,206,208]]
def allspaces(points):
 S=set(points);spaces=set()
 for a,b,c in itertools.combinations(sorted(S),3):
  U=C.span([a,b,c])
  if len(U)==8 and U-{0}<=S:spaces.add(tuple(sorted(U-{0})))
 return sorted(spaces)
def main():
 started=time.monotonic();code=json.loads(C.CODE.read_text())['canonical_codes'][1];Q=code['factor_columns'];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];cases=[];cert_count=0
 for E in EXCEPTIONS:
  slots=[];G=[];gc=[];gd=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);DD=[c for c in range(256) if all(not C.dot(c,y) for y in H)];B=C.basis(DD);slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':DD,'domain_basis':B})
   for b,c in itertools.product(B,repeat=2):
    T,eq=F.tensor(q,b,c);G.append(T);gc.append(eq);gd.append({'slot':t,'b':b,'c':c})
  rows=F.equation_rows(gc);rhs=[0]*1088;AB,bad=V.rowbasis(rows,rhs);assert not bad;_,K=F.lin(gc);TI=[V.xor(g for i,g in enumerate(G) if k>>i&1) for k in K];MM=[[F.contract(T,1<<i) for i in range(8)] for T in TI];forced=[]
  for x in range(1,256):
   rr=[V.xor(m[j] for i,m in enumerate(M) if x>>i&1) for M in MM for j in range(8)];B=C.basis([w for w in range(256) if all(not C.dot(r,w) for r in rr)])
   if len(B)>=3:forced.append((x,B[:3]))
  points=sorted(set(x for x,_ in forced)|set(E));assert len(points)==20;records=[]
  for x,B in forced:
   if x in E:continue
   assert len(C.basis(C.span(B)))==3;GM=[F.contract(g,x) for g in G];certs=[]
   for i,w in itertools.product(range(8),B):
    target=sum(C.dot(m[i],w)<<j for j,m in enumerate(GM));value,cert=V.functional(AB,target);assert not value;V.replay(rows,rhs,cert);certs.append({'middle_input_basis_index':i,'radical_vector':w,**cert});cert_count+=1
   records.append({'input':x,'forced_radical_basis':B,'contraction_rank_upper_bound':5,'contraction_zero_certificates':certs})
  spaces=allspaces(points);assert len(spaces)==16
  cases.append({'exceptional_six':E,'slot_domains':slots,'domain_matrix_generator_descriptions':gd,'necessary_rank4_points':points,'additional_rank4_certificates':records,'sixteen_source_rank4_three_spaces':[list(U) for U in spaces]})
 ranks={}
 for x in range(1,256):
  rows=[sum((sum(A.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)];ranks[x]=len(C.basis(C.span(rows)))
 assert collections.Counter(ranks.values())==collections.Counter({4:49,6:206});R4=sorted(x for x,r in ranks.items() if r==4);spaces=allspaces(R4);assert len(spaces)==14;index={s:i for i,s in enumerate(spaces)};good=[];bad=[]
 for triple in itertools.combinations(R4,3):
  U=C.span(triple)
  if len(U)<8:continue
  point=next((x for x in sorted(U-{0}) if ranks[x]!=4),None)
  if point is None:good.append({'basis':list(triple),'actual_three_space_index':index[tuple(sorted(U-{0}))]})
  else:assert ranks[point]==6;bad.append({'basis':list(triple),'rank6_point_in_span':point})
 assert len(good)==392 and len(bad)==17906 and cert_count==672
 data={'scope':'Two specified code20sixexceptioncases impossible by16forcedvs14actual rank4three-spacecapacity; othercasesnotclaimed','canonical_code':code,'canonical_source_sha256':V.sha(C.CODE),'cases':cases,'necessary_equation_labels':C.necessary(0)[1],'actual_tensor_coefficients':A.T,'actual_rank4_inputs':R4,'actual_rank6_inputs':sorted(x for x,r in ranks.items() if r==6),'all_actual_rank4_three_spaces':[list(U) for U in spaces],'actual_independent_triple_positive_cover':good,'actual_independent_triple_rank6_obstructions':bad,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'TWO_CODE20_SIX_EXCEPTION_CASES_EXCLUDED_BY_THREE_SPACE_CAPACITY','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'cases':2,'necessary_rank4_points_per_case':20,'source_rank4_three_spaces_per_case':16,'actual_rank4_three_spaces':14,'actual_independent_triples_checked':len(good)+len(bad),'positive_basis_triples':len(good),'negative_rank6_witnesses':len(bad),'static_contraction_zero_certificates':cert_count,'seconds':time.monotonic()-started,'formal_pending':True,'solver_calls':0,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

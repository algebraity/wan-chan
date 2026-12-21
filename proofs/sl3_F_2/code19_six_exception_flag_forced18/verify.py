"""A forced three-space plus a complete small SEM-point normalization leaf."""
from pathlib import Path
import importlib.util,itertools,json,collections,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('F',ROOT/'proofs/sl3_F_2/five_low_rank4_obstruction18/verify.py');F=importlib.util.module_from_spec(s);s.loader.exec_module(F);V=F.V;C=F.C
s=importlib.util.spec_from_file_location('ActualActions',ROOT/'proofs/sl3_F_2/code20_special_quad_host_symmetry18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A);G=A.G
CAP=ROOT/'proofs/sl3_F_2/code20_six_exception_three_spaces18/data.json';CAPSHA='7c59f3f2b23e3b8d16a381da81b2f743a04427c63469e58658ca8d5e97592204'
def main():
 started=time.monotonic();assert V.sha(CAP)==CAPSHA;actual=json.loads(CAP.read_text());code=json.loads(C.CODE.read_text())['canonical_codes'][0];Q=code['factor_columns'];E=[1,6,11,12,18,21];Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6];slots=[];TG=[];eq=[];gd=[]
 for t,q in enumerate(Q):
  active=[y for y in Y if y not in E and C.dot(q,y)];H=C.span(active);D=[c for c in range(256) if all(not C.dot(c,y) for y in H)];B=C.basis(D);slots.append({'slot':t,'retained_active_inputs':active,'support_span_basis':C.basis(H),'domain_elements':D,'domain_basis':B})
  for b,c in itertools.product(B,repeat=2):T,r=F.tensor(q,b,c);TG.append(T);eq.append(r);gd.append({'slot':t,'b':b,'c':c})
 assert len(TG)==262;rows=F.equation_rows(eq);AB,bad=V.rowbasis(rows,[0]*1088);assert not bad;_,ker=F.lin(eq);TI=[V.xor(T for i,T in enumerate(TG) if k>>i&1) for k in ker];sourceK=sorted(C.span([1,30,226])-{0});records=[]
 for x in sourceK:
  if x==1:continue
  rr=[r for T in TI for r in F.contract(T,x)];K=C.basis([w for w in range(256) if all(not C.dot(r,w) for r in rr)])[:3];assert len(K)==3;GM=[F.contract(T,x) for T in TG];certs=[]
  for i,w in itertools.product(range(8),K):target=sum(C.dot(m[i],w)<<j for j,m in enumerate(GM));value,cert=V.functional(AB,target);assert not value;V.replay(rows,[0]*1088,cert);certs.append({'middle_input_basis_index':i,'radical_vector':w,**cert})
  records.append({'input':x,'forced_radical_basis':K,'contraction_rank_upper_bound':5,'contraction_zero_certificates':certs})
 spaces=actual['all_actual_rank4_three_spaces'];SEM={x for x in actual['actual_rank4_inputs'] if G.mul(G.matrix(x),G.matrix(x))==G.matrix(x)};assert len(SEM)==28;targetK=G.span([1,2,128]);a=128;assert a in SEM;paircover={};used={}
 for mask in range(512):
  M=[[mask>>(3*i+j)&1 for j in range(3)] for i in range(3)]
  if G.rank([sum(M[i][j]<<j for j in range(3)) for i in range(3)])!=3:continue
  Mi=A.inverse(M)
  for transpose in (False,True):
   I=[]
   for j in range(8):
    X=G.matrix(1<<j)
    if transpose:X=[list(r) for r in zip(*X)]
    I.append(A.encode(G.mul(G.mul(M,X),Mi)))
   inverse={A.apply(I,x):x for x in range(256)};phi=[inverse[1<<j] for j in range(8)];source_space=sorted(A.apply(I,x) for x in targetK-{0});source_point=A.apply(I,a);index=spaces.index(source_space);key=(index,source_point)
   if key not in paircover:paircover[key]={'actual_space_index':index,'actual_semisimple_point':source_point,'source_to_canonical_images':phi,'conjugating_matrix':M,'transpose':transpose};used[tuple(phi)]=phi
 assert set(paircover)=={(i,a0) for i,U in enumerate(spaces) for a0 in set(U)&SEM} and len(paircover)==56
 B=[G.matrix(1<<i) for i in range(8)]
 for rec in paircover.values():
  phi=rec['source_to_canonical_images'];assert A.apply(phi,rec['actual_semisimple_point'])==a and {A.apply(phi,x) for x in spaces[rec['actual_space_index']]}==targetK-{0}
 for phi in used.values():
  transformed=[G.matrix(A.apply(phi,1<<i)) for i in range(8)]
  for i,j,k in itertools.product(range(8),repeat=3):assert G.tau(B[i],B[j],B[k])==G.tau(transformed[i],transformed[j],transformed[k])
 leaf=[];ks=sorted(targetK-{0,a});out=sorted(SEM-targetK);assert len(ks)==6 and len(out)==24
 for k,b,c in itertools.product(ks,out,out):
  if c in targetK|{u^b for u in targetK}:continue
  points=[a,b,c,a^b^c,a^k^b^c,k^c];assert len(set(points))==6 and all(points)
  fail=next(i for i,x in enumerate(points) if x not in SEM);assert fail in (3,4,5);X=G.matrix(points[fail]);square=G.mul(X,X);where=next((i,j) for i,j in itertools.product(range(3),repeat=2) if square[i][j]!=X[i][j]);leaf.append({'k':k,'b':b,'c':c,'failed_exceptional_index':fail,'failed_input':points[fail],'idempotence_failure_row':where[0],'idempotence_failure_column':where[1]})
 positiveS=[1,30,226,6,11];positiveI=[1,128,2,33,64];assert G.rank(positiveI)==5;sourceF=sorted(set(sourceK)|set(E));coord={V.app(positiveS,x):x for x in range(32)};positiveF=[V.app(positiveI,coord[x]) for x in sourceF];assert set(positiveF)<=set(actual['actual_rank4_inputs']);positiveE=[V.app(positiveI,coord[x]) for x in E];assert sum(x not in SEM for x in positiveE)==2
 data={'scope':'Exactcode19sixexceptionsetrequiresatleastoneFLAG; notuniversallyexcluded','canonical_code':code,'exact_exceptional_inputs':E,'actual_capacity_source_sha256':CAPSHA,'slot_domains':slots,'domain_matrix_generator_descriptions':gd,'necessary_equation_labels':C.necessary(0)[1],'forced_rank4_three_space_nonzero_points':sourceK,'additional_rank4_certificates':records,'canonical_actual_three_space_basis':[1,2,128],'canonical_actual_semisimple_point':a,'all56_actual_space_sem_point_normalizations':[paircover[k] for k in sorted(paircover)],'all_canonical_k_b_c_failure_leaves':leaf,'canonical_k_choices':ks,'canonical_outside_sem_choices':out,'positive_partial_geometrical_control':{'source_basis':positiveS,'physical_basis_images':positiveI,'source_necessary_rank4_points':sourceF,'physical_rank4_point_images':positiveF,'physical_exceptional_images':positiveE,'FLAG_count':2,'full_tensor_algorithm_found':False},'formal_pending':True,'global_rank19_claim':False};(HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n');report={'status':'CODE19_ONE_SIX_EXCEPTION_ORBIT_FORCES_A_FLAG_INPUT','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'static_entry_certificates':144,'actual_space_sem_point_normalizations':56,'canonical_k_b_c_cases':len(leaf),'positive_partial_placement_FLAG_count':2,'seconds':time.monotonic()-started,'formal_pending':True,'solver_calls':0,'global_interval':[18,19]};(HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

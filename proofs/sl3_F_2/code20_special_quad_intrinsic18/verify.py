"""Domain-only scalar identities force five independent radical vectors at z254."""
from pathlib import Path
import importlib.util,json,itertools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C
s=importlib.util.spec_from_file_location('Actual',ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
SHAPE=ROOT/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json';PARITY=ROOT/'proofs/sl3_F_2/code20_regular_low_parity18/data.json'
EXPECTED={SHAPE:'a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d',PARITY:'9172df6ac4fd38b0f7eacb74a1bdfebe63416a7bef264f96357c36991fdf0956'}
def combination(B,target):
 piv={}
 for i,b in enumerate(B):
  v=b;m=1<<i
  while v:
   h=v.bit_length()-1
   if h not in piv:piv[h]=(v,m);break
   r,n=piv[h];v^=r;m^=n
 v=target;mask=0
 while v:
  h=v.bit_length()-1;assert h in piv;r,n=piv[h];v^=r;mask^=n
 return [i for i in range(len(B)) if mask>>i&1]
def main():
 for p,h in EXPECTED.items():assert V.sha(p)==h
 S=json.loads(SHAPE.read_text());G=json.loads(PARITY.read_text());HB=S['hook_input_basis'];Q=S['code_columns'];E=S['exceptional_inputs'];z=S['sum_input'];free=[2,5];reg=sorted(set(range(18))-set(free));Y=[y for y in range(1,256) if sum(C.dot(q,y) for q in Q)==6 and y not in E]
 assert HB==[4,2,40,30,100,254] and E==[1,3,29,225] and z==254 and len(Y)==16
 Kbasis=HB[1:];K=C.span(Kbasis);assert len(K)==32 and len(C.basis(K))==5 and z in K
 qU={t:sum(C.dot(q,w)<<i for i,w in enumerate(HB)) for t,q in enumerate(Q)};identity=[];checks=0
 for t,ss in enumerate(S['slot_domains']):
  image={sum(C.dot(c,w)<<i for i,w in enumerate(HB)) for c in ss['domain_elements']}
  if t in reg:
   assert len(image)==2 and qU[t]^1 in image and C.dot(Q[t],z)==1
  else:assert not qU[t] and not C.dot(Q[t],z)
  for w,c in itertools.product(Kbasis,ss['domain_elements']):
   assert C.dot(Q[t],w)*C.dot(c,w)==C.dot(Q[t],z)*C.dot(c,w);checks+=1
  identity.append({'slot':t,'selected_U_covector':qU[t],'opposite_U_domain_image':sorted(image),'selected_sum_input_evaluation':C.dot(Q[t],z),'permitted_opposite_covectors':ss['domain_elements']})
 assert checks==3200
 span_cases=[]
 for omit in [None]+Y:
  records=[]
  for t,q in enumerate(Q):
   active=[y for y in Y if y!=omit and C.dot(q,y)];H=C.span(active)
   assert [c for c in range(256) if all(not C.dot(c,y) for y in H)]==S['slot_domains'][t]['domain_elements']
   for w in Kbasis:
    if C.dot(q,z)==C.dot(q,w):continue
    ids=combination(active,w);subset=[active[i] for i in ids];assert V.xor(subset)==w
    records.append({'slot':t,'radical_vector':w,'retained_active_inputs_used':subset,'selected_sum_input_evaluation':C.dot(q,z),'selected_radical_vector_evaluation':C.dot(q,w)})
  assert len(records)==32
  span_cases.append({'omitted_regular_input':omit,'span_witnesses':records})
 # Independently replay the old one-omission table, preserving its source pin.
 assert {r['omitted_input'] for r in G['all_one_regular_omission_domain_equalities']}==set(Y)
 for record in G['all_one_regular_omission_domain_equalities']:
  omit=record['omitted_input']
  for ss in record['slot_span_records']:
   t=ss['slot'];active=[y for y in Y if y!=omit and C.dot(Q[t],y)];assert active==ss['retained_active_inputs'];assert C.span(ss['support_span_basis'])==C.span(active)
 # Forty semantic XOR certificates in the full domain-matrix relaxation.
 generators=[C.outer(Q[g['slot']],g['b'],g['c']) for g in S['matrix_generators']];rows=S['necessary_source_rows'];rhs=[0]*len(rows)
 necessary=[C.necessary(g)[0] for g in generators];assert rows==[sum(necessary[j][i]<<j for j in range(len(generators))) for i in range(1088)]
 RB,bad=V.rowbasis(rows,rhs);assert not bad;certs=[]
 for i,w in itertools.product(range(8),Kbasis):
  target=sum(sum(((g>>(64*j+8*i+k))&1)*(z>>j&1)*(w>>k&1) for j,k in itertools.product(range(8),repeat=2))%2<<t for t,g in enumerate(generators))
  value,cert=V.functional(RB,target);assert value==0;V.replay(rows,rhs,cert);certs.append({'middle_input_basis_index':i,'radical_vector':w,**cert})
 census=collections.Counter()
 for x in range(1,256):
  rr=[sum((sum(A.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)];rk=len(C.basis(C.span(rr)));assert rk>=4;census[rk]+=1
 assert dict(census)=={4:49,6:206}
 data={'scope':'Code20 needs two rank4 low inputs in its sixteen-point orbit; distinguished exact4 branch impossible for all physical types by domains alone','dependency_sha256':{str(p.relative_to(ROOT)):h for p,h in EXPECTED.items()},'code_columns':Q,'distinguished_inputs':E,'hook_input_basis':HB,'regular_low_inputs':Y,'contraction_sum_input':z,'forced_radical_basis':Kbasis,'forced_radical_elements':sorted(K),'radical_dimension':5,'contraction_rank_upper_bound':3,'actual_nonzero_contraction_rank_lower_bound':4,'domain_coefficient_identities':identity,'retained_active_span_cases':span_cases,'domain_matrix_relaxation_generators':S['matrix_generators'],'domain_matrix_relaxation_equation_labels':S['necessary_equation_labels'],'forty_contraction_zero_certificates':certs,'scalar_identity_checks':checks,'actual_slice_rank_census':dict(census),'mu_or_hook_nonzero_premise_used':False,'exact_rank_one_products_required':False,'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'DOMAIN_ONLY_DISTINGUISHED_CODE20_INTRINSIC_OBSTRUCTION_VERIFIED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'all_domain_scalar_identity_checks':checks,'independent_radical_vectors':5,'base_retained_span_witnesses':32,'one_omission_span_witnesses':512,'one_omission_domain_equalities':288,'contraction_zero_XOR_certificates':40,'nonzero_actual_slices_checked':255,'mu_hook_products_not_used':True,'mixed84_physical_cases_not_needed':True,'selected_code20_regular_rank4_count_lower_bound':2,'selected_code20_total_rank4_count_lower_bound_after_quad_composition':5,'formal_pending':True,'solver_calls':0,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

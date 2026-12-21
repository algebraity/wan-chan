"""Sixteen product certificates and652 explicit matrix-completion minor witnesses."""
from pathlib import Path
import importlib.util,json,itertools,collections
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
s=importlib.util.spec_from_file_location('V',ROOT/'proofs/sl3_F_2/two_low_rank4_obstruction18/verify.py');V=importlib.util.module_from_spec(s);s.loader.exec_module(V);C=V.C
s=importlib.util.spec_from_file_location('Actual',ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/verify.py');A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
SHAPE=ROOT/'proofs/sl3_F_2/code20_special_quad_sixspace18/data.json';HOSTS=ROOT/'proofs/sl3_F_2/code20_special_quad_hosts18/data.json';SYMM=ROOT/'proofs/sl3_F_2/code20_special_quad_host_symmetry18/data.json'

def rows(m):return [m>>(6*i)&63 for i in range(6)]
def rank(rs):
 B={}
 for v in rs:
  while v:
   h=v.bit_length()-1
   if h not in B:B[h]=v;break
   v^=B[h]
 return len(B)
def outer6(b,c):return sum((b>>i&1)*(c>>j&1)<<(6*i+j) for i,j in itertools.product(range(6),repeat=2))
def det(rs,cols):
 n=len(rs);ans=0
 for pp in itertools.permutations(range(n)):
  term=1
  for i,j in enumerate(pp):term&=rs[i]>>cols[j]&1
  ans^=term
 return ans

def minor_witness(rs,n):
 B={};indices=[]
 for i,x in enumerate(rs):
  v=x
  while v:
   h=v.bit_length()-1
   if h not in B:B[h]=v;indices.append(i);break
   v^=B[h]
  if len(indices)==n:break
 assert len(indices)==n
 for cols in itertools.combinations(range(6),n):
  if det([rs[i] for i in indices],cols):return {'row_indices':indices,'column_indices':list(cols),'determinant':1}
 raise AssertionError('Missing minor')

def actual_matrix(x,B):
 M=[sum((sum(A.T[i][j][k]*(x>>i&1) for i in range(8))%2)<<k for k in range(8)) for j in range(8)]
 rr=[sum(C.dot(V.xor(M[i] for i in range(8) if b>>i&1),c)<<j for j,c in enumerate(B)) for b in B]
 return sum(r<<(6*i) for i,r in enumerate(rr))

def main():
 assert V.sha(SHAPE)=='a52f621c8d476f1d8cedb855efb83b366a11bfbdde8ddb24676c2a2d2595460d'
 assert V.sha(HOSTS)=='9289c8dcbcc6be467dcebf4289fb5d7d15b7e0799f707a8dc71d9ca58a2e1281'
 assert V.sha(SYMM)=='a0d493568fef4db30a3b529a468cb38438797f85cd0e104a7f54fcf8ff091511'
 D=json.loads(SHAPE.read_text());B=D['hook_input_basis'];Q=D['code_columns'];L=C.span([120,1]);reg=[t for t in range(18) if t not in (2,5)]
 rt={t:next(r for r in D['slot_domains'][t]['domain_elements'] if r not in L) for t in reg};r6={t:sum(C.dot(rt[t],b)<<i for i,b in enumerate(B)) for t in reg}
 for t in reg:
  assert r6[t]!=0 and {sum(C.dot(v,b)<<i for i,b in enumerate(B)) for v in D['slot_domains'][t]['domain_elements']}=={0,r6[t]}
 cols=[]
 for t in reg:
  q6=sum(C.dot(Q[t],b)<<i for i,b in enumerate(B));v=r6[t]
  cols.append(sum((q6>>i&1)*(v>>j&1)*(v>>k&1)<<(36*i+6*j+k) for i,j,k in itertools.product(range(6),repeat=3)))
 h=sum(int(tuple(sorted((i,j,k))) in [(0,1,2),(0,3,4)] and len({i,j,k})==3)<<(36*i+6*j+k) for i,j,k in itertools.product(range(6),repeat=3))
 assert V.xor(cols)==h and not V.null(cols)
 mr=[sum((g>>i&1)<<j for j,g in enumerate(cols)) for i in range(216)];rhs=[h>>i&1 for i in range(216)];RB,bad=V.rowbasis(mr,rhs);assert not bad;mc=[]
 for i in range(16):
  value,c=V.functional(RB,1<<i);assert value==1;V.replay(mr,rhs,c);mc.append({'regular_slot':reg[i],**c})
 blocks=[]
 for e in D['exceptional_inputs']:
  slots=[t for t in reg if C.dot(Q[t],e)];assert len(slots)==4
  m=V.xor(outer6(r6[t],r6[t]) for t in slots);rs=rows(m);assert rank(rs)==2 and all(not(m>>(6*i+i)&1) for i in range(6))
  blocks.append({'input':e,'regular_slots':slots,'matrix':m,'rows':rs,'row_basis':C.basis(C.span(rs))})
 union=C.basis(C.span([r for b in blocks for r in b['rows']]));assert len(union)==3
 target=json.loads(SYMM.read_text());TB=target['canonical_U_basis'];TE=target['canonical_E'];M=[actual_matrix(e,TB) for e in TE];assert all(rank(rows(m))==4 for m in M)
 allN={0:(0,0)}
 for u,v in itertools.product(range(64),repeat=2):allN.setdefault(outer6(u,v)^outer6(v,u),(u,v))
 assert len(allN)==652
 Ns=sorted(allN);index={n:i for i,n in enumerate(Ns)};pairmap=[[index[outer6(u,v)^outer6(v,u)] for v in range(64)] for u in range(64)];records=[];stats=collections.Counter()
 for n in Ns:
  rr=rows(n);assert rank(rr)<=2 and all(not(n>>(6*i+i)&1) for i in range(6)) and all(rr[i]>>j&1==rr[j]>>i&1 for i,j in itertools.product(range(6),repeat=2))
  completed=[m^n for m in M];bad=next((i for i,m in enumerate(completed) if rank(rows(m))>2),None);rec={'matrix':n,'rows':rr,'outer_pair':list(allN[n])}
  if bad is not None:
   witness=minor_witness(rows(completed[bad]),3);assert det([rows(completed[bad])[i] for i in witness['row_indices']],witness['column_indices'])==1
   rec.update(status='BLOCK_RANK_EXCEEDS_TWO',completed_block=bad,minor=witness)
  else:
   assert all(rank(rows(m))==2 for m in completed);stack=[r for m in completed for r in rows(m)];assert rank(stack)==4
   witness=minor_witness(stack,4);assert det([stack[i] for i in witness['row_indices']],witness['column_indices'])==1
   rec.update(status='COMBINED_ROW_DIMENSION_FOUR',minor=witness)
  stats[rec['status']]+=1;records.append(rec)
 assert stats=={'BLOCK_RANK_EXCEEDS_TWO':648,'COMBINED_ROW_DIMENSION_FOUR':4}
 # Positive control: the required source invariant is achievable for some four-matrix targets.
 assert all(rank(b['rows'])==2 for b in blocks) and rank([r for b in blocks for r in b['rows']])==3
 data={'scope':'Distinguished code20 exact4SEMlow branch impossible; noflag/min6selectedfamilyneeds5SEMlow','sixspace_shape_sha256':V.sha(SHAPE),'physical_host_cover_sha256':V.sha(HOSTS),'actual_host_symmetry_sha256':V.sha(SYMM),'canonical_hook_basis':B,'regular_slot_order':reg,'regular_opposite_quotient_generators':rt,'regular_opposite_restricted_generators':r6,'restricted_product_tensor_columns':cols,'restricted_product_source_rows':mr,'restricted_product_source_rhs':rhs,'product_coefficient_certificates':mc,'canonical_regular_blocks':blocks,'source_combined_row_basis':union,'canonical_actual_host_basis':TB,'canonical_actual_exceptional_points':TE,'canonical_actual_restricted_matrices':M,'rank_at_most_two_N':records,'all4096_outer_pair_matrix_indices':pairmap,'source_block_positive_control':{'N':0,'all_ranks':2,'combined_dimension':3},'formal_pending':True,'global_rank19_claim':False}
 (HERE/'data.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'DISTINGUISHED_FOUR_SEM_BRANCH_PRODUCT_COMPLETION_EXCLUDED','data_sha256':V.sha(HERE/'data.json'),'verifier_sha256':V.sha(Path(__file__)),'mu_certificates':16,'source_block_rank':2,'source_combined_row_dimension':3,'rank2_completion_matrices':652,'outer_pair_coverage':4096,'completion_failure_histogram':dict(stats),'source_positive_control_passed':True,'formal_pending':True,'no_solver_calls':True,'global_interval':[18,19]}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

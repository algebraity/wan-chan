"""Independent complete quotient-entry literal and seven-term parity audit."""
from pathlib import Path
import datetime,hashlib,itertools,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(ROOT/'code/P_6_2'))
from encode import encode
from hankel_rank_five_tail_factorization import hankel_rank_five_tail_factorization_packet

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def conjunction(a,b,c):return [[-c,a],[-c,b],[c,-a,-b]]
def xor(a,b,c):return [[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]]
def base(k):return (0,k) if k<6 else (5,k-5)
def original(slot,i,j):return 369+36*slot+6*i+j

def entry(start,q,s,i,j):
 a,b=base(i+j);old=[original(s+3,i,j),original(s+3,a,b)];left=[start+1+5*q+d for d in range(5)];right=[start+126+13*d+s for d in range(5)];first=start+190+10*(13*q+s);terms=[first+d+1 for d in range(5)];states=[first+6+k for k in range(5)];clauses=[]
 for d in range(5):clauses+=conjunction(left[d],right[d],terms[d])
 current=old[0]
 for operand,target in zip([old[1]]+terms[:4],states):clauses+=xor(current,operand,target);current=target
 clauses+=[[states[-1],-terms[-1]],[-states[-1],terms[-1]]]
 assert len(clauses)==37 and sum(map(len,clauses))==99
 return clauses,old,left,right,terms,states

if __name__=='__main__':
 started=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();paths=['code/P_6_2/encode.py','code/P_6_2/constraints.py','code/P_6_2/hankel_rank_five_tail_factorization.py','code/P_6_2/audit_hankel_rank_five_tail_factorization.py'];before={p:sha(ROOT/p) for p in paths};baseline,factors,gates=encode(6,16,retain_gates=True);assert baseline.variables==12824 and baseline.primary_variables==368
 for s,i,j in itertools.product(range(16),range(6),range(6)):assert gates[36*s+6*i+j]==(factors[0][s][i],factors[1][s][j],original(s,i,j),'and')
 rows=[(i,j) for i in range(1,5) for j in range(6)]+[(5,0)];bases=[base(k) for k in range(11)];assert len(set(rows))==25 and len(set(bases))==11;assert set(rows).isdisjoint(bases) and set(rows+bases)==set(itertools.product(range(6),repeat=2));assert all(a+b==k for k,(a,b) in enumerate(bases));cases=0;calibrations=[]
 for start in [12824,17763,19000]:
  actual=hankel_rank_five_tail_factorization_packet(start);expected=[];used_old=set();used_fresh=set()
  for q,(i,j) in enumerate(rows):
   for s in range(13):
    clauses,old,left,right,terms,states=entry(start,q,s,i,j);expected+=clauses;used_old|=set(old);used_fresh|=set(left+right+terms+states)
  assert actual['clauses']==expected and actual['variables']==start+3440 and actual['input_variables']==start and actual['lean_verified'] is False;assert used_fresh==set(range(start+1,start+3441));assert all(369<=v<=944 for v in used_old);assert len(expected)==12025 and sum(map(len,expected))==32175
  clauses,old,left,right,terms,states=entry(start,0,0,*rows[0])
  for bits in itertools.product([False,True],repeat=12):
   values={old[0]:bits[0],old[1]:bits[1]};values.update(zip(left,bits[2:7]));values.update(zip(right,bits[7:12]));products=[a and b for a,b in zip(bits[2:7],bits[7:12])];values.update(zip(terms,products));operands=[bits[0],bits[1]]+products
   for k,var in enumerate(states):values[var]=bool(sum(operands[:k+2])%2)
   satisfied=all(any(values[abs(v)]==(v>0) for v in clause) for clause in clauses);target=(bits[0]!=bits[1])==bool(sum(products)%2);assert satisfied==target;cases+=1
  calibrations.append({'starting_variables':start,'ending_variables':start+3440,'complete325_entry_ordered_literals_match':True,'fresh_interval_has_exactly3440_distinct_variables':True,'old_pair_atoms_used':len(used_old)})
 assert {p:sha(ROOT/p) for p in paths}==before
 out={'status':'INDEPENDENT_HANKEL_FACTOR_LITERAL_AUDIT_PASSED','started_utc':started,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'sources_sha256':before,'actual_degree_base_pairs':[list(p) for p in bases],'actual_quotient_rows':[list(p) for p in rows],'tail_slots':list(range(3,16)),'all576_baseline_pair_atoms_matched':True,'factor_shapes':[[25,5],[5,13]],'unconstrained_factor_bits':190,'factor_product_states':1625,'seven_term_xor_states':1625,'fresh_variables':3440,'clauses':12025,'signed_literals':32175,'per_entry':{'old_pair_atoms':2,'factor_products':5,'xor_states':5,'final_equality_clauses':2,'clauses':37,'signed_literals':99},'calibrations':calibrations,'local12_primary_bit_assignments':cases,'scope':'Exact complete25row/13tail factor-bit, existing pair-atom, fresh-state and signed-clause binding. Generic rank-five necessity and complete joint Lean extension are separate formal verification obligations; no solver approval or rank result is asserted.'}
 (HERE/'agent4_emitter_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

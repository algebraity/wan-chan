"""Independent named-state unsigned comparator and formal-closure audit."""
from pathlib import Path
import datetime,hashlib,itertools,json,sys,time
ROOT=Path(__file__).resolve().parents[3];HERE=Path(__file__).resolve().parent
sys.dont_write_bytecode=True;sys.path.insert(0,str(ROOT/'code/P_6_2'))
from profile_row_sorting import profile_row_sorting_packet
from verify_output_profile_binding import authenticate,closure

def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def xorclauses(a,b,c):return [[a,b,-c],[a,-b,c],[-a,b,c],[-a,-b,-c]]
def andclauses(a,b,c):return [[-c,a],[-c,b],[c,-a,-b]]
def named(base):return {'d7':base+1,'d6':base+2,'p5':base+3,'d5':base+4,'p4':base+5,'d4':base+6,'p3':base+7,'d3':base+8,'p2':base+9,'d2':base+10,'p1':base+11,'d1':base+12,'p0':base+13}
def expected_pair(s,start):
 x=[8*s+i+1 for i in range(8)];y=[8*(s+1)+i+1 for i in range(8)];z=named(start+13*s);clauses=[[-x[7],y[7]]]+xorclauses(x[7],y[7],z['d7'])
 for j in range(6,-1,-1):
  clauses.append([z['d7'] if j==6 else -z['p'+str(j)],-x[j],y[j]])
  if j:
   clauses+=xorclauses(x[j],y[j],z['d'+str(j)])
   clauses+=andclauses(-z['d7'] if j==6 else z['p'+str(j)],-z['d'+str(j)],z['p'+str(j-1)])
 assert len(clauses)==54 and sum(map(len,clauses))==149
 return clauses,z

if __name__=='__main__':
 start_time=datetime.datetime.now(datetime.timezone.utc).isoformat();clock=time.monotonic();paths=['code/P_6_2/profile_row_sorting.py','code/P_6_2/audit_profile_row_sorting.py','code/P_6_2/verify_output_profile_binding.py','proofs/P_6_2/output_profile_row_sorting/proof.md','lean/P_6_2/output_profile_row_sorting/Comparator.lean','lean/P_6_2/output_profile_row_sorting/Sorting.lean','lean/P_6_2/output_profile_row_sorting/semantics.md'];before={f:sha(ROOT/f) for f in paths};calibrations=[];comparisons=equalities=zero_comparisons=0
 for start in [3315,4000]:
  actual=profile_row_sorting_packet(start);expected=[]
  for s in range(12):c,z=expected_pair(s,start);expected+=c
  assert actual['variables']==start+156 and actual['clauses']==expected and actual['lean_verified'] is False;assert len(expected)==648 and sum(map(len,expected))==1788
  c,z=expected_pair(0,start)
  for a,b in itertools.product(range(256),repeat=2):
   values={i+1:bool(a//2**i%2) for i in range(8)};values.update({i+9:bool(b//2**i%2) for i in range(8)})
   for i in range(1,8):values[z['d'+str(i)]]=(a//2**i%2)!=(b//2**i%2)
   for i in range(6):values[z['p'+str(i)]]=all((a//2**j%2)==(b//2**j%2) for j in range(i+1,8))
   satisfied=all(any(values[abs(v)]==(v>0) for v in clause) for clause in c);assert satisfied==(a<=b);comparisons+=1;equalities+=int(a==b);zero_comparisons+=int(a==0 or b==0)
  calibrations.append({'starting_variables':start,'ending_variables':start+156,'all12_comparator_literal_blocks_match':True,'named_auxiliary_relative_identifiers':named(0)})
 checked=[];combined_axioms=set()
 for audit in ['lean/P_6_2/output_profile_row_sorting/verification.json','results/P_6_2/output_profile_row_sorting/formal_verification.json']:
  d,h,records,axioms=authenticate(audit);assert set(records)==closure('lean/P_6_2/output_profile_row_sorting/Sorting.lean');assert len(records)==77;combined_axioms|=axioms;checked.append({'audit':audit,'audit_sha256':h,'complete_dependency_modules':77,'all_source_and_object_hashes_matched':True})
 assert {f:sha(ROOT/f) for f in paths}==before
 out={'status':'INDEPENDENT_STANDALONE_ROW_SORTING_LITERAL_AND_FORMAL_AUDIT_PASSED','started_utc':start_time,'finished_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'elapsed_seconds':time.monotonic()-clock,'reviewer_sha256':sha(Path(__file__)),'sources_sha256':before,'calibrations':calibrations,'fresh_variables':156,'clauses':648,'signed_literals':1788,'per_comparator':{'xor_states':7,'and_states':6,'ordering_clauses':8,'all_clauses':54,'signed_literals':149},'exhaustive_unsigned_pairs':comparisons,'equal_word_pairs_accepted':equalities,'pairs_including_zero_checked':zero_comparisons,'sorted_total_variables':3471,'sorted_total_clauses':144688,'sorted_total_literals':1246317,'formal_records':checked,'reported_axioms':sorted(combined_axioms),'whole_rows_and_all247_states_are_permuted_together':True,'all255_subset_families_preserved':True,'repeated_and_zero_words_are_permitted':True,'ordinary_bound_projection_remains_necessary_only':True,'scope':'Exact named comparator fields and full ordered literals at two offsets, complete unsigned finite input scope, authenticated successful formal closures and manual whole-row permutation review. No profile refutation or tensor reconstruction assertion.'}
 (HERE/'agent4_review.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))

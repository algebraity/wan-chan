"""Independent exact FLAG five-to-sixteen encoder and intended extension audit."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,sys,time

HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
SOURCE=ROOT/'code/sl3_F_2/flag_near5_live16_capacity18.py'
PACKET=ROOT/'.work/sl3_F_2/flag_near5_live16_packet18.json'
SPIN='eb90c0c451a9616d96cdd86db88caa4a1d58e80da0380e3d5a62183387fc6cc4'
PPIN='bd730420adf7b1ed232aebfebd669ba2b5e9828cb13aa6a381955d9b55a3cb6a'
DATA=P/'flag_slack_lines18/data.json';DPIN='7a84c28af4a3175eedd43e7726a033eb34b8b25355233931f0f612aebb9a6a29'
HP=P/'flag_six_common_lines_capacity18/independent_audit.py'
HPIN='b2a4c44b074dc782313f4b6c62e983cdb1d7b8ae9735fc58faabbcebb8324b7d'
GP=P/'sem12_three_FLAG4_obstruction18/independent_audit.py'
GPIN='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,p):
 s=importlib.util.spec_from_file_location(name,p);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return(a&b).bit_count()%2
def rebuild(H,start,flags):
 e=H.Independent(start);guards=[];records=[]
 for mode in range(3):
  for flag in flags:
   active=[e.evaluation(t,mode,flag['x'])for t in range(18)]
   high=e.threshold(active,6);low=e.threshold([-v for v in active],14);live=[]
   for t in range(18):
    vv=[e.evaluation(t,mode,w)for w in flag['radical_basis']]
    zero=-vv[0]
    for v in vv[1:]:zero=e.AND(zero,-v)
    live.append(-zero)
   last=e.threshold(live,16)[16];guard=[low[14],high[6],last]
   guards.append(guard);records.append({'mode':mode,'flag':flag['x'],'guard':guard})
 preliminary=len(e.clauses);e.clauses.extend(guards)
 return e,guards,records,preliminary
def main():
 started=time.monotonic();assert sha(SOURCE)==SPIN and sha(PACKET)==PPIN and sha(DATA)==DPIN
 assert sha(HP)==HPIN and sha(GP)==GPIN
 H=module('independent_live16_circuits',HP);G=module('independent_live16_actual',GP)
 packet=json.loads(PACKET.read_text());flags=json.loads(DATA.read_text())['flag_directions']
 actual=[x for x in range(1,256)if not any(G.mul(G.mat(x),G.mat(x)))]
 assert len(actual)==21 and[r['x']for r in flags]==actual
 for r in flags:
  assert G.rank(G.rows(r['x']))==4 and G.rank(r['radical_basis'])==4
  assert G.span(r['radical_basis'])==G.radical(r['x'])and r['x']in G.radical(r['x'])
 assert packet['start_var']==1106752 and packet['rank']==18 and packet['status']=='PREPARED_NOT_ADMITTED'
 assert packet['actual_Lean_theorem']=='Sl3Rank.Sl3.FlagStrict.five_own_live_sixteen'and packet['full_CNF_Lean_bridge_pending']
 for name,pin in packet['source_sha256'].items():assert sha(ROOT/name)==pin
 e,guards,records,preliminary=rebuild(H,packet['start_var'],flags)
 assert e.n==packet['variables']==1143112 and e.clauses==packet['clauses']
 assert e.n-e.start==36360 and len(e.clauses)==85527 and preliminary==85464 and len(guards)==63
 assert len(e.counters)==189 and not e.free
 assert all(1<=abs(l)<=432 or e.start<abs(l)<=e.n for c in e.clauses for l in c)
 fresh=[op[-1]for op in e.ops if op[0]!='COUNTER']+[z for vs,cap,outs,steps in e.counters for i,j,z in steps]
 assert len(fresh)==len(set(fresh))==36360 and set(fresh)==set(range(e.start+1,e.n+1))
 countervars={z for vs,cap,outs,steps in e.counters for i,j,z in steps}
 assert all(l>0 and l in countervars for c in guards for l in c)
 expected={z:1 if j==1 else 2 for vs,cap,outs,steps in e.counters for i,j,z in steps}
 observed={z:0 for z in countervars}
 for c in e.clauses:
  for l in c:
   if l<0 and-l in countervars:observed[-l]+=1
 assert observed==expected
 assert sum(op[0]=='AND'for op in e.ops)==3402
 # Exhaust signed De Morgan intermediates, not only an intended output.
 truth=0
 for a,b,c,d,z1,z2,z3 in product((False,True),repeat=7):
  def gate(x,y,z):return(not x or not y or z)and(x or not z)and(y or not z)
  clauses=gate(not a,not b,z1)and gate(z1,not c,z2)and gate(z2,not d,z3)
  intended=(z1==((not a)and(not b))and z2==(z1 and not c)and z3==(z2 and not d))
  assert clauses==intended
  if clauses:assert(not z3)==(a or b or c or d)
  truth+=1
 for point,live in product(range(19),repeat=2):
  guard=18-point>=14 or point>=6 or live>=16
  assert guard==(point!=5 or live>=16);truth+=1
 sys.path.insert(0,str(ROOT/'code/sl3_F_2'));E=module('reviewed_live16_emitter',SOURCE)
 built,counts,recs=E.build();assert built.n==e.n and built.clauses==e.clauses and recs==records and counts==packet['counts']
 positive=[105,243,9,239,95,150,70,184,212,252,210,64,98,36,238,242,0,0]
 examples=[([1]*4+[0]*14,True,'weight4 bypass'),([1]*6+[0]*12,True,'weight6 bypass'),
           ([1]*5+[0]*13,False,'five-live negative intended extension'),(positive,True,'point5 radical16')]
 controls=[]
 for mode in range(3):
  for columns,expect,label in examples:
   raw=[[int(m==mode and(columns[t]>>i&1))for m in range(3)for i in range(8)]for t in range(18)]
   model=e.intended(raw,{})
   bad=[i for i,c in enumerate(e.clauses)if not any(model[abs(l)]==(l>0)for l in c)]
   assert(not bad)==expect and all(i>=preliminary for i in bad)
   assert len(bad)==(0 if expect else 8)
   small,gs,rs,pc=rebuild(H,432,flags);assignment=small.intended(raw,{})
   check,cs,rr=E.build(432,raw)
   assert check.n==small.n and check.clauses==small.clauses and check.model==assignment
   triggers=[]
   for f in flags:
    pt=sum(dot(a,f['x'])for a in columns);ll=sum(any(dot(a,w)for w in f['radical_basis'])for a in columns)
    if pt==5:triggers.append({'FLAG':f['x'],'point_weight':pt,'radical_live':ll})
   if label=='point5 radical16':assert triggers and all(r['radical_live']>=16 for r in triggers)
   controls.append({'selected_mode':mode,'example':label,'all_raw_and_fresh_bits_assigned':True,'clauses_checked':85527,
                    'failed_guards':len(bad),'expected_positive':expect,'triggered_FLAGs':triggers})
 report={'status':'INDEPENDENT_FLAG_POINT5_OWN_LIVE16_POSITIVE_PACKET_PASS','source_sha256':SPIN,'packet_sha256':PPIN,
  'audit_sha256':sha(Path(__file__)),'independent_circuit_helper_sha256':HPIN,'actual_helper_sha256':GPIN,
  'all_actual_FLAG_inputs':actual,'actual_radical_basis_checks':21,'new_variables':36360,'clauses_reconstructed':85527,
  'circuit_clauses':85464,'positive_guards':63,'raw_variables':432,'free_witness_variables':0,
  'raw_plus_fresh_references_only':True,'all_counter_guard_uses_positive':True,'counter_prefixes':189,
  'exact_radical_OR_AND_gates':3402,'local_OR_and_trigger_truth_cases':truth,'controls':controls,
  'control_clause_checks':12*85527,'negative_intended_controls_not_UNSAT_claim':True,'actual_tensor_witness_claim':False,
  'actual_Lean_theorem':packet['actual_Lean_theorem'],'full_CNF_Lean_bridge_pending':True,
  'production_admitted':False,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-started}
 (HERE/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

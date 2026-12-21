"""Independent complete weight-six line packet and existential circuit audit."""
from pathlib import Path
from itertools import product
import importlib.util,json,hashlib,sys,time
P=Path(__file__).resolve().parent;ROOT=P.parents[2]
SOURCE=ROOT/'code/sl3_F_2/flag_six_common_lines_capacity18.py'
PACKET=ROOT/'.work/sl3_F_2/flag_six_common_lines_packet18.json'
SPIN='0eb0800a723adb581bd2d5de234ee551ab02fb66a86de143ba1e6ba0ebc53c7d'
PPIN='89193e090ee613b226e1b964a942b436016c27128d7a1c2c9ecd0e03e59b59a4'
DATA=ROOT/'proofs/sl3_F_2/flag_slack_lines18/data.json'
DPIN='7a84c28af4a3175eedd43e7726a033eb34b8b25355233931f0f612aebb9a6a29'
GP=ROOT/'proofs/sl3_F_2/rank4_segre_geometry_F2/verify.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def module(name,path):
 s=importlib.util.spec_from_file_location(name,path);m=importlib.util.module_from_spec(s);s.loader.exec_module(m);return m
def dot(a,b):return (a&b).bit_count()&1
class Independent:
 def __init__(self,start):
  self.start=self.n=start;self.clauses=[];self.ops=[];self.free=[];self.counters=[]
 def var(self):self.n+=1;return self.n
 def existential(self):
  z=self.var();self.free.append(z);return z
 def XOR(self,a,b):
  z=self.var();self.clauses.extend([[a,b,-z],[a,-b,z],[-a,b,z],[-a,-b,-z]]);self.ops.append(('XOR',a,b,z));return z
 def AND(self,a,b):
  z=self.var();self.clauses.extend([[-a,-b,z],[a,-z],[b,-z]]);self.ops.append(('AND',a,b,z));return z
 def xor(self,vs):
  assert vs;z=vs[0]
  for b in vs[1:]:z=self.XOR(z,b)
  return z
 def evaluation(self,t,m,x):return self.xor([24*t+8*m+i+1 for i in range(8) if x>>i&1])
 def threshold(self,vs,cap):
  previous={};steps=[]
  for i,b in enumerate(vs,1):
   current={}
   for j in range(1,min(i,cap)+1):
    z=self.var();current[j]=z;keep=([previous[j]] if j in previous else [])
    self.clauses.append([-z]+keep+[b])
    if j>1:self.clauses.append([-z]+keep+[previous[j-1]])
    steps.append((i,j,z))
   previous=current
  self.ops.append(('COUNTER',tuple(vs),tuple(steps)));self.counters.append((tuple(vs),cap,previous,steps))
  return previous
 def intended(self,raw,assignments):
  model={24*t+i+1:bool(b) for t,row in enumerate(raw) for i,b in enumerate(row)};model.update(assignments)
  def value(l):return model[abs(l)]==(l>0)
  for op in self.ops:
   if op[0]=='COUNTER':
    vs,steps=op[1:];prefix=[0]
    for v in vs:prefix.append(prefix[-1]+value(v))
    for i,j,z in steps:model[z]=prefix[i]>=j
   else:
    kind,a,b,z=op;model[z]=(value(a)!=value(b)) if kind=='XOR' else(value(a) and value(b))
  assert set(model)==set(range(1,433))|set(range(self.start+1,self.n+1))
  return model
def rebuild(start,flags):
 e=Independent(start);tables=[];projections=[]
 for m in range(3):
  row=[]
  for flag in flags:
   active=[e.evaluation(t,m,flag['x']) for t in range(18)]
   hi=e.threshold(active,7)[7];lo=e.threshold([-a for a in active],13)[13];row.append((active,lo,hi))
  tables.append(row)
 for m in range(3):projections.append([[[e.evaluation(t,m,w) for w in flag['radical_basis']] for t in range(18)] for flag in flags])
 prelim=len(e.clauses);guards=[];records=[]
 for i,flag in enumerate(flags):
  for chosen in range(3):
   active,lo,hi=tables[chosen][i];bypass=[lo,hi];others=[m for m in range(3) if m!=chosen]
   lines=[[e.existential() for _ in range(4)] for _ in range(2)];marks=[[e.existential() for _ in range(18)] for _ in range(2)];supports=[]
   for k,m in enumerate(others):
    guards.append(bypass+lines[k])
    for t in range(18):
     local=bypass+[-active[t]];scalar=marks[k][t]
     for bit,v in enumerate(projections[m][i][t]):guards.extend([local+[-scalar,-lines[k][bit],v],local+[scalar,-v],local+[lines[k][bit],-v]])
    support=[e.AND(a,s) for a,s in zip(active,marks[k])];supports.append(support);guards.append(bypass+[e.threshold(support,2)[2]])
   overlap=[e.AND(a,b) for a,b in zip(*supports)];parity=e.xor(overlap);guards.append(bypass+[-parity])
   records.append({'flag':flag['x'],'selected':chosen,'opposites':others,'lines':lines,'markers':marks,'parity':parity})
 circuit=len(e.clauses);e.clauses.extend(guards)
 return e,records,guards,prelim,circuit
def assignments(raw,flags,records):
 byflag={r['x']:r for r in flags};out={};events=0
 for rec in records:
  x=rec['flag'];active=[dot(sum(row[8*rec['selected']+i]<<i for i in range(8)),x) for row in raw];trigger=sum(active)==6
  events+=trigger
  for k,m in enumerate(rec['opposites']):
   ws=byflag[x]['radical_basis'];values=[sum(dot(sum(row[8*m+i]<<i for i in range(8)),w)<<j for j,w in enumerate(ws)) for row in raw]
   nonzero=[v for v,a in zip(values,active) if a and v];line=nonzero[0] if trigger else 0
   if trigger:assert len(nonzero)>=2 and len(set(nonzero))==1
   for j,z in enumerate(rec['lines'][k]):out[z]=bool(line>>j&1)
   for t,z in enumerate(rec['markers'][k]):out[z]=bool(trigger and active[t] and values[t])
 return out,events
def all_clauses(e,model):return all(any(model[abs(v)]==(v>0) for v in c) for c in e.clauses)
def truth_checks():
 checks=0
 for a,b,z in product((False,True),repeat=3):
  assert all((not a or not b or z,a or not z,b or not z))==(z==(a and b));checks+=1
  assert all((a or b or not z,a or not b or z,not a or b or z,not a or not b or not z))==(z==(a!=b));checks+=1
 for a,b,x,z in product((False,True),repeat=4):
  # Interior one-way threshold: z implies a OR (b AND x).
  clauses=((not z) or a or x,(not z) or a or b)
  assert all(clauses)==((not z) or a or(b and x));checks+=1
  if z==(a or(b and x)):assert all(clauses)
 for bypass,active,marker,line,value in product((False,True),repeat=5):
  cs=(bypass or not active or not marker or not line or value,bypass or not active or marker or not value,bypass or not active or line or not value)
  assert all(cs)==(bypass or not active or value==(marker and line));checks+=1
 # Every nonzero line is covered, with zero or line independently per slot.
 for line,marker in product(range(1,16),range(2)):
  v=line if marker else 0
  assert all(((v>>j)&1)==(marker and ((line>>j)&1)) for j in range(4));checks+=1
 return checks
def main():
 st=time.monotonic();assert sha(SOURCE)==SPIN and sha(PACKET)==PPIN and sha(DATA)==DPIN
 packet=json.loads(PACKET.read_text());flags=json.loads(DATA.read_text())['flag_directions']
 assert packet['start_var']==1051528 and packet['rank']==18 and packet['status']=='PREPARED_NOT_ADMITTED' and packet['actual_Lean_bridge_pending'] is True
 for name,pin in packet['source_sha256'].items():assert sha(ROOT/name)==pin
 assert sha(GP)=='452a627e44b705946038d8876c4fad843a0cc03eff8893b9068c86600de18053'
 G=module('independent_actual',GP);actual=[];geo=0
 for x in range(1,256):
  X=G.matrix(x)
  if not all(v==0 for row in G.mul(X,X) for v in row):continue
  actual.append(x)
 assert [r['x'] for r in flags]==actual and len(actual)==21
 for r in flags:
  B=r['radical_basis'];M=[sum(G.tau(G.matrix(r['x']),G.matrix(1<<i),G.matrix(1<<j))<<j for j in range(8)) for i in range(8)]
  rad={x for x in range(256) if all(not dot(x,row) for row in M)};assert G.rank(M)==4 and G.rank(B)==4 and G.span(B)==rad;geo+=64
 e,records,guards,prelim,circuit=rebuild(packet['start_var'],flags)
 assert e.n==packet['variables']==1085998 and e.clauses==packet['clauses'] and len(e.clauses)==104679
 assert len(guards)==27531 and len(records)==63 and len(e.free)==2772 and len(set(e.free))==2772
 assert prelim==56106 and circuit==77148
 assert all(abs(v)<=432 or packet['start_var']<abs(v)<=e.n for c in e.clauses for v in c)
 countervars={z for vs,cap,outs,steps in e.counters for i,j,z in steps}
 assert all(v>0 for c in guards for v in c if abs(v) in countervars)
 assert len(e.counters)==252
 allocated=e.free+[op[-1] for op in e.ops if op[0]!='COUNTER']+[z for vs,cap,outs,steps in e.counters for i,j,z in steps]
 assert len(allocated)==len(set(allocated))==e.n-e.start and set(allocated)==set(range(e.start+1,e.n+1))
 # Clauses defining each threshold are its only negative occurrences.
 expected_negative={z:(1 if j==1 else 2) for vs,cap,outs,steps in e.counters for i,j,z in steps}
 observed={z:0 for z in countervars}
 for c in e.clauses:
  for v in c:
   if v<0 and -v in countervars:observed[-v]+=1
 assert observed==expected_negative
 # Compare the frozen emitter against the independently rebuilt packet.
 sys.path.insert(0,str(ROOT/'code/sl3_F_2'));E=module('reviewed_emitter',SOURCE);enc,counts,recs=E.build();assert enc.n==e.n and enc.clauses==e.clauses and recs==records and counts==packet['counts']
 truth=truth_checks();controlinfo=[];controlclauses=0
 for weight in range(19):assert ((18-weight>=13) or(weight>=7))==(weight!=6)
 for weights in ((6,6,6),(6,7,8),(5,7,8)):
  raw=[[int(i==0 and t<weights[m]) for m in range(3) for i in range(8)] for t in range(18)]
  own,recs,gs,_,_=rebuild(432,flags);free,events=assignments(raw,flags,recs);model=own.intended(raw,free);assert all_clauses(own,model)
  checked,cs,rs=E.build(432,raw);assert checked.clauses==own.clauses and checked.n==own.n and checked.model==model and cs['appended_clauses']==104679
  controlinfo.append({'point1_weights':weights,'all_flag_mode_weight6_events':events,'all_104679_clauses_checked':True});controlclauses+=len(own.clauses)
 # A deliberately non-tensor raw tuple with odd overlap is rejected by parity.
 raw=[[int(i==0 and t<(6,5,8)[m]) for m in range(3) for i in range(8)] for t in range(18)]
 own,recs,gs,_,_=rebuild(432,flags);free,events=assignments(raw,flags,recs);bad=own.intended(raw,free)
 chosen=next(r for r in recs if r['flag']==1 and r['selected']==0);assert bad[chosen['parity']] is True and not all_clauses(own,bad)
 report={'status':'INDEPENDENT_WEIGHT6_FREE_LINES_POSITIVE_COUNTER_AND_PACKET_PASS','source_sha256':SPIN,'packet_sha256':PPIN,'audit_sha256':sha(Path(__file__)),
  'new_variables':e.n-packet['start_var'],'clauses_reconstructed':len(e.clauses),'guard_clauses':len(guards),'raw_bits':432,'free_line_bits':504,'free_marker_bits':2268,
  'actual_flag_inputs':21,'actual_matrix_cells':geo,'local_truth_cases':truth,'exact_trigger_weight_cases':19,'one_direction_counters':len(e.counters),'all_counter_guard_uses_positive':True,
  'controls':controlinfo,'synthetic_control_clauses_checked':controlclauses,'odd_intersection_negative_control_rejected':True,
  'full_existential_lines_and_markers_retained':True,'nontrigger_intended_bypass_available':True,'weight7_not_constrained_by_trigger':True,
  'formal_bridge_pending':True,'production_admitted':False,'solver_calls':0,'global_rank_claim':None,'seconds':time.monotonic()-st}
 (P/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

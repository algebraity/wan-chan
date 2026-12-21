"""Separate raw-input/fresh-gate Upper8 emitter audit; no production action."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,sys,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2]
sys.path.insert(0,str(ROOT/'code/sl3_F_2'))
import sem12_upper8_live12_fresh_capacity18 as M
from flag_six_common_lines_capacity18 import Encoder
SOURCE='2439a562b7371cee4f94a8f2ca29eb566551b9e1205c3f6a45f32242f82d6ceb'
BODY='d36a7d8ad2f77246c55baa0af15c6a57a39f186ff0c2eefbf64ad8e54f185993'
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 start=time.monotonic();own=sha(H/'independent_audit.py');assert sha(M.__file__)==SOURCE
 prep=ROOT/'results/sl3_F_2/sem12_upper8_live12_fresh_capacity18/preparation.json';prepsha=sha(prep);primary=json.loads(prep.read_text())
 manifest=ROOT/'.work/sl3_F_2/admitted_tau18.json';manifestsha=sha(manifest)
 helper=H.parent/'semisimple_near5_thirteen_mu1_H5_Hrank3_J7_obstruction18/independent_geometry.py'
 assert sha(helper)=='c1f1bcc2a4e3896353c2c20a49f961e84147928a4fc3fa0697ee0fe7b898d07e'
 s=importlib.util.spec_from_file_location('upper8_separate_actual_matrix',helper);G=importlib.util.module_from_spec(s);s.loader.exec_module(G);T=G.actual();dot=G.parity
 def matrix(v):return (((v>>6)&1,v&1,(v>>1)&1),((v>>2)&1,((v>>6)^(v>>7))&1,(v>>3)&1),((v>>4)&1,(v>>5)&1,(v>>7)&1))
 centers={x for x in range(1,256)if G.multiply(matrix(x),matrix(x))==matrix(x)};rows=M.sem_rows()
 assert len(centers)==28 and {r['x']for r in rows}==centers
 for r in rows:
  W={v for v in range(256)if not T[r['x']][v]};assert len(W)==16 and G.span(r['radical_basis'])==W and G.rank(T[r['x']])==4 and r['x']in W
 enc,counts,origins=M.build();assert counts==primary['counts']==dict(start_var=1235953,variables=1282879,new_variables=46926,circuit_clauses=112104,guard_clauses=84,appended_clauses=112188,new_mathematical_witness_variables=0,raw_inputs_and_fresh_variables_only=True)
 assert origins==primary['origins']and enc.clauses[counts['circuit_clauses']:]==[r['guard']for r in origins]
 assert len(origins)==len({(r['mode'],r['SEM'])for r in origins})==84 and {(r['mode'],r['SEM'])for r in origins}==set(product(range(3),centers))
 assert all(1<=abs(z)<=432 or M.START<abs(z)<=enc.n for c in enc.clauses for z in c)
 assert {abs(z)for c in enc.clauses for z in c if abs(z)>432}==set(range(M.START+1,enc.n+1))
 def gates(cap):return sum(min(i,cap)for i in range(1,19))
 cursor=M.START
 for r in origins:
  cursor+=18*(r['SEM'].bit_count()-1)+gates(10);low=cursor
  cursor+=18*sum(w.bit_count()-1 for w in r['radical_basis'])+54+gates(13);high=cursor
  cursor+=gates(7);live_low=cursor
  assert r['guard']==[low,live_low,high]and [r[k]for k in ['point_low8','live_low11','live_high13']]==r['guard']
 assert cursor==enc.n
 body=hashlib.sha256()
 for c in enc.clauses:body.update((' '.join(map(str,c))+' 0\n').encode())
 assert body.hexdigest()==primary['suffix_dimacs_body_sha256']==BODY;del enc
 primitive=0
 for op in ['AND','XOR']:
  for sx,sy in product([-1,1],repeat=2):
   e=Encoder(432,None);z=getattr(e,op)(sx,2*sy)
   for x,y,out in product([False,True],repeat=3):
    values={1:x,2:y,z:out};sat=all(any(values[abs(v)]==(v>0)for v in c)for c in e.clauses)
    a=x if sx>0 else not x;b=y if sy>0 else not y;truth=a and b if op=='AND'else a!=b
    assert sat==(out==truth);primitive+=1
 recurrence=0
 for i in range(1,20):
  for j in range(1,min(i,13)+1):
   for prev,bit,keep,lower in product(range(i),range(2),range(2),range(2)):
    if keep and prev<j or lower and prev<j-1:continue
    allowed=(keep or bit)and(j==1 or keep or lower)
    if allowed:assert prev+bit>=j
    if prev+bit>=j:assert(prev>=j or bit)and(j==1 or prev>=j or prev>=j-1)
    recurrence+=1
 assert all((w<=8 or l<=11 or l>=13)==(w<=8 or l!=12)for w,l in product(range(19),repeat=2))
 truths=boundary=forbidden=0
 def check(cols,mode):
  nonlocal truths
  raw=[[int(m==mode and(cols[t]>>b&1))for m in range(3)for b in range(8)]for t in range(18)];e,c,records=M.build(raw)
  assert all(any(e.value(v)for v in clause)for clause in e.clauses[:c['circuit_clauses']])
  for r in records:
   cc=cols if r['mode']==mode else [0]*18;w=sum(dot(a,r['SEM'])for a in cc);l=sum(any(dot(a,q)for q in r['radical_basis'])for a in cc)
   expected=(w<=8,l<=11,l>=13);assert tuple(e.value(v)for v in r['guard'])==expected and any(expected)==(w<=8 or l!=12);truths+=3
  return e,records
 rec=next(r for r in rows if r['x']==64)
 u=next(a for a in range(256)if dot(a,64));v=next(a for a in range(256)if not dot(a,64)and any(dot(a,q)for q in rec['radical_basis']))
 for mode,w,l in product(range(3),[7,8,9],[11,12,13]):
  e,rr=check([u]*w+[v]*(l-w)+[0]*(18-l),mode);r=next(r for r in rr if r['mode']==mode and r['SEM']==64)
  assert any(e.value(z)for z in r['guard'])==(w<=8 or l!=12);boundary+=1
 for mode,r0 in product(range(3),rows):
  u=next(a for a in range(256)if dot(a,r0['x']));v=next(a for a in range(256)if not dot(a,r0['x'])and any(dot(a,q)for q in r0['radical_basis']))
  e,rr=check([u]*9+[v]*3+[0]*6,mode);r=next(r for r in rr if r['mode']==mode and r['SEM']==r0['x']);assert not any(e.value(z)for z in r['guard']);forbidden+=1
 e,rr=check([0]*18,0);assert all(any(e.value(v)for v in c)for c in e.clauses)and len(primary['synthetic_controls'])==28
 # Independent 19-slot guard allocation, not the subject's D19 helper.
 terms=json.loads((ROOT/'data/D19_F2.json').read_text())['terms'];assert len(terms)==19
 units=[matrix(1<<i)for i in range(8)];gram=[[sum(G.multiply(a,b)[i][i]for i in range(3))&1 for b in units]for a in units];assert gram==M.circuits.GRAM
 raw=[t['a']+t['b']+[sum(gram[i][j]*t['c'][j]for j in range(8))&1 for i in range(8)]for t in terms]
 for i,j,k in product(range(8),repeat=3):assert sum(t[i]*t[8+j]*t[16+k]for t in raw)&1==dot(T[1<<i][1<<j],1<<k)
 e=Encoder(456,raw);D=[]
 for mode,r in product(range(3),rows):
  bits=[list(range(24*t+8*mode+1,24*t+8*mode+9))for t in range(19)]
  active=[M.circuits.evaluation(e,row,r['x'])for row in bits];low=e.thresholds([-z for z in active],11)[11];live=[]
  for row in bits:
   projections=[M.circuits.evaluation(e,row,w)for w in r['radical_basis']];zero=-projections[0]
   for p in projections[1:]:zero=e.AND(zero,-p)
   live.append(-zero)
  high=e.thresholds(live,13)[13];live_low=e.thresholds([-z for z in live],8)[8]
  cols=[sum(t[8*mode+b]<<b for b in range(8))for t in raw];w=sum(dot(a,r['x'])for a in cols);l=sum(any(dot(a,q)for q in r['radical_basis'])for a in cols)
  values=(w<=8,l<=11,l>=13);assert tuple(e.value(z)for z in [low,live_low,high])==values
  D.append(dict(mode=mode,SEM=r['x'],point=w,live=l,guard=any(values)))
 assert all(any(e.value(v)for v in c)for c in e.clauses)and D==primary['D19_control']['truth_table']
 assert primary['D19_control']['separate_19_slot_gate_allocation']and not primary['D19_control']['rank18_theorem_applied_to_rank19']and not primary['D19_control']['production_18_slot_counter_literals_reused']
 assert sum(not r['guard']for r in D)==primary['D19_control']['false_guards']==0
 assert sha(manifest)==manifestsha and sha(prep)==prepsha and sha(M.__file__)==SOURCE and sha(H/'independent_audit.py')==own
 out=dict(status='SEPARATE_RAW_ONLY_SEM_LIVE12_UPPER8_PYTHON_EMITTER_REVIEW_PASS',audit_source_sha256=own,subject_source_sha256=SOURCE,preparation_receipt_sha256=prepsha,
  counts=counts,suffix_dimacs_body_sha256=BODY,separate_explicit_actual_SEM_centers_and_radicals=28,all84_guard_addresses_rebuilt=True,only_raw432_or_fresh_variables=True,
  signed_primitive_truth_cases=primitive,positive_threshold_local_soundness_and_exact_extension_cases=recurrence,boundary_controls=boundary,forbidden_targets_all84_mode_centers=forbidden,direct_guard_threshold_truths=truths,all84_positive_zero_input_extension=True,
  actual_D19_tensor_cells=512,separate_D19_threshold_truths=252,separate_D19_false_guards=0,no_rank18_theorem_applied_to19=True,no_subject_semantic_check_extension_or_D19_helper_run=True,
  no_CNF_or_proof_history_written=True,production_manifest_unchanged=True,full_Lean_model_or_CNF_bytes_not_claimed=True,production_admitted=False,whole_SEM12_or_global_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

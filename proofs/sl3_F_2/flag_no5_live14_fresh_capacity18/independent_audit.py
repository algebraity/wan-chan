"""Agent4 isolated RAM-only bridge inspection; no production mutation."""
from pathlib import Path
import sys,hashlib,json,importlib.util,time
from itertools import product
R=Path('/hdd/math/sl3_tensor_rank');C=R/'code/sl3_F_2';sys.path.insert(0,str(C))
import flag_no5_live14_fresh_capacity18 as M
from flag_six_common_lines_capacity18 import Encoder
start=time.monotonic()
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
source=sha(M.__file__);assert source=='18d187fb719423473e33328f5b20fcd91f30596a7f6c07c1433e843850e9ac62'
manifest=R/'.work/sl3_F_2/admitted_tau18.json';manifest_before=sha(manifest)
enc,counts,origins=M.build();assert counts==dict(start_var=1143112,variables=1179031,new_variables=35919,circuit_clauses=84582,point_clauses=63,live_clauses=63,appended_clauses=84708,new_mathematical_witness_variables=0,raw_inputs_and_fresh_variables_only=True)
assert enc.clauses[counts['circuit_clauses']:] == [r['point_guard']for r in origins]+[r['live_guard']for r in origins]
assert all(1<=abs(v)<=432 or 1143112<abs(v)<=enc.n for c in enc.clauses for v in c)
# Independently derive every literal address from gate/counter counts.
cursor=1143112
for record in origins:
 cursor+=18*(record['flag'].bit_count()-1)
 cursor+=sum(min(i,6)for i in range(1,19));high=cursor
 cursor+=sum(min(i,14)for i in range(1,19));low=cursor
 assert record['point_guard']==[low,high]
 cursor+=18*sum(w.bit_count()-1 for w in record['radical_basis'])
 cursor+=18*3
 cursor+=sum(min(i,14)for i in range(1,19))
 assert record['live_guard']==[cursor]
assert cursor==enc.n
h=hashlib.sha256();h.update(f'p cnf {enc.n} {len(enc.clauses)}\n'.encode())
for c in enc.clauses:h.update((' '.join(map(str,c))+' 0\n').encode())
assert h.hexdigest()=='fb9f6d1ecef676e477f9a1b52645ee3737b61f5cd04890b52f49e5a9a0b06caf'
# Point threshold names checked directly against all exact eighteen-count
# possibilities. Neither low4 nor high6 is negated in the final guard.
assert all((18-n>=14 or n>=6)==(n!=5)for n in range(19))
# Exhaustive local soundness/extension calibration of the one-direction
# sequential threshold recurrence for all prefix lengths up to18.
truths=0
for i in range(1,19):
 for j in range(1,min(i,14)+1):
  for previous_count in range(i):
   for bit in range(2):
    for keep in range(2):
     if keep and previous_count<j:continue
     for previous_lower in range(2):
      if previous_lower and previous_count<j-1:continue
      allowed=bool(keep or bit)and(j==1 or bool(keep or previous_lower))
      if allowed:assert previous_count+bit>=j
      exact=previous_count+bit>=j
      if exact:
       assert(previous_count>=j or bit)and(j==1 or previous_count>=j or previous_count>=j-1)
      truths+=1
# All actual FLAG rows are verified independently as nilpotent rank4 inputs.
hp=R/'proofs/sl3_F_2/semisimple_near5_thirteen_mu1_P4H3_high_profile_obstruction18/independent_audit.py'
assert sha(hp)=='ec94d8c3cb9b88e08b7884952afc59f4225be60d2d211a61a8f6d91d41dfac47'
s=importlib.util.spec_from_file_location('no5_live14_independent_actual',hp);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
flags={x for x in range(1,256)if A.rank(A.rows(x))==4 and not A.mm(A.M[x],A.M[x])}
assert{z['x']for z in M.flag_rows()}==flags and len(flags)==21
for z in M.flag_rows():assert A.span(z['radical_basis'])=={v for v in range(256)if not A.image(z['x'],v)}
# Genuine rank19 positive tensor calibration remains separately allocated:
# its two no5 failures are recorded; the18-slot theorem is not applied.
d19=M.actual_D19_control();assert d19['false_point_guards']==2 and d19['false_live_guards']==0 and not d19['rank18_theorem_applied_to_rank19']
# Original18 examples and stronger targeted threshold-boundary controls.
base=M.synthetic_controls();assert len(base)==19 and base[-1]['false_guards']==0 and base[-1]['all_suffix_clauses_satisfied']
controls=[]
for mode in range(3):
 for target in M.flag_rows():
  # For every mode/FLAG combination use both a point-one direction and a
  # point-zero but radical-live direction, retaining all18 original slots.
  x=target['x'];W=A.span(target['radical_basis'])
  one=next(c for c in range(256)if A.dot(c,x))
  zero_live=next(c for c in range(256)if not A.dot(c,x)and any(A.dot(c,w)for w in W))
  tests=[(4,14)]
  if target['x']==1:tests=[(0,0),(4,13),(4,14),(5,13),(5,14),(6,13),(6,14),(18,18)]
  for point,live in tests:
   cols=[one]*point+[zero_live]*(live-point)+[0]*(18-live)
   raw=[[int(m==mode and cols[t]>>b&1)for m in range(3)for b in range(8)]for t in range(18)]
   q,ct,rs=M.build(raw);assert all(any(q.value(v)for v in c)for c in q.clauses[:ct['circuit_clauses']])
   record=next(r for r in rs if r['mode']==mode and r['flag']==x)
   observed=tuple(any(q.value(v)for v in record[k])for k in('point_guard','live_guard'))
   assert observed==(point!=5,live>=14)
   controls.append((mode,x,point,live,observed))
assert len(controls)==84 and sha(manifest)==manifest_before and sha(M.__file__)==source
report=dict(status='INDEPENDENT_RAW_ONLY_NO5_LIVE14_EMITTER_PREPARATION_PASS',source_sha256=source,audit_source_sha256=sha(__file__),
 counts=counts,suffix_DIMACS_sha256=h.hexdigest(),all63fresh_point_and_live_literal_addresses_reconstructed=True,all_suffix_clauses_reference_only_raw432_and_new_vars=True,
 counter_local_truth_cases=truths,actual_FLAG_inputs=21,original_synthetic_controls=19,targeted_mode_FLAG_boundary_controls=84,
 actual_D19_tensor_cells=512,rank19_false_point_guards=2,rank19_false_live_guards=0,rank18_theorem_applied_to_rank19=False,
 production_manifest_unchanged=True,production_admission_claim=False,full_actual_Lean_replay_not_performed=True,
 no_CNF_or_proof_history_written=True,seconds=time.monotonic()-start)
(Path(__file__).resolve().parent/'independent_audit.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))

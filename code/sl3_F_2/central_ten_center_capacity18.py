"""Prepare conditional central-space live-eleven guards in memory only.

No production mutation or mathematical admission is performed here. The full
actual Lean bridge and root admission are separate prerequisites.
"""
from pathlib import Path
import argparse,hashlib,importlib.util,json
import pencil_capacity18 as circuits
from flag_six_common_lines_capacity18 import Encoder
from ram_cdcl import REPO

START=1143112
DATA=REPO/'proofs/sl3_F_2/semisimple_central_hyperplane_ten_center_profiles_F2/data.json'
DATA_SHA='c8327a1d3eca795f095fe97cc9e83d648c2bbe82dca0d8593ce19ee40a3dd026'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def directions():
 assert sha(DATA)==DATA_SHA
 rows=[r for r in json.loads(DATA.read_text())['actual196_center_weight_bounds']if r['center_weight_upper']==4]
 rows.sort(key=lambda r:(r['SEM_input'],tuple(r['central_E_basis'])))
 assert len(rows)==84 and len({r['SEM_input']for r in rows})==28
 return rows
def build(start=START,slots=18,raw=None):
 assert slots>=11 and start>=24*slots
 if raw is not None:assert len(raw)==slots and all(len(r)==24 and set(r)<={0,1}for r in raw)
 rows=directions();enc=Encoder(start,raw);table={}
 for mode in range(3):
  for x in sorted({r['SEM_input']for r in rows}):
   act=[circuits.evaluation(enc,list(range(24*t+8*mode+1,24*t+8*mode+9)),x)for t in range(slots)]
   high=enc.thresholds(act,6)[6];low=enc.thresholds([-v for v in act],slots-4)[slots-4]
   table[mode,x]=[low,high]
 guards=[];records=[]
 for mode in range(3):
  for r in rows:
   live=[]
   for t in range(slots):
    bits=list(range(24*t+8*mode+1,24*t+8*mode+9))
    vals=[circuits.evaluation(enc,bits,e)for e in r['central_E_basis']]
    zero=enc.AND(enc.AND(-vals[0],-vals[1]),-vals[2]);live.append(-zero)
   threshold=enc.thresholds(live,11)[11]
   guard=table[mode,r['SEM_input']]+[threshold];guards.append(guard)
   records.append(dict(mode=mode,SEM_input=r['SEM_input'],E_basis=r['central_E_basis'],guard=guard))
 preliminary=len(enc.clauses);enc.clauses.extend(guards)
 return enc,dict(slots=slots,centered_spaces=84,mode_guards=252,new_variables=enc.n-start,
  circuit_clauses=preliminary,guard_clauses=252,appended_clauses=len(enc.clauses),free_witness_variables=0),records
def semantic_guard(columns,x,E):
 dot=lambda a,b:(a&b).bit_count()%2
 wt=sum(dot(c,x)for c in columns);live=sum(any(dot(c,e)for e in E)for c in columns)
 return wt!=5 or live>=11
def verify_extension(raw,slots,label):
 enc,counts,rows=build(24*slots,slots,raw)
 assert all(z in enc.model for z in range(1,enc.n+1))
 assert all(any(enc.value(z)for z in c)for c in enc.clauses[:counts['circuit_clauses']])
 direct=[]
 for r in rows:
  cols=[sum(raw[t][8*r['mode']+i]<<i for i in range(8))for t in range(slots)]
  expect=semantic_guard(cols,r['SEM_input'],r['E_basis']);observed=any(enc.value(z)for z in r['guard']);assert expect==observed
  direct.append(expect)
 return dict(control=label,slots=slots,variables=enc.n,clauses=len(enc.clauses),guard_truths_checked=252,
  all_circuit_clauses_pass=True,direct_guard_truths_match=True,failed_intended_guards=direct.count(False),
  solver_calls=0,negative_CNF_UNSAT_claim=False)
def controls():
 out=[]
 for mode in range(3):
  for weight in [4,5,6]:
   cols=[64]*weight+[0]*(18-weight)
   raw=[[int(m==mode and(c>>i&1))for m in range(3)for i in range(8)]for c in cols]
   r=verify_extension(raw,18,f'synthetic point pattern mode{mode} weight{weight}')
   assert (r['failed_intended_guards']>0)==(weight==5);out.append(r)
 terms=json.loads((REPO/'data/D19_F2.json').read_text())['terms'];assert len(terms)==19
 raw=[t['a']+t['b']+[sum(circuits.GRAM[k][j]*t['c'][j]for j in range(8))%2 for k in range(8)]for t in terms]
 act=REPO/'proofs/sl3_F_2/sem12_three_FLAG4_obstruction18/independent_audit.py'
 assert sha(act)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 spec=importlib.util.spec_from_file_location('capacity_actual19_control',act);A=importlib.util.module_from_spec(spec);spec.loader.exec_module(A)
 for i in range(8):
  for j in range(8):
   for k in range(8):assert sum(t[i]*t[8+j]*t[16+k]for t in raw)%2==A.tr(1<<i,1<<j,1<<k)
 r=verify_extension(raw,19,'actual D19 trace-bracket witness, all512 coefficients rechecked')
 assert r['failed_intended_guards']==0;out.append(r);return out
def main():
 p=argparse.ArgumentParser();p.add_argument('--audit-out',required=True);args=p.parse_args()
 enc,counts,rows=build();digest=hashlib.sha256()
 digest.update(f'p cnf {enc.n} {len(enc.clauses)}\n'.encode())
 for c in enc.clauses:
  assert all(1<=abs(v)<=432 or START<abs(v)<=enc.n for v in c)
  digest.update((' '.join(map(str,c))+' 0\n').encode())
 sources=[Path(__file__),Path(circuits.__file__),REPO/'code/sl3_F_2/flag_six_common_lines_capacity18.py',REPO/'code/sat/check_centralizer.py',DATA]
 out=dict(status='IN_RAM_CONDITIONAL_CAPACITY_PREPARATION_PASS_ACTUAL_LEAN_AND_ADMISSION_PENDING',start_var=START,variables=enc.n,clauses=len(enc.clauses),
  counts=counts,in_memory_suffix_DIMACS_sha256=digest.hexdigest(),source_sha256={str(q.relative_to(REPO)):sha(q)for q in sources},
  controls=controls(),CNF_or_proof_history_written_to_disk=False,production_admitted=False,global_rank_claim=None)
 Path(args.audit_out).write_text(json.dumps(out,indent=2)+'\n');print(json.dumps({k:v for k,v in out.items()if k!='controls'},indent=2))
if __name__=='__main__':main()

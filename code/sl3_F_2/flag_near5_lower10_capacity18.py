"""Prepare positive FLAG two-fives => remaining-weight-at-least-ten guards."""
import argparse,hashlib,json
from pathlib import Path
import pencil_capacity18 as circuits
from flag_near5_live_profile18 import flags
from flag_six_common_lines_capacity18 import Encoder
from ram_cdcl import REPO
START=1085998

def build(start=START,raw=None):
 assert start>=432
 if raw is not None:assert len(raw)==18 and all(len(row)==24 and set(row)<={0,1} for row in raw)
 enc=Encoder(start,raw);tables=[]
 for mode in range(3):
  rows=[]
  for x in flags():
   active=[circuits.evaluation(enc,list(range(24*t+8*mode+1,24*t+8*mode+9)),x) for t in range(18)]
   high=enc.thresholds(active,10)
   low=enc.thresholds([-v for v in active],14)
   rows.append(dict(low4=low[14],high6=high[6],high10=high[10]))
  tables.append(rows)
 preliminary=len(enc.clauses);guards=[]
 for i in range(21):
  for selected in range(3):
   other=[m for m in range(3) if m!=selected]
   guards.append([tables[m][i][key] for m in other for key in ("low4","high6")]+[tables[selected][i]["high10"]])
 enc.clauses.extend(guards)
 return enc,dict(circuit_clauses=preliminary,positive_lower10_guards=len(guards),flag_inputs=21,
  new_variables=enc.n-start,appended_clauses=len(enc.clauses),minimum_remaining_weight=10)

def controls():
 results=[]
 for weights,expect in [((10,5,5),True),((5,10,5),True),((5,5,10),True),((6,7,8),True),((4,5,6),True),((9,5,5),False)]:
  raw=[[int(i==0 and t<weights[m]) for m in range(3) for i in range(8)] for t in range(18)]
  enc,counts=build(432,raw)
  assert all(v in enc.model for v in range(1,enc.n+1))
  bad=[i for i,c in enumerate(enc.clauses) if not any(enc.value(lit) for lit in c)]
  assert all(i>=counts["circuit_clauses"] for i in bad)
  assert (not bad)==expect
  results.append(dict(point1_weights=weights,clauses_checked=len(enc.clauses),all_variables_assigned=True,
   intended_extension_satisfies_tail=not bad,expected=expect,failed_guard_count=len(bad),
   solver_called=False,actual_full_tensor_witness_claim=False,negative_CNF_UNSAT_claim=False))
 return results

def main():
 p=argparse.ArgumentParser();p.add_argument("--out",required=True);p.add_argument("--audit-out",required=True)
 args=p.parse_args();enc,counts=build()
 assert counts["positive_lower10_guards"]==63
 assert all(1<=abs(lit)<=432 or START<abs(lit)<=enc.n for c in enc.clauses for lit in c)
 dependencies=[Path(__file__),REPO/"code/sl3_F_2/pencil_capacity18.py",REPO/"code/sl3_F_2/flag_near5_live_profile18.py",
  REPO/"code/sl3_F_2/flag_six_common_lines_capacity18.py",REPO/"code/sat/check_centralizer.py"]
 packet=dict(rank=18,start_var=START,variables=enc.n,clauses=enc.clauses,counts=counts,status="PREPARED_NOT_ADMITTED",
  actual_Lean_lower10_bridge_pending=True,full_CNF_Lean_bridge_pending=True,
  source_sha256={str(q.relative_to(REPO)):hashlib.sha256(q.read_bytes()).hexdigest() for q in dependencies})
 out=Path(args.out);out.write_text(json.dumps(packet,separators=(",",":"))+"\n")
 report={k:v for k,v in packet.items() if k!="clauses"}
 report.update(packet_sha256=hashlib.sha256(out.read_bytes()).hexdigest(),synthetic_intended_controls=controls(),
  production_admitted=False,global_rank_claim=None)
 Path(args.audit_out).write_text(json.dumps(report,indent=2)+"\n");print(json.dumps(report,indent=2))
if __name__=="__main__":main()

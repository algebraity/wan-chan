"""Freeze tiny completeness CNFs and exact336 unblocked positive assignments."""
from pathlib import Path
import importlib.util,hashlib,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=ROOT/'code/sl3_F_2/triangle_free_min6_blocked_lifts18.py'
if not p.exists():p=ROOT/'.work/analytic/triangle_free_min6_blocked_lifts18.py'
s=importlib.util.spec_from_file_location('BlockedLift',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 queries=[];controls=[];checks=0
 for typ in range(2):
  e,forms,m=Q.build(typ,True);queries.append(m)
  unblocked,uf,um=Q.build(typ,False);cases=[r for r in Q.LIFTS if r['residual_type']==typ]
  for j,rec in enumerate(cases):
   values=rec['ordered_forms'];Q.verify(values,typ);model=Q.intended_model(unblocked,uf,values)
   assert all(any(model[abs(v)]==(v>0) for v in row) for row in unblocked.clauses)
   bmodel=Q.intended_model(e,forms,values)
   bad=[k for k,row in enumerate(e.clauses) if not any(bmodel[abs(v)]==(v>0) for v in row)]
   assert bad==[m['clauses_before_blocks']+j];checks+=len(unblocked.clauses)+len(e.clauses)
  ce,cf,cm=Q.build(typ,False,0);model=Q.intended_model(ce,cf,cases[0]['ordered_forms']);assert all(any(model[abs(v)]==(v>0) for v in row) for row in ce.clauses)
  controls.append(cm)
 deps=[Q.RES_PATH,Q.LIFT_PATH,ROOT/'code/sat/check_centralizer.py']
 out={'scope':'Two exact blocked normalized35-bit lift completeness queries','source_path':str(p.relative_to(ROOT)),'source_sha256':sha(p),'dependency_sha256':{str(d.relative_to(ROOT)):sha(d) for d in deps},'queries':queries,'positive_controls':controls,'solver_results_pending':True}
 (HERE/'input.json').write_text(json.dumps(out,indent=2)+'\n')
 report={'status':'TWO_CNFS_AND336_LISTED_LIFT_CONTROLS_VERIFIED','query_counts':[{k:m[k] for k in ('residual_type','variables','clauses','cnf_sha256')} for m in queries],'listed_assignments':336,'clause_checks':checks,'source_sha256':sha(p),'input_sha256':sha(HERE/'input.json'),'verifier_sha256':sha(Path(__file__)),'solver_calls':0,'no_global_rank_claim':True}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

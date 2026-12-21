"""Freeze all stage/case CNFs and replay genuine orientation controls."""
from pathlib import Path
import hashlib,importlib.util,json,collections,itertools
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
p=ROOT/'code/sl3_F_2/triangle_free_code_orientation18.py'
if not p.exists():p=ROOT/'.work/analytic/triangle_free_code_orientation18.py'
s=importlib.util.spec_from_file_location('Orientation',p);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 source_hash=sha(p);queries=[];controls=[]
 for stage in range(3):
  for case in range(12):
   e,M,N,m=Q.build(case,stage)
   queries.append({k:m[k] for k in ('case_index','code_index','stage','anchor_physical_input','anchor_code_input','variables','clauses','cnf_sha256')})
 P=json.loads((ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json').read_text())['pencils']
 assert len(P)==10795 and max(r['rank'] for r in P)==10
 cases=json.loads(Q.CONTROL_PATH.read_text())['anchored_controls'];assert len(cases)==10
 for stage in range(3):
  for rec in cases:
   case=rec['case_index'];e,M,N,m,raw=Q.positive_control(case,stage)
   model=Q.intended_model(e,M,N,rec['M_column_images'])
   I,J=Q.decode(model,M,N);r=Q.verify(I,J,case,stage)
   wt=r['physical_weights'];assert all(sum(wt[x] for x in q['points'])>=2*q['rank'] for q in P)
   assert all(sum(wt[x] for x in points)>=26 for points in Q.SPECIAL['planes'])
   assert all(sum(any(Q.dot(q,Q.apply(I,x)) for x in rec['radical_basis']) for q in Q.CODES[m['code_index']]['factor_columns'])>=14 for rec in Q.RAD)
   controls.append({k:m[k] for k in ('case_index','code_index','stage','variables','clauses','cnf_sha256','control_M_columns','control_N_columns')})
 deps=[Q.CODE_PATH,Q.COVER_PATH,Q.RAD_PATH,Q.SPECIAL_PATH,Q.CONTROL_PATH,ROOT/'code/sat/check_centralizer.py',ROOT/'proofs/sl3_F_2/pencil_capacity18/data.json',ROOT/'proofs/sl3_F_2/selected_rank4_radical_live18/data.json']
 inp={'scope':'Standalone conditional GL8 orientation queries, not tensor decomposition search','source_path':str(p.relative_to(ROOT)),'source_sha256':source_hash,'dependency_sha256':{str(d.relative_to(ROOT)):sha(d) for d in deps},'cases':queries,'positive_controls':controls,'stage2_new_selected_radical14_pending':True}
 (HERE/'input.json').write_text(json.dumps(inp,indent=2)+'\n')
 out={'status':'ALL36_CNFS_AND30_GENUINE_ORIENTATION_CONTROLS_VERIFIED','actual_query_counts':queries,'control_anchor_cases':[r['case_index'] for r in cases],'control_clause_checks':sum(r['clauses'] for r in controls),'all10795_pencils_checked_per_control':True,'all49_new_radical_lives_checked_per_control':True,'source_sha256':source_hash,'input_sha256':sha(HERE/'input.json'),'verifier_sha256':sha(Path(__file__)),'global_rank_bound_changed':False,'solver_calls':0}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n')
 print(json.dumps({k:v for k,v in out.items() if k!='actual_query_counts'},indent=2))
 print('COUNTS',[(s,queries[12*s]['variables'],queries[12*s]['clauses']) for s in range(3)])
if __name__=='__main__':main()

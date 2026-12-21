"""Freeze query hashes and independently check exact symbolic positive controls."""
from pathlib import Path
import hashlib,importlib.util,json
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SOURCE=ROOT/'.work/analytic/triangle_free_code_gl8_query.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 s=importlib.util.spec_from_file_location('CodeGL8Query',SOURCE);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
 actual=[];controls=[]
 for i in range(2):
  e,g,m=Q.build(i);assert m['whole_term_lex_omitted'] and m['branch_rank4_weight7'] and m['stable_raw_factor_bits']==432
  assert all(v>m['base_variables_without_lex'] for row in g for v in row)
  assert e.n==m['variables'] and len(e.clauses)==m['clauses'] and Q.cnf_sha(e)==m['cnf_sha256']
  actual.append(m)
  e,g,m,raw=Q.positive_control(i);T=m['control_target'];terms=m['control_terms']
  assert len(raw)==496 and all([v if b else -v] in e.clauses for v,b in raw.items())
  assert Q.verify(terms,[[int(i==j) for i in range(8)] for j in range(8)],i,T,False)
  assert all(T[a][b][c]==sum((x>>a&1)*(y>>b&1)*(z>>c&1) for x,y,z in terms)%2 for a in range(8) for b in range(8) for c in range(8))
  assert len({Q.apply(Q.CODES[i]['generator_rows'],x) for x in range(256)})==256
  controls.append(m)
 dependencies=[ROOT/'code/sat/check_centralizer.py',ROOT/'code/verification/sl3.py',Q.DATA,ROOT/'proofs/sl3_F_2/cross_mode_rank4_18/directions.json']
 data={'scope':'Two complete conditional selected-family full-tensor GL8 branches; not unrestricted rank18','encoder_path':str(SOURCE.relative_to(ROOT)),'encoder_sha256':sha(SOURCE),'intended_canonical_encoder_path':'code/sl3_F_2/triangle_free_code_gl8_query.py','dependencies_sha256':{str(p.relative_to(ROOT)):sha(p) for p in dependencies},'actual_cases':actual,'synthetic_controls':controls,'whole_term_lex_omitted':True,'all64_physical_GL8_bits_free':True,'formal_coverage_pending':True,'solver_run_by':'Agent1 only','dimacs_digest_format':'p cnf nv nc newline; each literal row and zero newline'}
 (HERE/'input.json').write_text(json.dumps(data,indent=2)+'\n')
 report={'status':'TWO_ACTUAL_HASHES_AND_TWO_FULL512_SYMBOLIC_CONTROLS_VERIFIED','actual_cnf':[{'variables':m['variables'],'clauses':m['clauses'],'sha256':m['cnf_sha256']} for m in actual],'control_cnf':[{'variables':m['variables'],'clauses':m['clauses'],'sha256':m['cnf_sha256']} for m in controls],'control_tensor_coefficients':1024,'input_sha256':sha(HERE/'input.json'),'encoder_sha256':sha(SOURCE),'no_solver_launched':True,'formal_coverage_pending':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

from pathlib import Path
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
SOURCE=ROOT/'.work/analytic/triangle_free_code_anchored_query.py'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 start=time.monotonic();s=importlib.util.spec_from_file_location('AnchoredCode',SOURCE);Q=importlib.util.module_from_spec(s);s.loader.exec_module(Q)
 actual=[];controls=[]
 for case in range(12):
  e,g,m=Q.build(case);assert len(m['anchor_and_implied_point_units'])==26
  assert all([v] in e.clauses for v in m['anchor_and_implied_point_units'])
  actual.append(m)
  e,g,m,raw=Q.positive_control(case);assert len(raw)==496
  assert Q.verify(m['control_terms'],m['control_M'],case,m['control_target'],False)
  assert all([v] in e.clauses for v in m['anchor_and_implied_point_units'])
  controls.append(m)
 input={'scope':'Complete twelve-way conditional symmetry cover, physicalrank4-high selectedfamily only','encoder_path':str(SOURCE.relative_to(ROOT)),'encoder_sha256':sha(SOURCE),'intended_canonical_encoder_path':'code/sl3_F_2/triangle_free_code_anchored_query.py','base_encoder_path':str(Q.p.relative_to(ROOT)),'base_encoder_sha256':sha(Q.p),'point_cover_sha256':sha(Q.COVER),'cases':actual,'synthetic_controls':controls,'whole_term_lex_omitted':True,'formal_coverage_pending':True,'solver_run_by':'Agent1 only'}
 (HERE/'input.json').write_text(json.dumps(input,indent=2)+'\n')
 out={'status':'ALL_TWELVE_ACTUAL_HASHES_AND_FULL512_ANCHORED_SYMBOLIC_CONTROLS_VERIFIED','actual_cases':[{'case':m['anchor_case'],'variables':m['variables'],'clauses':m['clauses'],'sha256':m['cnf_sha256']} for m in actual],'synthetic_controls':12,'control_tensor_coefficients':6144,'input_sha256':sha(HERE/'input.json'),'encoder_sha256':sha(SOURCE),'elapsed_seconds':time.monotonic()-start,'no_solver_launched':True,'formal_coverage_pending':True,'new_global_rank_bound':False}
 (HERE/'verification.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

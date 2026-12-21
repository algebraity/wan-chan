"""Agent2 read-only direct-matrix replay of the mixed physical minor cover."""
from pathlib import Path
import importlib.util,itertools,json,collections,hashlib
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2]
sp=importlib.util.spec_from_file_location('P',ROOT/'proofs/sl3_F_2/code20_special_quad_completion18/verify.py');P=importlib.util.module_from_spec(sp);sp.loader.exec_module(P);C=P.C;V=P.V
EXPECTED='97f0cf46c1272c2370d96222a628de975fa9f70a22993579991d72f17477a3cb'
def main():
 assert V.sha(HERE/'data.json')==EXPECTED
 D=json.loads((HERE/'data.json').read_text());H=json.loads((ROOT/'proofs/sl3_F_2/code20_special_quad_hosts18/data.json').read_text());NS=json.loads((ROOT/'proofs/sl3_F_2/code20_special_quad_completion18/data.json').read_text())['rank_at_most_two_N'];Ns={x['matrix'] for x in NS};R4=set(H['actual_rank4_points']);covered=set();minors=0;positive=0
 for host in H['surviving21_hosts']:
  U=set(host['U_points']);z=host['z'];sets={tuple(sorted((v^u for u in U))) for v in range(256) if v not in U}
  for coset in sets:
   for E in itertools.combinations(sorted(R4&set(coset)),4):
    if V.xor(E)==z:covered.add((z,tuple(sorted(U)),E))
 actualkeys={(c['z'],tuple(sorted(C.span(c['U_basis']))),tuple(c['E'])) for c in D['all588_unordered_host_rank4_quad_cases']};assert covered==actualkeys and len(covered)==588
 reps=D['six_actual_action_representatives']
 for rep in reps:
  matrices=[P.actual_matrix(e,rep['U_basis']) for e in rep['E']];assert matrices==rep['actual_restricted_matrices'];assert {leaf['N'] for leaf in rep['completion_leaves']}==Ns
  for leaf in rep['completion_leaves']:
   rr=[P.rows(m^leaf['N']) for m in matrices]
   if leaf['status']=='NECESSARY_MATRIX_COMPLETION':
    assert all(P.rank(r)==2 for r in rr) and P.rank([v for rows in rr for v in rows])==3;positive+=1;continue
   witness=leaf['minor'];rows=rr[leaf['block_index']] if leaf['status']=='BLOCK_RANK_GT2' else [v for rows in rr for v in rows]
   assert P.det([rows[i] for i in witness['row_indices']],witness['column_indices'])==1;minors+=1
 for c in D['all588_unordered_host_rank4_quad_cases']:
  t=c['actual_transport'];rep=reps[t['representative_index']];I=t['source_to_representative_images'];coords=t['source_to_representative_U_coordinates'];perm=t['source_to_representative_E_permutation'];assert P.rank(I)==8 and P.rank(coords)==6
  assert sorted(V.app(I,e) for e in c['E'])==rep['E'] and V.app(I,c['z'])==rep['z']
  assert all(V.app(rep['U_basis'],coords[i])==V.app(I,b) for i,b in enumerate(c['U_basis']))
  for i,e in enumerate(c['E']):
   m=rep['actual_restricted_matrices'][perm[i]];image=sum(C.dot(V.xor(P.rows(m)[k] for k in range(6) if a>>k&1),b)<<(6*j+k) for j,a in enumerate(coords) for k,b in enumerate(coords));assert image==P.actual_matrix(e,c['U_basis'])
 assert minors==3911 and positive==1 and len(D['surviving84_necessary_completions'])==84
 report={'status':'PASS','mixed_data_sha256':EXPECTED,'literal_cover_cases':588,'representative_matrices_directly_rebuilt':24,'static_minor_witnesses_checked':minors,'positive_representative_completions':positive,'literal_matrix_congruences_checked':588*4*36,'no_solver_calls':True,'new_intrinsic_closure_separate_package':'code20_special_quad_intrinsic18','no_global_rank19_claim':True}
 (HERE/'analytic_review.json').write_text(json.dumps(report,indent=2)+'\n');print(json.dumps(report,indent=2))
if __name__=='__main__':main()

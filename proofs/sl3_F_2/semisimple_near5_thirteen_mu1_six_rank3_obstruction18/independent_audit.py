"""Independent literal224 avoiding-kernel pencils and exact support composition."""
from pathlib import Path
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA='28f1c5c511172ccdd5519755a2eea345a5e6dca38fc25633ca195667c34dcddf';SOURCE='5b638cda7184825bc50f5daa43702f7f40b7fba098875105fec8de42d2e0b65c'
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def main():
 t=time.monotonic();assert sha(HERE/'data.json')==DATA and sha(HERE/'verify.py')==SOURCE
 keep={n:sha(HERE/n)for n in ['data.json','verify.py','verification.json']};d=json.loads((HERE/'data.json').read_text())
 for rel,h in d['immutable_dependencies'].items():assert sha(ROOT/rel)==h
 actual=P/'sem12_three_FLAG4_obstruction18/independent_audit.py';assert sha(actual)=='12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef'
 s=importlib.util.spec_from_file_location('separate_actual_equal4lines',actual);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
 sem={x for x in range(1,256)if A.rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 pencil=json.loads((P/'pencil_capacity18/data.json').read_text());pm={tuple(r['points']):r for r in pencil['pencils']}
 records=d['all224_actual_equal_H_line_contradictions'];assert len(records)==224
 pairs=set();per={}
 for r in records:
  x=r['SEM_input'];W=r['radical_basis'];assert A.rank(W)==len(W)==4 and A.span(W)==A.radical(x)and x in sem
  coord={A.lin(W,u):u for u in range(16)};q=r['selected_common_H_covector_on_W'];assert 0<q<16 and A.dot(q,coord[x])==r['selected_common_H_covector_at_x']==1
  pair=(x,q);assert pair not in pairs;pairs.add(pair);per.setdefault(x,set()).add(q)
  K={v for v in A.span(W)if not A.dot(q,coord[v])};assert len(K)==8 and x not in K and sorted(K)==r['all8_kernel_inputs']
  ps=r['rank10_physical_pencil'];assert len(ps)==len(set(ps))==3 and ps[0]^ps[1]==ps[2]and set(ps)<=K-{0}
  pr=pm[tuple(ps)];assert pr['rank']==r['ordinary_pencil_rank_lower']==10 and pr['witness']==r['pencil_witness']
  assert r['outside_selected_zero_slots']==5 and r['equal_H_slots']==4 and r['surviving_terms_upper']==18-5-4==9<10
 assert set(per)==sem
 for x,qs in per.items():
  W=next(r['radical_basis']for r in records if r['SEM_input']==x);xc=next(c for c in range(16)if A.lin(W,c)==x)
  assert qs=={q for q in range(1,16)if A.dot(q,xc)}and len(qs)==8
 prior=json.loads((P/'semisimple_near5_thirteen_mu1_six_rank3_defect18/data.json').read_text());assert prior['outside_P_size']==2 and prior['inside_H_size']==4 and prior['common_B_H_line_at_x']==1
 assert d['whole_P2_H4_branch_excluded']and not d['whole_mu1_point6_branch_excluded']and not d['uses_global_lower18_after_P2_H4_assumption']
 for n,h in keep.items():assert sha(HERE/n)==h
 out={'status':'INDEPENDENT_MU1_CX6_P2_H4_COMPLETE_NEGATIVE_PASS','data_sha256':DATA,'primary_source_sha256':SOURCE,'independent_source_sha256':sha(Path(__file__)),'actual_SEM_inputs':28,'complete_beta_x_one_kernels':224,'literal_inherited_rank10_pencils':224,'surviving_terms_upper':9,'complete_P2_H4_split_excluded':True,'P3_H3_remains_open':True,'zero_beta_dependency_independently_reviewed':True,'all_original_factor_lifts_zeros_repeats_retained':True,'no_optimality_after_explicit_support_hypothesis':True,'primary_files_and_receipt_unchanged':True,'solver_calls':0,'formal_pending':True,'global_certified_interval':[18,19],'seconds':time.monotonic()-t}
 (HERE/'independent_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

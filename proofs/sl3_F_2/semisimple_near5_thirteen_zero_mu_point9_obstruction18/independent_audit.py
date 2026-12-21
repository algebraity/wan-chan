"""Independent literal actual196 actions, complete462 first codes, and duals."""
from pathlib import Path
from itertools import product,combinations_with_replacement
from collections import Counter
import hashlib,importlib.util,json,time
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[2];P=HERE.parent
DATA="c6e0b36963b2690f3770d1800c8e6ae46469f85fe28c6aab8a8bea9e8d4905bb"
SOURCE="26ef0eef2ced5f0ccdae91235c0c3198e7caa7d42c1093f4f89a90a5d3d2ea75"
ACT=P/"sem12_three_FLAG4_obstruction18/independent_audit.py"
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
assert sha(ACT)=="12d5504711889aa56cf9970579c7476a4fe406e1974d08e322b5cc9550f1f1ef"
s=importlib.util.spec_from_file_location("separate_packed_trace_bracket",ACT);A=importlib.util.module_from_spec(s);s.loader.exec_module(A)
def image(a,b):return sum(A.tr(a,b,1<<i)<<i for i in range(8))
def rank(vs):
 piv={}
 for v in vs:
  while v:
   k=(v&-v).bit_length()-1
   if k in piv:v^=piv[k]
   else:piv[k]=v;break
 return len(piv)
def span(bs):return A.span(bs)
def dot(a,b):return A.dot(a,b)
def lin(bs,v):return A.lin(bs,v)
def main():
 start=time.monotonic();assert sha(HERE/"data.json")==DATA and sha(HERE/"verify.py")==SOURCE
 frozen={n:sha(HERE/n)for n in ["data.json","verify.py","verification.json"]}
 d=json.loads((HERE/"data.json").read_text())
 for rel,h in d["immutable_dependencies"].items():assert sha(ROOT/rel)==h
 firsts=[list(q)for q in combinations_with_replacement(range(1,8),5)]
 assert len(firsts)==len({tuple(f)for f in firsts})==462 and d["all462_nonzero_first_multisets_length5"]==firsts
 sem={x for x in range(1,256)if rank(A.rows(x))==4 and A.mul(A.mat(x),A.mat(x))==A.mat(x)}
 records=d["all28_actual_SEM_records"];assert len(records)==28 and {r["SEM_input"]for r in records}==sem
 counts=Counter();census=Counter()
 for r in records:
  x=r["SEM_input"];W=r["W_basis"];ws=span(W);D=r["full_D3_output_basis"];O=r["four_input_basis_in_kerD_complementary_to_W"]
  assert len(W)==rank(W)==4 and ws==A.radical(x) and x in ws
  actualD=span([image(a,b)for a,b in product(W,repeat=2)])
  assert len(D)==rank(D)==3 and span(D)==actualD
  KD={v for v in range(256)if all(not dot(q,v)for q in D)}
  assert len(KD)==32 and KD&ws=={0,x} and len(O)==rank(O)==4 and span(O)<=KD and rank(W+O)==8
  xc=next(v for v in range(16)if lin(W,v)==x)
  alphas={a for a in range(1,16)if not dot(a,xc)}
  es=r["all7_hyperplane_action_obstructions"];assert len(es)==7 and {e["line_alpha_on_W"]for e in es}==alphas
  for e in es:
   alpha=e["line_alpha_on_W"];E=e["hyperplane_basis3"]
   assert len(E)==rank(E)==3 and span(E)=={lin(W,v)for v in range(16)if not dot(alpha,v)}
   target=sum(A.tr(a,b,c)<<(16*i+4*j+k)for i,a in enumerate(E)for j,b in enumerate(O)for k,c in enumerate(O))
   assert target==e["target48"];counts["actual_action_coefficients"]+=48
   ms={v:[sum(A.tr(lin(E,v),b,c)<<k for k,c in enumerate(O))for b in O]for v in range(1,8)}
   for v,rows in ms.items():
    assert all(not(rows[i]>>i&1)for i in range(4)) and all((rows[i]>>j&1)==(rows[j]>>i&1)for i,j in product(range(4),repeat=2))
   ranks={v:rank(rows)for v,rows in ms.items()};hist=Counter(ranks.values());assert hist in ({2:5,4:2},{2:3,4:4})
   census[tuple(sorted(hist.items()))]+=1
   assert e["all7_action_slice_rows4"]=={str(v):rows for v,rows in ms.items()} and e["all7_action_slice_ranks"]=={str(v):rv for v,rv in ranks.items()}
   assert e["point_matrix_rank_sum"]==sum(ranks.values()) and sum(ranks.values())>16
   leaves=e["all_point_valid_first_cases"];ids=[a["first_multiset_index"]for a in leaves]
   assert len(ids)==len(set(ids));lm={a["first_multiset_index"]:a for a in leaves}
   fw=e["all462_point_failure_witnesses_or_zero"];assert len(fw)==462
   valid=set()
   for fi,first in enumerate(firsts):
    weights={v:sum(dot(q,v)for q in first)for v in range(1,8)}
    bads={v for v in range(1,8)if weights[v]<ranks[v]}
    if bads:assert fw[fi]in bads;counts["point_failures"]+=1;continue
    assert fw[fi]==0;valid.add(fi);leaf=lm[fi];assert leaf["fixed_first"]==first
    tight={v for v in range(1,8)if weights[v]==ranks[v]};assert set(leaf["tight_input_coordinates"])==tight
    domains=leaf["full_opposite_slot_domains"];assert len(domains)==5
    for q,bs in zip(first,domains):
     expected={a for a in range(16)if all(a in span(ms[v])for v in tight if dot(q,v))}
     assert len(bs)==rank(bs) and span(bs)==expected;counts["complete_full_slot_domains"]+=1
    f=leaf["separator48"];assert 0<f<1<<48 and dot(f,target)
    ng=0
    for q,bs in zip(first,domains):
     for a,c in product(bs,repeat=2):
      col=sum((dot(q,1<<i)&dot(a,1<<j)&dot(c,1<<k))<<(16*i+4*j+k)for i,j,k in product(range(3),range(4),range(4)))
      assert not dot(f,col);ng+=1
    assert ng==leaf["full_slot_matrix_generator_count"];counts["generator_dual_pairings"]+=ng;counts["linear_leaves"]+=1
   assert valid==set(lm) and len(valid)==(4 if hist=={2:5,4:2}else 0);counts["actual_action_cases"]+=1
 assert counts["actual_action_cases"]==196 and counts["point_failures"]==90216 and counts["linear_leaves"]==336 and counts["generator_dual_pairings"]==3696
 assert census=={((2,5),(4,2)):84,((2,3),(4,4)):112}
 assert d["branch_composition"]["after_inherited_q3_exclusion"]==[[1,4]] and d["branch_composition"]["remaining_G_slots"]==4
 assert d["core_lower_bound_uses_SEM12_closure"]is False and d["zero_mu_branch_exclusion_uses_SEM12_closure"]is True and not d["whole_zero_mu_branch_excluded"]
 for n,h in frozen.items():assert sha(HERE/n)==h
 out={"status":"INDEPENDENT_ACTUAL196_ACTION_RANK6_AND_ZERO_MU_POINT9_PASS","data_sha256":DATA,"primary_source_sha256":SOURCE,"independent_source_sha256":sha(Path(__file__)),"independent_actual_source_sha256":sha(ACT),"complete_first_profiles_per_action":462,"counters":dict(counts),"literal_rank_census":{"five_rank2_two_rank4":84,"three_rank2_four_rank4":112},"complete_full_factor_domains":True,"all_first_repeats_and_opposite_zeros_retained":True,"core_lower_bound_uses_SEM12_or_FLAG":False,"application_inherits_large_support_analytic_chain":True,"solver_calls":0,"primary_files_and_receipt_unchanged":True,"formal_pending":True,"whole_zero_mu_branch_excluded":False,"global_certified_interval":[18,19],"seconds":time.monotonic()-start}
 (HERE/"independent_audit.json").write_text(json.dumps(out,indent=2)+"\n");print(json.dumps(out,indent=2))
if __name__=="__main__":main()

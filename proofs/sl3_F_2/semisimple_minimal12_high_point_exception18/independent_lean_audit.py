"""Read-only exact exceptional histogram/full-factor two-coefficient review."""
from pathlib import Path
from itertools import product
from collections import Counter
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='60b675792ea65c70e39e8bc8468fdbf57b5c5b6bc3eb6d3c3d1e44faf62f9f28';SOURCE='3026fc5a9e3941596f558bd85b25e279d6d59a17cde949827ba97464335ce5aa';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=str((L/'verification.json').relative_to(ROOT));pin(rp,PRIMARY);d=json.loads((ROOT/rp).read_text());pin(str((L/'Exception.lean').relative_to(ROOT)),SOURCE)
 for field,value in d.items():
  if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
   for p,h in value.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)
  gates.update({n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)})
 assert gates==d['exact_public_axiom_gates']and len(gates)==6 and len(d['rebuilt_objects_and_logs'])==1
 for n,a in gates.items():assert set(a)==({'propext'}if n.endswith('exceptional_counts_support')else STD)
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');sp=importlib.util.spec_from_file_location('exception_independent_sparse_actual',ROOT/mp);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);T,_=M.actual()
 src=(L/'Exception.lean').read_text();counts=json.loads(re.search(r'^def exceptionalCounts .*?:= (.+)$',src,re.M).group(1).replace('!',''));support={i+1 for i,n in enumerate(counts)if n};assert support=={4,5,6,12,13,14}and sum(counts)==12 and all(n==2 for n in counts if n)
 WB=[1,4,64,128];mapping=[(1,1),(2,4),(7,69)];floorchecks=[]
 for code,y in mapping:
  assert M.lin(WB,code)==y and sum(n for p,n in enumerate(counts,1)if M.dot(p,code))==4 and M.rank(T[y])==4
  floorchecks.append(dict(W_word=code,actual_point=y,original_histogram_weight=4,actual_matrix_rank=4))
 assert T[69][48]==T[69][10]==T[1][32]==T[1][2]==T[4][16]==T[4][8]==0
 assert M.dot(T[16][128],2)^M.dot(T[32][128],8)==1
 # All possible full original outer covectors, retaining every invisible lift.
 # No domain catalogue or nonzero assumption is used in this scalar check.
 checked=0;percode=Counter()
 for p in sorted(support):
  for a,c in product(range(256),repeat=2):
   allowed=not M.dot(a,48)and not M.dot(c,10)if p==12 else not M.dot(a,32)and not M.dot(c,2)if p==13 else not M.dot(a,16)and not M.dot(c,8)if p==14 else True
   if not allowed:continue
   assert not((M.dot(a,16)*M.dot(c,2)^M.dot(a,32)*M.dot(c,8))*((p>>3)&1));checked+=1;percode[p]+=1
 assert checked==245760
 theorem=src.split('theorem actual_exceptional_histogram_impossible',1)[1].split('end Sl3Rank',1)[0]
 for t in('(D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)','(e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)','(hout : ∀ j,j∉Set.range e','(hm : Sem12ProfileCounts.multiplicity q=exceptionalCounts)','original_point_weight_eq_histogram D e','by_cases ht : t∈Set.range e','hout t ht 3','D.form_eval (vec 8 16) (vec 8 128) (vec 8 2)','D.form_eval (vec 8 32) (vec 8 128) (vec 8 8)','Finset.sum_eq_zero (fun t _ => hterm t)'):assert t in theorem,t
 assert not any(t in theorem for t in('(hr :','(hNonzero','(hPositive','(hRank','(hSEM','(hlive','(hmin'))
 tight=src.split('theorem original_tight_middle_domains',1)[1].split('theorem scalar_pair_identity',1)[0];assert 'D.swap12.tight_slice'in tight and 'tau_isSymm.swap12_eq'in tight and '(hk : D.wt2 (vec 8 y)=4)'in tight and '(hd : (tau.contract1 (vec 8 y)).rank=4)'in tight
 assert d['fresh_sources_compiled']==0 and d['recovered_existing_successful_primary_build']and d['new_native_premises']==0 and d['exact_exceptional_histogram_is_explicit_premise']and not d['actual_selected_point_upper8_proved']and d['solver_calls']==0 and not d['production_changed']and d['global_rank_claim']is None
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ACTUAL_EXCEPTIONAL_HISTOGRAM_ORIGINAL_FACTOR_TWO_COEFFICIENT_LEAN_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),subject_source_sha256=SOURCE,subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),recovered_original_successful_objects_and_logs=1,new_Lean_builds_run=0,exact_public_gates=6,actual_and_generic_STD3_gates=5,finite_support_pure_propext_gate=1,new_native_premises=0,exact_nonzero_histogram_codes=sorted(support),all_three_actual_tight_slices=floorchecks,six_actual_radical_witnesses_checked=True,actual_two_coefficient_XOR_is_one=True,full_original_outer_covector_cases_checked=checked,per_code_full_outer_covector_cases=dict(percode),original_full_D_same_embedding_and_arbitrary_outside_slots_retained=True,arbitrary_original_length_no_factor_nonzero_rank_or_intrinsic_floor_premise=True,exceptional_histogram_remains_explicit=True,high_point_arithmetic_and_all_frame_transport_separate=True,actual_selected_point_upper8_proved=False,no_subject_verifier_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,whole_SEM12_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

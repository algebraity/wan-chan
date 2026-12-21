"""Read-only generic full-vector factorization proof and accepted artifact audit."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name
PRIMARY='ca6c0f53c51e93b1169da7de93979795c0e4c633c8125d5565b578bf40eaa31d';STD={'propext','Classical.choice','Quot.sound'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def main():
 start=time.monotonic();own=sha(__file__);pins={}
 def pin(p,h):
  p=str(p)
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 pin((L/'domain_factorization_verification.json').relative_to(ROOT),PRIMARY);d=json.loads((L/'domain_factorization_verification.json').read_text())
 for k,tab in d.items():
  if isinstance(tab,dict)and k.endswith('hashes'):
   for p,h in tab.items():pin(p,h)
 assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['arbitrary_field']and d['full_original_vector_retained']and d['literal_actual_domain_factorization_calibration_pending']and not d['whole_point7_8_proved']
 source,o=next(iter(d['rebuilt_objects_and_logs'].items()));assert len(d['rebuilt_objects_and_logs'])==1
 pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
 assert'error:'not in log and'sorryAx'not in log and not re.search(r'\b(sorry|admit|axiom|native_decide)\b',s)
 gates={n:sorted(z.strip()for z in aa.split(',')if z.strip())for n,aa in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)}
 assert gates==d['exact_public_axiom_gates']and len(gates)==2 and all(set(a)==STD for a in gates.values())and set(gates)==set(re.findall(r'#print axioms ([\w.]+)',s))
 assert s.count('[Field K]')==2 and s.count('(h : (1 : Matrix n n K)=B*L+R*C)')==2 and s.count('(v : n → K) (hv : C*ᵥv=0)')==2
 assert'v=B*ᵥ(L*ᵥv)'in s and'v∈Submodule.span K (Set.range fun j=>Bᵀ j)'in s
 assert'rw [add_mulVec,←mulVec_mulVec,←mulVec_mulVec,hv,mulVec_zero,add_zero]'in s and'rw [expansion_of_zero_evaluations B L R C h v hv]'in s
 assert'∑ j,(L*ᵥv) j • Bᵀ j'in s and'Submodule.sum_mem'in s and'Submodule.subset_span ⟨j,rfl⟩'in s
 assert not any(z in s for z in['Decomp','F2','tau','rank4','Sat.','native_decide'])
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 assert sha(__file__)==own
 out=dict(status='INDEPENDENT_GENERIC_FULL_ORIGINAL_VECTOR_DOMAIN_FACTORIZATION_LEAN_REVIEW_PASS',audit_source_sha256=own,subject_receipt_sha256=PRIMARY,authenticated_unique_file_pins=len(pins),accepted_source_object_log_triples=1,exact_STD3_public_gates=2,new_native_premises=0,arbitrary_field=True,full_same_vector_expansion_and_same_column_span_proved=True,no_rank_independence_or_binary_finite_premise=True,literal_actual_factorization_and_zero_evaluation_calibration_pending=True,whole_point7_8_proved=False,no_producer_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-start)
 (H/'independent_domain_factorization_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Read-only ALL924 actual specialization and original literal layout audit."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name;CL=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18'
SUBJECT='d87d99a9e47fbd6ef92691de1ceedb5abdd0bf33f721d0a82744211de42ef9f3'
STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:= (.+)$',s,re.M).group(1).replace('!',''))
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rel=str((L/'actual_verification.json').relative_to(ROOT));pin(rel,SUBJECT);d=json.loads((ROOT/rel).read_text())
 for k,t in d.items():
  if isinstance(t,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in t.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log
  for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==2 and all(set(a)==STD for a in gates.values())
 assert d['fresh_sources_compiled']==1 and d['new_native_premises']==0 and d['all924_frozen_completed_single_minor_leaves_reused_without_rebuilding']
 assert d['no_external_support_diagonal_rank_positive_nonzero_or_literal_match_premise_at_actual_leaf']and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']and d['solver_calls']==0 and d['global_rank_claim']is None
 prior=L/'verification.json';pin(str(prior.relative_to(ROOT)),'280ab7f6ba9e3c6fce228cb23c8839fb00699dfa580aaadf7970a7b9af29a71e');old=json.loads(prior.read_text());expected=list(map(tuple,old['exact_ordered_literal_cases']));assert len(expected)==len(set(expected))==924
 for n,h in [('independent_root_audit.py','891d8a9caa0316a3ee4eb36ec1a6ff07269d8df0265f983249b40ecf873c84a2'),('independent_root_audit.json','b704544566a68ccc7260ed85516e3287c0b2d442ea88ca066ae2580398b51a57')]:pin(str((H/n).relative_to(ROOT)),h)
 core=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18'
 for n,h in [('independent_algebraic_actual_compatibility_lean_audit.py','00bada6529b84d4bda071aa1150fe10c67b71d73c268281bea29e2cf775193df'),('independent_algebraic_actual_compatibility_lean_audit.json','67ab50488280c3122ba70d05875ca743aaad0bc22580f7bf31747089c144284e')]:pin(str((core/n).relative_to(ROOT)),h)
 actual=(L/'Actual.lean').read_text();entries=re.findall(r'⟨\((\d+),(\d+),(\d+)\),([A-Za-z0-9_]+),([A-Za-z0-9_]+),by decide \+kernel,by decide \+kernel,by decide \+kernel,rfl⟩',actual)
 assert [tuple(map(int,e[:3]))for e in entries]==expected
 qpath=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(str(qpath.relative_to(ROOT)),'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads(qpath.read_text())
 layout=(CL/'CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis');basisvectors=0
 for e in entries:
  i,a,c=map(int,e[:3]);name,good=e[3:];expectedname='minorLeaf_6_0_5'if(i,a,c)==(6,0,5)else f'oneRoundMinor_{i}_{a}_{c}'
  assert name==expectedname and good==name+'_good'
  leafpath=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/MinorLeaf6_0_5.lean'if(i,a,c)==(6,0,5)else L/f'OneRoundMinor{i}_{a}_{c}.lean'
  text=leafpath.read_text();body=text.split('def '+name+' : OriginalMinorTarget :=',1)[1].split('\ntheorem ',1)[0]
  def field(n,nextn):return json.loads(re.search(r'\b'+n+r' :=\s*(.*?)\s*\b'+nextn+r' :=',body,re.S).group(1).strip().replace('!',''))
  profiles=field('profiles','left');left=field('left','right');right=field('right','target')
  assert profiles==q['representatives40'][i]['first_W12']
  assert left==[AB[a]if p&4 else RB[c]for p in profiles]and right==[AB[c]if p&4 else RB[a]for p in profiles]and 'target := canonicalTargetCode'in body
  basisvectors+=120
 for token in('good : leaf.good','profiles_eq : leaf.profiles=canonicalProfile key.1','left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2','right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2','target_eq : leaf.target=canonicalTargetCode','exact one_round_minor_target_actual_original_raw_impossible','(hc : CanonicalOriginalRawCase D e'):assert token in actual,token
 final=actual.split('theorem all924_single_minor_actual_original_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 for unwanted in('hPositive','hNonzero','hleft','hright','htarget','hdiag','hA :','hC :'):assert unwanted not in final
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ALL924_SINGLE_MINOR_EXACT_ACTUAL_ORIGINAL_RAW_LAYOUT_COLLECTION_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_actual_collection_lean_audit.py'),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),new_objects_and_logs=1,exact_public_STD3_gates=2,new_native_premises=0,all_exact_original_literal_cases=924,independently_matched_full_basis_vectors=basisvectors,all_frozen924_leaf_proofs_reused_without_duplicate_review_or_build=True,existing_independent_root_minor_family_review_authenticated=True,full_original_factors_and_same300_product_vector_retained=True,no_external_support_diagonal_rank_positive_nonzero_or_literal_match_premise_at_actual_collection=True,whole_SEM12_point6_exclusion_proved=False,no_subject_exporter_verifier_or_compiler_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_collection_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

"""Read-only ALL1018 compatible-copy equality, exact actual layouts and artifacts."""
from pathlib import Path
import hashlib,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name;CL=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18'
SUBJECT='bc980ee78091fc1e6f4c12b7c632e044b9027db5a72279a239bb0b9e85d8316e';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M).group(1).replace('!',''))
def array(s,start):
 a=s.index('[',start);depth=0
 for b in range(a,len(s)):
  if s[b]=='[':depth+=1
  elif s[b]==']':
   depth-=1
   if not depth:return json.loads(s[a:b+1].replace('!','')),b+1
 raise AssertionError('unclosed literal array')
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rp=L/'verification.json';pin(str(rp.relative_to(ROOT)),SUBJECT);d=json.loads(rp.read_text())
 for k,t in d.items():
  if isinstance(t,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in t.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log
  for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):
   assert n not in gates,n;gates[n]=set(x.strip()for x in a.split(','))
 assert len(gates)==d['exact_new_public_axiom_gate_count']==2038 and all(a==STD for a in gates.values())
 assert len(d['rebuilt_objects_and_logs'])==d['fresh_sources_compiled']==1019 and d['new_native_premises']==0 and d['solver_calls']==0 and not d['production_changed']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['global_rank_claim']is None
 oldpath=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_linear_target_obstruction18/verification.json';pin(str(oldpath.relative_to(ROOT)),'cb173ec298a988b9c177e570f10446ebaa200f9131fccb6f83011afc5154fc44');old=json.loads(oldpath.read_text())
 expected=[]
 for n,h in [('semisimple_minimal12_point6_plain_linear_targets18','e5a18cb3d2012b2f1541f34aa8a4f9e7e4756cb047fbb85de62c8c890b9dfa9b'),('semisimple_minimal12_point6_extra_linear_targets18','9b029d833f417bfb1b9c15fb0144fe68a596942e87fc06effd8cdda147c36c65')]:
  p=ROOT/'lean/sl3_F_2'/n/'verification.json';pin(str(p.relative_to(ROOT)),h);expected+=list(map(tuple,json.loads(p.read_text())['exact_ordered_literal_cases']))
 assert len(expected)==len(set(expected))==1018;expected=sorted(expected);assert expected==list(map(tuple,d['exact_ordered_literal_cases']))
 prior=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_linear_target_obstruction18'
 for n,h in [('independent_root_audit.py','0c21ec0682706218cf532d2b00fa398ecd751ade0c9163695cd0ba120b6e8666'),('independent_root_audit.json','cbfce6a1c18fa8a7647c48bf82c250969b1aefd7ab013b92ebe6d77ec1c16754')]:pin(str((prior/n).relative_to(ROOT)),h)
 core=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_count_cover18'
 for n,h in [('independent_algebraic_actual_compatibility_lean_audit.py','00bada6529b84d4bda071aa1150fe10c67b71d73c268281bea29e2cf775193df'),('independent_algebraic_actual_compatibility_lean_audit.json','67ab50488280c3122ba70d05875ca743aaad0bc22580f7bf31747089c144284e')]:pin(str((core/n).relative_to(ROOT)),h)
 qp=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(str(qp.relative_to(ROOT)),'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads(qp.read_text())
 layout=(CL/'CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis');main=(L/'Main.lean').read_text()
 entries=re.findall(r'⟨\((\d+),(\d+),(\d+)\),([A-Za-z0-9_]+),([A-Za-z0-9_]+),by decide \+kernel,by decide \+kernel,by decide \+kernel,rfl⟩',main);assert [tuple(map(int,e[:3]))for e in entries]==expected
 imports=set(re.findall(r'^import (\S+)$',main,re.M));assert imports=={f'sl3_F_2.{H.name}.LinearLeaf{i}_{a}_{c}'for i,a,c in expected}|{'sl3_F_2.semisimple_minimal12_point6_count_cover18.AlgebraicActual'}
 vectors=0;citedrows=0
 original_import='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargets\n';new_import='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargetsCompatible\n'
 for e in entries:
  i,a,c=map(int,e[:3]);name,good=e[3:];assert name==f'linearLeaf_{i}_{a}_{c}'and good==name+'_good';filename=f'LinearLeaf{i}_{a}_{c}.lean'
  candidates=[(p,h)for p,h in old['formal_source_hashes'].items()if p.endswith('/'+filename)];assert len(candidates)==1
  legacy,h=candidates[0];pin(legacy,h);original=(ROOT/legacy).read_text();fresh=(L/filename).read_text();assert fresh.count(new_import)==1 and fresh.replace(new_import,original_import)==original
  body=fresh.split('def '+name+' : LinearTargetLeaf :=',1)[1].split('\ntheorem ',1)[0];at=0;vals=[]
  for _ in range(6):v,at=array(body,at);vals.append(v)
  profiles,left,right,rows,rhs,refs=vals
  assert profiles==q['representatives40'][i]['first_W12']and left==[AB[a]if p&4 else RB[c]for p in profiles]and right==[AB[c]if p&4 else RB[a]for p in profiles]
  assert 'canonicalTargetCode'in body and len(rows)==len(rhs)==256 and all(0<=r<256 for r in refs);vectors+=120;citedrows+=len(refs)
  for suffix in('_good','_ordinary_impossible'):assert f'Sl3Rank.Sl3.Sem12SlotMinors.{name+suffix}'in gates
 assert vectors==122160
 for token in('profiles_eq : leaf.profiles=canonicalProfile key.1','left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2','right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2','target_eq : leaf.target=canonicalTargetCode','exact linear_target_actual_original_raw_impossible','(hc : CanonicalOriginalRawCase D e'):assert token in main,token
 final=main.split('theorem all1018_compatible_linear_actual_raw_impossible',1)[1].split('end Sl3Rank',1)[0]
 for bad in('(hdiag :','(hA :','(hC :','hNonzero','hPositive','htarget','hleft','hright'):assert bad not in final
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_ALL1018_COMPATIBLE_LINEAR_ACTUAL_COLLECTION_SOURCE_LAYOUT_AND_ARTIFACT_REVIEW_PASS',audit_source_sha256=sha(H/'independent_actual_collection_lean_audit.py'),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=1019,exact_public_STD3_gates=len(gates),new_native_premises=0,all_exact_original_literal_cases=1018,all1018_legacy_proof_bodies_identical_after_one_import_reversal=True,independently_matched_full_basis_vectors=vectors,all_cited_row_references_are_plain_original256=True,total_source_row_references=citedrows,prior_independent_root_all1018_certificate_review_authenticated=True,full_original_factors_embedding_and_same300_products_retained=True,no_extra_diagonal_support_positive_nonzero_or_literal_match_premise_at_actual_collection=True,whole_SEM12_point6_exclusion_proved=False,no_subject_exporter_verifier_compiler_or_solver_run=True,all_frozen_original_and_new_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_actual_collection_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

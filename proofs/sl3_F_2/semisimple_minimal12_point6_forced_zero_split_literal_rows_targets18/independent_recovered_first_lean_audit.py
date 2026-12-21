"""Read-only original target preservation and complete114-stage row/minor replay."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];L=ROOT/'lean/sl3_F_2'/H.name;CL=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18'
SUBJECT='4297e700c58c936cb2ff88d33570c3a6ae7abd841ea1bb01ba135856e3309def';STD={'Classical.choice','Quot.sound','propext'}
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M).group(1).replace('!',''))
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def xor(vs):
 a=0
 for v in vs:a^=v
 return a
def affine(v):return{()if i==0 else(i,)for i in bits(v)}
def pmul(a,b):
 p=set()
 for x in affine(a):
  for y in affine(b):
   z=tuple(sorted(set(x+y)))
   if z in p:p.remove(z)
   else:p.add(z)
 return p
def main():
 st=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 rel=str((L/'first_verification.json').relative_to(ROOT));pin(rel,SUBJECT);d=json.loads((ROOT/rel).read_text())
 for k,t in d.items():
  if isinstance(t,dict)and(k.endswith('hashes')or k.endswith('_pins')):
   for p,h in t.items():
    if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
 gates={}
 for source,o in d['rebuilt_objects_and_logs'].items():
  pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);src=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text()
  assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',src)and 'error:'not in log and 'sorryAx'not in log
  for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
 assert gates==d['exact_public_axiom_gates']and len(gates)==4
 for n,a in gates.items():assert set(a)==({'propext'}if n.endswith('literalSourceRhs_eq')else STD)
 assert d['kernel_memory_cap_mb']==6000 and d['same_original_target_good_condition_and_full_original300_products_retained']and d['every_necessary_minor_stage_checked_separately_to_bound_kernel_memory']and d['all256_literal_initial_source_rows_and_rhs_kernel_checked_against_original_packed_generation']
 assert d['new_native_premises']==0 and not d['actual_original_raw_case_interface_supplied']and not d['literal76_forced_zero_cases_checked']and not d['actual_whole_SEM12_point6_exclusion_proved']and not d['production_changed']and d['solver_calls']==0 and d['global_rank_claim']is None
 src=(L/'ForcedZero0_1_3.lean').read_text();legacy=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18/ForcedZero0_1_3.lean';pin(str(legacy.relative_to(ROOT)),'f711951a0c4036f446d9599a1c2967f16d5eb5bf5d2763c30549b57ae619055e');old=legacy.read_text()
 def definitions(s):return {n:b.strip()for n,b in re.findall(r'^def (forcedZero_0_1_3(?:_stage\d+|_stages)?)\b(.*?)(?=^(?:def|theorem|end) |\Z)',s,re.M|re.S)}
 defs=definitions(src);assert defs==definitions(old)and len(defs)==116
 leaf=src.split('def forcedZero_0_1_3 : OriginalForcedZeroChainTarget :=',1)[1].split('\ndef ',1)[0]
 profiles=json.loads(re.search(r'profiles := (.*?),left :=',leaf).group(1).replace('!',''));left=json.loads(re.search(r'left := (.*?),right :=',leaf).group(1).replace('!',''));right=json.loads(re.search(r'right := (.*?),target :=',leaf).group(1).replace('!',''))
 assert 'count := 114'in leaf and 'transpose := false'in leaf and 'target := canonicalTargetCode'in leaf
 finalreads=json.loads(leaf.split('readouts :=',1)[1].rsplit('}',1)[0].strip().replace('!',''));assert len(finalreads)==12 and all(len(r)==5 for r in finalreads)
 qp=ROOT/'proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(str(qp.relative_to(ROOT)),'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads(qp.read_text());assert profiles==q['representatives40'][0]['first_W12']
 layout=(CL/'CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis');assert left==[AB[1]if p&4 else RB[3]for p in profiles]and right==[AB[3]if p&4 else RB[1]for p in profiles]
 mp=ROOT/'proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(str(mp.relative_to(ROOT)),'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');sp=importlib.util.spec_from_file_location('recovered_independent_sparse_actual',mp);M=importlib.util.module_from_spec(sp);sp.loader.exec_module(M);T,_=M.actual()
 rows=[];rhs=[];target=0
 for h,i,k in product(range(4),range(8),range(8)):
  coefficient=xor(1<<(25*t+5*a+b)for t in range(12)if profiles[t]>>h&1 for a,b in product(range(5),repeat=2)if left[t][a]>>i&1 and right[t][b]>>k&1);value=T[1<<i][q['W_basis'][h]]>>k&1;rows.append(coefficient);rhs.append(value);target|=value<<(64*h+8*i+k)
 assert rows==literal(src,'forcedZero_0_1_3_literalSourceRows')and rhs==literal(src,'forcedZero_0_1_3_literalSourceRhs')
 code=int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text(),re.M).group(1));assert target==code
 rows=[r|(v<<300)for r,v in zip(rows,rhs)];minorchecks=0;cellchecks=0
 stages=re.findall(r'^def forcedZero_0_1_3_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',src,re.M|re.S);assert [int(n)for n,b in stages]==list(range(114))
 for n,block in stages:
  n=int(n);free=int(re.search(r'free := (\d+)',block).group(1));at=re.search(r'freeAt := (.*)',block).group(1).strip();ats=[]if at=='Fin.elim0'else json.loads(at.replace('!',''));assert len(ats)==len(set(ats))==free and all(0<=p<300 for p in ats)
  labels=[tuple(map(int,z))for z in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)];readouts=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',block)];assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',block).group(1));poly=set()
  for j,(t,a,b,c,e)in enumerate(labels):
   assert 0<=t<12 and 0<=a<b<5 and 0<=c<e<5;forms=[]
   for k,(aa,cc)in enumerate(((a,c),(a,e),(b,c),(b,e))):
    p=25*t+5*aa+cc;mask,f,refs=readouts[4*j+k];assert mask==1<<p and f>>(free+1)==0 and all(0<=r<len(rows)for r in refs)
    assert xor(rows[r]for r in refs)==(1<<p)^xor(1<<ats[v-1]for v in bits(f)if v)^((f&1)<<300);forms.append(f);cellchecks+=1
   poly^=pmul(forms[0],forms[3])^pmul(forms[1],forms[2]);minorchecks+=1
  tr=int(re.search(r'targetRow := (\d+)',block).group(1));v=int(re.search(r'targetRhs := (\d+)',block).group(1));tf=int(re.search(r'targetForm := (\d+)',block).group(1));assert tf>>(free+1)==0 and v==tf&1 and tr==xor(1<<ats[i-1]for i in bits(tf)if i)and poly==affine(tf);rows.append(tr|(v<<300))
 assert len(rows)==370
 units=0
 for t,p in enumerate(profiles):
  if not p&4:continue
  for j,refs in enumerate(finalreads[t]):assert all(0<=i<370 for i in refs)and xor(rows[i]for i in refs)==1<<(25*t+20+j);units+=1
 assert units==30
 checked=[int(v)for v in re.findall(r'^theorem forcedZero_0_1_3_checkedStage(\d+) :',src,re.M)];assert checked==list(range(114))
 good=src.split('theorem forcedZero_0_1_3_good :',1)[1].split('\ntheorem forcedZero_0_1_3_ordinary_impossible',1)[0]
 assert 'unfold OriginalForcedZeroChainTarget.good'in good and 'rw [← forcedZero_0_1_3_literalSourceRows_eq,← forcedZero_0_1_3_literalSourceRhs_eq]'in good
 assert [int(v)for v in re.findall(r'exact forcedZero_0_1_3_checkedStage(\d+)',good)]==list(range(114))
 ordinary=src.split('theorem forcedZero_0_1_3_ordinary_impossible',1)[1].split('end Sl3Rank',1)[0];assert all(t in ordinary for t in('(hNonzero :','(hNA :','(hNC :','(hPositive :'))
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_RECOVERED114_STAGE_FORCED_ZERO_ORIGINAL_TARGET_AND_LITERAL_ROWS_LEAN_REVIEW_PASS',audit_source_sha256=sha(H/'independent_recovered_first_lean_audit.py'),subject_receipt_sha256=SUBJECT,authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=1,exact_STD3_gates=3,pure_RHS_gate_exact_propext=True,new_native_premises=0,unchanged_original_target_and_stage_definitions=116,actual_initial_source_rows_and_RHS=256,necessary_equations_replayed=114,ordinary_original_slot_minors_replayed=minorchecks,original_cell_source_XOR_readouts=cellchecks,final_active_original_unit_readouts=units,independent_same300_source_vector_preserved=True,all114_separate_kernel_stage_checks_link_to_original_good=True,legacy_failed_source_used_only_for_definition_preservation_control=True,ordinary_nonzero_and_radical_positive_premises_still_explicit=True,actual_original_raw_case_exclusion_proved=False,literal76_family_complete=False,whole_SEM12_point6_exclusion_proved=False,no_subject_verifier_exporter_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_recovered_first_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

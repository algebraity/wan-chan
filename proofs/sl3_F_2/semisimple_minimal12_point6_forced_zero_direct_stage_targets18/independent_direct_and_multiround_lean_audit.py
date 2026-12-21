"""Read-only audit of two original-coordinate bounded-memory minor certificates."""
from pathlib import Path
from itertools import product
import hashlib, importlib.util, json, re, time
H=Path(__file__).resolve().parent; ROOT=H.parents[2]
STD={'Classical.choice','Quot.sound','propext'}
CASES=[('forced_zero_direct_stage','ForcedZero0_1_8','forcedZero_0_1_8',(0,1,8),'9d74e238af0567071f7f5d49f9216bfd2b970f33a53f33911ec8621d553119ac',114,True),('multi_round_literal_rows','MultiRoundMinor24_0_1','multiRoundMinor_24_0_1',(24,0,1),'dba0fd17e244cff6227c97b1edbcbd730fb89b4147eac16cb382dc27dda28ee3',28,False)]
def sha(p): return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,n): return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M).group(1).replace('!',''))
def bits(v):
 while v:
  b=v&-v; yield b.bit_length()-1; v^=b
def xor(vs):
 r=0
 for v in vs:r^=v
 return r
def affine(v):return {() if i==0 else (i,) for i in bits(v)}
def multiply(a,b):
 p=set()
 for u in affine(a):
  for v in affine(b):
   m=tuple(sorted(set(u+v)))
   if m in p:p.remove(m)
   else:p.add(m)
 return p
def main():
 started=time.monotonic();pins={}
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads((ROOT/qp).read_text())
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');spec=importlib.util.spec_from_file_location('independent_direct_sparse_actual',ROOT/mp);M=importlib.util.module_from_spec(spec);spec.loader.exec_module(M);T,_=M.actual()
 layout=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis')
 reports=[]
 for kind,filename,leaf,key,receipt,count,forced in CASES:
  name='semisimple_minimal12_point6_'+kind+'_targets18';L=ROOT/'lean/sl3_F_2'/name;rp=str((L/'first_verification.json').relative_to(ROOT));pin(rp,receipt);d=json.loads((ROOT/rp).read_text())
  for k,v in d.items():
   if isinstance(v,dict) and (k.endswith('hashes')or k.endswith('_pins')):
    for p,h in v.items():
     if isinstance(h,str) and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
  gates={}
  for source,o in d['rebuilt_objects_and_logs'].items():
   pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();assert not re.search(r'\b(sorry|axiom|native_decide|admit)\b',s) and 'error:'not in log and 'sorryAx'not in log
   for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S):gates[n]=sorted(x.strip()for x in a.split(','))
  assert len(d['rebuilt_objects_and_logs'])==1 and len(gates)==4 and gates==d['exact_public_axiom_gates']
  for n,a in gates.items():assert set(a)==({'propext'}if n.endswith('literalSourceRhs_eq')else STD)
  assert d['kernel_memory_cap_mb']==6000 and d['new_native_premises']==0 and not d['actual_original_raw_case_interface_supplied'] and not d['actual_whole_SEM12_point6_exclusion_proved'] and d['solver_calls']==0 and not d['production_changed']
  s=(L/(filename+'.lean')).read_text();stageblocks=re.findall(r'^def '+leaf+r'_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',s,re.M|re.S);assert [int(n)for n,_ in stageblocks]==list(range(count))
  leafblock=s.split('def '+leaf+' :',1)[1].split('\ndef ',1)[0];profiles=json.loads(re.search(r'profiles := (.*?),left :=',leafblock).group(1).replace('!',''));left=json.loads(re.search(r'left := (.*?),right :=',leafblock).group(1).replace('!',''));right=json.loads(re.search(r'right := (.*?),target :=',leafblock).group(1).replace('!',''))
  i,a,c=key;assert profiles==q['representatives40'][i]['first_W12'] and left==[AB[a]if p&4 else RB[c]for p in profiles]and right==[AB[c]if p&4 else RB[a]for p in profiles]
  assert 'target := canonicalTargetCode'in leafblock
  rows=[];rhs=[];target=0
  for h,i,k in product(range(4),range(8),range(8)):
   rows.append(xor(1<<(25*t+5*a+b)for t in range(12)if profiles[t]>>h&1 for a,b in product(range(5),repeat=2)if left[t][a]>>i&1 and right[t][b]>>k&1));v=T[1<<i][q['W_basis'][h]]>>k&1;rhs.append(v);target|=v<<(64*h+8*i+k)
  assert rows==literal(s,leaf+'_literalSourceRows')and rhs==literal(s,leaf+'_literalSourceRhs')
  canon=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/CanonicalTarget.lean').read_text();assert target==int(re.search(r'^def canonicalTargetCode\s*:.*?:=\s*(\d+)',canon,re.M).group(1))
  rows=[r|(v<<300)for r,v in zip(rows,rhs)];minors=cells=0;appended=[]
  for n,block in stageblocks:
   n=int(n);free=int(re.search(r'free := (\d+)',block).group(1));at=re.search(r'freeAt := (.*)',block).group(1).strip();ats=[]if at=='Fin.elim0'else json.loads(at.replace('!',''));assert len(ats)==len(set(ats))==free and all(0<=v<300 for v in ats)
   labels=[tuple(map(int,v))for v in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',block)];readouts=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',block)];assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',block).group(1));poly=set()
   for j,(t,a,b,c,e)in enumerate(labels):
    assert 0<=t<12 and 0<=a<b<5 and 0<=c<e<5;forms=[]
    for k,(aa,cc)in enumerate(((a,c),(a,e),(b,c),(b,e))):
     p=25*t+5*aa+cc;mask,f,refs=readouts[4*j+k];assert mask==1<<p and f>>(free+1)==0 and all(0<=r<len(rows)for r in refs)
     assert xor(rows[r]for r in refs)==(1<<p)^xor(1<<ats[v-1]for v in bits(f)if v)^((f&1)<<300);forms.append(f);cells+=1
    poly^=multiply(forms[0],forms[3])^multiply(forms[1],forms[2]);minors+=1
   tr=int(re.search(r'targetRow := (\d+)',block).group(1));v=int(re.search(r'targetRhs := (\d+)',block).group(1));tf=int(re.search(r'targetForm := (\d+)',block).group(1));assert tf>>(free+1)==0 and v==tf&1 and tr==xor(1<<ats[i-1]for i in bits(tf)if i)and poly==affine(tf);rows.append(tr|(v<<300));appended.append((tr,v))
  good=s.split('theorem '+leaf+'_good :',1)[1].split('\ntheorem '+leaf+'_ordinary_impossible',1)[0];assert 'unfold Original'+('ForcedZeroChainTarget'if forced else'MinorChainTarget')+'.good'in good and 'rw [← '+leaf+'_literalSourceRows_eq,← '+leaf+'_literalSourceRhs_eq]'in good
  checked='checkedDirectStage'if forced else'checkedStage';assert [int(v)for v in re.findall(r'exact '+leaf+'_'+checked+r'(\d+)',good)]==list(range(count))
  ordinary=s.split('theorem '+leaf+'_ordinary_impossible',1)[1].split('end Sl3Rank',1)[0];units=0;legacydefinitions=None
  if forced:
   legacy=ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_forced_zero_targets18'/('ForcedZero'+str(key[0])+'_'+str(key[1])+'_'+str(key[2])+'.lean');pin(str(legacy.relative_to(ROOT)),sha(legacy))
   def definitions(text):return{n:b.strip()for n,b in re.findall(r'^def ('+leaf+r'(?:_stage\d+|_stages)?)\b(.*?)(?=^(?:def|theorem|end) |\Z)',text,re.M|re.S)}
   assert definitions(s)==definitions(legacy.read_text());legacydefinitions=len(definitions(s));assert legacydefinitions==count+2
   assert literal(s,leaf+'_targetRows')==[r for r,v in appended]and literal(s,leaf+'_targetRhs')==[v for r,v in appended]
   reads=json.loads(leafblock.split('readouts :=',1)[1].rsplit('}',1)[0].strip().replace('!',''));assert len(reads)==12
   for t,p in enumerate(profiles):
    if not p&4:continue
    for j,refs in enumerate(reads[t]):assert len(reads[t])==5 and all(0<=r<len(rows)for r in refs)and xor(rows[r]for r in refs)==1<<(25*t+20+j);units+=1
   assert units==30 and 'exact '+leaf+'_checkedDirectFinal'in good
   assert all(v in ordinary for v in('(hNonzero :','(hNA :','(hNC :','(hPositive :'))
  else:
   assert appended[-1]==(0,1)and 'prefixCount := 27'in leafblock and count==28
   assert not any(v in ordinary for v in('(hNonzero :','(hPositive :','(hdiag :'))
  reports.append(dict(case=list(key),subject_receipt_sha256=receipt,exact_STD3_gates=3,pure_RHS_gate_exact_propext=True,original_initial_rows_reconstructed=256,original_basis_vectors_matched=120,necessary_minor_stages_replayed=count,original_slot_minors=minors,original_cell_source_XORs=cells,unchanged_legacy_definitions=legacydefinitions,final_original_active_unit_readouts=units,final_constant_one_contradiction=not forced,same_original300_vector=True,actual_raw_interface_supplied=False,ordinary_explicit_nonzero_and_positive_hypotheses=forced))
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_DIRECT_FORCED_ZERO_AND_LITERAL_MULTIROUND_ORIGINAL_COORDINATE_LEAN_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=2,all_exact_public_gates=8,new_native_premises=0,cases=reports,no_subject_exporter_verifier_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-started)
 (H/'independent_direct_and_multiround_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

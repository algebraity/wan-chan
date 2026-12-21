"""Read-only original300 row, necessary-minor and artifact checks for two scoped targets."""
from pathlib import Path
from itertools import product
import hashlib,importlib.util,json,re,time
H=Path(__file__).resolve().parent;ROOT=H.parents[2];STD={'Classical.choice','Quot.sound','propext'}
CASES=[('multi_round','MultiRoundMinor24_0_6','multiRoundMinor_24_0_6',[24,0,6],28,'4d90e75e2a67531487bfae081c2b3492dd65399f055bc44f668689b6fd79b205'),('augmented','AugmentedMinor5_0_14','augmentedMinor_5_0_14',[5,0,14],1,'7b638c639a0b87a85cbdb2f39e8d8eb6fad68050c5a2c6b49d452a08014197df')]
def sha(p):return hashlib.sha256(Path(p).read_bytes()).hexdigest()
def literal(s,n):return json.loads(re.search(r'^def '+n+r'\b[^\n]*?:=\s*(.+)$',s,re.M).group(1).replace('!',''))
def bits(v):
 while v:
  b=v&-v;yield b.bit_length()-1;v^=b
def xor(values):
 result=0
 for v in values:result^=v
 return result
def affine(v):return {()if i==0 else(i,)for i in bits(v)}
def multiply(a,b):
 result=set()
 for u in affine(a):
  for v in affine(b):
   term=tuple(sorted(set(u+v)))
   if term in result:result.remove(term)
   else:result.add(term)
 return result
def main():
 st=time.monotonic();pins={};reports=[]
 def pin(p,h):
  if p in pins:assert pins[p]==h,p
  else:assert sha(ROOT/p)==h,p;pins[p]=h
 qp='proofs/sl3_F_2/semisimple_minimal12_six_completion_query18/input.json';pin(qp,'b750cf2c422a5d535dbbed30f12d6768516b6cdcdd8c30257128bd10abd45d44');q=json.loads((ROOT/qp).read_text())
 mp='proofs/sl3_F_2/semisimple_AnnS2_radical_restriction_rank10_F2/independent_audit.py';pin(mp,'09a4eea4fa75b72ef9ec6881f228d5b8831b7a305895cba1f9e927f067e89d5b');spec=importlib.util.spec_from_file_location('normal_augmented_sparse_actual',ROOT/mp);M=importlib.util.module_from_spec(spec);spec.loader.exec_module(M);T,_=M.actual()
 layout=(ROOT/'lean/sl3_F_2/semisimple_minimal12_point6_count_cover18/CanonicalLayout.lean').read_text();AB=literal(layout,'canonicalActiveBasis');RB=literal(layout,'canonicalRemainderBasis')
 for kind,filename,leaf,key,count,primary in CASES:
  L=ROOT/'lean/sl3_F_2'/('semisimple_minimal12_point6_'+kind+'_direct_stage_targets18');rp=str((L/'first_verification.json').relative_to(ROOT));pin(rp,primary);d=json.loads((ROOT/rp).read_text())
  for field,value in d.items():
   if isinstance(value,dict)and(field.endswith('hashes')or field.endswith('_pins')):
    for p,h in value.items():
     if isinstance(h,str)and re.fullmatch('[a-f0-9]{64}',h):pin(p,h)
  gates={}
  for source,o in d['rebuilt_objects_and_logs'].items():
   pin(o['olean_path'],o['olean_sha256']);pin(o['log_path'],o['log_sha256']);s=(ROOT/source).read_text();log=(ROOT/o['log_path']).read_text();assert 'error:'not in log and 'sorryAx'not in log and not re.search(r'\b(sorry|axiom|native_decide|admit)\b',s)
   gates.update({n:sorted(x.strip()for x in a.split(','))for n,a in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]",log,re.S)})
  assert len(d['rebuilt_objects_and_logs'])==1 and gates==d['exact_public_axiom_gates']and len(gates)==4
  for n,a in gates.items():assert set(a)==({'propext'}if n.endswith('literalSourceRhs_eq')else STD)
  assert d['new_native_premises']==0 and d['kernel_memory_cap_mb']==6000 and not d['actual_original_raw_case_interface_supplied']and not d['actual_whole_SEM12_point6_exclusion_proved']and d['solver_calls']==0 and not d['production_changed']
  s=(L/(filename+'.lean')).read_text();stages=re.findall(r'^def '+leaf+r'_stage(\d+) : OriginalLabeledStep :=\n(.*?)(?=^def )',s,re.M|re.S);assert [int(n)for n,_ in stages]==list(range(count))
  block=s.split('def '+leaf+' :',1)[1].split('\ndef ',1)[0];profiles=json.loads(re.search(r'profiles := (.*?),left :=',block).group(1).replace('!',''));left=json.loads(re.search(r'left := (.*?),right :=',block).group(1).replace('!',''));right=json.loads(re.search(r'right := (.*?),target :=',block).group(1).replace('!',''));i,a,c=key
  assert profiles==q['representatives40'][i]['first_W12']and left==[AB[a]if p&4 else RB[c]for p in profiles]and right==[AB[c]if p&4 else RB[a]for p in profiles]and 'target := canonicalTargetCode'in block
  rows=[];rhs=[]
  for h,i,k in product(range(4),range(8),range(8)):
   rows.append(xor(1<<(25*t+5*a+b)for t in range(12)if profiles[t]>>h&1 for a,b in product(range(5),repeat=2)if left[t][a]>>i&1 and right[t][b]>>k&1));rhs.append(T[1<<i][q['W_basis'][h]]>>k&1)
  point=None;slots=[]
  if kind=='augmented':
   point=int(re.search(r'point := (\d+)',block).group(1));slots=json.loads(re.search(r'slots := !?(\[[0-9,]+\])',block).group(1))
   assert len(slots)==len(set(slots))==6 and all(0<=t<12 for t in slots)
   for t in slots:rows.append(xor(1<<(25*t+5*a+b)for a,b in product(range(5),repeat=2)if M.dot(left[t][a],point)and M.dot(right[t][b],point)));rhs.append(1)
  assert rows==literal(s,leaf+'_literalSourceRows')and rhs==literal(s,leaf+'_literalSourceRhs');initial=len(rows);rows=[r|(v<<300)for r,v in zip(rows,rhs)];minors=cells=0;appended=[]
  for n,stage in stages:
   free=int(re.search(r'free := (\d+)',stage).group(1));at=re.search(r'freeAt := (.*)',stage).group(1).strip();ats=[]if at=='Fin.elim0'else json.loads(at.replace('!',''));assert len(ats)==len(set(ats))==free and all(0<=v<300 for v in ats)
   labels=[tuple(map(int,v))for v in re.findall(r'⟨(\d+),(\d+),(\d+),(\d+),(\d+)⟩',stage)];readouts=[(int(p),int(f),json.loads(refs))for p,f,refs in re.findall(r'⟨(\d+),(\d+),(\[[0-9,]*\])⟩',stage)];assert len(readouts)==4*len(labels)==4*int(re.search(r'count := (\d+)',stage).group(1));poly=set()
   for j,(t,a,b,c,e)in enumerate(labels):
    assert 0<=t<12 and 0<=a<b<5 and 0<=c<e<5;forms=[]
    for k,(aa,cc)in enumerate(((a,c),(a,e),(b,c),(b,e))):
     coord=25*t+5*aa+cc;mask,f,refs=readouts[4*j+k];assert mask==1<<coord and f>>(free+1)==0 and all(0<=r<len(rows)for r in refs)
     assert xor(rows[r]for r in refs)==(1<<coord)^xor(1<<ats[v-1]for v in bits(f)if v)^((f&1)<<300);forms.append(f);cells+=1
    poly^=multiply(forms[0],forms[3])^multiply(forms[1],forms[2]);minors+=1
   tr=int(re.search(r'targetRow := (\d+)',stage).group(1));v=int(re.search(r'targetRhs := (\d+)',stage).group(1));tf=int(re.search(r'targetForm := (\d+)',stage).group(1));assert tf>>(free+1)==0 and v==tf&1 and tr==xor(1<<ats[i-1]for i in bits(tf)if i)and poly==affine(tf);rows.append(tr|(v<<300));appended.append((tr,v))
  assert appended[-1]==(0,1)and literal(s,leaf+'_targetRows')==[r for r,v in appended]and literal(s,leaf+'_targetRhs')==[v for r,v in appended]
  good=s.split('theorem '+leaf+'_good :',1)[1].split('\ntheorem '+leaf+'_ordinary_impossible',1)[0];assert [int(v)for v in re.findall(r'exact '+leaf+r'_checkedDirectStage(\d+)',good)]==list(range(count))
  assert 'rw [← '+leaf+'_literalSourceRows_eq,← '+leaf+'_literalSourceRhs_eq]'in good and 'prefixCount := '+str(count-1)in block
  ordinary=s.split('theorem '+leaf+'_ordinary_impossible',1)[1].split('end Sl3Rank',1)[0];assert ('(hdiag :'in ordinary)==(kind=='augmented')and not any(v in ordinary for v in('(hNonzero :','(hPositive :'))
  reports.append(dict(case=key,subject_receipt_sha256=primary,initial_original_rows=initial,full_factor_basis_vectors_matched=120,ordinary_original_diagonal_hypothesis_explicit=kind=='augmented',diagonal_point=point,diagonal_original_slots=slots,necessary_minor_stages=count,original_slot_minors=minors,original_cell_source_XORs=cells,final_original_constant_one=True,exact_STD3_gates=3,pure_RHS_gate_exact_propext=True,actual_raw_interface_supplied=False))
 for p,h in pins.items():assert sha(ROOT/p)==h,p
 out=dict(status='INDEPENDENT_DIRECT_NORMAL_AND_AUGMENTED_ORIGINAL300_MINOR_CHAIN_LEAN_REVIEW_PASS',audit_source_sha256=sha(Path(__file__)),authenticated_unique_file_pins=len(pins),fresh_objects_and_logs=2,all_exact_public_standard_or_subset_gates=8,new_native_premises=0,cases=reports,no_subject_exporter_verifier_compiler_or_solver_run=True,all_frozen_bytes_preserved=True,whole2240_or384_family_proved=False,whole_SEM12_point6_exclusion_proved=False,production_admitted=False,global_rank_claim=None,extension_field_tensor_rank_claim=None,seconds=time.monotonic()-st)
 (H/'independent_normal_and_augmented_lean_audit.json').write_text(json.dumps(out,indent=2)+'\n');print(json.dumps(out,indent=2))
if __name__=='__main__':main()

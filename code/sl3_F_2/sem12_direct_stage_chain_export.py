"""Export unchanged ordinary/augmented original-slot chains with direct literal stage checks.

Each original good condition is recovered by kernel definitional equality. Initial
rows are independently kernel-checked, then direct stage references avoid repeated
recursive prefix expansion. No necessary equation or premise is changed.
"""
import hashlib,importlib.util,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
REFERENCE=ROOT/'code/sl3_F_2/sem12_literal_row_chain_export.py'
REFERENCE_SHA='5bf20161426da52698f36ad3fe9999977bd76eea132b4c757f5efbe4b19b2fe8'
def export(case=(24,0,6),augmented=False):
 assert hashlib.sha256(REFERENCE.read_bytes()).hexdigest()==REFERENCE_SHA
 spec=importlib.util.spec_from_file_location('frozen_literal_row_chain',REFERENCE)
 m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 name,text=next(iter(m.export(case,augmented).items()))
 leaf=('augmentedMinor_'if augmented else'multiRoundMinor_')+'_'.join(map(str,case))
 cls='OriginalAugmentedMinorChainTarget'if augmented else'OriginalMinorChainTarget'
 stages=re.findall(r'def ('+leaf+r'_stage(\d+)) : OriginalLabeledStep :=.*?targetRow := (\d+)\s+targetRhs := (\d+)',text,re.S)
 assert stages and [int(i)for _,i,_,_ in stages]==list(range(len(stages)))
 count=len(stages);lst=lambda xs:'['+','.join(map(str,xs))+']'
 proofs=[f'''def {leaf}_targetRows : List ℕ := {lst(int(row)for _,_,row,_ in stages)}
def {leaf}_targetRhs : List ℕ := {lst(int(rhs)for _,_,_,rhs in stages)}
def {leaf}_directPrefixRows (i : ℕ) : List ℕ := {leaf}_literalSourceRows++{leaf}_targetRows.take i
def {leaf}_directPrefixRhs (i : ℕ) : List ℕ := {leaf}_literalSourceRhs++{leaf}_targetRhs.take i
''']
 for stage,i,_,_ in stages:
  proofs.append(f'''theorem {leaf}_checkedDirectStage{i} :
    {stage}.step.encodedGood ({leaf}_directPrefixRows {i}) ({leaf}_directPrefixRhs {i}) ∧
    matchesOriginalSlots {stage}.step {stage}.labels := by decide +kernel
''')
 proofs.append(f'''theorem {leaf}_good : {leaf}.good := by
  unfold {cls}.good
  rw [← {leaf}_literalSourceRows_eq,← {leaf}_literalSourceRhs_eq]
  constructor
  · intro i
    fin_cases i
'''+''.join('    · exact '+leaf+'_checkedDirectStage'+str(i)+'\n'for i in range(count))+'''  · decide +kernel''')
 a=text.index('theorem '+leaf+'_checkedStage0');b=text.index('\ntheorem '+leaf+'_ordinary_impossible',a)
 text=text[:a]+'\n'.join(proofs)+text[b:]
 assert hashlib.sha256(REFERENCE.read_bytes()).hexdigest()==REFERENCE_SHA
 return {name:text}

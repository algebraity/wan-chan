"""Check original forced-zero conditions using direct literal stages and prefixes.

The final good theorem links every cached literal stage/prefix by definitional
kernel equality to the unchanged frozen target, without any added assumption.
"""
import hashlib,importlib.util,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
LITERAL=ROOT/'code/sl3_F_2/generate_sem12_literal_rows_forced_zero_target_lean.py'
LITERAL_SHA='08c66d1ed5ff0acfa7f0c05b90e8d7325ee19db760380dfafbbdf9d30c277e32'
def export(case=(0,1,8)):
 assert hashlib.sha256(LITERAL.read_bytes()).hexdigest()==LITERAL_SHA
 spec=importlib.util.spec_from_file_location('literal_forced_zero',LITERAL);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 name,text=next(iter(m.export(case).items()));leaf='forcedZero_'+'_'.join(map(str,case))
 stages=re.findall(r'def ('+leaf+r'_stage(\d+)) : OriginalLabeledStep :=.*?targetRow := (\d+)\s+targetRhs := (\d+)',text,re.S)
 assert stages and [int(i)for _,i,_,_ in stages]==list(range(len(stages)))
 found=re.findall(r'count := (\d+),stages := fun i => '+leaf+r'_stages.getD',text);assert found==[str(len(stages))]
 count=len(stages);lst=lambda xs:'['+','.join(map(str,xs))+']'
 proofs=[f'''def {leaf}_targetRows : List ℕ := {lst(int(row)for _,_,row,_ in stages)}
def {leaf}_targetRhs : List ℕ := {lst(int(rhs)for _,_,_,rhs in stages)}
def {leaf}_prefixRows (i : ℕ) : List ℕ := {leaf}_literalSourceRows++{leaf}_targetRows.take i
def {leaf}_prefixRhs (i : ℕ) : List ℕ := {leaf}_literalSourceRhs++{leaf}_targetRhs.take i
''']
 for stage,i,_,_ in stages:
  proofs.append(f'''theorem {leaf}_checkedDirectStage{i} :
    {stage}.step.encodedGood ({leaf}_prefixRows {i}) ({leaf}_prefixRhs {i}) ∧
    matchesOriginalSlots {stage}.step {stage}.labels := by decide +kernel
''')
 proofs.append(f'''theorem {leaf}_checkedDirectFinal :
    ∀ t : Fin 12,∀ j : Fin 5,bitF ({leaf}.profiles t) 2=1 →
      ({leaf}.readouts t j).all (fun i => decide (i<({leaf}_prefixRows {count}).length))=true ∧
      xorRows ({leaf}_prefixRows {count}) ({leaf}.readouts t j)=2^({leaf}.coordinate t j).val ∧
      xorRows ({leaf}_prefixRhs {count}) ({leaf}.readouts t j)=0 := by decide +kernel

theorem {leaf}_good : {leaf}.good := by
  unfold OriginalForcedZeroChainTarget.good
  rw [← {leaf}_literalSourceRows_eq,← {leaf}_literalSourceRhs_eq]
  constructor
  · intro i
    fin_cases i
'''+''.join('    · exact '+leaf+'_checkedDirectStage'+str(i)+'\n'for i in range(count))+f'''  · exact {leaf}_checkedDirectFinal''')
 a=text.index('theorem '+leaf+'_good :');b=text.index('\ntheorem '+leaf+'_ordinary_impossible',a)
 text=text[:a]+'\n'.join(proofs)+text[b:]
 assert hashlib.sha256(LITERAL.read_bytes()).hexdigest()==LITERAL_SHA
 return {name:text}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case',default='0,1,8');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.case.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

"""Memory-bounded exports of original ordinary minor chains.

Definitions and good conditions come verbatim from frozen original exporters;
only good proofs are split and use separately kernel-checked literal source rows.
"""
import hashlib,importlib.util,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
EXPORTERS={False:'code/sl3_F_2/generate_sem12_multi_round_minor_target_lean.py',True:'code/sl3_F_2/generate_sem12_augmented_minor_target_lean.py'}
PINS={False: '5f801652055ff849d24a74f2ed9eff0cb3f5932ca111ac25974fad6454270716', True: '94ed227e4ccbef4dd6b6f17675b4f040d4c8989b8e59fff6f1dafee2ebb2c2cc'}
PROOF=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/proof.py'
PROOF_SHA='5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'
def export(case=(24,0,1),augmented=False):
 p=ROOT/EXPORTERS[augmented];assert hashlib.sha256(p.read_bytes()).hexdigest()==PINS[augmented]
 assert hashlib.sha256(PROOF.read_bytes()).hexdigest()==PROOF_SHA
 spec=importlib.util.spec_from_file_location('frozen_original_chain_export',p);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 source_name,text=next(iter(module.export(case).items()))
 cls='OriginalAugmentedMinorChainTarget'if augmented else'OriginalMinorChainTarget'
 leaves=re.findall(r'def ([a-zA-Z0-9_]+) : '+cls+r' :=',text);assert len(leaves)==1;leaf=leaves[0]
 matches=re.findall(r'prefixCount := (\d+),stages := fun i => '+leaf+r'_stages.getD',text);assert len(matches)==1
 count=int(matches[0])+1
 spec=importlib.util.spec_from_file_location('frozen_chain_proof',PROOF);proof=importlib.util.module_from_spec(spec);spec.loader.exec_module(proof)
 rows=proof.coefficient_system(*case,augmented);assert len(rows)==(262 if augmented else 256)
 mask=(1<<300)-1;left=[r&mask for r in rows];right=[r>>300 for r in rows];assert set(right)<={0,1}
 lst=lambda x:'['+','.join(map(str,x))+']'
 initialRows=leaf+'.sourceRows'if augmented else'packedSourceRows '+leaf+'.profiles '+leaf+'.left '+leaf+'.right'
 initialRhs=leaf+'.sourceRhs'if augmented else'packedSourceRhs '+leaf+'.target'
 proofs=[f'''def {leaf}_literalSourceRows : List ℕ := {lst(left)}

def {leaf}_literalSourceRhs : List ℕ := {lst(right)}

theorem {leaf}_literalSourceRows_eq : {leaf}_literalSourceRows=
    {initialRows} := by decide +kernel

theorem {leaf}_literalSourceRhs_eq : {leaf}_literalSourceRhs=
    {initialRhs} := by decide +kernel
''']
 for i in range(count):
  proofs.append(f'''theorem {leaf}_checkedStage{i} :
    ({leaf}.steps {i}).encodedGood
      (sourcePrefix {leaf}_literalSourceRows {leaf}.steps {i})
      (rhsPrefix {leaf}_literalSourceRhs {leaf}.steps {i}) ∧
    matchesOriginalSlots ({leaf}.steps {i}) ({leaf}.stages {i}).labels := by
  unfold {cls}.steps
  decide +kernel
''')
 proofs.append(f'''theorem {leaf}_good : {leaf}.good := by
  unfold {cls}.good
  rw [← {leaf}_literalSourceRows_eq,← {leaf}_literalSourceRhs_eq]
  constructor
  · intro i
    fin_cases i
'''+''.join('    · exact '+leaf+'_checkedStage'+str(i)+'\n'for i in range(count))+'''  · decide +kernel''')
 old='theorem '+leaf+'_good : '+leaf+'.good := by decide +kernel';assert text.count(old)==1;text=text.replace(old,'\n'.join(proofs))
 text+='\n#print axioms Sl3Rank.Sl3.Sem12SlotMinors.'+leaf+'_literalSourceRows_eq\n'
 text+='#print axioms Sl3Rank.Sl3.Sem12SlotMinors.'+leaf+'_literalSourceRhs_eq\n'
 return {source_name:text}

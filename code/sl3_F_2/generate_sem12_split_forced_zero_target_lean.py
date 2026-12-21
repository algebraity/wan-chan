"""Split a frozen forced-zero leaf's finite gate by stage to bound kernel memory.

All definitions and checked conditions remain exactly the frozen export. Only
its single decide proof is divided into per-stage gates and final unit readouts.
"""
import hashlib,importlib.util,re
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
EXPORTER=ROOT/'code/sl3_F_2/generate_sem12_forced_zero_target_lean.py'
EXPORTER_SHA='a314cd7e1119c4f0c3cf908f479523159b282ea2a79afc519f09f879f02962a9'
def export(case=(0,1,3)):
 assert hashlib.sha256(EXPORTER.read_bytes()).hexdigest()==EXPORTER_SHA
 spec=importlib.util.spec_from_file_location('frozen_forced_zero_export',EXPORTER);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
 original=module.export(case);assert len(original)==1
 name,text=next(iter(original.items()));leaf='forcedZero_'+'_'.join(map(str,case))
 matches=re.findall(r'    count := (\d+),stages := fun i => '+leaf+r'_stages.getD',text);assert len(matches)==1
 count=int(matches[0]);old='theorem '+leaf+'_good : '+leaf+'.good := by decide +kernel';assert text.count(old)==1
 proofs=[]
 for i in range(count):
  proofs.append(f'''theorem {leaf}_checkedStage{i} :
    ({leaf}.steps {i}).encodedGood
      (sourcePrefix (packedSourceRows {leaf}.profiles {leaf}.left {leaf}.right) {leaf}.steps {i})
      (rhsPrefix (packedSourceRhs {leaf}.target) {leaf}.steps {i}) ∧
    matchesOriginalSlots ({leaf}.steps {i}) ({leaf}.stages {i}).labels := by
  unfold OriginalForcedZeroChainTarget.steps
  decide +kernel
''')
 proofs.append(f'''theorem {leaf}_checkedFinalReadouts :
    ∀ t : Fin 12,∀ j : Fin 5,bitF ({leaf}.profiles t) 2=1 →
      ({leaf}.readouts t j).all (fun i => decide (i<
        (sourcePrefix (packedSourceRows {leaf}.profiles {leaf}.left {leaf}.right)
          {leaf}.steps {leaf}.count).length))=true ∧
      xorRows (sourcePrefix (packedSourceRows {leaf}.profiles {leaf}.left {leaf}.right)
        {leaf}.steps {leaf}.count) ({leaf}.readouts t j)=2^({leaf}.coordinate t j).val ∧
      xorRows (rhsPrefix (packedSourceRhs {leaf}.target) {leaf}.steps {leaf}.count)
        ({leaf}.readouts t j)=0 := by decide +kernel

theorem {leaf}_good : {leaf}.good := by
  constructor
  · intro i
    fin_cases i
'''+''.join('    · exact '+leaf+'_checkedStage'+str(i)+'\n'for i in range(count))+f'''  · exact {leaf}_checkedFinalReadouts''')
 text=text.replace(old,'\n'.join(proofs))
 assert hashlib.sha256(EXPORTER.read_bytes()).hexdigest()==EXPORTER_SHA
 return {name:text}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case',default='0,1,3');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.case.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

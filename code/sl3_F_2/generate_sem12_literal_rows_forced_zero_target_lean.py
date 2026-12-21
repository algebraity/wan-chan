"""Bound forced-zero kernel reduction by separately checked literal initial rows.

The unchanged frozen target.good condition is checked after rewriting its source
with256 literal row equalities and256 literal RHS equalities proved in Lean.
"""
import hashlib,importlib.util
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
EXPORTER=ROOT/'code/sl3_F_2/generate_sem12_forced_zero_target_lean.py'
EXPORTER_SHA='a314cd7e1119c4f0c3cf908f479523159b282ea2a79afc519f09f879f02962a9'
PROOF=ROOT/'proofs/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/proof.py'
PROOF_SHA='5dee5b74e214d19b9373fd0bfc6328f33ea51ec550fd07e1b697109f3f6cd983'
def export(case=(0,1,3)):
 for p,h in[(EXPORTER,EXPORTER_SHA),(PROOF,PROOF_SHA)]:assert hashlib.sha256(p.read_bytes()).hexdigest()==h
 spec=importlib.util.spec_from_file_location('frozen_forced_zero_export',EXPORTER);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
 original=m.export(case);assert len(original)==1
 name,text=next(iter(original.items()));leaf='forcedZero_'+'_'.join(map(str,case))
 spec=importlib.util.spec_from_file_location('frozen_forced_zero_proof',PROOF);proof=importlib.util.module_from_spec(spec);spec.loader.exec_module(proof)
 rows=proof.coefficient_system(*case,False);assert len(rows)==256
 mask=(1<<300)-1;source=[r&mask for r in rows];rhs=[r>>300 for r in rows];assert set(rhs)<={0,1}
 lst=lambda x:'['+','.join(map(str,x))+']'
 old='theorem '+leaf+'_good : '+leaf+'.good := by decide +kernel';assert text.count(old)==1
 new=f'''def {leaf}_literalSourceRows : List ℕ := {lst(source)}

def {leaf}_literalSourceRhs : List ℕ := {lst(rhs)}

theorem {leaf}_literalSourceRows_eq : {leaf}_literalSourceRows=
    packedSourceRows {leaf}.profiles {leaf}.left {leaf}.right := by decide +kernel

theorem {leaf}_literalSourceRhs_eq : {leaf}_literalSourceRhs=
    packedSourceRhs {leaf}.target := by decide +kernel

theorem {leaf}_good : {leaf}.good := by
  unfold OriginalForcedZeroChainTarget.good OriginalForcedZeroChainTarget.steps
  rw [← {leaf}_literalSourceRows_eq,← {leaf}_literalSourceRhs_eq]
  decide +kernel'''
 text=text.replace(old,new)
 text+='\n#print axioms Sl3Rank.Sl3.Sem12SlotMinors.'+leaf+'_literalSourceRows_eq\n'
 text+='#print axioms Sl3Rank.Sl3.Sem12SlotMinors.'+leaf+'_literalSourceRhs_eq\n'
 return {name:text}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case',default='0,1,3');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.case.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

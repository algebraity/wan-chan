"""Bound forced-zero kernel memory with literal initial rows and per-stage gates.

This preserves every original target.good condition and all original factor data.
No computation or affine-completeness result is taken as an assumption.
"""
import hashlib,importlib.util
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
GENERATORS={
 'literal':'code/sl3_F_2/generate_sem12_literal_rows_forced_zero_target_lean.py',
 'split':'code/sl3_F_2/generate_sem12_split_forced_zero_target_lean.py'}
PINS={'literal': '08c66d1ed5ff0acfa7f0c05b90e8d7325ee19db760380dfafbbdf9d30c277e32', 'split': '4a5f6518d09e298b21465d29909f70f1f7b71fd7c4b6d9d359124858f33f3ad4'}
def export(case=(0,1,3)):
 modules={}
 for key,name in GENERATORS.items():
  p=ROOT/name;assert hashlib.sha256(p.read_bytes()).hexdigest()==PINS[key]
  spec=importlib.util.spec_from_file_location('forced_zero_'+key,p);m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m);modules[key]=m
 source_name,text=next(iter(modules['literal'].export(case).items()))
 other=next(iter(modules['split'].export(case).values()));leaf='forcedZero_'+'_'.join(map(str,case))
 a=other.index('theorem '+leaf+'_checkedStage0');b=other.index('\ntheorem '+leaf+'_ordinary_impossible',a);block=other[a:b]
 block=block.replace('(packedSourceRows '+leaf+'.profiles '+leaf+'.left '+leaf+'.right)',leaf+'_literalSourceRows')
 block=block.replace('(packedSourceRhs '+leaf+'.target)',leaf+'_literalSourceRhs')
 old='theorem '+leaf+'_good : '+leaf+'.good := by\n  constructor'
 assert block.count(old)==1
 block=block.replace(old,'theorem '+leaf+'_good : '+leaf+'.good := by\n  unfold OriginalForcedZeroChainTarget.good\n  rw [← '+leaf+'_literalSourceRows_eq,← '+leaf+'_literalSourceRhs_eq]\n  constructor')
 a=text.index('theorem '+leaf+'_good :');b=text.index('\ntheorem '+leaf+'_ordinary_impossible',a)
 text=text[:a]+block+text[b:]
 for key,name in GENERATORS.items():assert hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==PINS[key]
 return {source_name:text}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case',default='0,1,3');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.case.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

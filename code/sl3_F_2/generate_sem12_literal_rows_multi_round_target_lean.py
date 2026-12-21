"""Export an unproved genuine multi-round chain with bounded finite stage gates."""
from pathlib import Path
from sem12_literal_row_chain_export import export as chain_export
def export(case=(24,0,1)):
 return chain_export(case,augmented=False)
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case',default='24,0,1');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export(tuple(map(int,a.case.split(',')))).items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

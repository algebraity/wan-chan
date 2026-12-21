"""Derive a compatible linear core with an explicit globally unique instance.

Original frozen bytes stay unchanged. The sole original declaration change is
naming its Decidable instance; importing MinorChains makes compatibility explicit.
"""
from pathlib import Path
import hashlib
ROOT=Path(__file__).resolve().parents[2]
SOURCE=Path('lean/sl3_F_2/semisimple_minimal12_point6_minor_obstruction18/LinearTargets.lean')
SOURCE_SHA='03cb93419369c828409350a94b3755981d1947e201aef37cf48db13f376b1b66'
def export():
 p=ROOT/SOURCE
 assert hashlib.sha256(p.read_bytes()).hexdigest()==SOURCE_SHA
 s=p.read_text()
 old='instance (s : LinearTargetLeaf) : Decidable s.good := by'
 assert s.count(old)==1
 s=s.replace(old,'instance linearTargetCompatibleDecidableGood (s : LinearTargetLeaf) : Decidable s.good := by')
 first='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.EncodedRows'
 assert s.count(first)==1
 s=s.replace(first,first+'\nimport sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.MinorChains')
 return {'LinearTargetsCompatible.lean':s}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

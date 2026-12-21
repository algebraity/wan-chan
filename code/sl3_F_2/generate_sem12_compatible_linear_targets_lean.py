"""Port the immutable1018 linear leaf sources by one import-line replacement.

The original core/leaf/collection sources and all their receipts remain intact.
A new main checks the actual profile/full-basis matches and applies raw factors.
"""
from functools import lru_cache
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
NAME='semisimple_minimal12_point6_linear_compatible_targets18'
COMBINED=Path('lean/sl3_F_2/semisimple_minimal12_point6_linear_target_obstruction18/verification.json')
COMBINED_SHA='cb173ec298a988b9c177e570f10446ebaa200f9131fccb6f83011afc5154fc44'
BATCHES={
 'semisimple_minimal12_point6_plain_linear_targets18':'e5a18cb3d2012b2f1541f34aa8a4f9e7e4756cb047fbb85de62c8c890b9dfa9b',
 'semisimple_minimal12_point6_extra_linear_targets18':'9b029d833f417bfb1b9c15fb0144fe68a596942e87fc06effd8cdda147c36c65'}
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
@lru_cache(maxsize=1)
def load():
 p=ROOT/COMBINED;assert sha(p)==COMBINED_SHA
 r=json.loads(p.read_text());assert r['literal_case_count']==1018 and r['new_native_premises']==0
 cases=[]
 for name,h in BATCHES.items():
  p=ROOT/'lean/sl3_F_2'/name/'verification.json';assert sha(p)==h
  cases+=list(map(tuple,json.loads(p.read_text())['exact_ordered_literal_cases']))
 assert len(cases)==len(set(cases))==1018
 mapping={}
 for c in cases:
  name='LinearLeaf'+'_'.join(map(str,c))+'.lean'
  matches=[(p,h)for p,h in r['formal_source_hashes'].items()if p.endswith('/'+name)]
  assert len(matches)==1,(c,matches);mapping[c]=matches[0]
 return tuple(sorted(cases)),mapping

def export(case):
 cases,mapping=load();case=tuple(case);assert case in mapping
 p,h=mapping[case];p=ROOT/p;assert sha(p)==h
 s=p.read_text();old='import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargets\n'
 assert s.count(old)==1
 s=s.replace(old,'import sl3_F_2.semisimple_minimal12_point6_minor_obstruction18.LinearTargetsCompatible\n')
 return {p.name:s}

def collection_source():
 cases,_=load();imports=[];entries=[]
 for c in cases:
  label='_'.join(map(str,c));leaf='linearLeaf_'+label
  imports.append('import sl3_F_2.'+NAME+'.LinearLeaf'+label)
  entries.append('⟨('+','.join(map(str,c))+'),'+leaf+','+leaf+'_good,'+
   'by decide +kernel,by decide +kernel,by decide +kernel,rfl⟩')
 return '\n'.join(imports)+'''
import sl3_F_2.semisimple_minimal12_point6_count_cover18.AlgebraicActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedCompatibleLinearCase where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : LinearTargetLeaf
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode

def checkedCompatibleLinearCases : Fin 1018 → CheckedCompatibleLinearCase :=
  !['''+',\n    '.join(entries)+''']

theorem all_compatible_linear_good (m : Fin 1018) :
    (checkedCompatibleLinearCases m).leaf.good := (checkedCompatibleLinearCases m).good

/-- The compatibility copies exclude exactly the same1018 actual original
raw cases. Exact literal full profiles/bases/target are checked in this module. -/
theorem all1018_compatible_linear_actual_raw_impossible (m : Fin 1018)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checkedCompatibleLinearCases m).key.1
      (checkedCompatibleLinearCases m).key.2.1 (checkedCompatibleLinearCases m).key.2.2) : False := by
  exact linear_target_actual_original_raw_impossible (checkedCompatibleLinearCases m).leaf
    (all_compatible_linear_good m) D e (checkedCompatibleLinearCases m).key.1
    (checkedCompatibleLinearCases m).key.2.1 (checkedCompatibleLinearCases m).key.2.2
    (checkedCompatibleLinearCases m).profiles_eq (checkedCompatibleLinearCases m).left_eq
    (checkedCompatibleLinearCases m).right_eq (checkedCompatibleLinearCases m).target_eq hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_compatible_linear_good
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all1018_compatible_linear_actual_raw_impossible
'''
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);ap.add_argument('--case');a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 if a.case:out=export(tuple(map(int,a.case.split(','))))
 else:out={'Main.lean':collection_source()}
 for name,body in out.items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

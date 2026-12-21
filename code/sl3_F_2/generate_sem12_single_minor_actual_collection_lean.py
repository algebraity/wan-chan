"""Connect all924 frozen single-minor leaves to exact original actual layouts."""
import hashlib,json
from pathlib import Path
ROOT=Path(__file__).resolve().parents[2]
RECEIPT=Path('lean/sl3_F_2/semisimple_minimal12_point6_single_minor_targets18/verification.json')
RECEIPT_SHA='280ab7f6ba9e3c6fce228cb23c8839fb00699dfa580aaadf7970a7b9af29a71e'
def export():
 p=ROOT/RECEIPT;assert hashlib.sha256(p.read_bytes()).hexdigest()==RECEIPT_SHA
 r=json.loads(p.read_text());cases=list(map(tuple,r['exact_ordered_literal_cases']));assert len(cases)==len(set(cases))==924
 entries=[]
 for c in cases:
  leaf='minorLeaf_6_0_5'if c==(6,0,5)else'oneRoundMinor_'+'_'.join(map(str,c))
  entries.append('⟨('+','.join(map(str,c))+'),'+leaf+','+leaf+'_good,'+
    'by decide +kernel,by decide +kernel,by decide +kernel,rfl⟩')
 text='''import sl3_F_2.semisimple_minimal12_point6_single_minor_targets18.Main
import sl3_F_2.semisimple_minimal12_point6_count_cover18.AlgebraicActual

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 900000000
set_option maxRecDepth 200000

structure CheckedActualSingleMinorCase where
  key : Fin 40 × Fin 27 × Fin 27
  leaf : OriginalMinorTarget
  good : leaf.good
  profiles_eq : leaf.profiles=canonicalProfile key.1
  left_eq : leaf.left=canonicalLayoutLeft key.1 key.2.1 key.2.2
  right_eq : leaf.right=canonicalLayoutRight key.1 key.2.1 key.2.2
  target_eq : leaf.target=canonicalTargetCode

def checkedActualSingleMinorCases : Fin 924 → CheckedActualSingleMinorCase :=
  !['''+',\n    '.join(entries)+''']

theorem all_actual_single_minor_good (m : Fin 924) :
    (checkedActualSingleMinorCases m).leaf.good := (checkedActualSingleMinorCases m).good

/-- Exact full profiles/bases/target are checked for all924 frozen leaves.
Each applies directly to the same original full factors of its actual raw case. -/
theorem all924_single_minor_actual_original_raw_impossible (m : Fin 924)
    {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
    (hc : CanonicalOriginalRawCase D e (checkedActualSingleMinorCases m).key.1
      (checkedActualSingleMinorCases m).key.2.1 (checkedActualSingleMinorCases m).key.2.2) : False := by
  exact one_round_minor_target_actual_original_raw_impossible (checkedActualSingleMinorCases m).leaf
    (all_actual_single_minor_good m) D e (checkedActualSingleMinorCases m).key.1
    (checkedActualSingleMinorCases m).key.2.1 (checkedActualSingleMinorCases m).key.2.2
    (checkedActualSingleMinorCases m).profiles_eq (checkedActualSingleMinorCases m).left_eq
    (checkedActualSingleMinorCases m).right_eq (checkedActualSingleMinorCases m).target_eq hc

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_actual_single_minor_good
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all924_single_minor_actual_original_raw_impossible
'''
 return {'Actual.lean':text}
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--output',type=Path,required=True);a=ap.parse_args();a.output.mkdir(parents=True,exist_ok=True)
 for name,body in export().items():
  p=a.output/name
  if p.exists():assert p.read_bytes()==body.encode()
  else:p.write_text(body)

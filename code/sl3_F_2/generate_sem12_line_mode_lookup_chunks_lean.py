"""Bound the unaccepted monolithic lookup proof without changing its data.

Only the original generic definitions are read from the preserved source;
no failed theorem or object is imported or treated as evidence.
"""
from pathlib import Path
import hashlib
from prepare_sem12_full_line_mode_bridge import ROOT,NAME
PREP=Path('lean/sl3_F_2')/NAME/'LineModeLookup.lean'
PREP_SHA='509b2784846322ccaab05cc74d3bf2c0d5972d3acf784dec02a75fcbb10b2ca4'

def export():
    assert hashlib.sha256((ROOT/PREP).read_bytes()).hexdigest()==PREP_SHA
    text=(ROOT/PREP).read_text();definitions=text[:text.index('theorem side_mode_addressing_00')]
    defs=definitions+'end Sl3Rank.Sl3.Sem12SevenEightLineModes\n'
    first=f'''import sl3_F_2.{NAME}.LineModeLookupDefs

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem side_mode_addressing_00 : ∀ (side : Bool) (codes : Fin 3 → Fin 8),
    SingleCodeAdmissible 0 codes → ModeAddressing 0 side codes := by decide +kernel

theorem mode_kind_bounded_00 : ∀ j : Fin 378,
    modeKind ⟨0+j.val,by omega⟩≤2 := by decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.side_mode_addressing_00
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_kind_bounded_00
'''
    return {'LineModeLookupDefs.lean':defs,'LineModeLookupCase00.lean':first}

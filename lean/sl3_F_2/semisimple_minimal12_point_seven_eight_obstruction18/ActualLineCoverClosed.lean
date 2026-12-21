import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualLineCover
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorMain

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits PC MinimalLive Sem12ProfileCounts Sem12SevenEightProfiles
  Sem12SevenEightPointDomains Sem12SevenEightBaseDomains

/-- Actual completion-level seven/eight branch, with all original factors and
all finite controls/compiled-certificate matches discharged. -/
theorem actual_all_SEM_point7_8_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : 7≤D.wt2 (vec 8 x) ∧ D.wt2 (vec 8 x)≤8) : False := by
  exact actual_all_SEM_point7_8_impossible_of_mode_row_consequences hr D hD x hx hs hl hw
    all5670_mode_row_consequences

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.actual_all_SEM_point7_8_impossible

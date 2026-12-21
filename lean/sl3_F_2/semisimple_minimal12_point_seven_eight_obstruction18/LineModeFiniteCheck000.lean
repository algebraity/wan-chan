import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeData

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 120000000
set_option maxRecDepth 200000

theorem mode_finite_checks_000 : ∀ j : Fin 32,
    ModeFiniteCheck ⟨0+j.val,by omega⟩ := by decide +kernel

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.mode_finite_checks_000

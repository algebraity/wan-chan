import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameControlSound
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameFamilyMain

namespace Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames

theorem actual_canonical_tight4_frame_catalogue {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ e : Fin 4 ≃ tightActive D, ∃ w : ℕ,
      NormalizesPair (fun t => D.a (e t)) (fun t => D.c (e t)) w := by
  exact BooleanSoundness.actual_canonical_tight4_frame_cover_of_boolean_cover
    D hD hw BooleanFrameControls.all_65536_boolean_frame_controls

end Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.PositiveFrames.actual_canonical_tight4_frame_catalogue

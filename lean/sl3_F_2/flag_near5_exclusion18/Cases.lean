import sl3_F_2.flag_middle_ten_final_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_rep1_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_rep2_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_minor_obstruction18.Main
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinaryActual
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Main

namespace Sl3Rank.Sl3.FlagNoFive
open Matrix Finset Bits PC FlagTenCodes Sl3Rank.BinaryMinor
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- Every member of the complete actual ten-case cover is impossible. -/
theorem completion_impossible {j : Fin 64}
    (hj : j∈([0,1,2,3,4,5,10,14,26,27] : List (Fin 64)))
    (C : CompletionAt j) : False := by
  simp only [List.mem_cons,List.mem_singleton,List.not_mem_nil,or_false] at hj
  rcases hj with h | h | h | h | h | h | h | h | h | h
  · subst j; exact FinalModes.actual_rep0_impossible C
  · subst j; exact Rep1.actual_rep1_impossible C
  · subst j; exact Rep2Domains.actual_rep2_impossible C
  · subst j; exact Rep3Chain.actual_rep3_impossible C
  · subst j; exact Rep4Domains.actual_rep4_impossible C
  · subst j; exact Rep5.actual_rep5_impossible C
  · subst j; exact FinalModes.actual_rep10_impossible C
  · subst j; exact Rep14Sources.actual_rep14_impossible C
  · subst j; exact Rep26.actual_rep26_impossible C
  · subst j; exact Rep27Domains.actual_rep27_impossible C

/-- Full actual eighteen-term decompositions cannot have a thirteen-live
second family on the canonical FLAG radical. -/
theorem canonical_second_live_ne_thirteen
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) :
    subspaceLive D.b (radical tau (vec 8 1))≠13 := by
  intro hl
  obtain ⟨j,hj,⟨C⟩⟩ := actual_completion_case D hD hl
  exact completion_impossible hj C
end Sl3Rank.Sl3.FlagNoFive
#print axioms Sl3Rank.Sl3.FlagNoFive.canonical_second_live_ne_thirteen

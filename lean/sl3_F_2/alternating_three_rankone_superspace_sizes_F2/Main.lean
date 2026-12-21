import sl3_F_2.alternating_three_rankone_superspace_sizes_F2.Generic
import sl3_F_2.alternating_three_rankone_superspace_sizes_F2.Status

namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits Finset Module

/-- Every nine-distinct-generator rank-six product span containing Alt3 is
covered by a checked record with exactly nine or twelve product points. -/
theorem rank_six_nine_cover (a c : Fin 9 → V3)
    (hAlt : altSpace≤productSpan a c) (hP : Module.finrank F2 (productSpan a c)=6)
    (ha : ∀ t,a t≠0) (hc : ∀ t,c t≠0)
    (hinj : Function.Injective fun t => productVector (a t) (c t)) :
    ∃ idx : ℕ,(getRecord idx).ready=true ∧
      ((getRecord idx).points.length=9 ∨ (getRecord idx).points.length=12) ∧
      ∀ t,∃ m∈(getRecord idx).points,productVector (a t) (c t)=vec 9 m := by
  obtain ⟨idx,hidx,hcover⟩ := rank_six_cover a c hAlt hP ha hc
  exact ⟨idx,hidx,record_size_nine_or_twelve a c _ (getRecord_admissibleSize idx) hP hinj hcover,hcover⟩

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.rank_six_nine_cover

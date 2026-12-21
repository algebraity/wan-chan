import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Leaves.Basic

namespace Sl3Rank.Sl3.FlagFour.Finite.Leaves
open Matrix Finset Bits Sl3Rank.AltThree
set_option maxHeartbeats 3000000

/-- One common permutation preserves the pair-product span. -/
theorem span_reindex (a b : Fin 9 → V3) (π : Equiv.Perm (Fin 9)) :
    productSpan (fun t => a (π t)) (fun t => b (π t))=productSpan a b := by
  unfold productSpan
  congr 1
  ext v
  constructor
  · rintro ⟨t,rfl⟩
    exact ⟨π t,rfl⟩
  · rintro ⟨t,rfl⟩
    exact ⟨π.symm t,by simp⟩

/-- The projected point counts are invariant under whole-term permutation. -/
theorem weight_reindex (f : Fin 9 → V3) (π : Equiv.Perm (Fin 9)) (q : ℕ) :
    smallWeight (fun t => f (π t)) q=smallWeight f q := by
  classical
  unfold smallWeight
  apply card_bij (fun t _ => π t)
  · intro t ht
    exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 ht).2⟩
  · intro t ht u hu he
    exact π.injective he
  · intro t ht
    refine ⟨π.symm t,?_,by simp⟩
    refine mem_filter.2 ⟨mem_univ _,?_⟩
    simpa only [Equiv.apply_symm_apply] using (mem_filter.1 ht).2

theorem pairedFloors_reindex (f : Fin 9 → V3) (π : Equiv.Perm (Fin 9))
    (h : PairedFloors f) : PairedFloors (fun t => f (π t)) := by
  obtain ⟨l,hl⟩ := h
  refine ⟨l,?_⟩
  intro q hq0 hq bit
  rw [weight_reindex]
  exact hl q hq0 hq bit

end Sl3Rank.Sl3.FlagFour.Finite.Leaves
#print axioms Sl3Rank.Sl3.FlagFour.Finite.Leaves.pairedFloors_reindex

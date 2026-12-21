import sl3_F_2.flag_near5_exclusion18.LinearDomains
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 2000000

theorem dot_zero_of_mem_spanL {n : ℕ} (B : List ℕ) (q v : Fin n → F2)
    (hB : ∀ b∈B,vec n b ⬝ᵥ q=0) (hv : v∈spanL n B) : v ⬝ᵥ q=0 := by
  unfold spanL at hv
  induction hv using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨b,hb,rfl⟩ := hw
    exact hB b hb
  | zero => exact zero_dotProduct _
  | add u v _ _ hu hv => rw [add_dotProduct,hu,hv,add_zero]
  | smul c v _ hv => rw [smul_dotProduct,hv,smul_zero]

def basisCapacity7 (B : Fin 13 → List ℕ) (q : Fin 7 → F2) : ℕ :=
  (univ.filter fun t => (B t).any (fun b => decide (vec 7 b ⬝ᵥ q=1))=true).card

/-- A displayed opposite span contributes no active slot at an input unless
one of its basis vectors is active. Zero and dependent basis lists are valid. -/
theorem opposite_weight_le_basis_capacity
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (B : Fin 13 → List ℕ)
    (hmem : ∀ t,E.b t∈spanL 7 (B t)) (q : Fin 7 → F2) : E.wt2 q≤basisCapacity7 B q := by
  classical
  apply card_le_card
  intro t ht
  refine mem_filter.2 ⟨mem_univ _,?_⟩
  by_cases h : ∃ b∈B t,vec 7 b ⬝ᵥ q=1
  · obtain ⟨b,hb,hv⟩ := h
    exact List.any_eq_true.2 ⟨b,hb,by simpa only [decide_eq_true_eq] using hv⟩
  · have hz (b : ℕ) (hb : b∈B t) : vec 7 b ⬝ᵥ q=0 := by
      rcases F2.eq_zero_or_eq_one (vec 7 b ⬝ᵥ q) with hh | hh
      · exact hh
      · exact False.elim (h ⟨b,hb,hh⟩)
    have hh := dot_zero_of_mem_spanL (B t) q (E.b t) hz (hmem t)
    exact False.elim (zero_ne_one (hh.symm.trans (mem_filter.1 ht).2))

theorem third_weight_le_basis_capacity
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (B : Fin 13 → List ℕ)
    (hmem : ∀ t,E.c t∈spanL 7 (B t)) (q : Fin 7 → F2) : E.wt3 q≤basisCapacity7 B q :=
  opposite_weight_le_basis_capacity E.swap23 B hmem q
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.opposite_weight_le_basis_capacity

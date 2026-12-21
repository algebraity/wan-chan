import Sl3Rank.Tensor

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset
set_option maxHeartbeats 3000000

/-- A zero coordinate row of an ordinary outer product kills its first
coefficient when the opposite full original factor is nonzero. -/
theorem zero_product_row_kills_original_coefficient
    (a c : Fin 5 → F2) (V : Fin 5 → Fin 8 → F2) (cf : Fin 8 → F2)
    (hc : ∑ j,c j • V j=cf) (hcf : cf≠0)
    (hrow : ∀ j,a 4*c j=0) : a 4=0 := by
  have hpos : ∃ j,c j≠0 := by
    by_contra hn
    push Not at hn
    apply hcf
    rw [← hc]
    simp only [hn,zero_smul,Finset.sum_const_zero]
  obtain ⟨j,hj⟩ := hpos
  exact (mul_eq_zero.1 (hrow j)).resolve_right hj

theorem zero_last_coefficient_vanishes_on_subspace
    (a : Fin 5 → F2) (U : Fin 5 → Fin 8 → F2) (af : Fin 8 → F2)
    (ha : ∑ j,a j • U j=af) (hlast : a 4=0)
    (W : Submodule F2 (Fin 8 → F2))
    (hN : ∀ j : Fin 5,j≠4 → ∀ z∈W,U j ⬝ᵥ z=0) :
    ∀ z∈W,af ⬝ᵥ z=0 := by
  intro z hz
  rw [← ha]
  simp only [sum_dotProduct,smul_dotProduct,smul_eq_mul]
  apply Finset.sum_eq_zero
  intro j hj
  by_cases h : j=4
  · rw [h,hlast,zero_mul]
  · rw [hN j h z hz,mul_zero]

/-- Forced zero active rows contradict an original positive active
restriction once nonzero opposite full selected factors are supplied.
Every factor and coordinate is still attached to its original slot. -/
theorem forced_zero_original_active_line_impossible
    (K : Finset (Fin 12)) (af cf : Fin 12 → Fin 8 → F2)
    (U V : Fin 12 → Fin 5 → Fin 8 → F2) (a c : Fin 12 → Fin 5 → F2)
    (ha : ∀ t,∑ j,a t j • U t j=af t) (hc : ∀ t,∑ j,c t j • V t j=cf t)
    (W : Submodule F2 (Fin 8 → F2))
    (hN : ∀ t∈K,∀ j : Fin 5,j≠4 → ∀ z∈W,U t j ⬝ᵥ z=0)
    (hNonzero : ∀ t∈K,cf t≠0)
    (hPositive : ∃ t∈K,∃ z∈W,af t ⬝ᵥ z≠0)
    (hRows : ∀ t∈K,∀ j,a t 4*c t j=0) : False := by
  obtain ⟨t,ht,z,hz,hn⟩ := hPositive
  have hlast := zero_product_row_kills_original_coefficient (a t) (c t) (V t) (cf t)
    (hc t) (hNonzero t ht) (hRows t ht)
  exact hn (zero_last_coefficient_vanishes_on_subspace (a t) (U t) (af t)
    (ha t) hlast W (hN t ht) z hz)

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.zero_product_row_kills_original_coefficient
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.zero_last_coefficient_vanishes_on_subspace
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.forced_zero_original_active_line_impossible

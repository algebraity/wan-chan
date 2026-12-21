import sl3_F_2.flag_near5_exclusion18.SpanCapacity
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000

def matrixLive {r m : ℕ} (g : Fin r → Fin 7 → F2)
    (P : Matrix (Fin m) (Fin 7) F2) : ℕ :=
  (univ.filter fun t => P*ᵥ g t≠0).card

def basisLiveCapacity7 {m : ℕ} (B : Fin 13 → List ℕ)
    (P : Matrix (Fin m) (Fin 7) F2) : ℕ :=
  (univ.filter fun t => (B t).any (fun b => decide (P*ᵥ vec 7 b≠0))=true).card

theorem mulVec_zero_of_mem_spanL {m : ℕ} (P : Matrix (Fin m) (Fin 7) F2)
    (B : List ℕ) (v : Fin 7 → F2) (hB : ∀ b∈B,P*ᵥ vec 7 b=0)
    (hv : v∈spanL 7 B) : P*ᵥ v=0 := by
  unfold spanL at hv
  induction hv using Submodule.span_induction with
  | mem w hw =>
    obtain ⟨b,hb,rfl⟩ := hw
    exact hB b hb
  | zero => exact mulVec_zero _
  | add u v _ _ hu hv => rw [mulVec_add,hu,hv,add_zero]
  | smul a v _ hv => rw [mulVec_smul,hv,smul_zero]

/-- A matrix projection of actual ordinary factors can only be live at a
slot if at least one literal spanning vector has a nonzero projection. -/
theorem matrixLive_le_basis_capacity {m : ℕ} (g : Fin 13 → Fin 7 → F2)
    (B : Fin 13 → List ℕ) (hmem : ∀ t,g t∈spanL 7 (B t))
    (P : Matrix (Fin m) (Fin 7) F2) : matrixLive g P≤basisLiveCapacity7 B P := by
  classical
  apply card_le_card
  intro t ht
  refine mem_filter.2 ⟨mem_univ _,?_⟩
  by_cases h : ∃ b∈B t,P*ᵥ vec 7 b≠0
  · obtain ⟨b,hb,hv⟩ := h
    exact List.any_eq_true.2 ⟨b,hb,by simpa only [decide_eq_true_eq] using hv⟩
  · have hz (b : ℕ) (hb : b∈B t) : P*ᵥ vec 7 b=0 := by
      by_contra hh
      exact h ⟨b,hb,hh⟩
    exact False.elim ((mem_filter.1 ht).2 (mulVec_zero_of_mem_spanL P (B t) (g t) hz (hmem t)))
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.matrixLive_le_basis_capacity

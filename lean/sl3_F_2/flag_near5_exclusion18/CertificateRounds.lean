import sl3_F_2.flag_near5_exclusion18.CoefficientLeaf

namespace Sl3Rank.BinaryMinor
open Bits Matrix Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem affine_zero_iff {n : ℕ} (base : F2) (a : Fin n → F2) (v : Fin n → F2) :
    evaluate (affineTerms base a) v=0 ↔ a ⬝ᵥ v=base := by
  rw [evaluate_affineTerms]
  have hf : ∀ b c : F2,b+c=0 ↔ c=b := by decide +kernel
  exact hf _ _

/-- Checked XORs of substituted ordinary minors produce certified affine
necessary equations for the next round. -/
theorem rank_one_linear_consequence {n : ℕ} (M : MatrixFamily n)
    (indices : List SlotMinor) (refs : List ℕ) (base : F2) (a : Fin n → F2)
    (hcheck : normalize (combine (minorRows M indices) refs)=normalize (affineTerms base a))
    (v : Fin n → F2) (h : RankOneFamily M v) : a ⬝ᵥ v=base := by
  apply (affine_zero_iff base a v).1
  exact certificate (minorRows M indices) refs (affineTerms base a) hcheck v
    (fun i _ => rank_one_slot_minor M v h _)

/-- A necessary affine substitution preserves the original rank-one slot
condition at the actual free coordinates. Surjectivity is unnecessary. -/
theorem rank_one_substitution {n f : ℕ} (M : MatrixFamily n) (N : MatrixFamily f)
    (v : Fin n → F2) (w : Fin f → F2)
    (he : ∀ t i j,evaluate (M t i j) v=evaluate (N t i j) w)
    (h : RankOneFamily M v) : RankOneFamily N w := by
  intro t
  obtain ⟨a,b,hab⟩ := h t
  exact ⟨a,b,fun i j => (he t i j).symm.trans (hab i j)⟩

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.rank_one_linear_consequence
#print axioms Sl3Rank.BinaryMinor.rank_one_substitution

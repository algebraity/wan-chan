import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.OriginalActiveFrame
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits

def activeFrameNIndex : Fin 4 → Fin 8 := ![0,2,6,7]

/-- A coordinate partition determines full vectors over every coefficient type. -/
theorem full_vector_eq_of_frame_coordinate_partition {K : Type*} [Zero K]
    (v w : Fin 8 → K)
    (hZ : ∀ i, v (activeFrameZIndex i) = w (activeFrameZIndex i))
    (hN : ∀ i, v (activeFrameNIndex i) = 0 ∧ w (activeFrameNIndex i) = 0) :
    v = w := by
  have hc : ∀ k : Fin 8,
      (∃ i, activeFrameZIndex i = k) ∨ (∃ i, activeFrameNIndex i = k) := by
    decide +kernel
  funext k
  rcases hc k with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · exact hZ i
  · exact (hN i).1.trans (hN i).2.symm

theorem canonical_full_annihilator_vector_determined
    (v w : Fin 8 → F2)
    (hv : ∀ u ∈ radical tau (vec 8 64), v ⬝ᵥ u = 0)
    (hw : ∀ u ∈ radical tau (vec 8 64), w ⬝ᵥ u = 0)
    (hZ : ∀ i, v (activeFrameZIndex i) = w (activeFrameZIndex i)) : v = w := by
  have hs : ∀ i : Fin 8, vec 8 (2^i.val) = Pi.single i 1 := by
    decide +kernel
  have hN : ∀ i, vec 8 (2^(activeFrameNIndex i).val) ∈ radical tau (vec 8 64) := by
    intro i
    rw [mem_radical]
    fin_cases i <;> decide +kernel
  apply full_vector_eq_of_frame_coordinate_partition v w hZ
  intro i
  have hvi := hv _ (hN i)
  have hwi := hw _ (hN i)
  rw [hs, dotProduct_single, mul_one] at hvi hwi
  exact ⟨hvi, hwi⟩

/-- Generic square-factor uniqueness; valid over every field. -/
theorem nonsingular_left_paired_frame_unique {K n : Type*} [Field K]
    [Fintype n] [DecidableEq n] (A C E M : Matrix n n K)
    (hA : A.det ≠ 0) (hC : A*Cᵀ = M) (hE : A*Eᵀ = M) : C = E := by
  have h := congrArg (fun T : Matrix n n K => A⁻¹*T) (hC.trans hE.symm)
  have hi := Matrix.nonsing_inv_mul A (isUnit_iff_ne_zero.2 hA)
  simp only [← Matrix.mul_assoc, hi, Matrix.one_mul] at h
  have ht := congrArg Matrix.transpose h
  simpa only [Matrix.transpose_transpose] using ht

/-- Recover all full paired columns, rather than only their four projections. -/
theorem actual_full_annihilating_paired_frame_unique
    (A : Matrix (Fin 4) (Fin 4) F2) (C E : Fin 4 → Fin 8 → F2)
    (hA : A.det ≠ 0)
    (hC : ∀ t u, u ∈ radical tau (vec 8 64) → C t ⬝ᵥ u = 0)
    (hE : ∀ t u, u ∈ radical tau (vec 8 64) → E t ⬝ᵥ u = 0)
    (hAC : A * (fun i t => C t (activeFrameZIndex i))ᵀ = activeFrameSlice)
    (hAE : A * (fun i t => E t (activeFrameZIndex i))ᵀ = activeFrameSlice) :
    C = E := by
  have hp := nonsingular_left_paired_frame_unique A _ _ activeFrameSlice hA hAC hAE
  funext t
  apply canonical_full_annihilator_vector_determined (C t) (E t) (hC t) (hE t)
  intro i
  exact congrFun (congrFun hp i) t

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.full_vector_eq_of_frame_coordinate_partition
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.canonical_full_annihilator_vector_determined
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.nonsingular_left_paired_frame_unique
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_full_annihilating_paired_frame_unique

import C_6_2.local_hyperplane_rank_8_direct.Generic
import Mathlib.LinearAlgebra.Matrix.NonsingularInverse

-- All hypotheses describe an actual ordinary tensor formula.
open scoped BigOperators

namespace TanukiC62.HyperplaneNormalization
open LocalGeneric
noncomputable section
set_option maxHeartbeats 0

def outputMatrix {nc r : Nat} (w : Fin r → Vector nc) :
    Matrix (Fin nc) (Fin r) F2 := fun k s => w s k

def NoKernel {n : Nat} (A : Matrix (Fin n) (Fin n) F2) : Prop :=
  ∀ x : Vector n, A.mulVec x = 0 → x = 0

theorem noKernel_of_left_inverse {n : Nat}
    (A B : Matrix (Fin n) (Fin n) F2) (h : B * A = 1) : NoKernel A := by
  intro x hx
  have hh := congrArg (fun y => B.mulVec y) hx
  simpa only [Matrix.mulVec_mulVec, h, Matrix.one_mulVec, Matrix.mulVec_zero] using hh

-- Exactly the active positions, in any specified order, factor the contraction.
theorem active_factor {na nb nc r q : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (a : Vector na) (pos : Fin q → Fin r)
    (hinj : Function.Injective pos)
    (hactive : ∀ s, evaluate (u s) a = 1 ↔ ∃ i, pos i = s) :
    matrix t a = (outputMatrix w).submatrix id pos *
      (show Matrix (Fin q) (Fin nb) F2 from fun i j => v (pos i) j) := by
  classical
  let Active := {s : Fin r // evaluate (u s) a = 1}
  let e : Fin q → Active := fun i => ⟨pos i, (hactive (pos i)).mpr ⟨i, rfl⟩⟩
  have hebij : Function.Bijective e := by
    constructor
    · intro i j he
      exact hinj (congrArg Subtype.val he)
    · intro s
      obtain ⟨i, hi⟩ := (hactive s.val).mp s.property
      exact ⟨i, Subtype.ext hi⟩
  ext k j
  rw [entries t u v w h, Matrix.mul_apply]
  have he : ∀ s : Fin r, evaluate (u s) a * v s j * w s k =
      if evaluate (u s) a = 1 then w s k * v s j else 0 := by
    intro s
    rcases zero_or_one (evaluate (u s) a) with hz | ho
    · simp [hz]
    · simp [ho, mul_comm]
  simp_rw [he]
  rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
  symm
  simpa using Fintype.sum_bijective e hebij
    (fun i => (outputMatrix w).submatrix id pos k i * v (pos i) j)
    (fun s : Active => w s.val k * v s.val j) (fun _ => rfl)

-- A square contraction with a right inverse makes its equally many active
-- output columns a basis; the construction produces both inverse identities.
theorem active_output_inverse {na n r : Nat} (t : Tensor na n n)
    (u : Fin r → Vector na) (v w : Fin r → Vector n)
    (h : Exact t u v w) (a : Vector na) (pos : Fin n → Fin r)
    (hinj : Function.Injective pos)
    (hactive : ∀ s, evaluate (u s) a = 1 ↔ ∃ i, pos i = s)
    (Ai : Matrix (Fin n) (Fin n) F2) (hAi : matrix t a * Ai = 1) :
    let S := (outputMatrix w).submatrix id pos
    S⁻¹ * S = 1 ∧ S * S⁻¹ = 1 := by
  dsimp only
  let S := (outputMatrix w).submatrix id pos
  let T : Matrix (Fin n) (Fin n) F2 := fun i j => v (pos i) j
  have hf : matrix t a = S * T := active_factor t u v w h a pos hinj hactive
  have hr : S * (T * Ai) = 1 := by rw [← Matrix.mul_assoc, ← hf, hAi]
  have hd : IsUnit S.det := Matrix.isUnit_det_of_right_inverse hr
  exact ⟨Matrix.nonsing_inv_mul _ hd, Matrix.mul_nonsing_inv _ hd⟩

theorem selected_product {n r : Nat}
    (M : Matrix (Fin n) (Fin n) F2) (W : Matrix (Fin n) (Fin r) F2)
    (pos : Fin n → Fin r) :
    (M * W).submatrix id pos = M * W.submatrix id pos := by
  simpa using Matrix.submatrix_mul M W id id pos Function.bijective_id

-- All four-active unit supports survive the same normalization as bases.
theorem normalized_support_noKernel {na n r : Nat} (t : Tensor na n n)
    (u : Fin r → Vector na) (v w : Fin r → Vector n)
    (h : Exact t u v w)
    (M N : Matrix (Fin n) (Fin n) F2) (hNM : N * M = 1)
    (a : Vector na) (pos : Fin n → Fin r) (hinj : Function.Injective pos)
    (hactive : ∀ s, evaluate (u s) a = 1 ↔ ∃ i, pos i = s)
    (Ai : Matrix (Fin n) (Fin n) F2) (hAi : matrix t a * Ai = 1) :
    NoKernel ((M * outputMatrix w).submatrix id pos) := by
  let S := (outputMatrix w).submatrix id pos
  have hs : S⁻¹ * S = 1 :=
    (active_output_inverse t u v w h a pos hinj hactive Ai hAi).1
  rw [selected_product]
  apply noKernel_of_left_inverse _ (S⁻¹ * N)
  calc
    (S⁻¹ * N) * (M * (outputMatrix w).submatrix id pos)
        = S⁻¹ * ((N * M) * S) := by simp only [S, Matrix.mul_assoc]
    _ = 1 := by rw [hNM, Matrix.one_mul, hs]

-- The chosen normalization support becomes exactly the identity.
theorem normalized_identity {n r : Nat} (W : Matrix (Fin n) (Fin r) F2)
    (pos : Fin n → Fin r) (h : (W.submatrix id pos)⁻¹ * W.submatrix id pos = 1) :
    ((W.submatrix id pos)⁻¹ * W).submatrix id pos = 1 := by
  rw [selected_product, h]

-- Native target slices retain the same unknown output transformation M.
theorem normalized_entries {na nb nc nd r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (a : Vector na)
    (M : Matrix (Fin nd) (Fin nc) F2) (k : Fin nd) (j : Fin nb) :
    (M * matrix t a) k j = ∑ s : Fin r,
      evaluate (u s) a * v s j * (M * outputMatrix w) k s := by
  simp only [Matrix.mul_apply]
  simp_rw [entries t u v w h, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro s _
  apply Finset.sum_congr rfl
  intro i _
  simp only [outputMatrix]
  ac_rfl

#print axioms active_factor
#print axioms active_output_inverse
#print axioms normalized_support_noKernel
#print axioms normalized_identity
#print axioms normalized_entries

end
end TanukiC62.HyperplaneNormalization

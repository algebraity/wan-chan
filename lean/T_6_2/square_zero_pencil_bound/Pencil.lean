import T_6_2.encoding_semantics.Quotient
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Tactic

namespace TanukiT62.SquareZeroPencil

open Module

variable {V : Type*} [AddCommGroup V] [Module TanukiT62.F2 V]

private theorem self_add_zero (v : V) : v + v = 0 := by
  calc
    v + v = (2 : TanukiT62.F2) • v := (two_smul _ _).symm
    _ = 0 := by
      have h : (2 : TanukiT62.F2) = 0 := by decide
      rw [h]
      simp

private theorem self_neg (v : V) : -v = v := by
  exact neg_eq_of_add_eq_zero_left (self_add_zero v)

private theorem eq_of_sum_zero {v w : V} (h : v + w = 0) : v = w := by
  simpa only [self_neg] using eq_neg_of_add_eq_zero_left h

variable [FiniteDimensional TanukiT62.F2 V]

/-- The unconditional characteristic-two rank inequality for a square-zero pencil. -/
theorem three_rank_bound (A N : V →ₗ[TanukiT62.F2] V) (hN : N.comp N = 0) :
    finrank TanukiT62.F2 V + finrank TanukiT62.F2 (LinearMap.range N) ≤
      finrank TanukiT62.F2 (LinearMap.range A) +
      finrank TanukiT62.F2 (LinearMap.range (LinearMap.id + A)) +
      finrank TanukiT62.F2 (LinearMap.range (LinearMap.id + N + A)) := by
  let K0 := LinearMap.ker A
  let K1 := LinearMap.ker (LinearMap.id + A)
  let K2 := LinearMap.ker (LinearMap.id + N + A)
  let X := K1 ⊓ K2
  let Y := K0 ⊓ (K1 ⊔ K2)
  have h01 : K0 ⊓ K1 = ⊥ := by
    apply (Submodule.eq_bot_iff _).mpr
    intro v hv
    have h0 : A v = 0 := hv.1
    have h1 : v + A v = 0 := hv.2
    simpa [h0] using h1
  have hX : X ≤ LinearMap.ker N := by
    intro v hv
    have h1 : v + A v = 0 := hv.1
    have h2 : (v + N v) + A v = 0 := hv.2
    have hAv : A v = v := (eq_of_sum_zero h1).symm
    change N v = 0
    rw [hAv, add_right_comm, self_add_zero, zero_add] at h2
    exact h2
  have hY : Y ≤ LinearMap.ker N := by
    intro v hv
    have h0 : A v = 0 := hv.1
    obtain ⟨v1, hv1, v2, hv2, heq⟩ := Submodule.mem_sup.mp hv.2
    have h1 : v1 + A v1 = 0 := hv1
    have h2 : (v2 + N v2) + A v2 = 0 := hv2
    have hAv1 : A v1 = v1 := (eq_of_sum_zero h1).symm
    have hAv2 : A v2 = v2 + N v2 := (eq_of_sum_zero h2).symm
    have hvN : v = N v2 := by
      have hsum : (v1 + v2) + N v2 = 0 := by
        calc
          (v1 + v2) + N v2 = A (v1 + v2) := by rw [map_add, hAv1, hAv2, add_assoc]
          _ = 0 := by rw [heq, h0]
      exact eq_of_sum_zero (heq ▸ hsum)
    change N v = 0
    rw [hvN]
    exact congrArg (fun f : V →ₗ[TanukiT62.F2] V => f v2) hN
  have hXY : X ⊓ Y = ⊥ := by
    apply (Submodule.eq_bot_iff _).mpr
    intro v hv
    have hm : v ∈ K0 ⊓ K1 := ⟨hv.2.1, hv.1.1⟩
    rw [h01] at hm
    exact hm
  have hXYle : X ⊔ Y ≤ LinearMap.ker N := sup_le hX hY
  have hXYdim : finrank TanukiT62.F2 X + finrank TanukiT62.F2 Y ≤
      finrank TanukiT62.F2 (LinearMap.ker N) := by
    have hd := Submodule.finrank_sup_add_finrank_inf_eq X Y
    rw [hXY, finrank_bot, add_zero] at hd
    rw [← hd]
    exact Submodule.finrank_mono hXYle
  have hd12 := Submodule.finrank_sup_add_finrank_inf_eq K1 K2
  have hd0 := Submodule.finrank_sup_add_finrank_inf_eq K0 (K1 ⊔ K2)
  have hdambient : finrank TanukiT62.F2 ↥(K0 ⊔ (K1 ⊔ K2)) ≤
      finrank TanukiT62.F2 V := Submodule.finrank_le _
  have hsum : finrank TanukiT62.F2 K0 + finrank TanukiT62.F2 K1 +
      finrank TanukiT62.F2 K2 ≤ finrank TanukiT62.F2 V +
      finrank TanukiT62.F2 (LinearMap.ker N) := by
    change finrank TanukiT62.F2 ↥(K1 ⊔ K2) + finrank TanukiT62.F2 X = _ at hd12
    change finrank TanukiT62.F2 ↥(K0 ⊔ (K1 ⊔ K2)) + finrank TanukiT62.F2 Y = _ at hd0
    omega
  have hA := A.finrank_range_add_finrank_ker
  have hIA := (LinearMap.id + A).finrank_range_add_finrank_ker
  have hINA := (LinearMap.id + N + A).finrank_range_add_finrank_ker
  have hNN := N.finrank_range_add_finrank_ker
  change finrank TanukiT62.F2 (LinearMap.range A) + finrank TanukiT62.F2 K0 = _ at hA
  change finrank TanukiT62.F2 (LinearMap.range (LinearMap.id + A)) + finrank TanukiT62.F2 K1 = _ at hIA
  change finrank TanukiT62.F2 (LinearMap.range (LinearMap.id + N + A)) + finrank TanukiT62.F2 K2 = _ at hINA
  omega

open scoped BigOperators

private theorem matrix_rank_image {n : Nat} (A : Matrix (Fin n) (Fin n) TanukiT62.F2) :
    A.rank = finrank TanukiT62.F2 (LinearMap.range A.toLin') := by
  rfl

/-- Matrix form of the checked linear-operator inequality. -/
theorem three_matrix_rank_bound {n : Nat}
    (A N : Matrix (Fin n) (Fin n) TanukiT62.F2) (hN : N * N = 0) :
    n + N.rank ≤ A.rank + (1 + A).rank + (1 + N + A).rank := by
  have hNN : N.toLin'.comp N.toLin' = 0 := by
    rw [← Matrix.toLin'_mul, hN, map_zero]
  have hh := three_rank_bound A.toLin' N.toLin' hNN
  have hIA : (1 + A).toLin' = LinearMap.id + A.toLin' := by
    rw [map_add, Matrix.toLin'_one]
  have hINA : (1 + N + A).toLin' = LinearMap.id + N.toLin' + A.toLin' := by
    rw [map_add, map_add, Matrix.toLin'_one]
  rw [← hIA, ← hINA] at hh
  simpa only [← matrix_rank_image, Module.finrank_pi, Fintype.card_fin,
    finrank_self, mul_one] using hh

private def groupMatrix {n r : Nat} (p : Fin r → Prop) [DecidablePred p]
    (v w : Fin r → Fin n → TanukiT62.F2) : Matrix (Fin n) (Fin n) TanukiT62.F2 :=
  fun k j => ∑ s : Fin r, if p s then w s k * v s j else 0

private theorem group_rank_bound {n r : Nat} (p : Fin r → Prop) [DecidablePred p]
    (v w : Fin r → Fin n → TanukiT62.F2) :
    (groupMatrix p v w).rank ≤ Fintype.card {s : Fin r // p s} := by
  classical
  let C : Matrix (Fin n) {s : Fin r // p s} TanukiT62.F2 := fun k s => w s.val k
  let B : Matrix {s : Fin r // p s} (Fin n) TanukiT62.F2 := fun s j => v s.val j
  have hh : groupMatrix p v w = C * B := by
    ext k j
    change (∑ s : Fin r, if p s then w s k * v s j else 0) =
      ∑ s : {s : Fin r // p s}, w s.val k * v s.val j
    rw [← Finset.sum_filter, ← Finset.sum_subtype_eq_sum_filter]
    simp
  rw [hh]
  exact (Matrix.rank_mul_le_left C B).trans (Matrix.rank_le_card_width C)

private theorem subtype_card_as_sum {r : Nat} (p : Fin r → Prop) [DecidablePred p] :
    Fintype.card {s : Fin r // p s} = ∑ s : Fin r, if p s then 1 else 0 := by
  classical
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

private theorem binary_values : ∀ a : TanukiT62.F2, a = 0 ∨ a = 1 := by decide

/-- A binary ordinary pencil requires at least n+rankN active terms.
The first/second/output factors are arbitrary and independent. -/
theorem pencil_active_bound {n r : Nat}
    (N : Matrix (Fin n) (Fin n) TanukiT62.F2) (hN : N * N = 0)
    (a b : Fin r → TanukiT62.F2) (v w : Fin r → Fin n → TanukiT62.F2)
    (h0 : ∀ k j, (∑ s : Fin r, a s * v s j * w s k) =
      (1 : Matrix (Fin n) (Fin n) TanukiT62.F2) k j)
    (h1 : ∀ k j, (∑ s : Fin r, b s * v s j * w s k) =
      (1 + N) k j) :
    n + N.rank ≤ Fintype.card {s : Fin r // a s ≠ 0 ∨ b s ≠ 0} := by
  classical
  let pX : Fin r → Prop := fun s => a s = 1 ∧ b s = 0
  let pY : Fin r → Prop := fun s => a s = 0 ∧ b s = 1
  let pZ : Fin r → Prop := fun s => a s = 1 ∧ b s = 1
  let X := groupMatrix pX v w
  let Y := groupMatrix pY v w
  let Z := groupMatrix pZ v w
  have hi : X + Z = 1 := by
    ext k j
    change (∑ s : Fin r, if pX s then w s k * v s j else 0) +
      (∑ s : Fin r, if pZ s then w s k * v s j else 0) = _
    rw [← Finset.sum_add_distrib, ← h0]
    apply Finset.sum_congr rfl
    intro s _
    rcases binary_values (a s) with ha | ha <;>
      rcases binary_values (b s) with hb | hb <;>
      simp [pX, pZ, ha, hb, mul_comm]
  have hin : Y + Z = 1 + N := by
    ext k j
    change (∑ s : Fin r, if pY s then w s k * v s j else 0) +
      (∑ s : Fin r, if pZ s then w s k * v s j else 0) = _
    rw [← Finset.sum_add_distrib, ← h1]
    apply Finset.sum_congr rfl
    intro s _
    rcases binary_values (a s) with ha | ha <;>
      rcases binary_values (b s) with hb | hb <;>
      simp [pY, pZ, ha, hb, mul_comm]
  have hx : X = 1 + Z := by
    have hh : X + Z + Z = 1 + Z := congrArg (fun M => M + Z) hi
    simpa only [add_assoc, self_add_zero, add_zero] using hh
  have hy : Y = 1 + N + Z := by
    have hh : Y + Z + Z = 1 + N + Z := congrArg (fun M => M + Z) hin
    simpa only [add_assoc, self_add_zero, add_zero] using hh
  have hbound := three_matrix_rank_bound Z N hN
  rw [← hx, ← hy] at hbound
  have hX := group_rank_bound pX v w
  have hY := group_rank_bound pY v w
  have hZ := group_rank_bound pZ v w
  have hcard : Fintype.card {s : Fin r // pX s} +
      Fintype.card {s : Fin r // pY s} + Fintype.card {s : Fin r // pZ s} =
      Fintype.card {s : Fin r // a s ≠ 0 ∨ b s ≠ 0} := by
    simp only [subtype_card_as_sum]
    rw [← Finset.sum_add_distrib, ← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro s _
    rcases binary_values (a s) with ha | ha <;>
      rcases binary_values (b s) with hb | hb <;>
      simp [pX, pY, pZ, ha, hb]
  change X.rank ≤ _ at hX
  change Y.rank ≤ _ at hY
  change Z.rank ≤ _ at hZ
  omega

#print axioms three_rank_bound
#print axioms three_matrix_rank_bound
#print axioms pencil_active_bound

end TanukiT62.SquareZeroPencil

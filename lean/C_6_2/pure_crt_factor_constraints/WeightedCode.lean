import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin

namespace TanukiC62.PureCRT.WeightedCode
abbrev Param := Fin 16

def rho (k : Fin 3) : Param → Nat :=
  match k.val with
  | 0 => ![0,6,6,5,6,4,5,4,6,3,4,6,5,6,4,4]
  | 1 => ![0,5,6,4,6,6,5,4,6,6,4,5,5,2,4,6]
  | _ => ![0,6,6,5,6,3,4,6,6,4,3,6,5,6,6,2]

def dot (a ell : Param) : Nat :=
 ((a.val % 2) * (ell.val % 2) +
  (a.val / 2 % 2) * (ell.val / 2 % 2) +
  (a.val / 4 % 2) * (ell.val / 4 % 2) +
  (a.val / 8 % 2) * (ell.val / 8 % 2)) % 2

def bit (a : Param) (i : Fin 4) : Prop := a.val / (2^i.val) % 2 = 1
instance (a : Param) (i : Fin 4) : Decidable (bit a i) := inferInstanceAs (Decidable (_ = _))
def half (w : Param → Nat) (i : Fin 4) : Nat := ∑ a, if bit a i then w a else 0

def g (k : Fin 3) (ell : Param) (a : Param) : Nat :=
  rho k a + (rho k a + dot a ell) % 2

set_option maxRecDepth 10000
set_option maxHeartbeats 0

-- This is a small finite arithmetic certificate, checked by Lean's kernel.
theorem finite_certificate : ∀ (k : Fin 3) (ell : Param),
    (∑ a, g k ell a) ≤ 80 →
    (∑ a, g k ell a) = 78 ∧ ∀ i, half (g k ell) i = 40 := by decide

theorem g_zero : ∀ (k : Fin 3) (ell : Param), g k ell 0 = 0 := by decide

theorem bit_exists : ∀ (j : Param), j ≠ 0 → ∃ i : Fin 4, bit j i := by decide

theorem round_up (r w d : Nat) (hr : r ≤ w) (hd : d < 2) (hp : w % 2 = d) :
    r + (r+d)%2 ≤ w ∧ (w - (r+(r+d)%2)) % 2 = 0 := by omega

-- The structural argument after the finite certificate.
theorem no_weights (k : Fin 3) (ell : Param) (w : Param → Nat)
    (hzero : w 0 = 0) (hlow : ∀ a, rho k a ≤ w a)
    (hsum : ∑ a, w a = 80) (hparity : ∀ a, w a % 2 = dot a ell)
    (hhalf : ∀ i, half w i % 4 = 0) : False := by
  have hround : ∀ a, g k ell a ≤ w a ∧ (w a - g k ell a) % 2 = 0 := by
    intro a
    exact round_up _ _ _ (hlow a) (Nat.mod_lt _ (by decide)) (hparity a)
  have hgle : (∑ a, g k ell a) ≤ 80 := by
    rw [← hsum]
    exact Finset.sum_le_sum (fun a _ => (hround a).1)
  obtain ⟨hgsum, hgHalf⟩ := finite_certificate k ell hgle
  let e : Param → Nat := fun a => w a - g k ell a
  have hwe : ∀ a, w a = g k ell a + e a := by
    intro a
    dsimp [e]
    have hga := (hround a).1
    omega
  have hesum : (∑ a, e a) = 2 := by
    have h : (∑ a, w a) = (∑ a, g k ell a) + ∑ a, e a := by
      simp_rw [hwe]
      exact Finset.sum_add_distrib
    omega
  have hezero : e 0 = 0 := by simp [e, hzero, g_zero]
  have hex : ∃ j, e j ≠ 0 := by
    by_contra hn
    push_neg at hn
    have h : (∑ a, e a) = 0 := by simp [hn]
    omega
  obtain ⟨j, hj⟩ := hex
  have hjnonzero : j ≠ 0 := by intro hj0; simpa [hj0, hezero] using hj
  obtain ⟨i, hji⟩ := bit_exists j hjnonzero
  have hej2 : 2 ≤ e j := by
    have hEven : e j % 2 = 0 := (hround j).2
    omega
  have heHalf_le : half e i ≤ 2 := by
    rw [← hesum]
    unfold half
    exact Finset.sum_le_sum (fun a _ => by split_ifs <;> omega)
  have hej_le : e j ≤ half e i := by
    unfold half
    have h := Finset.single_le_sum (fun a (_ : a ∈ (Finset.univ : Finset Param)) => Nat.zero_le (if bit a i then e a else 0)) (Finset.mem_univ j)
    simpa [hji] using h
  have heHalf : half e i = 2 := by omega
  have hwHalf : half w i = half (g k ell) i + half e i := by
    unfold half
    rw [← Finset.sum_add_distrib]
    apply Finset.sum_congr rfl
    intro a _
    split_ifs <;> simp [hwe a]
  have hw42 : half w i = 42 := by
    have hg40 := hgHalf i
    omega
  have hmod := hhalf i
  omega

end TanukiC62.PureCRT.WeightedCode

namespace TanukiC62.PureCRT.WeightedCode

def maskXor (b c : Param) : Param :=
  ⟨Nat.xor b.val c.val % 16, Nat.mod_lt _ (by decide)⟩

def sumMask (fs : List Param) : Param := fs.foldr maskXor 0

def weight (fs : List Param) (a : Param) : Nat := (fs.map (dot a)).sum

theorem dot_xor : ∀ a b c : Param,
    dot a (maskXor b c) = (dot a b + dot a c) % 2 := by decide

theorem dot_zero : ∀ a : Param, dot a 0 = 0 := by decide

theorem dot_at_zero : ∀ b : Param, dot 0 b = 0 := by decide

theorem sum_dot : ∀ b : Param,
    (∑ a, dot a b) = if b = 0 then 0 else 8 := by decide

theorem half_dot : ∀ (b : Param) (i : Fin 4), half (fun a => dot a b) i % 4 = 0 := by decide

theorem weight_nil (a : Param) : weight [] a = 0 := rfl

theorem weight_cons (b : Param) (fs : List Param) (a : Param) :
    weight (b::fs) a = dot a b + weight fs a := rfl

theorem weight_parity (fs : List Param) (a : Param) :
    weight fs a % 2 = dot a (sumMask fs) := by
  induction fs with
  | nil => simp [weight, sumMask, dot_zero]
  | cons b fs ih =>
    rw [weight_cons]
    change (dot a b + weight fs a) % 2 = dot a (maskXor b (sumMask fs))
    rw [dot_xor, Nat.add_mod, ih]
    have hb : dot a b < 2 := Nat.mod_lt _ (by decide)
    rw [Nat.mod_eq_of_lt hb]

theorem total_weight (fs : List Param) :
    (∑ a, weight fs a) = 8 * (fs.filter (fun b => b != 0)).length := by
  induction fs with
  | nil => simp [weight]
  | cons b fs ih =>
    simp_rw [weight_cons]
    rw [Finset.sum_add_distrib, sum_dot, ih]
    by_cases hb : b = 0
    · simp [hb]
    · simp [hb, Nat.mul_add, Nat.add_comm]

theorem half_add (f g : Param → Nat) (i : Fin 4) :
    half (fun a => f a + g a) i = half f i + half g i := by
  unfold half
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro a _
  split_ifs <;> simp

theorem weight_half (fs : List Param) (i : Fin 4) : half (weight fs) i % 4 = 0 := by
  induction fs with
  | nil => simp [weight, half]
  | cons b fs ih =>
    have h : weight (b::fs) = fun a => dot a b + weight fs a := by funext a; rfl
    rw [h, half_add]
    have hb := half_dot b i
    omega

-- Everything needed by no_weights now follows from ten input masks.
theorem no_ten_column_code (k : Fin 3) (fs : List Param) (hlen : fs.length ≤ 10)
    (hlow : ∀ a, rho k a ≤ weight fs a) : False := by
  have hrho : (∑ a, rho k a) = 74 := by fin_cases k <;> decide
  have hsumLow : 74 ≤ ∑ a, weight fs a := by
    rw [← hrho]
    exact Finset.sum_le_sum (fun a _ => hlow a)
  have hlenFilter : (fs.filter (fun b => b != 0)).length ≤ 10 :=
    le_trans (List.length_filter_le _ _) hlen
  have hsum : (∑ a, weight fs a) = 80 := by
    have h := total_weight fs
    omega
  have hzero : weight fs 0 = 0 := by
    have hwzero : ∀ xs : List Param, weight xs 0 = 0 := by
      intro xs
      induction xs with
      | nil => rfl
      | cons b xs ih => rw [weight_cons, dot_at_zero, ih]
    exact hwzero fs
  exact no_weights k (sumMask fs) (weight fs) hzero hlow hsum
    (fun a => weight_parity fs a) (fun i => weight_half fs i)

end TanukiC62.PureCRT.WeightedCode

#print axioms TanukiC62.PureCRT.WeightedCode.no_ten_column_code
#print axioms TanukiC62.PureCRT.WeightedCode.finite_certificate

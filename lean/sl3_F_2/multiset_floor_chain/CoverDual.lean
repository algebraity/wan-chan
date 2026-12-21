import Sl3Rank.Basic

namespace Sl3Rank

open Finset

/-- A nonnegative exact covering dual proves an integer lower bound on the sum
of the actual multiplicities. Multipliers and their denominator are integers. -/
theorem covering_dual_lower_bound {rows vars : ℕ}
    (A : Fin rows → Fin vars → ℤ) (b lam : Fin rows → ℤ)
    (den : ℤ) (bound : ℕ) (x : Fin vars → ℕ)
    (hden : 0 < den) (hlam : ∀ i, 0 ≤ lam i)
    (hcoeff : ∀ j, ∑ i, lam i * A i j ≤ den)
    (hrhs : den * ((bound : ℤ) - 1) < ∑ i, lam i * b i)
    (hfeasible : ∀ i, b i ≤ ∑ j, A i j * (x j : ℤ)) :
    bound ≤ ∑ j, x j := by
  have h1 : ∑ i, lam i * b i ≤ ∑ i, lam i * (∑ j, A i j * (x j : ℤ)) :=
    sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (hfeasible i) (hlam i)
  have h2 : (∑ i, lam i * (∑ j, A i j * (x j : ℤ))) =
      ∑ j, (∑ i, lam i * A i j) * (x j : ℤ) := by
    simp only [mul_sum, sum_mul, mul_assoc]
    rw [sum_comm]
  have h3 : ∑ j, (∑ i, lam i * A i j) * (x j : ℤ) ≤ den * (∑ j, x j : ℕ) := by
    calc
      _ ≤ ∑ j, den * (x j : ℤ) := sum_le_sum fun j _ =>
        mul_le_mul_of_nonneg_right (hcoeff j) (by positivity)
      _ = den * (∑ j, x j : ℕ) := by simp only [Nat.cast_sum, mul_sum]
  by_contra hbound
  have hx : ((∑ j, x j : ℕ) : ℤ) ≤ (bound : ℤ) - 1 := by
    push Not at hbound
    have hcast : ((∑ j, x j : ℕ) : ℤ) + 1 ≤ (bound : ℤ) := by exact_mod_cast hbound
    omega
  have := (h1.trans_eq h2).trans (h3.trans
    (mul_le_mul_of_nonneg_left hx hden.le))
  exact (not_le_of_gt hrhs) this

end Sl3Rank

#print axioms Sl3Rank.covering_dual_lower_bound

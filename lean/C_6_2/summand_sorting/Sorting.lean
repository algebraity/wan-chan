import Std

namespace TanukiC62.Sorting

/-- A row carries all three masks, so sorting preserves each complete summand. -/
structure Term where
  alpha : Nat
  beta : Nat
  gamma : Nat

def termCoeff (t : Term) (i j k : Fin 6) : Bool :=
  t.alpha.testBit i.val && t.beta.testBit j.val && t.gamma.testBit k.val

def coeff (ts : List Term) (i j k : Fin 6) : Bool :=
  ts.foldl (fun z t => Bool.xor z (termCoeff t i j k)) false

def maskLE (t u : Term) : Bool := decide (t.alpha ≤ u.alpha)

def sortTerms (ts : List Term) : List Term := ts.mergeSort maskLE

theorem sort_permutation (ts : List Term) : (sortTerms ts).Perm ts :=
  List.mergeSort_perm ts maskLE

theorem sort_preserves_length (ts : List Term) : (sortTerms ts).length = ts.length :=
  (sort_permutation ts).length_eq

theorem sort_nondecreasing (ts : List Term) :
    (sortTerms ts).Pairwise (fun t u => t.alpha ≤ u.alpha) := by
  have htrans : ∀ a b c : Term, maskLE a b → maskLE b c → maskLE a c := by
    intro a b c hab hbc
    simp only [maskLE, decide_eq_true_eq] at *
    exact Nat.le_trans hab hbc
  have htotal : ∀ a b : Term, maskLE a b || maskLE b a := by
    intro a b
    simp only [maskLE, Bool.or_eq_true, decide_eq_true_eq]
    exact Nat.le_total a.alpha b.alpha
  simpa only [sortTerms, maskLE, decide_eq_true_eq] using
    (List.pairwise_mergeSort htrans htotal ts)

theorem permutation_preserves_coeff {xs ys : List Term} (h : xs.Perm ys)
    (i j k : Fin 6) : coeff xs i j k = coeff ys i j k := by
  apply h.foldl_eq'
  intro x _hx y _hy z
  simp only [Bool.xor_assoc]
  rw [Bool.xor_comm (termCoeff x i j k) (termCoeff y i j k)]

theorem sort_preserves_coeff (ts : List Term) (i j k : Fin 6) :
    coeff (sortTerms ts) i j k = coeff ts i j k :=
  permutation_preserves_coeff (sort_permutation ts) i j k

/-- Every rank-r coefficient solution has a sorted solution of the same length. -/
theorem sorted_solution_exists (ts : List Term) (r : Nat)
    (hlen : ts.length = r)
    (htensor : ∀ i j k : Fin 6,
      coeff ts i j k = decide ((i.val + j.val) % 6 = k.val)) :
    ∃ us : List Term, us.length = r ∧
      us.Pairwise (fun t u => t.alpha ≤ u.alpha) ∧
      ∀ i j k : Fin 6, coeff us i j k = decide ((i.val + j.val) % 6 = k.val) := by
  refine ⟨sortTerms ts, (sort_preserves_length ts).trans hlen,
    sort_nondecreasing ts, ?_⟩
  intro i j k
  exact (sort_preserves_coeff ts i j k).trans (htensor i j k)

#print axioms sorted_solution_exists

end TanukiC62.Sorting

import C_6_2.local_hyperplane_rank_8_direct.Generic
import Mathlib.Tactic

open scoped BigOperators

namespace TanukiC62.CRTTransport
open LocalGeneric

noncomputable section
set_option maxHeartbeats 0

/-- Transport an arbitrary ordinary decomposition by explicit coefficient identities.
The two input covectors use D transpose, and the output vector uses C. -/
theorem transport_exact {n r : Nat} (t b : Tensor n n n)
    (C D : Matrix (Fin n) (Fin n) F2)
    (hc : ∀ i j k,
      (∑ p : Fin n, ∑ q : Fin n, ∑ o : Fin n,
        D p i * D q j * C k o * t p q o) = b i j k)
    (u v w : Fin r → Vector n) (h : Exact t u v w) :
    Exact b (fun s => D.transpose.mulVec (u s))
      (fun s => D.transpose.mulVec (v s)) (fun s => C.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
      (∑ p : Fin n, D p i * u s p) *
      (∑ q : Fin n, D q j * v s q) *
      (∑ o : Fin n, C k o * w s o)) = b i j k
  rw [← hc i j k]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_rhs =>
    rw [Finset.sum_comm]
    arg 2
    ext q
    rw [Finset.sum_comm]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro q _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [← h p q o, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

/-- Deleting terms with zero first form preserves an ordinary exact formula. -/
theorem exact_subfamily {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (p : Fin r → Prop) [DecidablePred p]
    (hz : ∀ s, ¬ p s → ∀ i, u s i = 0) :
    let S := {s : Fin r // p s};
    let e := Fintype.equivFin S;
    Exact t (fun a => u (e.symm a).val)
      (fun a => v (e.symm a).val) (fun a => w (e.symm a).val) := by
  dsimp only
  let S := {s : Fin r // p s}
  let e := Fintype.equivFin S
  intro i j k
  have hs : (∑ s : S, u s.val i * v s.val j * w s.val k) = t i j k := by
    rw [← Finset.sum_subtype (Finset.univ.filter p) (by simp)
      (fun s => u s i * v s j * w s k), Finset.sum_filter]
    calc
      _ = ∑ s : Fin r, u s i * v s j * w s k := by
        apply Finset.sum_congr rfl
        intro s _
        by_cases hp : p s
        · simp [hp]
        · simp [hp, hz s hp i]
      _ = _ := h i j k
  have he := Equiv.sum_comp e.symm (fun s : S => u s.val i * v s.val j * w s.val k)
  exact he.trans hs

/-- Restrict both inputs and output to specified coordinate injections. -/
theorem exact_coordinate_restriction {na nb nc r xa xb xc : Nat}
    (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w)
    (ia : Fin xa → Fin na) (ib : Fin xb → Fin nb) (ic : Fin xc → Fin nc) :
    Exact (fun i j k => t (ia i) (ib j) (ic k))
      (fun s i => u s (ia i)) (fun s j => v s (ib j))
      (fun s k => w s (ic k)) := by
  intro i j k
  exact h (ia i) (ib j) (ic k)

#print axioms exact_subfamily
#print axioms exact_coordinate_restriction

#print axioms transport_exact
end
end TanukiC62.CRTTransport


import C_6_2.local_hyperplane_rank_8_direct.Native
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
namespace TanukiC62.LocalRankNine
open LocalGeneric LocalB
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- This theorem transports only the first input. The second covectors stay arbitrary.
theorem transport_first {n r : Nat} (t b : Tensor n n n)
    (D C : Matrix (Fin n) (Fin n) F2)
    (hc : ∀ i j k,
      (∑ p : Fin n, ∑ o : Fin n, D p i * C k o * t p j o) = b i j k)
    (u v w : Fin r → Vector n) (h : Exact t u v w) :
    Exact b (fun s => D.transpose.mulVec (u s)) v (fun s => C.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
      (∑ p : Fin n, D p i * u s p) * v s j *
      (∑ o : Fin n, C k o * w s o)) = b i j k
  rw [← hc i j k]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [← h o j p, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

def normalizeInverseMasks : List Nat := [1,5,9,13,2,6,10,14,3,7,11,15]
def normalizeInverse (h : Fin 12) : Matrix (Fin 4) (Fin 4) F2 :=
  matrix bTensor (mask ((normalizeInverseMasks[h.val]?).getD 0))

-- Explicit multiplication by a unit on the first input, compensated in output.
theorem normalization_tensor_identity : ∀ (h : Fin 12) (i j k : Fin 4),
    (∑ p : Fin 4, ∑ o : Fin 4,
      normalizeMatrix h p i * normalizeInverse h k o * bTensor p j o) =
        bTensor i j k := by decide

theorem normalization_inverse_identity : ∀ h : Fin 12,
    normalizeInverse h * normalizeMatrix h = 1 ∧
    normalizeMatrix h * normalizeInverse h = 1 := by decide

theorem mask_active_radical_index : ∀ m : Fin 16,
    (mask m.val : V4) 2 = 1 → ∃ h : Fin 12, m.val = h.val + 4 := by decide

theorem mask4_h_zero : ∀ i : Fin 3, (mask 4 : V4) (hIndex i) = 0 := by decide

theorem first_active_on_epsilon {r : Nat} (u v w : Fin r → V4)
    (h : Exact bTensor u v w) : ∃ s, u s 2 = 1 := by
  classical
  have hb : bTensor 2 0 2 = 1 := by decide
  have he : (∑ s : Fin r, u s 2 * v s 0 * w s 2) = 1 := (h 2 0 2).trans hb
  by_contra hn
  have hn' : ∀ s, u s 2 ≠ 1 := by simpa using hn
  have hz : ∀ s, u s 2 = 0 := by
    intro s
    rcases zero_or_one (u s 2) with hs | hs
    · exact hs
    · exact False.elim (hn' s hs)
  simpa [hz] using he

-- The lower-bound input is an explicit parameter, not an axiom or opaque claim.
theorem no_b_eight
    (no_h_seven : ∀ (u : Fin 7 → V3) (v w : Fin 7 → V4),
      Exact hTensor u v w → False)
    (u v w : Fin 8 → V4) (h : Exact bTensor u v w) : False := by
  obtain ⟨chosen, hchosen⟩ := first_active_on_epsilon u v w h
  obtain ⟨m, hm⟩ := masks4_surjective (u chosen)
  have hma : (mask m.val : V4) 2 = 1 := by rw [hm]; exact hchosen
  obtain ⟨normalizer, hindex⟩ := mask_active_radical_index m hma
  have hform : u chosen = mask (normalizer.val + 4) := by rw [← hm, hindex]
  let u' : Fin 8 → V4 := fun s => (normalizeMatrix normalizer).transpose.mulVec (u s)
  let w' : Fin 8 → V4 := fun s => (normalizeInverse normalizer).mulVec (w s)
  have hexact : Exact bTensor u' v w' :=
    transport_first bTensor bTensor (normalizeMatrix normalizer) (normalizeInverse normalizer)
      (normalization_tensor_identity normalizer) u v w h
  have hnormalized : u' chosen = mask 4 := by
    dsimp only [u']
    rw [hform]
    exact normalize_covector normalizer
  apply no_h_seven
    (fun s i => u' (chosen.succAbove s) (hIndex i))
    (fun s => v (chosen.succAbove s)) (fun s => w' (chosen.succAbove s))
  intro i j k
  have he := hexact (hIndex i) j k
  rw [Fin.sum_univ_succAbove _ chosen] at he
  have hz : u' chosen (hIndex i) = 0 := by rw [hnormalized]; exact mask4_h_zero i
  simpa only [hz, zero_mul, zero_add, hTensor] using he

theorem append_zero_exact {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) :
    Exact t (Fin.lastCases (0 : Vector na) u)
      (Fin.lastCases (0 : Vector nb) v) (Fin.lastCases (0 : Vector nc) w) := by
  intro i j k
  rw [Fin.sum_univ_castSucc]
  simpa using h i j k

theorem extend_exact {na nb nc r n : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (hr : r ≤ n) :
    ∃ (u' : Fin n → Vector na) (v' : Fin n → Vector nb) (w' : Fin n → Vector nc),
      Exact t u' v' w' := by
  induction n, hr using Nat.le_induction with
  | base => exact ⟨u, v, w, h⟩
  | succ n hle ih =>
    obtain ⟨u', v', w', he⟩ := ih
    exact ⟨_, _, _, append_zero_exact t u' v' w' he⟩

theorem no_b_at_most_eight
    (no_h_seven : ∀ (u : Fin 7 → V3) (v w : Fin 7 → V4),
      Exact hTensor u v w → False)
    {r : Nat} (hr : r ≤ 8) (u v w : Fin r → V4) (h : Exact bTensor u v w) :
    False := by
  obtain ⟨u', v', w', he⟩ := extend_exact bTensor u v w h hr
  exact no_b_eight no_h_seven u' v' w' he

#print axioms transport_first
#print axioms first_active_on_epsilon
#print axioms normalization_tensor_identity
#print axioms no_b_eight
#print axioms no_b_at_most_eight
end
end TanukiC62.LocalRankNine

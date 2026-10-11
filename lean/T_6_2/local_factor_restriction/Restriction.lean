import T_6_2.encoding_semantics.Quotient
import C_6_2.rank_12_lower_bound.Local
import C_6_2.rank_12_lower_bound.Transport
import Mathlib.Tactic

open scoped BigOperators
namespace TanukiT62.LocalRestriction
open TanukiC62.LocalGeneric TanukiC62.LocalB
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def embed (i : Fin 4) : Fin 6 := ⟨i.val, by omega⟩
def P : Matrix (Fin 4) (Fin 6) F2 := fun k i =>
  mask (([45,54,10,40][k.val]?).getD 0) i
def E : Matrix (Fin 4) (Fin 4) F2 := fun k i => P k (embed i)
def D : Matrix (Fin 4) (Fin 4) F2 := fun k i =>
  mask (([1,5,7,14][i.val]?).getD 0) k

def restrictedTensor : Tensor 4 4 4 := fun i j k =>
  ∑ o : Fin 6, P k o * TanukiT62.tensor (embed i) (embed j) o

def correctionForm : Vector 4 := mask 8
def correctedTensor : Tensor 4 4 4 := fun i j k =>
  restrictedTensor i j k + correctionForm i * correctionForm j * (mask 1 : Vector 4) k

theorem input_inverses : E*D=1 ∧ D*E=1 := by decide +kernel

theorem corrected_coefficients : ∀ i j k : Fin 4,
    correctedTensor i j k =
      ∑ a : Fin 4, ∑ b : Fin 4, E a i * E b j * bTensor a b k := by decide +kernel

theorem inverse_coefficients : ∀ i j k : Fin 4,
    (∑ p : Fin 4, ∑ q : Fin 4, ∑ o : Fin 4,
      D p i * D q j * (1 : Matrix (Fin 4) (Fin 4) F2) k o * correctedTensor p q o) =
      bTensor i j k := by decide +kernel

theorem projected_exact {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    Exact restrictedTensor (fun s i => u s (embed i))
      (fun s i => v s (embed i)) (fun s => P.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r, u s (embed i) * v s (embed j) *
      (∑ o : Fin 6, P k o * w s o)) = _
  unfold restrictedTensor
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [← h (embed i) (embed j) o, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

/-- Remove a term whenever either input covector is zero on the restriction. -/
theorem exact_subfamily_both {na nb nc r : Nat} (t : Tensor na nb nc)
    (u : Fin r → Vector na) (v : Fin r → Vector nb) (w : Fin r → Vector nc)
    (h : Exact t u v w) (p : Fin r → Prop) [DecidablePred p]
    (hz : ∀ s, ¬ p s → ∀ i j, u s i * v s j = 0) :
    let S := {s : Fin r // p s}; let e := Fintype.equivFin S;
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
        · simp [hp, hz s hp i j]
      _ = _ := h i j k
  exact (Equiv.sum_comp e.symm (fun s : S => u s.val i * v s.val j * w s.val k)).trans hs

/-- A projected restriction formula plus the one correction gives actual native B multiplication. -/
theorem restriction_length_at_least_eight {r : Nat} (u v w : Fin r → Vector 4)
    (h : Exact restrictedTensor u v w) : 8 ≤ r := by
  let u' : Fin (r+1) → Vector 4 := Fin.cases correctionForm u
  let v' : Fin (r+1) → Vector 4 := Fin.cases correctionForm v
  let w' : Fin (r+1) → Vector 4 := Fin.cases (mask 1) w
  have hc : Exact correctedTensor u' v' w' := by
    intro i j k
    rw [Fin.sum_univ_succ]
    change correctionForm i * correctionForm j * (mask 1 : Vector 4) k +
      (∑ s : Fin r, u s i * v s j * w s k) = _
    rw [h]
    exact add_comm _ _
  have hb := TanukiC62.CRTTransport.transport_exact correctedTensor bTensor 1 D
    inverse_coefficients u' v' w' hc
  have hn := TanukiC62.LocalRankNine.at_least_nine _ _ _ hb
  omega

def good {r : Nat} (u v : Fin r → Vec) (s : Fin r) : Prop :=
  (∃ i : Fin 4, u s (embed i) ≠ 0) ∧ (∃ j : Fin 4, v s (embed j) ≠ 0)

instance goodDecidable {r : Nat} (u v : Fin r → Vec) (s : Fin r) : Decidable (good u v s) := by
  unfold good
  infer_instance

/-- At least eight terms have both input restrictions nonzero; outputs stay arbitrary. -/
theorem coupled_support_at_least_eight {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    8 ≤ Fintype.card {s : Fin r // good u v s} := by
  classical
  have hp := projected_exact u v w h
  have hz (s : Fin r) (hs : ¬ good u v s) (i j : Fin 4) :
      u s (embed i) * v s (embed j) = 0 := by
    by_cases hu : u s (embed i) = 0
    · simp [hu]
    by_cases hv : v s (embed j) = 0
    · simp [hv]
    exact False.elim (hs ⟨⟨i,hu⟩,⟨j,hv⟩⟩)
  have hd := exact_subfamily_both restrictedTensor _ _ _ hp (good u v) hz
  exact restriction_length_at_least_eight _ _ _ hd

/-- Exact low-four-bit meaning, checked separately on just 64 words. -/
theorem low_mask_nonzero : ∀ a : Fin 64,
    (∃ i : Fin 4, (mask a.val : Vec) (embed i) ≠ 0) ↔ a.val % 16 ≠ 0 := by decide +kernel

/-- Original unsigned-mask version of the coupled support count. -/
theorem mask_coupled_support_at_least_eight {r : Nat}
    (alpha beta : Fin r → Fin 64) (w : Fin r → Vec)
    (h : coefficientExact (fun s => mask (alpha s).val) (fun s => mask (beta s).val) w) :
    8 ≤ Fintype.card {s : Fin r // (alpha s).val % 16 ≠ 0 ∧ (beta s).val % 16 ≠ 0} := by
  have hb := coupled_support_at_least_eight _ _ _ h
  simpa only [good, low_mask_nonzero] using hb

#print axioms mask_coupled_support_at_least_eight

#print axioms corrected_coefficients
#print axioms restriction_length_at_least_eight
#print axioms coupled_support_at_least_eight
end
end TanukiT62.LocalRestriction

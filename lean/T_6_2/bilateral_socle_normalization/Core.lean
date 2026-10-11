import T_6_2.canonical_socle_normalization.Core
import T_6_2.monomial_slot_weights.Weights

open scoped BigOperators
namespace TanukiT62.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem canonical_unit_preserved : ∀ h : Fin 32,
    (precompose h).transpose.mulVec (mask 1) = mask 1 ∧
      (compensate h).mulVec (mask 32) = mask 32 := by
  intro h
  fin_cases h <;> decide +kernel

theorem normalize_right (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (hv0 : v 0 = mask 1) (hw0 : w 0 = mask 32) :
    ∃ v' w' : Fin 13 → Vec, coefficientExact u v' w' ∧
      v' 0 = mask 1 ∧ w' 0 = mask 32 ∧
      ∃ s : Fin 13, s ≠ 0 ∧ v' s = mask 32 := by
  obtain ⟨s,hsv,_,_⟩ := selected_product_one v u w (MonomialWeights.swap_inputs u v w he)
  have hs0 : s ≠ 0 := by
    intro hs
    subst s
    rw [hv0] at hsv
    have hz : mask 1 5 = 0 := by decide
    rw [hz] at hsv
    exact zero_ne_one hsv
  obtain ⟨m,hm⟩ := masks_surjective (v s)
  have hma : mask m 5 = 1 := by rw [hm]; exact hsv
  obtain ⟨n,hn⟩ := mask_top_active m hma
  have hm' : m = ⟨n.val+32, by omega⟩ := Fin.ext hn
  let vn : Fin 13 → Vec := fun t => (precompose n).transpose.mulVec (v t)
  let wn : Fin 13 → Vec := fun t => (compensate n).mulVec (w t)
  have hen : coefficientExact vn u wn := transport_first _ _
    (normalization_tensor_identity n) v u w (MonomialWeights.swap_inputs u v w he)
  refine ⟨vn,wn,MonomialWeights.swap_inputs vn u wn hen,?_,?_,s,hs0,?_⟩
  · change (precompose n).transpose.mulVec (v 0) = mask 1
    rw [hv0]
    exact (canonical_unit_preserved n).1
  · change (compensate n).mulVec (w 0) = mask 32
    rw [hw0]
    exact (canonical_unit_preserved n).2
  · change (precompose n).transpose.mulVec (v s) = mask 32
    rw [← hm,hm']
    exact normalize_covector n

def rightFirst (u : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (u 0) (Fin.cases (mask 1) (fun s : Fin 11 => u s.succ.succ))
def rightSecond (v : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (v 0) (Fin.cases (mask 32) (fun s : Fin 11 => CanonicalSocle.dropTop (v s.succ.succ)))
def rightOutput (w : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (w 0) (Fin.cases (mask 32) (fun s : Fin 11 => w s.succ.succ))

theorem right_socle_slice : ∀ i k : Fin 6,
    mask 1 i * mask 32 k = tensor i 5 k := by decide

theorem right_exact (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (hv0 : v 0 = mask 1) (hv1 : v 1 = mask 32) :
    coefficientExact (rightFirst u) (rightSecond v) (rightOutput w) := by
  intro i j k
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ]
  by_cases hj : j = 5
  · subst j
    have h1 : mask 1 5 = 0 := by decide
    have h32 : mask 32 5 = 1 := by decide
    simp only [rightFirst,rightSecond,rightOutput,Fin.cases_zero,Fin.cases_succ,
      CanonicalSocle.dropTop,↓reduceIte,hv0,h1,h32,mul_zero,zero_mul,
      Finset.sum_const_zero,zero_add,add_zero,mul_one]
    exact right_socle_slice i k
  · have hh := he i j k
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ] at hh
    have hv1' : v (0 : Fin 12).succ = mask 32 := hv1
    rw [hv1',CanonicalSocle.mask32_low j hj] at hh
    simpa only [rightFirst,rightSecond,rightOutput,Fin.cases_zero,Fin.cases_succ,
      CanonicalSocle.dropTop,if_neg hj,CanonicalSocle.mask32_low j hj,
      mul_zero,zero_mul,zero_add,add_zero] using hh

theorem right_conditions (u v w : Fin 13 → Vec)
    (hu0 : u 0 = mask 32) (hv0 : v 0 = mask 1) (hw0 : w 0 = mask 32)
    (htop : ∀ s : Fin 12, u s.succ 5 = 0) :
    rightFirst u 0 = mask 32 ∧ rightSecond v 0 = mask 1 ∧ rightOutput w 0 = mask 32 ∧
      rightFirst u 1 = mask 1 ∧ rightSecond v 1 = mask 32 ∧ rightOutput w 1 = mask 32 ∧
      (∀ s : Fin 12, rightFirst u s.succ 5 = 0) ∧
      (∀ s : Fin 11, rightSecond v s.succ.succ 5 = 0) := by
  refine ⟨hu0,hv0,hw0,rfl,rfl,rfl,?_,?_⟩
  · intro s
    refine Fin.cases ?_ (fun i => ?_) s
    · change mask 1 5 = 0
      decide
    · exact htop i.succ
  · intro s
    simp [rightSecond,CanonicalSocle.dropTop]

#print axioms canonical_unit_preserved
#print axioms normalize_right
#print axioms right_exact
#print axioms right_conditions
end
end TanukiT62.BilateralSocle

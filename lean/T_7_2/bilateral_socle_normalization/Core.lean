import T_7_2.bilateral_socle_normalization.FirstSocle


open scoped BigOperators
namespace TanukiT72.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem canonical_unit_preserved : ∀ h : Fin 64,
    (precompose h).transpose.mulVec (mask 1) = mask 1 ∧
      (compensate h).mulVec (mask 64) = mask 64 := by
  intro h
  fin_cases h <;> decide +kernel

theorem normalize_right (u v w : Fin 17 → Vec) (he : coefficientExact u v w)
    (hv0 : v 0 = mask 1) (hw0 : w 0 = mask 64) :
    ∃ v' w' : Fin 17 → Vec, coefficientExact u v' w' ∧
      v' 0 = mask 1 ∧ w' 0 = mask 64 ∧
      ∃ s : Fin 17, s ≠ 0 ∧ v' s = mask 64 := by
  obtain ⟨s,hsv,_,_⟩ := selected_product_one v u w (Contraction.swap_inputs u v w he)
  have hs0 : s ≠ 0 := by
    intro hs
    subst s
    rw [hv0] at hsv
    have hz : mask 1 6 = 0 := by decide
    rw [hz] at hsv
    exact zero_ne_one hsv
  obtain ⟨m,hm⟩ := masks_surjective (v s)
  have hma : mask m 6 = 1 := by rw [hm]; exact hsv
  obtain ⟨n,hn⟩ := mask_top_active m hma
  have hm' : m = ⟨n.val+64, by omega⟩ := Fin.ext hn
  let vn : Fin 17 → Vec := fun t => (precompose n).transpose.mulVec (v t)
  let wn : Fin 17 → Vec := fun t => (compensate n).mulVec (w t)
  have hen : coefficientExact vn u wn := transport_first _ _
    (normalization_tensor_identity n) v u w (Contraction.swap_inputs u v w he)
  refine ⟨vn,wn,Contraction.swap_inputs vn u wn hen,?_,?_,s,hs0,?_⟩
  · change (precompose n).transpose.mulVec (v 0) = mask 1
    rw [hv0]
    exact (canonical_unit_preserved n).1
  · change (compensate n).mulVec (w 0) = mask 64
    rw [hw0]
    exact (canonical_unit_preserved n).2
  · change (precompose n).transpose.mulVec (v s) = mask 64
    rw [← hm,hm']
    exact normalize_covector n

def rightFirst (u : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (u 0) (Fin.cases (mask 1) (fun s : Fin 15 => u s.succ.succ))
def rightSecond (v : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (v 0) (Fin.cases (mask 64) (fun s : Fin 15 => CanonicalSocle.dropTop (v s.succ.succ)))
def rightOutput (w : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (w 0) (Fin.cases (mask 64) (fun s : Fin 15 => w s.succ.succ))

theorem right_socle_slice : ∀ i k : Fin 7,
    mask 1 i * mask 64 k = tensor i 6 k := by decide

theorem right_exact (u v w : Fin 17 → Vec) (he : coefficientExact u v w)
    (hv0 : v 0 = mask 1) (hv1 : v 1 = mask 64) :
    coefficientExact (rightFirst u) (rightSecond v) (rightOutput w) := by
  intro i j k
  rw [Fin.sum_univ_succ,Fin.sum_univ_succ]
  by_cases hj : j = 6
  · subst j
    have h1 : mask 1 6 = 0 := by decide
    have h32 : mask 64 6 = 1 := by decide
    simp only [rightFirst,rightSecond,rightOutput,Fin.cases_zero,Fin.cases_succ,
      CanonicalSocle.dropTop,↓reduceIte,hv0,h1,h32,mul_zero,zero_mul,
      Finset.sum_const_zero,zero_add,add_zero,mul_one]
    exact right_socle_slice i k
  · have hh := he i j k
    rw [Fin.sum_univ_succ,Fin.sum_univ_succ] at hh
    have hv1' : v (0 : Fin 16).succ = mask 64 := hv1
    rw [hv1',CanonicalSocle.mask64_low j hj] at hh
    simpa only [rightFirst,rightSecond,rightOutput,Fin.cases_zero,Fin.cases_succ,
      CanonicalSocle.dropTop,if_neg hj,CanonicalSocle.mask64_low j hj,
      mul_zero,zero_mul,zero_add,add_zero] using hh

theorem right_conditions (u v w : Fin 17 → Vec)
    (hu0 : u 0 = mask 64) (hv0 : v 0 = mask 1) (hw0 : w 0 = mask 64)
    (htop : ∀ s : Fin 16, u s.succ 6 = 0) :
    rightFirst u 0 = mask 64 ∧ rightSecond v 0 = mask 1 ∧ rightOutput w 0 = mask 64 ∧
      rightFirst u 1 = mask 1 ∧ rightSecond v 1 = mask 64 ∧ rightOutput w 1 = mask 64 ∧
      (∀ s : Fin 16, rightFirst u s.succ 6 = 0) ∧
      (∀ s : Fin 15, rightSecond v s.succ.succ 6 = 0) := by
  refine ⟨hu0,hv0,hw0,rfl,rfl,rfl,?_,?_⟩
  · intro s
    refine Fin.cases ?_ (fun i => ?_) s
    · change mask 1 6 = 0
      decide
    · exact htop i.succ
  · intro s
    simp [rightSecond,CanonicalSocle.dropTop]

#print axioms canonical_unit_preserved
#print axioms normalize_right
#print axioms right_exact
#print axioms right_conditions
end
end TanukiT72.BilateralSocle

import sl3_F_2.triangle_free_min6_residual18.Escape

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 2400000

noncomputable def residualWeight (f : Fin 18 → Fin 8 → F2) (c x : Fin 8 → F2) : ℕ :=
  (univ.filter fun t => f t ⬝ᵥ c=0 ∧ f t ⬝ᵥ x=1).card

theorem residual_weight_sum (f : Fin 18 → Fin 8 → F2) (c x : Fin 8 → F2) :
    weight f x+weight f (x+c)=weight f c+2*residualWeight f c x := by
  unfold weight suppY residualWeight
  simp only [card_filter,dotProduct_add]
  rw [mul_sum,← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro t _
  exact (by decide +kernel : ∀ a b : F2,
    (if a=1 then (1 : ℕ) else 0)+(if a+b=1 then 1 else 0)=
      (if b=1 then 1 else 0)+2*(if b=0 ∧ a=1 then 1 else 0)) _ _

theorem weight_zero (f : Fin 18 → Fin 8 → F2) : weight f 0=0 := by
  simp [weight,suppY,dotProduct_zero]

theorem weight_injective (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    {x y : Fin 8 → F2} (he : ∀ t,f t ⬝ᵥ x=f t ⬝ᵥ y) : x=y := by
  by_contra hn
  have hxy : x+y≠0 := by
    intro hz
    have hh := congrArg (fun z : Fin 8 → F2 => z+y) hz
    have hyy : y+y=0 := by funext i;exact F2.add_self _
    apply hn
    simpa only [add_assoc,hyy,add_zero,zero_add] using hh
  have hw : weight f (x+y)=0 := by
    unfold weight suppY
    rw [card_eq_zero,filter_eq_empty_iff]
    intro t _ ht
    rw [dotProduct_add,he t,F2.add_self] at ht
    exact (by decide : (0 : F2)≠1) ht
  have hlo := hmin (x+y) hxy
  omega

/-- The puncturing kernel is exactly the span of the chosen weight-six word. -/
theorem residual_kernel_elements (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (c : Fin 8 → F2)
    (hc : weight f c=6) (x : Fin 8 → F2)
    (hzero : ∀ t,f t ⬝ᵥ c=0 → f t ⬝ᵥ x=0) : x=0 ∨ x=c := by
  classical
  by_cases hx : x=0
  · exact Or.inl hx
  · right
    have hsub : suppY f univ x⊆suppY f univ c := by
      intro t ht
      have ha := (mem_filter.1 ht).2
      have hb : f t ⬝ᵥ c≠0 := by intro hz;rw [hzero t hz] at ha;exact (by decide : (0 : F2)≠1) ha
      exact mem_filter.2 ⟨mem_univ _,(by decide +kernel : ∀ b : F2,b≠0 → b=1) _ hb⟩
    have hcard : (suppY f univ c).card≤(suppY f univ x).card := by
      change weight f c≤weight f x
      rw [hc]
      exact hmin x hx
    have he := eq_of_subset_of_card_le hsub hcard
    apply weight_injective f hmin
    intro t
    have hh : (f t ⬝ᵥ x=1 ↔ f t ⬝ᵥ c=1) := by
      have hm := congrArg (fun S : Finset (Fin 18) => t∈S) he
      have hm' : (f t ⬝ᵥ x=1)=(f t ⬝ᵥ c=1) := by
        simpa only [suppY,mem_filter,mem_univ,true_and] using hm
      exact Iff.of_eq hm'
    exact (by decide +kernel : ∀ a b : F2,(a=1 ↔ b=1) → a=b) _ _ hh

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.residual_kernel_elements

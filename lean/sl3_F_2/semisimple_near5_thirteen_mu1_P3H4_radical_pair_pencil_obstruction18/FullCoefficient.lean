import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.Absorption

namespace Sl3Rank.Decomp
open Matrix Finset
variable {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r m : ℕ}

/-- A positive coefficient of the full original expression forces a nonzero
third word among selected original slots whenever every other original term
has a zero first or middle evaluation at that very coefficient. -/
theorem selected_third_word_nonzero_of_full_coefficient
    (D : Decomp ι₁ ι₂ ι₃ r) (g : Fin m → Fin r)
    (w : ι₁ → F2) (x : ι₂ → F2) (z : ι₃ → F2)
    (hcoef : D.eval.form w x z=1)
    (houtside : ∀ t,t∉Set.range g → D.a t ⬝ᵥ w=0 ∨ D.b t ⬝ᵥ x=0) :
    ∃ u,D.c (g u) ⬝ᵥ z≠0 := by
  classical
  by_contra hn
  push Not at hn
  have hzero : D.eval.form w x z=0 := by
    rw [D.form_eval]
    apply Finset.sum_eq_zero
    intro t ht
    by_cases hi : t∈Set.range g
    · obtain ⟨u,rfl⟩ := hi
      rw [hn u,mul_zero]
    · rcases houtside t hi with ha | hb
      · rw [ha,zero_mul,zero_mul]
      · rw [hb,mul_zero,zero_mul]
  rw [hzero] at hcoef
  exact zero_ne_one hcoef

omit [Fintype ι₁] [Fintype ι₃] in
/-- The ordinary second-family Hamming weight is one when the full
original evaluation word is supported exactly on the named slot. -/
theorem wt2_eq_one_of_unique_slot (D : Decomp ι₁ ι₂ ι₃ r)
    (x : ι₂ → F2) (k : Fin r) (hk : D.b k ⬝ᵥ x=1)
    (hrest : ∀ t,t≠k → D.b t ⬝ᵥ x=0) : D.wt2 x=1 := by
  classical
  have hs : (univ.filter fun t => D.b t ⬝ᵥ x=1)={k} := by
    ext t
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_singleton]
    constructor
    · intro ht
      by_contra hne
      rw [hrest t hne] at ht
      exact zero_ne_one ht
    · rintro rfl
      exact hk
  simp only [Decomp.wt2,hs,Finset.card_singleton]

omit [Fintype ι₁] [Fintype ι₃] in
/-- Count active original middle factors by an injective selected-slot map
plus the active original slots outside that map. -/
theorem wt2_le_selected_plus_outside {κ₁ : Type*} [Fintype κ₁]
    (D : Decomp ι₁ ι₂ ι₃ r) (E : Decomp κ₁ ι₂ ι₃ m)
    (g : Fin m → Fin r) (hg : Function.Injective g)
    (hB : ∀ u,E.b u=D.b (g u)) (x : ι₂ → F2) (c : ℕ)
    (hcount : ((univ : Finset (Fin r)).filter fun t =>
      t∉Set.range g ∧ D.b t ⬝ᵥ x=1).card≤c) : D.wt2 x≤c+E.wt2 x := by
  classical
  let U := (univ : Finset (Fin m)).filter fun u => E.b u ⬝ᵥ x=1
  let V := (univ : Finset (Fin r)).filter fun t => t∉Set.range g ∧ D.b t ⬝ᵥ x=1
  have hs : (univ.filter fun t => D.b t ⬝ᵥ x=1)=U.image g ∪ V := by
    ext t
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_union]
    constructor
    · intro ht
      by_cases hi : t∈Set.range g
      · obtain ⟨u,rfl⟩ := hi
        left
        exact Finset.mem_image.2 ⟨u,by simp only [U,Finset.mem_filter,Finset.mem_univ,true_and];rw [hB];exact ht,rfl⟩
      · right
        exact Finset.mem_filter.2 ⟨mem_univ _,hi,ht⟩
    · rintro (ht | ht)
      · obtain ⟨u,hu,rfl⟩ := Finset.mem_image.1 ht
        have he : E.b u ⬝ᵥ x=1 := (Finset.mem_filter.1 hu).2
        rw [hB] at he
        exact he
      · exact (Finset.mem_filter.1 ht).2.2
  have hcard : (U.image g).card=E.wt2 x := by
    rw [Finset.card_image_of_injective _ hg]
    rfl
  have hh := Finset.card_union_le (U.image g) V
  change (univ.filter fun t => D.b t ⬝ᵥ x=1).card≤_
  rw [hs]
  rw [hcard] at hh
  exact hh.trans (by simpa only [add_comm] using Nat.add_le_add_left hcount (E.wt2 x))

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.selected_third_word_nonzero_of_full_coefficient
#print axioms Sl3Rank.Decomp.wt2_eq_one_of_unique_slot

#print axioms Sl3Rank.Decomp.wt2_le_selected_plus_outside

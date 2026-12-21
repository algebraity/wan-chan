import sl3_F_2.flag_near5_cross_trigger18.Common

namespace Sl3Rank.Sl3.FlagCross
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- The switched frame is active at the first trigger in the middle family:
five slots cannot fit in the actual remainder of at most three. -/
theorem cross_middle_active (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    ∀ t∈activeSlots D.a (vec 8 y),D.b t ⬝ᵥ vec 8 x=1 := by
  classical
  have hprof := switched_profile D hD x y hx hy hxy hyW ha hc hay
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  obtain ⟨u,hu⟩ := common_third D.swap23 h23 y hy hay hprof.1 (vec 8 x) (FlagStrict.commuting_radical hyW)
  have hd := FlagMinimalPair.two_trigger_supports_disjoint D hD x y hx hy hxy hyW ha hc hay
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · have hsub : activeSlots D.a (vec 8 y)⊆remainingSlots D (vec 8 x) := by
      intro t ht
      refine mem_sdiff.2 ⟨mem_univ _,?_⟩
      intro hun
      rcases mem_union.1 hun with hIx | hKx
      · exact disjoint_left.1 hd hIx ht
      · have hz : D.b t ⬝ᵥ vec 8 x=0 := (hu t ht).trans h0
        exact zero_ne_one (hz.symm.trans (mem_filter.1 hKx).2)
    have hh := card_le_card hsub
    have hr := FlagStrict.remainder_card_le_three D hD x hx ha hc
    change D.wt1 (vec 8 y)≤(remainingSlots D (vec 8 x)).card at hh
    omega
  · intro t ht
    exact (hu t ht).trans h1

theorem weight_sum_union {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x y : V8) :
    D.wt1 x+D.wt1 y+D.wt1 (x+y)=2*(activeSlots D.a x∪activeSlots D.a y).card := by
  have hh := D.weight_sum_eq x y
  have he : (univ.filter fun t => D.a t ⬝ᵥ x≠0 ∨ D.a t ⬝ᵥ y≠0)=
      activeSlots D.a x∪activeSlots D.a y := by
    ext t
    simp only [activeSlots,mem_filter,mem_union,mem_univ,true_and,F2.ne_zero_iff]
  rw [he] at hh
  exact hh

theorem support_first_third_equal (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    activeSlots D.a (vec 8 x)=activeSlots D.c (vec 8 x) := by
  have hh := shared_five_block D hD x hx ha hc
  rw [hh.1,hh.2.1]

/-- Under the now exact-ten profiles, a second commuting trigger yields the
cyclic profile (10,5,5) at the sum input. -/
theorem cross_sum_profile (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    D.wt1 (vec 8 x+vec 8 y)=10 ∧ D.wt2 (vec 8 x+vec 8 y)=5 ∧ D.wt3 (vec 8 x+vec 8 y)=5 := by
  classical
  have hp := switched_profile D hD x y hx hy hxy hyW ha hc hay
  have hk := FlagHighProfile.two_fives_middle_eq_ten (by omega) D hD x hx ha hc
  have hA := weight_sum_union D (vec 8 x) (vec 8 y)
  rw [card_union_of_disjoint (FlagMinimalPair.two_trigger_supports_disjoint D hD x y hx hy hxy hyW ha hc hay)] at hA
  change D.wt1 (vec 8 x)+D.wt1 (vec 8 y)+D.wt1 (vec 8 x+vec 8 y)=
    2*(D.wt1 (vec 8 x)+D.wt1 (vec 8 y)) at hA
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have h312 : D.swap23.swap12.eval=tau := by rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
  have hByA : activeSlots D.b (vec 8 y)=activeSlots D.a (vec 8 y) :=
    (support_first_third_equal D.swap23 h23 y hy hay hp.1).symm
  have hBsub : activeSlots D.b (vec 8 y)⊆activeSlots D.b (vec 8 x) := by
    intro t ht
    rw [hByA] at ht
    exact mem_filter.2 ⟨mem_univ _,cross_middle_active D hD x y hx hy hxy hyW ha hc hay t ht⟩
  have hB := weight_sum_union D.swap12 (vec 8 x) (vec 8 y)
  change D.wt2 (vec 8 x)+D.wt2 (vec 8 y)+D.wt2 (vec 8 x+vec 8 y)=
    2*(activeSlots D.b (vec 8 x)∪activeSlots D.b (vec 8 y)).card at hB
  rw [union_eq_left.2 hBsub] at hB
  change D.wt2 (vec 8 x)+D.wt2 (vec 8 y)+D.wt2 (vec 8 x+vec 8 y)=2*D.wt2 (vec 8 x) at hB
  have hCxA : activeSlots D.c (vec 8 x)=activeSlots D.a (vec 8 x) :=
    (support_first_third_equal D hD x hx ha hc).symm
  have hCsub : activeSlots D.c (vec 8 x)⊆activeSlots D.c (vec 8 y) := by
    intro t ht
    rw [hCxA] at ht
    exact mem_filter.2 ⟨mem_univ _,cross_middle_active D.swap23 h23 y x hy hx (Ne.symm hxy)
      (FlagStrict.commuting_radical hyW) hay hp.1 ha t ht⟩
  have hC := weight_sum_union D.swap23.swap12 (vec 8 y) (vec 8 x)
  change D.wt3 (vec 8 y)+D.wt3 (vec 8 x)+D.wt3 (vec 8 y+vec 8 x)=
    2*(activeSlots D.c (vec 8 y)∪activeSlots D.c (vec 8 x)).card at hC
  rw [union_eq_left.2 hCsub] at hC
  change D.wt3 (vec 8 y)+D.wt3 (vec 8 x)+D.wt3 (vec 8 y+vec 8 x)=2*D.wt3 (vec 8 y) at hC
  rw [add_comm (vec 8 y)] at hC
  exact ⟨by omega,by omega,by omega⟩

end Sl3Rank.Sl3.FlagCross
#print axioms Sl3Rank.Sl3.FlagCross.cross_sum_profile

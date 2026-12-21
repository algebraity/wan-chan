import sl3_F_2.flag_minimal_live13_middle_ten18.Strict

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

noncomputable def liveBlock (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2) : Finset (Fin 18) :=
  univ\activeSlots D.a x

noncomputable def inside (f : Fin 18 → Fin 8 → F2) (J : Finset (Fin 18)) (y : Fin 8 → F2) : Finset (Fin 18) := by
  classical
  exact J.filter fun t => f t ⬝ᵥ y=1

theorem full_active_eq_inside (f : Fin 18 → Fin 8 → F2) (I : Finset (Fin 18)) (y : Fin 8 → F2)
    (hzero : ∀ t∈I,f t ⬝ᵥ y=0) : activeSlots f y=inside f (univ\I) y := by
  classical
  ext t
  simp only [activeSlots,inside,mem_filter,mem_univ,true_and,mem_sdiff]
  constructor
  · intro ht
    refine ⟨?_,ht⟩
    intro hI
    exact zero_ne_one ((hzero t hI).symm.trans ht)
  · rintro ⟨_,ht⟩
    exact ht

theorem inside_add_eq (f : Fin 18 → Fin 8 → F2) (J : Finset (Fin 18)) (x y : Fin 8 → F2)
    (hx : ∀ t∈J,f t ⬝ᵥ x=0) : inside f J (x+y)=inside f J y := by
  classical
  apply filter_congr
  intro t ht
  rw [dotProduct_add,hx t ht,zero_add]

theorem inside_card_le_complement (f : Fin 18 → Fin 8 → F2) (J S : Finset (Fin 18))
    (hSJ : S⊆J) (y : Fin 8 → F2) (hz : ∀ t∈S,f t ⬝ᵥ y=0) :
    (inside f J y).card≤J.card-S.card := by
  classical
  have hs : inside f J y⊆J\S := by
    intro t ht
    refine mem_sdiff.2 ⟨(mem_filter.1 ht).1,?_⟩
    intro hS
    exact zero_ne_one ((hz t hS).symm.trans (mem_filter.1 ht).2)
  have hh := card_le_card hs
  rwa [card_sdiff_of_subset hSJ] at hh

theorem liveBlock_card (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (x : ℕ) (ha : D.wt1 (vec 8 x)=5) : (liveBlock D (vec 8 x)).card=13 := by
  classical
  rw [liveBlock,card_sdiff_of_subset (subset_univ _)]
  change 18-D.wt1 (vec 8 x)=13
  omega

theorem first_inactive_on_liveBlock (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (x : Fin 8 → F2)
    (t : Fin 18) (ht : t∈liveBlock D x) : D.a t ⬝ᵥ x=0 := by
  classical
  have hn := (mem_sdiff.1 ht).2
  rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with h0 | h1
  · exact h0
  · exact False.elim (hn (mem_filter.2 ⟨mem_univ _,h1⟩))

/-- When both full paired weights are at least seven, the common five-frame
forces at least seven opposite active slots inside the selected live block. -/
theorem inside_first_ge_seven (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (R : Matrix (Fin 4) (Fin 8) F2) (hRrank : R.rank=4)
    (hRmem : ∀ i,R i∈radical tau (vec 8 x)) (y : Fin 8 → F2)
    (hy : y∈radical tau (vec 8 x)) (hy7 : 7≤D.wt1 y) (hz7 : 7≤D.wt1 (vec 8 x+y)) :
    7≤(inside D.a (liveBlock D (vec 8 x)) y).card := by
  classical
  obtain ⟨u,hu⟩ := frame_common_first D hD x hx ha hc R hRrank hRmem y hy
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · have he := full_active_eq_inside D.a (activeSlots D.a (vec 8 x)) y
      (fun t ht => (hu t ht).trans h0)
    change 7≤(activeSlots D.a y).card at hy7
    rw [he] at hy7
    exact hy7
  · have hi0 (t : Fin 18) (ht : t∈activeSlots D.a (vec 8 x)) : D.a t ⬝ᵥ (vec 8 x+y)=0 := by
      rw [dotProduct_add,(mem_filter.1 ht).2,(hu t ht).trans h1]
      decide +kernel
    have he := full_active_eq_inside D.a (activeSlots D.a (vec 8 x)) (vec 8 x+y) hi0
    change 7≤(activeSlots D.a (vec 8 x+y)).card at hz7
    rw [he] at hz7
    have hh := inside_add_eq D.a (liveBlock D (vec 8 x)) (vec 8 x) y
      (first_inactive_on_liveBlock D (vec 8 x))
    change 7≤(inside D.a (liveBlock D (vec 8 x)) (vec 8 x+y)).card at hz7
    rw [hh] at hz7
    exact hz7

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.inside_first_ge_seven

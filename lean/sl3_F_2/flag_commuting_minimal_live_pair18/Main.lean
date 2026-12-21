import sl3_F_2.flag_commuting_minimal_live_pair18.Support

namespace Sl3Rank.Sl3.FlagMinimalPair
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3200000
set_option maxRecDepth 100000

/-- In an actual eighteen-term decomposition, one family cannot be minimal
at two distinct commuting FLAG radicals. -/
theorem two_minima_impossible_eighteen (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (hlx : subspaceLive D.b (radical tau (vec 8 x))=13)
    (hly : subspaceLive D.b (radical tau (vec 8 y))=13) : False := by
  classical
  obtain ⟨ha,hc⟩ := FlagFive.minimal_second_weights D x (by omega) hD hx hlx
  obtain ⟨hay,hcy⟩ := FlagFive.minimal_second_weights D y (by omega) hD hy hly
  have hd := two_trigger_supports_disjoint D hD x y hx hy hxy hyW ha hc hay
  let I := activeSlots D.a (vec 8 x)
  let J := activeSlots D.a (vec 8 y)
  have hI : I.card=5 := ha
  have hJ : J.card=5 := hay
  have hxW := FlagStrict.commuting_radical hyW
  have hzeroI (t : Fin 18) (ht : t∈I) : D.b t ⬝ᵥ vec 8 x=0 := by
    have hblock := shared_five_block D hD x hx ha hc
    have hh : t∈zeroSlots D.b (radical tau (vec 8 x)) := by rw [← hblock.1];exact ht
    exact (mem_filter.1 hh).2 _ (self_mem_radical tau_isSymm tau_alt _)
  have hzeroJ (t : Fin 18) (ht : t∈J) : D.b t ⬝ᵥ vec 8 x=0 := by
    have hblock := shared_five_block D hD y hy hay hcy
    have hh : t∈zeroSlots D.b (radical tau (vec 8 y)) := by rw [← hblock.1];exact ht
    exact (mem_filter.1 hh).2 _ hxW
  have hsub : activeSlots D.b (vec 8 x)⊆univ\(I∪J) := by
    intro t ht
    refine mem_sdiff.2 ⟨mem_univ _,?_⟩
    intro hij
    rcases mem_union.1 hij with hi | hj
    · exact zero_ne_one ((hzeroI t hi).symm.trans (mem_filter.1 ht).2)
    · exact zero_ne_one ((hzeroJ t hj).symm.trans (mem_filter.1 ht).2)
  have hb := card_le_card hsub
  have hcUnion : (I∪J).card=10 := by rw [card_union_of_disjoint hd,hI,hJ]
  rw [card_sdiff_of_subset (subset_univ _),hcUnion,card_univ,Fintype.card_fin] at hb
  change D.wt2 (vec 8 x)≤18-10 at hb
  have hlo := FlagHighProfile.two_fives_middle_ge_ten (by omega) D hD x hx ha hc
  omega

/-- Actual at-most-eighteen public pair theorem. The only geometric premise
is that the two specified distinct physical FLAGs commute. -/
theorem two_minima_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (hlx : subspaceLive D.b (radical tau (vec 8 x))=13)
    (hly : subspaceLive D.b (radical tau (vec 8 y))=13) : False := by
  have ha := (FlagFive.minimal_second_weights D x hr hD hx hlx).1
  have he := length_eighteen hr D hD x hx ha hlx
  subst r
  exact two_minima_impossible_eighteen D hD x y hx hy hxy hyW hlx hly

/-- Positive same-family pair guard, preserving the single-minimum escape. -/
theorem second_pair_live_fourteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x)) :
    14≤subspaceLive D.b (radical tau (vec 8 x)) ∨
      14≤subspaceLive D.b (radical tau (vec 8 y)) := by
  have hfx := (FlagFive.opposite_live_floors D x hD hx).1
  have hfy := (FlagFive.opposite_live_floors D y hD hy).1
  by_contra hn
  have hlx : subspaceLive D.b (radical tau (vec 8 x))=13 := by omega
  have hly : subspaceLive D.b (radical tau (vec 8 y))=13 := by omega
  exact two_minima_impossible hr D hD x y hx hy hxy hyW hlx hly

end Sl3Rank.Sl3.FlagMinimalPair
#print axioms Sl3Rank.Sl3.FlagMinimalPair.two_minima_impossible
#print axioms Sl3Rank.Sl3.FlagMinimalPair.second_pair_live_fourteen

import sl3_F_2.flag_minimal_live13_middle_ten18.Common

namespace Sl3Rank.Sl3.FlagTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem remainder_card_le_five (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (hk : 8≤D.wt2 (vec 8 x)) : (remainingSlots D (vec 8 x)).card≤5 := by
  classical
  rw [remainingSlots,card_sdiff_of_subset (subset_univ _),card_union_of_disjoint (active_blocks_disjoint D hD x hx ha hc)]
  change 18-(D.wt1 (vec 8 x)+D.wt2 (vec 8 x))≤5
  omega

/-- The direct strict rank-six floor uses only the common five-frame and a
middle weight at least eight; it needs no prior R9 or lower-ten result. -/
theorem strict_regular_first (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (R : Matrix (Fin 4) (Fin 8) F2) (hRrank : R.rank=4)
    (hRmem : ∀ i,R i∈radical tau (vec 8 x)) (hk : 8≤D.wt2 (vec 8 x))
    (y : Fin 8 → F2) (hy : y∈radical tau (vec 8 x)) (hxy : vec 8 x∈radical tau y)
    (hy6 : (tau.contract1 y).rank=6) : 7≤D.wt1 y := by
  classical
  have hfloor := D.rank_contract1_le_wt1 y
  rw [hD,hy6] at hfloor
  by_contra hn
  have hwt : D.wt1 y=6 := by omega
  have htight : D.wt1 y≤(D.eval.contract1 y).rank := by rw [hD,hy6,hwt]
  let I := activeSlots D.a (vec 8 x)
  obtain ⟨u,hu⟩ := frame_common_first D hD x hx ha hc R hRrank hRmem y hy
  rcases F2.eq_zero_or_eq_one u with h0 | h1
  · have hsub : activeSlots D.a y⊆remainingSlots D (vec 8 x) := by
      intro t ht
      refine mem_sdiff.2 ⟨mem_univ _,?_⟩
      intro hun
      rcases mem_union.1 hun with hta | htb
      · have hzero : D.a t ⬝ᵥ y=0 := (hu t hta).trans h0
        exact zero_ne_one (hzero.symm.trans (mem_filter.1 ht).2)
      · have hzero := (D.tight_slice y (hD ▸ tau_isSymm.contract1_symm _) htight
          t (mem_filter.1 ht).2 (vec 8 x) (hD ▸ mem_radical.1 hxy)).1
        exact zero_ne_one (hzero.symm.trans (mem_filter.1 htb).2)
    have hh := card_le_card hsub
    have hr := remainder_card_le_five D hD x hx ha hc hk
    change D.wt1 y≤(remainingSlots D (vec 8 x)).card at hh
    omega
  · have hI : I.Nonempty := card_pos.1 (by change 0<D.wt1 (vec 8 x);omega)
    have hsub : I⊆activeSlots D.a y := by
      intro t ht
      exact mem_filter.2 ⟨mem_univ _,(hu t ht).trans h1⟩
    exact FlagStrict.no_tight_with_zero_subfamily D y I hI hsub
      (frame_middle_sum_zero D hD x hx ha hc) htight

end Sl3Rank.Sl3.FlagTen
#print axioms Sl3Rank.Sl3.FlagTen.strict_regular_first

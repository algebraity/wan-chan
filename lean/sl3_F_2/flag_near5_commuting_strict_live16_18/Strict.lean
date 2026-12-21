import sl3_F_2.flag_near5_high_profile18.Main

namespace Sl3Rank.Sl3.FlagStrict
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 2800000
set_option maxRecDepth 100000

/-- Symmetry makes radical membership symmetric in the two inputs. -/
theorem commuting_radical {x y : V8} (hy : y∈radical tau x) : x∈radical tau y := by
  rw [mem_radical]
  funext j
  have hh : tau.form y (Pi.single j 1) x=0 := by
    rw [tau_isSymm.form_rot,tau_isSymm.form_swap23,form_eq_dot_contract1,mem_radical.1 hy]
    simp
  rw [form_eq_dot_contract1,single_dotProduct,one_mul] at hh
  exact hh

/-- At exact middle ten, the remainder outside the common five-frame and
middle-active ten has at most three slots. -/
theorem remainder_card_le_three (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    (remainingSlots D (vec 8 x)).card≤3 := by
  classical
  have hk := FlagHighProfile.two_fives_middle_ge_ten (by omega) D hD x hx ha hc
  rw [remainingSlots,card_sdiff_of_subset (subset_univ _),
    card_union_of_disjoint (active_blocks_disjoint D hD x hx ha hc)]
  change 18-(D.wt1 (vec 8 x)+D.wt2 (vec 8 x))≤3
  omega

/-- Every nonzero commuting slice is strict in either near-five family.
Only the actual common frame and the now proved lower-ten implication enter. -/
theorem two_fives_strict_first (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5)
    (y : V8) (hy : y∈radical tau (vec 8 x)) (hy0 : y≠0) :
    (tau.contract1 y).rank+1≤D.wt1 y := by
  classical
  obtain ⟨p,hp,hpx⟩ := FlagTen.geometries_cover x hx
  have hpg := p.good_of_ready (List.all_eq_true.1 FlagTen.geometries_ready p hp)
  have hRrank : p.R.rank=4 := p.R_rank hpg
  have hRmem : ∀ i,p.R i∈radical tau (vec 8 x) := by
    intro i
    rw [← hpx]
    exact p.rows_mem hpg i
  have hxy := commuting_radical hy
  have hfloor := D.rank_contract1_le_wt1 y
  rw [hD] at hfloor
  have hrank := rank_contract_ge_four y hy0
  by_contra hn
  have htight : D.wt1 y≤(D.eval.contract1 y).rank := by rw [hD];omega
  let I := activeSlots D.a (vec 8 x)
  obtain ⟨u,hu⟩ := FlagTen.frame_common_first D hD x hx ha hc p.R hRrank hRmem y hy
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
    have hr := remainder_card_le_three D hD x hx ha hc
    change D.wt1 y≤(remainingSlots D (vec 8 x)).card at hh
    omega
  · have hI : I.Nonempty := card_pos.1 (by change 0<D.wt1 (vec 8 x);omega)
    have hsub : I⊆activeSlots D.a y := by
      intro t ht
      exact mem_filter.2 ⟨mem_univ _,(hu t ht).trans h1⟩
    exact no_tight_with_zero_subfamily D y I hI hsub
      (FlagTen.frame_middle_sum_zero D hD x hx ha hc) htight

/-- Actual at-most-eighteen public form: any factor of FLAG weight five is
strict at every nonzero commuting input. Zeros and repetitions are retained. -/
theorem five_commuting_strict {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (y : V8) (hy : y∈radical tau (vec 8 x)) (hy0 : y≠0) :
    (tau.contract1 y).rank+1≤D.wt1 y := by
  rcases FlagHighProfile.five_profile_exact_ten hr D hD x hx ha with ⟨hb,_⟩ | ⟨_,hc⟩
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    have hl := middle_live_thirteen hr D.swap23 h23 x hx ha hb
    have he := length_eighteen hr D.swap23 h23 x hx ha hl
    subst r
    exact two_fives_strict_first D.swap23 h23 x hx ha hb y hy hy0
  · have hl := middle_live_thirteen hr D hD x hx ha hc
    have he := length_eighteen hr D hD x hx ha hl
    subst r
    exact two_fives_strict_first D hD x hx ha hc y hy hy0

end Sl3Rank.Sl3.FlagStrict
#print axioms Sl3Rank.Sl3.FlagStrict.commuting_radical
#print axioms Sl3Rank.Sl3.FlagStrict.five_commuting_strict

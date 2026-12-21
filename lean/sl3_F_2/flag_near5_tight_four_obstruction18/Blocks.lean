import sl3_F_2.flag_near5_live_profile18.Main
import sl3_F_2.rankone_group_projection_F2.Main

namespace Sl3Rank.Sl3.FlagFour
open Matrix Finset Bits PC
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

noncomputable def zeroSlots {r : ℕ} (f : Fin r → Fin 8 → F2) (W : Submodule F2 (Fin 8 → F2)) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => ∀ w∈W,f t ⬝ᵥ w=0

noncomputable def activeSlots {r : ℕ} (f : Fin r → Fin 8 → F2) (x : Fin 8 → F2) : Finset (Fin r) := by
  classical
  exact univ.filter fun t => f t ⬝ᵥ x=1

theorem zero_card_add_live {r : ℕ} (f : Fin r → Fin 8 → F2) (W : Submodule F2 (Fin 8 → F2)) :
    (zeroSlots f W).card+subspaceLive f W=r := by
  classical
  have hh := card_filter_add_card_filter_not (s := (univ : Finset (Fin r))) (p := fun t => ∀ w∈W,f t ⬝ᵥ w=0)
  simpa only [zeroSlots,subspaceLive,card_univ,Fintype.card_fin] using hh

/-- The two near-five modes force the weight-four family's radical restriction
minimal. The argument uses the already admitted profile only. -/
theorem middle_live_thirteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    subspaceLive D.b (radical tau (vec 8 x))=13 := by
  have hf := FlagFive.opposite_live_floors D x hD hx
  rcases FlagFive.five_opposite_live_le D x hr hD hx ha with hb | hcc
  · omega
  · have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
    have hceq : subspaceLive D.swap23.b (radical tau (vec 8 x))=13 := by
      change subspaceLive D.c (radical tau (vec 8 x))=13
      omega
    have hp := FlagFive.minimal_second_profile hr D.swap23 h23 x hx hceq
    exact False.elim (hp.2.2.1 hc)

/-- A five-weight family disjoint from a minimal thirteen-live radical
restriction already uses all eighteen slots. -/
theorem length_eighteen {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=13) : r=18 := by
  have hv := minimal_live_active_vanish tau_isSymm D hD (vec 8 x)
    (radical tau (vec 8 x)) le_rfl (rrank_radical_flag_ge_13 x hx) hl
  have hh := live_add_weight_le_of_active_vanish D (vec 8 x) D.b (radical tau (vec 8 x)) hv
  rw [hl,ha] at hh
  omega

/-- The first five-slot block is exactly the common active support of both
near-five modes and the zero-on-radical support of the middle family. -/
theorem shared_five_block (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    activeSlots D.a (vec 8 x)=zeroSlots D.b (radical tau (vec 8 x)) ∧
    activeSlots D.c (vec 8 x)=zeroSlots D.b (radical tau (vec 8 x)) ∧
    (zeroSlots D.b (radical tau (vec 8 x))).card=5 := by
  classical
  let W := radical tau (vec 8 x)
  have hl := middle_live_thirteen (by omega) D hD x hx ha hc
  have hz := zero_card_add_live D.b W
  change (zeroSlots D.b W).card+subspaceLive D.b W=18 at hz
  have hcard : (zeroSlots D.b W).card=5 := by change subspaceLive D.b W=13 at hl;omega
  have hv := minimal_live_active_vanish tau_isSymm D hD (vec 8 x) W le_rfl
    (rrank_radical_flag_ge_13 x hx) hl
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hvc := minimal_live_active_vanish tau_isSymm E hE (vec 8 x) W le_rfl
    (rrank_radical_flag_ge_13 x hx) hl
  have hsuba : activeSlots D.a (vec 8 x)⊆zeroSlots D.b W := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ _,hv t (mem_filter.1 ht).2⟩
  have hsubc : activeSlots D.c (vec 8 x)⊆zeroSlots D.b W := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ _,hvc t (mem_filter.1 ht).2⟩
  exact ⟨eq_of_subset_of_card_le hsuba (by change (zeroSlots D.b W).card≤D.wt1 (vec 8 x);omega),
    eq_of_subset_of_card_le hsubc (by change (zeroSlots D.b W).card≤D.wt3 (vec 8 x);omega),hcard⟩

/-- The four tight active slots are precisely the zero-on-radical slots of
both opposite families, and hence both opposite live counts equal fourteen. -/
theorem tight_four_block (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (hb : D.wt2 (vec 8 x)=4) :
    zeroSlots D.a (radical tau (vec 8 x))=activeSlots D.b (vec 8 x) ∧
    zeroSlots D.c (radical tau (vec 8 x))=activeSlots D.b (vec 8 x) ∧
    subspaceLive D.a (radical tau (vec 8 x))=14 ∧
    subspaceLive D.c (radical tau (vec 8 x))=14 := by
  classical
  let W := radical tau (vec 8 x)
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hv (t : Fin 18) (ht : D.b t ⬝ᵥ vec 8 x=1) (w : Fin 8 → F2) (hw : w∈W) :
      D.a t ⬝ᵥ w=0 ∧ D.c t ⬝ᵥ w=0 :=
    D.swap12.tight_slice (vec 8 x) (h12 ▸ tau_isSymm.contract1_symm _)
      (by
        rw [h12]
        change D.wt2 (vec 8 x)≤(tau.contract1 (vec 8 x)).rank
        rw [hb]
        exact FlagFive.rank_floor x hx) t ht w (h12 ▸ mem_radical.1 hw)
  have ha : zeroSlots D.a W=activeSlots D.b (vec 8 x) := by
    apply le_antisymm
    · intro t ht
      by_contra hn
      have hn' : D.b t ⬝ᵥ vec 8 x≠1 := by simpa only [activeSlots,mem_filter,mem_univ,true_and] using hn
      exact (flag_tight_four_slot_live D.swap12 h12 x hx hb t hn').1 ((mem_filter.1 ht).2)
    · intro t ht
      exact mem_filter.2 ⟨mem_univ _,fun w hw => (hv t (mem_filter.1 ht).2 w hw).1⟩
  have hc : zeroSlots D.c W=activeSlots D.b (vec 8 x) := by
    apply le_antisymm
    · intro t ht
      by_contra hn
      have hn' : D.b t ⬝ᵥ vec 8 x≠1 := by simpa only [activeSlots,mem_filter,mem_univ,true_and] using hn
      exact (flag_tight_four_slot_live D.swap12 h12 x hx hb t hn').2 ((mem_filter.1 ht).2)
    · intro t ht
      exact mem_filter.2 ⟨mem_univ _,fun w hw => (hv t (mem_filter.1 ht).2 w hw).2⟩
  have hca := zero_card_add_live D.a W
  have hcc := zero_card_add_live D.c W
  rw [ha] at hca
  rw [hc] at hcc
  change D.wt2 (vec 8 x)+subspaceLive D.a W=18 at hca
  change D.wt2 (vec 8 x)+subspaceLive D.c W=18 at hcc
  refine ⟨ha,hc,?_,?_⟩
  · change subspaceLive D.a W=14
    omega
  · change subspaceLive D.c W=14
    omega

end Sl3Rank.Sl3.FlagFour
#print axioms Sl3Rank.Sl3.FlagFour.shared_five_block
#print axioms Sl3Rank.Sl3.FlagFour.tight_four_block

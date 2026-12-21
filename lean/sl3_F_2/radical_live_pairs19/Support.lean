import sl3_F_2.minimal_restriction_live18.Active

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1800000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Two minimum-length radical restrictions give the sharper support bound
rho+weight_A(x)+d<=r. No tight occurrence or original minimality is assumed. -/
theorem minimal_radical_pair_support_bound {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ d : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) (hx : x∈W)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hd : d≤(τ.contract1 x).rank)
    (hB : subspaceLive D.b W=ρ) (hC : subspaceLive D.c W=ρ) :
    ρ+D.wt1 x+d≤r := by
  classical
  let E := D.swap12.swap23.swap12
  have hE : E.eval=τ := by
    change D.swap12.swap23.swap12.eval=τ
    simp only [Decomp.eval_swap12,Decomp.eval_swap23,hD,hS.swap12_eq,hS.swap23_eq]
  have h23 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,hS.swap23_eq]
  have hAB := minimal_live_active_vanish hS D hD x W hW hρ hB
  have hCB := minimal_live_active_vanish hS E hE x W hW hρ hB
  have hAC := minimal_live_active_vanish hS D.swap23 h23 x W hW hρ hC
  let U := univ.filter fun t => ¬∀ w∈W,D.b t ⬝ᵥ w=0
  let I := univ.filter fun t => D.a t ⬝ᵥ x=1
  let J := univ.filter fun t => D.c t ⬝ᵥ x=1
  have hU : U.card=ρ := hB
  have hI : I.card=D.wt1 x := rfl
  have hJ : J.card=D.wt3 x := rfl
  have hUI : Disjoint U I := by
    rw [disjoint_left]
    intro t hu hi
    exact (mem_filter.1 hu).2 (hAB t (mem_filter.1 hi).2)
  have hUJ : Disjoint U J := by
    rw [disjoint_left]
    intro t hu hj
    exact (mem_filter.1 hu).2 (hCB t (mem_filter.1 hj).2)
  have hIJ : Disjoint I J := by
    rw [disjoint_left]
    intro t hi hj
    have hc := hAC t (mem_filter.1 hi).2 x hx
    have ha := (mem_filter.1 hj).2
    change D.c t ⬝ᵥ x=0 at hc
    rw [hc] at ha
    exact zero_ne_one ha
  have hUnion : Disjoint (U∪I) J := disjoint_union_left.2 ⟨hUJ,hIJ⟩
  have hcard : ((U∪I)∪J).card≤r := by simpa using card_le_univ ((U∪I)∪J)
  rw [card_union_of_disjoint hUnion,card_union_of_disjoint hUI,hU,hI,hJ] at hcard
  have hr := D.rank_contract3_le_wt3 x
  rw [hD,hS.contract3_eq] at hr
  omega

/-- Whenever r<rho+2d, at least one of the two opposite families has
strictly more than rho radical-live factors, even without a tight input. -/
theorem radical_live_pair_strict {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ d : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) (hx : x∈W)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hd : d≤(τ.contract1 x).rank) (hr : r<ρ+2*d) :
    ρ+1≤subspaceLive D.b W ∨ ρ+1≤subspaceLive D.c W := by
  have h23 : D.swap23.eval=τ := by rw [Decomp.eval_swap23,hD,hS.swap23_eq]
  have hb := subspaceLive_ge hS D hD W hρ
  have hc := subspaceLive_ge hS D.swap23 h23 W hρ
  by_contra hn
  push_neg at hn
  have hB : subspaceLive D.b W=ρ := by omega
  have hC : subspaceLive D.c W=ρ := by change ρ≤subspaceLive D.c W at hc;omega
  have hs := minimal_radical_pair_support_bound hS D hD x W hW hx hρ hd hB hC
  have hw := D.rank_contract1_le_wt1 x
  rw [hD] at hw
  omega

end Sl3Rank
#print axioms Sl3Rank.radical_live_pair_strict

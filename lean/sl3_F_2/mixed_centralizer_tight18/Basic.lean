import sl3_F_2.centralizer_tight_clusters18.LivePair

namespace Sl3Rank
open Matrix
set_option maxHeartbeats 400000

theorem mixed_radical_threshold_pair {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ} (hr : r≤18)
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x y : ι → F2)
    (hWx : plane x y≤radical τ x) (hWy : plane x y≤radical τ y)
    (hdx : 4≤(τ.contract1 x).rank) (hdy : 6≤(τ.contract1 y).rank)
    (hdz : 6≤(τ.contract1 (x+y)).rank)
    (hpair : 7≤D.wt2 y ∨ 7≤D.wt3 y) : 5≤D.wt1 x ∨ 7≤D.wt2 y := by
  by_cases ha : 5≤D.wt1 x
  · exact Or.inl ha
  by_cases hb : 7≤D.wt2 y
  · exact Or.inr hb
  have hD12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hD2312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,hS.swap23_eq,hS.swap12_eq]
  have hAf : 4≤D.wt1 x := hdx.trans (hD ▸ D.rank_contract1_le_wt1 x)
  have hBf : 6≤D.wt2 y := hdy.trans (hD12 ▸ D.swap12.rank_contract1_le_wt1 y)
  have hAx : D.wt1 x=4 := by omega
  have hBy : D.wt2 y=6 := by omega
  have hlive := shared_radical_tight_pair_live_bound hS D hD x y hWx hWy 4 6
    hdx hdy hAx hBy
  have hCx : 4≤D.wt3 x := hdx.trans (hD2312 ▸ D.swap23.swap12.rank_contract1_le_wt1 x)
  have hCy : 6≤D.wt3 y := hdy.trans (hD2312 ▸ D.swap23.swap12.rank_contract1_le_wt1 y)
  have hCz : 6≤D.wt3 (x+y) := hdz.trans
    (hD2312 ▸ D.swap23.swap12.rank_contract1_le_wt1 (x+y))
  have hsum := D.swap23.swap12.weight_sum_eq x y
  change D.wt3 x+D.wt3 y+D.wt3 (x+y)=2*planeLive D.c x y at hsum
  rcases hpair with hb' | hc'
  · omega
  · omega

end Sl3Rank
#print axioms Sl3Rank.mixed_radical_threshold_pair

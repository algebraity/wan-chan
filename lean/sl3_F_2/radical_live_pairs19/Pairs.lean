import sl3_F_2.radical_live_pairs19.Support

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1600000
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem radical_live_all_pairs_strict {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r ρ d : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x : ι → F2)
    (W : Submodule F2 (ι → F2)) (hW : W≤radical τ x) (hx : x∈W)
    (hρ : ρ≤τ.rrank W ⊤ ⊤) (hd : d≤(τ.contract1 x).rank) (hr : r<ρ+2*d) :
    (ρ+1≤subspaceLive D.a W ∨ ρ+1≤subspaceLive D.b W) ∧
    (ρ+1≤subspaceLive D.a W ∨ ρ+1≤subspaceLive D.c W) ∧
    (ρ+1≤subspaceLive D.b W ∨ ρ+1≤subspaceLive D.c W) := by
  have h12 : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have h2312 : D.swap23.swap12.eval=τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,hS.swap23_eq,hS.swap12_eq]
  have hab := radical_live_pair_strict hS D.swap23.swap12 h2312 x W hW hx hρ hd hr
  have hac := radical_live_pair_strict hS D.swap12 h12 x W hW hx hρ hd hr
  have hbc := radical_live_pair_strict hS D hD x W hW hx hρ hd hr
  exact ⟨hab,hac,hbc⟩

end Sl3Rank
#print axioms Sl3Rank.radical_live_all_pairs_strict

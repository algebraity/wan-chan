import sl3_F_2.cross_mode_rank4_18.Main

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

/-- A pencil/radical rank bound8 excludes two tight6 factor families with fewer
than20 terms. This route uses the already certified pencil bounds. -/
theorem two_tight_six_forces_twenty {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (halt : ∀ x z, τ.form x x z = 0)
    {r : ℕ} (D : Decomp ι ι ι r) (hD : D.eval = τ)
    (x : ι → F2) (hd : 6 ≤ (τ.contract1 x).rank)
    (hρ : 8 ≤ τ.rrank (radical τ x) ⊤ ⊤)
    (hA6 : D.wt1 x = 6) (hB6 : D.wt2 x = 6) : 20 ≤ r := by
  classical
  let W := radical τ x
  have hρW : 8 ≤ τ.rrank W ⊤ ⊤ := hρ
  have hxW : x ∈ W := self_mem_radical hS halt x
  have hA : ∀ t, D.a t ⬝ᵥ x = 1 → ∀ z ∈ W, D.b t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hA6];exact hd)
      t ht z (hD ▸ mem_radical.1 hz)
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hB : ∀ t, D.b t ⬝ᵥ x = 1 → ∀ z ∈ W, D.a t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.swap12.tight_slice x (hDB ▸ hS.contract1_symm x)
      (by change D.wt2 x ≤ _;rw [hDB,hB6];exact hd) t ht z (hDB ▸ mem_radical.1 hz)
  let A := univ.filter fun t => D.a t ⬝ᵥ x = 1
  let B := univ.filter fun t => D.b t ⬝ᵥ x = 1
  have hAc : A.card = 6 := hA6
  have hBc : B.card = 6 := hB6
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    intro t ha hb
    have hv := (hA t (mem_filter.1 ha).2 x hxW).1
    rw [(mem_filter.1 hb).2] at hv
    exact one_ne_zero hv
  have hu := Tensor3.rrank_le_card_of_vanish3 D ⊤ ⊤ W (univ \ (A ∪ B)) (by
    intro t ht z hz
    have ht' : t ∈ A ∪ B := by
      by_contra hn
      exact ht (mem_sdiff.2 ⟨mem_univ t,hn⟩)
    rcases mem_union.1 ht' with ha | hb
    · exact (hA t (mem_filter.1 ha).2 z hz).2
    · exact (hB t (mem_filter.1 hb).2 z hz).2)
  have hcard : (univ \ (A ∪ B)).card = r-12 := by
    rw [card_sdiff_of_subset (subset_univ _),card_union_of_disjoint hAB,hAc,hBc]
    simp
  rw [hD,hS.rrank_eq_13,hcard] at hu
  omega

theorem rank6_pair_threshold {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (halt : ∀ x z, τ.form x x z = 0)
    {r : ℕ} (hr : r ≤ 19) (D : Decomp ι ι ι r) (hD : D.eval = τ)
    (x : ι → F2) (hd : 6 ≤ (τ.contract1 x).rank)
    (hρ : 8 ≤ τ.rrank (radical τ x) ⊤ ⊤) : 7 ≤ D.wt1 x ∨ 7 ≤ D.wt2 x := by
  by_cases ha : 7 ≤ D.wt1 x
  · exact Or.inl ha
  by_cases hb : 7 ≤ D.wt2 x
  · exact Or.inr hb
  have hfloorA : 6 ≤ D.wt1 x := hd.trans (hD ▸ D.rank_contract1_le_wt1 x)
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hfloorB : 6 ≤ D.wt2 x := hd.trans (hDB ▸ D.swap12.rank_contract1_le_wt1 x)
  have h20 := two_tight_six_forces_twenty hS halt D hD x hd hρ (by omega) (by omega)
  omega

end Sl3Rank
#print axioms Sl3Rank.two_tight_six_forces_twenty
#print axioms Sl3Rank.rank6_pair_threshold

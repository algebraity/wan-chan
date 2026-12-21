import Sl3Rank.Complement

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

/-- Two tight slices in different factor modes annihilate the third family on
their disjoint active supports in a common radical subspace. -/
theorem shared_radical_tight_pair_bound {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval = τ) (W : Submodule F2 (ι → F2))
    (x y : ι → F2) (hxW : x ∈ W)
    (hWx : W ≤ radical τ x) (hWy : W ≤ radical τ y)
    (dA dB ρ : ℕ) (hρ : ρ ≤ τ.rrank W ⊤ ⊤)
    (hdA : dA ≤ (τ.contract1 x).rank) (hdB : dB ≤ (τ.contract1 y).rank)
    (hA : D.wt1 x = dA) (hB : D.wt2 y = dB) : ρ+dA+dB ≤ r := by
  classical
  have hvanA : ∀ t, D.a t ⬝ᵥ x = 1 → ∀ z ∈ W, D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact (D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hA];exact hdA)
      t ht z (hD ▸ mem_radical.1 (hWx hz))).2
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hvanB : ∀ t, D.b t ⬝ᵥ y = 1 → ∀ z ∈ W, D.a t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.swap12.tight_slice y (hDB ▸ hS.contract1_symm y)
      (by change D.wt2 y ≤ _;rw [hDB,hB];exact hdB) t ht z
      (hDB ▸ mem_radical.1 (hWy hz))
  let A := univ.filter fun t => D.a t ⬝ᵥ x = 1
  let B := univ.filter fun t => D.b t ⬝ᵥ y = 1
  have hAc : A.card = dA := hA
  have hBc : B.card = dB := hB
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    intro t ha hb
    have hv := (hvanB t (mem_filter.1 hb).2 x hxW).1
    rw [(mem_filter.1 ha).2] at hv
    exact one_ne_zero hv
  have hu := Tensor3.rrank_le_card_of_vanish3 D ⊤ ⊤ W (univ \ (A ∪ B)) (by
    intro t ht z hz
    have ht' : t ∈ A ∪ B := by
      by_contra hn
      exact ht (mem_sdiff.2 ⟨mem_univ t,hn⟩)
    rcases mem_union.1 ht' with ha | hb
    · exact hvanA t (mem_filter.1 ha).2 z hz
    · exact (hvanB t (mem_filter.1 hb).2 z hz).2)
  have hcard : (univ \ (A ∪ B)).card = r-(dA+dB) := by
    rw [card_sdiff_of_subset (subset_univ _),card_union_of_disjoint hAB,hAc,hBc]
    simp
  have htotal : dA+dB ≤ r := by
    rw [← hAc,← hBc,← card_union_of_disjoint hAB]
    simpa using Finset.card_le_univ (A ∪ B)
  rw [hD,hS.rrank_eq_13,hcard] at hu
  omega

theorem shared_radical_threshold_pair {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ} (hr : r ≤ 19)
    (D : Decomp ι ι ι r) (hD : D.eval = τ) (W : Submodule F2 (ι → F2))
    (x y : ι → F2) (hxW : x ∈ W)
    (hWx : W ≤ radical τ x) (hWy : W ≤ radical τ y)
    (dA dB ρ : ℕ) (hρ : ρ ≤ τ.rrank W ⊤ ⊤) (h20 : 20 ≤ ρ+dA+dB)
    (hdA : dA ≤ (τ.contract1 x).rank) (hdB : dB ≤ (τ.contract1 y).rank) :
    dA+1 ≤ D.wt1 x ∨ dB+1 ≤ D.wt2 y := by
  by_cases ha : dA+1 ≤ D.wt1 x
  · exact Or.inl ha
  by_cases hb : dB+1 ≤ D.wt2 y
  · exact Or.inr hb
  have hfa : dA ≤ D.wt1 x := hdA.trans (hD ▸ D.rank_contract1_le_wt1 x)
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hfb : dB ≤ D.wt2 y := hdB.trans (hDB ▸ D.swap12.rank_contract1_le_wt1 y)
  have hbnd := shared_radical_tight_pair_bound hS D hD W x y hxW hWx hWy
    dA dB ρ hρ hdA hdB (by omega) (by omega)
  omega

end Sl3Rank
#print axioms Sl3Rank.shared_radical_tight_pair_bound
#print axioms Sl3Rank.shared_radical_threshold_pair

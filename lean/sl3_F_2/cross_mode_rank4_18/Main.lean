import Sl3Rank.LowerBound

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

private theorem rrank_add_disjoint_vanish {ι : Type*} [Fintype ι] [DecidableEq ι]
    {r : ℕ} (D : Decomp ι ι ι r) (W : Submodule F2 (ι → F2))
    (A B : Finset (Fin r)) (hAB : Disjoint A B)
    (hA : ∀ t ∈ A, ∀ z ∈ W, D.a t ⬝ᵥ z = 0)
    (hB : ∀ t ∈ B, ∀ z ∈ W, D.a t ⬝ᵥ z = 0) :
    D.eval.rrank W ⊤ ⊤ + A.card + B.card ≤ r := by
  classical
  have h := Tensor3.rrank_le_card_of_vanish1 D W ⊤ ⊤ (univ \ (A ∪ B)) (by
    intro t ht z hz
    have ht' : t ∈ A ∪ B := by
      by_contra hn
      exact ht (mem_sdiff.2 ⟨mem_univ t,hn⟩)
    rcases mem_union.1 ht' with ha | hb
    · exact hA t ha z hz
    · exact hB t hb z hz)
  have hcard : (univ \ (A ∪ B)).card = r-(A.card+B.card) := by
    rw [card_sdiff_of_subset (subset_univ _), card_union_of_disjoint hAB]
    simp
  have htotal : A.card+B.card ≤ r := by
    rw [← card_union_of_disjoint hAB]
    simpa using Finset.card_le_univ (A ∪ B)
  rw [hcard] at h
  omega

/-- Two tight weight4 families force the third weight to be at least6 whenever
the radical restriction has rank at least12 and at most19 slots are available. -/
theorem two_tight_four_third_ge_six {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (halt : ∀ x z, τ.form x x z = 0)
    {r : ℕ} (hr : r ≤ 19) (D : Decomp ι ι ι r) (hD : D.eval = τ)
    (x : ι → F2) (hd : 4 ≤ (τ.contract1 x).rank)
    (hρ : 12 ≤ τ.rrank (radical τ x) ⊤ ⊤)
    (hA4 : D.wt1 x = 4) (hB4 : D.wt2 x = 4) : 6 ≤ D.wt3 x := by
  classical
  let W := radical τ x
  have hρW : 12 ≤ τ.rrank W ⊤ ⊤ := hρ
  have hxW : x ∈ W := self_mem_radical hS halt x
  have hA : ∀ t, D.a t ⬝ᵥ x = 1 → ∀ z ∈ W, D.b t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hA4];exact hd)
      t ht z (hD ▸ mem_radical.1 hz)
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hB : ∀ t, D.b t ⬝ᵥ x = 1 → ∀ z ∈ W, D.a t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.swap12.tight_slice x (hDB ▸ hS.contract1_symm x)
      (by change D.wt2 x ≤ _;rw [hDB,hB4];exact hd) t ht z (hDB ▸ mem_radical.1 hz)
  have hDC : D.swap23.swap12.eval = τ := by
    rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,hS.swap23_eq,hS.swap12_eq]
  have hCfloor : 4 ≤ D.wt3 x := by
    have hf := D.rank_contract3_le_wt3 x
    rw [hD,hS.contract3_eq] at hf
    exact hd.trans hf
  by_contra hlt
  have hC5 : D.wt3 x ≤ 5 := by omega
  have hnear := D.swap23.swap12.near_tight_slice x (hDC ▸ hS.contract1_symm x)
    (by change D.wt3 x ≤ _;rw [hDC];omega)
  let A := univ.filter fun t => D.a t ⬝ᵥ x = 1
  let B := univ.filter fun t => D.b t ⬝ᵥ x = 1
  let C := univ.filter fun t => D.c t ⬝ᵥ x = 1
  have hAc : A.card = 4 := hA4
  have hBc : B.card = 4 := hB4
  have hCc : 4 ≤ C.card := hCfloor
  have hAC : Disjoint A C := by
    rw [disjoint_left]
    intro t ha hc
    have hv := (hA t (mem_filter.1 ha).2 x hxW).2
    rw [(mem_filter.1 hc).2] at hv
    exact one_ne_zero hv
  have hBC : Disjoint B C := by
    rw [disjoint_left]
    intro t hb hc
    have hv := (hB t (mem_filter.1 hb).2 x hxW).2
    rw [(mem_filter.1 hc).2] at hv
    exact one_ne_zero hv
  rcases hnear with hn | hn
  · have h := rrank_add_disjoint_vanish D W B C hBC
      (fun t ht z hz => (hB t (mem_filter.1 ht).2 z hz).1)
      (fun t ht z hz => hn t (mem_filter.1 ht).2 z (hDC ▸ mem_radical.1 hz))
    rw [hD] at h
    omega
  · have h := rrank_add_disjoint_vanish D.swap12 W A C hAC
      (fun t ht z hz => (hA t (mem_filter.1 ht).2 z hz).1)
      (fun t ht z hz => hn t (mem_filter.1 ht).2 z (hDC ▸ mem_radical.1 hz))
    rw [hDB] at h
    omega

theorem rank4_threshold_clause {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) (halt : ∀ x z, τ.form x x z = 0)
    {r : ℕ} (hr : r ≤ 19) (D : Decomp ι ι ι r) (hD : D.eval = τ)
    (x : ι → F2) (hd : 4 ≤ (τ.contract1 x).rank)
    (hρ : 12 ≤ τ.rrank (radical τ x) ⊤ ⊤) :
    5 ≤ D.wt1 x ∨ 5 ≤ D.wt2 x ∨ 6 ≤ D.wt3 x := by
  by_cases ha : 5 ≤ D.wt1 x
  · exact Or.inl ha
  by_cases hb : 5 ≤ D.wt2 x
  · exact Or.inr (Or.inl hb)
  have hfloorA : 4 ≤ D.wt1 x := hd.trans (hD ▸ D.rank_contract1_le_wt1 x)
  have hDB : D.swap12.eval = τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hfloorB : 4 ≤ D.wt2 x := hd.trans (hDB ▸ D.swap12.rank_contract1_le_wt1 x)
  exact Or.inr (Or.inr (two_tight_four_third_ge_six hS halt hr D hD x hd hρ
    (by omega) (by omega)))

namespace Sl3
open Bits

theorem rank4_nonzero_table : rank4.all (fun x => decide (x < 256 ∧ x ≠ 0)) = true := by
  decide +kernel

/-- All147 clauses on49 actual rank4 directions, for any ordinary decomposition
with at most19 terms, allowing zero and repeated factors. -/
theorem rank4_all_three_threshold_clauses {r : ℕ} (hr : r ≤ 19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval = tau)
    (x : ℕ) (hx : x ∈ rank4) :
    (5 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt2 (vec 8 x) ∨ 6 ≤ D.wt3 (vec 8 x)) ∧
    (5 ≤ D.wt1 (vec 8 x) ∨ 6 ≤ D.wt2 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x)) ∧
    (6 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt2 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x)) := by
  have hxf := of_decide_eq_true (List.all_eq_true.1 rank4_nonzero_table x hx)
  have hd := rank_contract_ge_four (vec 8 x) (vec_ne_zero (by simpa using hxf.1) hxf.2)
  have hρ := rrank_radical_ge_12 x hx
  have h1 := rank4_threshold_clause tau_isSymm tau_alt hr D hD (vec 8 x) hd hρ
  have hD23 : D.swap23.eval = tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have h2 := rank4_threshold_clause tau_isSymm tau_alt hr D.swap23 hD23 (vec 8 x) hd hρ
  have hD123 : D.swap12.swap23.eval = tau := by
    rw [Decomp.eval_swap23,Decomp.eval_swap12,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have h3 := rank4_threshold_clause tau_isSymm tau_alt hr D.swap12.swap23 hD123 (vec 8 x) hd hρ
  refine ⟨h1, ?_, ?_⟩
  · change 5 ≤ D.wt1 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x) ∨ 6 ≤ D.wt2 (vec 8 x) at h2
    rcases h2 with ha | hc | hb
    · exact Or.inl ha
    · exact Or.inr (Or.inr hc)
    · exact Or.inr (Or.inl hb)
  · change 5 ≤ D.wt2 (vec 8 x) ∨ 5 ≤ D.wt3 (vec 8 x) ∨ 6 ≤ D.wt1 (vec 8 x) at h3
    rcases h3 with hb | hc | ha
    · exact Or.inr (Or.inl hb)
    · exact Or.inr (Or.inr hc)
    · exact Or.inl ha

end Sl3
end Sl3Rank
#print axioms Sl3Rank.two_tight_four_third_ge_six
#print axioms Sl3Rank.Sl3.rank4_all_three_threshold_clauses

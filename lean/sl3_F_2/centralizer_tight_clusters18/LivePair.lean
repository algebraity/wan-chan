import sl3_F_2.centralizer_tight_clusters18.Basic
import sl3_F_2.plane65_capacity11_19.Basic

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 400000

/-- The third family's plane-live slots are disjoint from the two active
supports of tight contractions in the first and second modes. -/
theorem shared_radical_tight_pair_live_bound {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ}
    (D : Decomp ι ι ι r) (hD : D.eval=τ) (x y : ι → F2)
    (hWx : plane x y≤radical τ x) (hWy : plane x y≤radical τ y)
    (dA dB : ℕ) (hdA : dA≤(τ.contract1 x).rank) (hdB : dB≤(τ.contract1 y).rank)
    (hA : D.wt1 x=dA) (hB : D.wt2 y=dB) :
    planeLive D.c x y+dA+dB≤r := by
  classical
  let W := plane x y
  have hxW : x∈W := Submodule.subset_span (by simp)
  have hyW : y∈W := Submodule.subset_span (by simp)
  have hvanA : ∀ t, D.a t ⬝ᵥ x=1 → ∀ z∈W,D.c t ⬝ᵥ z=0 := by
    intro t ht z hz
    exact (D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hA];exact hdA)
      t ht z (hD ▸ mem_radical.1 (hWx hz))).2
  have hDB : D.swap12.eval=τ := by rw [Decomp.eval_swap12,hD,hS.swap12_eq]
  have hvanB : ∀ t, D.b t ⬝ᵥ y=1 → ∀ z∈W,D.a t ⬝ᵥ z=0 ∧ D.c t ⬝ᵥ z=0 := by
    intro t ht z hz
    exact D.swap12.tight_slice y (hDB ▸ hS.contract1_symm y)
      (by change D.wt2 y≤_;rw [hDB,hB];exact hdB) t ht z
      (hDB ▸ mem_radical.1 (hWy hz))
  let A := univ.filter fun t => D.a t ⬝ᵥ x=1
  let B := univ.filter fun t => D.b t ⬝ᵥ y=1
  let C := univ.filter fun t => D.c t ⬝ᵥ x≠0 ∨ D.c t ⬝ᵥ y≠0
  have hAc : A.card=dA := hA
  have hBc : B.card=dB := hB
  have hAB : Disjoint A B := by
    rw [disjoint_left]
    intro t ha hb
    have hv := (hvanB t (mem_filter.1 hb).2 x hxW).1
    rw [(mem_filter.1 ha).2] at hv
    exact one_ne_zero hv
  have hC : Disjoint C (A∪B) := by
    rw [disjoint_left]
    intro t hc hab
    have hzero : D.c t ⬝ᵥ x=0 ∧ D.c t ⬝ᵥ y=0 := by
      rcases mem_union.1 hab with ha | hb
      · exact ⟨hvanA t (mem_filter.1 ha).2 x hxW,hvanA t (mem_filter.1 ha).2 y hyW⟩
      · exact ⟨(hvanB t (mem_filter.1 hb).2 x hxW).2,(hvanB t (mem_filter.1 hb).2 y hyW).2⟩
    rcases (mem_filter.1 hc).2 with hx | hy
    · exact hx hzero.1
    · exact hy hzero.2
  have h := card_le_univ (C∪(A∪B))
  rw [card_union_of_disjoint hC,card_union_of_disjoint hAB,hAc,hBc] at h
  rw [Fintype.card_fin] at h
  change C.card+(dA+dB)≤r at h
  change C.card+dA+dB≤r
  omega

end Sl3Rank
#print axioms Sl3Rank.shared_radical_tight_pair_live_bound

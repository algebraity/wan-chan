import sl3_F_2.centralizer_tight_clusters18.Basic
import Sl3Rank.Pencil

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 400000
set_option maxRecDepth 10000

def planeLive {ι : Type*} [Fintype ι] {r : ℕ} (f : Fin r → ι → F2)
    (x y : ι → F2) : ℕ :=
  (univ.filter fun t => f t ⬝ᵥ x ≠ 0 ∨ f t ⬝ᵥ y ≠ 0).card

private theorem disjoint_live_bound {ι : Type*} [Fintype ι] {r : ℕ}
    (f g : Fin r → ι → F2) (x y : ι → F2)
    (hvan : ∀ t, f t ⬝ᵥ x = 1 ∨ f t ⬝ᵥ y = 1 →
      g t ⬝ᵥ x = 0 ∧ g t ⬝ᵥ y = 0) : planeLive f x y+planeLive g x y ≤ r := by
  classical
  let A := univ.filter fun t => f t ⬝ᵥ x ≠ 0 ∨ f t ⬝ᵥ y ≠ 0
  let B := univ.filter fun t => g t ⬝ᵥ x ≠ 0 ∨ g t ⬝ᵥ y ≠ 0
  have hab : Disjoint A B := by
    rw [disjoint_left]
    intro t ha hb
    have hf : f t ⬝ᵥ x = 1 ∨ f t ⬝ᵥ y = 1 := by
      simpa only [F2.ne_zero_iff] using (mem_filter.1 ha).2
    have hg := hvan t hf
    rcases (mem_filter.1 hb).2 with hx | hy
    · exact hx hg.1
    · exact hy hg.2
  have h := Finset.card_le_univ (A ∪ B)
  rw [card_union_of_disjoint hab] at h
  simpa only [planeLive,A,B,Fintype.card_fin] using h

/-- On a common rank6 radical plane, one weight6 and another weight≤7 in the
same family force at least20 total slots. -/
theorem plane_tight_near_impossible {ι : Type*} [Fintype ι] [DecidableEq ι]
    {τ : Tensor3 ι ι ι} (hS : τ.IsSymm) {r : ℕ} (hr : r ≤ 19)
    (D : Decomp ι ι ι r) (hD : D.eval = τ) (x y : ι → F2)
    (hWx : plane x y ≤ radical τ x) (hWy : plane x y ≤ radical τ y)
    (hWz : plane x y ≤ radical τ (x+y))
    (hdx : 6 ≤ (τ.contract1 x).rank) (hdy : 6 ≤ (τ.contract1 y).rank)
    (hdz : 6 ≤ (τ.contract1 (x+y)).rank)
    (hρ : 8 ≤ τ.rrank (plane x y) ⊤ ⊤)
    (hAx : D.wt1 x = 6) (hAy : D.wt1 y ≤ 7) : False := by
  classical
  let W := plane x y
  have hxW : x ∈ W := Submodule.subset_span (by simp)
  have hyW : y ∈ W := Submodule.subset_span (by simp)
  have hA_live : 9 ≤ planeLive D.a x y := by
    have hyfloor : 6 ≤ D.wt1 y := hdy.trans (hD ▸ D.rank_contract1_le_wt1 y)
    have hzfloor : 6 ≤ D.wt1 (x+y) := hdz.trans (hD ▸ D.rank_contract1_le_wt1 (x+y))
    have hsum := D.weight_sum_eq x y
    change D.wt1 x+D.wt1 y+D.wt1 (x+y) = 2*planeLive D.a x y at hsum
    omega
  have hBpoint : ∀ z, W ≤ radical τ z → 6 ≤ (τ.contract1 z).rank → 7 ≤ D.wt2 z := by
    intro z hWz hdz
    have h := shared_radical_threshold_pair hS hr D hD W x z hxW hWx hWz
      6 6 8 hρ (by omega) hdx hdz
    rcases h with h | h
    · omega
    · exact h
  have hD23 : D.swap23.eval = τ := by rw [Decomp.eval_swap23,hD,hS.swap23_eq]
  have hCpoint : ∀ z, W ≤ radical τ z → 6 ≤ (τ.contract1 z).rank → 7 ≤ D.wt3 z := by
    intro z hWz hdz
    have h := shared_radical_threshold_pair hS hr D.swap23 hD23 W x z hxW hWx hWz
      6 6 8 hρ (by omega) hdx hdz
    change 7 ≤ D.wt1 x ∨ 7 ≤ D.wt3 z at h
    rcases h with h | h
    · omega
    · exact h
  have hBlive : 11 ≤ planeLive D.b x y := by
    have hx := hBpoint x hWx hdx
    have hy := hBpoint y hWy hdy
    have hz := hBpoint (x+y) hWz hdz
    have hsum := D.swap12.weight_sum_eq x y
    change D.wt2 x+D.wt2 y+D.wt2 (x+y) = 2*planeLive D.b x y at hsum
    omega
  have hClive : 11 ≤ planeLive D.c x y := by
    have hx := hCpoint x hWx hdx
    have hy := hCpoint y hWy hdy
    have hz := hCpoint (x+y) hWz hdz
    have hsum := D.swap23.swap12.weight_sum_eq x y
    change D.wt3 x+D.wt3 y+D.wt3 (x+y) = 2*planeLive D.c x y at hsum
    omega
  have hvanx : ∀ t, D.a t ⬝ᵥ x = 1 → ∀ z ∈ W,
      D.b t ⬝ᵥ z = 0 ∧ D.c t ⬝ᵥ z = 0 := by
    intro t ht z hz
    exact D.tight_slice x (hD ▸ hS.contract1_symm x) (by rw [hD,hAx];exact hdx)
      t ht z (hD ▸ mem_radical.1 (hWx hz))
  have hn := D.near_tight_slice y (hD ▸ hS.contract1_symm y)
    (by rw [hD];omega)
  rcases hn with hn | hn
  · have h := disjoint_live_bound D.a D.b x y (by
      intro t ht
      rcases ht with hx | hy
      · exact ⟨(hvanx t hx x hxW).1,(hvanx t hx y hyW).1⟩
      · exact ⟨hn t hy x (hD ▸ mem_radical.1 (hWy hxW)),
          hn t hy y (hD ▸ mem_radical.1 (hWy hyW))⟩)
    omega
  · have h := disjoint_live_bound D.a D.c x y (by
      intro t ht
      rcases ht with hx | hy
      · exact ⟨(hvanx t hx x hxW).2,(hvanx t hx y hyW).2⟩
      · exact ⟨hn t hy x (hD ▸ mem_radical.1 (hWy hxW)),
          hn t hy y (hD ▸ mem_radical.1 (hWy hyW))⟩)
    omega

/-- Pure integer step: three rank6 floors and separation of each tight point
from both other near points force the binary plane live count to be at least11. -/
theorem live11_of_tight_separation (a b c live : ℕ) (ha : 6 ≤ a) (hb : 6 ≤ b)
    (hc : 6 ≤ c) (hsum : a+b+c = 2*live)
    (hab : a = 6 → 8 ≤ b) (hac : a = 6 → 8 ≤ c)
    (hba : b = 6 → 8 ≤ a) (hbc : b = 6 → 8 ≤ c)
    (hca : c = 6 → 8 ≤ a) (hcb : c = 6 → 8 ≤ b) : 11 ≤ live := by
  by_cases h6a : a = 6
  · have := hab h6a;have := hac h6a;omega
  by_cases h6b : b = 6
  · have := hba h6b;have := hbc h6b;omega
  by_cases h6c : c = 6
  · have := hca h6c;have := hcb h6c;omega
  omega

end Sl3Rank
#print axioms Sl3Rank.plane_tight_near_impossible
#print axioms Sl3Rank.live11_of_tight_separation

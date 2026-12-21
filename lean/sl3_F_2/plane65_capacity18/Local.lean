import sl3_F_2.domain_macwilliams.Main
import sl3_F_2.terminal_fano_identity.Main

namespace Sl3Rank.Sl3
open Matrix Finset

theorem seven_plane_identity {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) :
    liveF f x y + liveF f x z + liveF f y z + liveF f (x + y) z +
      liveF f x (y + z) + liveF f y (x + z) + liveF f (x + y) (x + z) =
        6 * live3F f x y z := by
  unfold liveF live3F
  simp only [card_filter]
  rw [mul_sum, ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib,
    ← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
  refine sum_congr rfl fun t _ => ?_
  simp only [dotProduct_add]
  rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ x) with hx | hx <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ y) with hy | hy <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ z) with hz | hz <;>
    simp [hx, hy, hz, show (1 : F2) + 1 = 0 by decide]

def planeRetained {r : ℕ} (f : Fin r → Fin 8 → F2) (x y : Fin 8 → F2) : Finset (Fin r) :=
  univ.filter fun t => f t ⬝ᵥ x = 0 ∧ f t ⬝ᵥ y = 0

theorem planeRetained_card {r : ℕ} (f : Fin r → Fin 8 → F2) (x y : Fin 8 → F2) :
    (planeRetained f x y).card + liveF f x y = r := by
  unfold planeRetained liveF
  have h := card_filter_add_card_filter_not (s := univ)
    (fun t : Fin r => f t ⬝ᵥ x = 0 ∧ f t ⬝ᵥ y = 0)
  simpa only [not_and_or, not_not, card_univ, Fintype.card_fin] using h

theorem live3_retained {r : ℕ} (f : Fin r → Fin 8 → F2) (x y z : Fin 8 → F2) :
    live3F f x y z = liveF f x y + (suppY f (planeRetained f x y) z).card := by
  unfold live3F liveF suppY planeRetained
  simp only [filter_filter, card_filter, ← sum_add_distrib]
  refine sum_congr rfl fun t _ => ?_
  rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ x) with hx | hx <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ y) with hy | hy <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ z) with hz | hz <;>
    simp [hx, hy, hz]

def capacityPrefix (k : ℕ) : ℤ := if k < 3 then 4 else 256

def capacityLambda : List ℤ := [0,12,6,3,0,0,0,3,6,12,256,256,256,0,0,0,0,0,0,0]

theorem capacity_cert : farkasOK 10 20 1 (allMomentsUbC 9)
    (allMomentsUbR 9 0 capacityPrefix) (fun _ _ => 1) (fun _ => (2 : ℤ)^8)
    (fun i => capacityLambda.getD i 0) (fun _ => -18) = true := by
  decide +kernel

/-- A length18 family with all three-dimensional extensions live at least12
must be live at least10 on its four-element plane. Zero/repeated factors are allowed. -/
theorem plane_capacity18 (f : Fin 18 → Fin 8 → F2) (x y : Fin 8 → F2)
    (hW : ({0,x,y,x+y} : Finset (Fin 8 → F2)).card = 4)
    (h9 : 9 ≤ liveF f x y)
    (h12 : ∀ z ∉ ({0,x,y,x+y} : Finset (Fin 8 → F2)), 12 ≤ live3F f x y z) :
    10 ≤ liveF f x y := by
  by_contra h10
  have heq : liveF f x y = 9 := by omega
  let S := planeRetained f x y
  have hcard : S.card = 9 := by
    have h := planeRetained_card f x y
    change S.card + liveF f x y = 18 at h
    omega
  have hprefix : ∀ k ≤ S.card,
      ((univ.filter fun z : Fin 8 → F2 => (suppY f S z).card ≤ k).card : ℤ) ≤ capacityPrefix k := by
    intro k hk
    unfold capacityPrefix
    split_ifs with hsmall
    · have hsub : (univ.filter fun z : Fin 8 → F2 => (suppY f S z).card ≤ k) ⊆ {0,x,y,x+y} := by
        intro z hz
        have hlow := (mem_filter.1 hz).2
        by_contra hout
        have h := h12 z hout
        rw [live3_retained, heq] at h
        change 12 ≤ 9 + (suppY f S z).card at h
        omega
      have h := card_le_card hsub
      rw [hW] at h
      exact_mod_cast h
    · have h := card_le_card (filter_subset (fun z : Fin 8 → F2 => (suppY f S z).card ≤ k) univ)
      have hc : (univ : Finset (Fin 8 → F2)).card = 256 := by simp [ZMod.card]
      rw [hc] at h
      exact_mod_cast h
  apply all_moments_macwilliams_excludes f S 0 capacityPrefix
    (fun i => capacityLambda.getD i 0) (-18) (fullHistogram_nonneg f S 0) hprefix
  simpa only [hcard] using capacity_cert

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.plane_capacity18

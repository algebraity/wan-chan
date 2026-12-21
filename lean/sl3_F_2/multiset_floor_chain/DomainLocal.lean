import sl3_F_2.multiset_floor_chain.SpanChecks
import sl3_F_2.multiset_floor_chain.DomainGeometry
import sl3_F_2.plane65_capacity18.Local

namespace Sl3Rank.Sl3
open Finset Bits Matrix

/-- Full-domain exclusion with every premise stated on the actual family.
Finite table checks supply the span equalities, lower-weight arithmetic,
prefix counts and exact all-moments certificate. -/
theorem domain_excludes_live (f : Fin 17 → Fin 8 → F2) (x y L n : ℕ)
    (low : Fin 256 → ℕ) (basis : Fin 256 → ℕ × ℕ × ℕ)
    (ubound : Fin 256 → ℕ) (prefixBound : ℕ → ℤ) (lam : ℕ → ℤ) (mu : ℤ)
    (hL : liveF f (vec 8 x) (vec 8 y) = L)
    (hn : n + L = 17)
    (hgeom : ∀ i, 0 < low i →
      spanEqOK [(basis i).1,(basis i).2.1,(basis i).2.2] [x,y,i] = true)
    (harith : ∀ i, 0 < low i → L + low i ≤ ubound i)
    (hU : ∀ i, 0 < low i → ubound i ≤
      live3F f (vec 8 (basis i).1) (vec 8 (basis i).2.1) (vec 8 (basis i).2.2))
    (hcount : ∀ k ≤ n, ((univ.filter fun i : Fin 256 => low i ≤ k).card : ℤ) ≤ prefixBound k)
    (hcert : farkasOK (n+1) (2*n+2) 1 (allMomentsUbC n)
      (allMomentsUbR n 0 prefixBound) (fun _ _ => 1) (fun _ => (2 : ℤ)^8)
      lam (fun _ => mu) = true) : False := by
  let S := planeRetained f (vec 8 x) (vec 8 y)
  have hcard : S.card = n := by
    have h := planeRetained_card f (vec 8 x) (vec 8 y)
    rw [hL] at h
    change S.card + L = 17 at h
    omega
  have hpoint : ∀ i, low i ≤ (suppY f S (vec 8 i)).card := by
    intro i
    by_cases hp : 0 < low i
    · have hu := hU i hp
      rw [live3_eq_of_span_check f _ _ _ x y i (hgeom i hp),live3_retained,hL] at hu
      have hl := harith i hp
      change ubound i ≤ L + (suppY f S (vec 8 i)).card at hu
      omega
    · omega
  have hprefix := domain_prefix_from_numeric f S low prefixBound hpoint (by
    intro k hk
    exact hcount k (hcard ▸ hk))
  exact all_moments_macwilliams_excludes f S 0 prefixBound lam mu
    (fullHistogram_nonneg f S 0) hprefix (by simpa only [hcard] using hcert)

theorem liveF_zero_eq_wt {r : ℕ} (f : Fin r → Fin 8 → F2) (x : Fin 8 → F2) :
    liveF f x 0 = wtF f x := by
  unfold liveF wtF
  congr 1
  ext t
  simp [F2.ne_zero_iff]

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.domain_excludes_live

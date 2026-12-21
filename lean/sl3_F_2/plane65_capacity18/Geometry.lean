import sl3_F_2.plane65_capacity18.Data

namespace Sl3Rank.Sl3
open Finset Matrix Bits

theorem capacityProfile_sound (p : CapacityPlane) (hp : capacityProfileOK p = true)
    {r : ℕ} (f : Fin r → Fin 8 → F2)
    (hR : ∀ a b, tau.rrank (plane (vec 8 a) (vec 8 b)) ⊤ ⊤ ≤ liveF f (vec 8 a) (vec 8 b)) :
    ({0,vec 8 p.x,vec 8 p.y,vec 8 p.x + vec 8 p.y} : Finset (Fin 8 → F2)).card = 4 ∧
    9 ≤ liveF f (vec 8 p.x) (vec 8 p.y) ∧
    ∀ z ∉ ({0,vec 8 p.x,vec 8 p.y,vec 8 p.x + vec 8 p.y} : Finset (Fin 8 → F2)),
      12 ≤ live3F f (vec 8 p.x) (vec 8 p.y) z := by
  simp only [capacityProfileOK, Bool.and_eq_true, decide_eq_true_eq] at hp
  obtain ⟨⟨hW,h9⟩,hrows⟩ := hp
  refine ⟨hW, h9.trans ((rlow_le _ _ _).trans (hR _ _)), ?_⟩
  intro z hz
  obtain ⟨nz, hnz, rfl⟩ := exists_vec 8 z
  have hout : ¬(nz = 0 ∨ nz = p.x ∨ nz = p.y ∨ nz = (p.x ^^^ p.y)) := by
    intro hin
    rcases hin with h | h | h | h
    · subst nz; exact hz (by simp [vec_zero])
    · subst nz; exact hz (by simp)
    · subst nz; exact hz (by simp)
    · subst nz; exact hz (by simp [vec_xor])
  have hrow := List.all_eq_true.1 hrows nz (List.mem_range.2 hnz)
  rw [if_neg hout] at hrow
  have hb : ∀ i < 7, (if i = 0 then 9 else 10) ≤
      liveF f (vec 8 ((capacityPairs p.x p.y nz).getD i (0,0)).1)
        (vec 8 ((capacityPairs p.x p.y nz).getD i (0,0)).2) := by
    intro i hi
    have h := of_decide_eq_true (List.all_eq_true.1 hrow i (List.mem_range.2 hi))
    exact h.trans ((rlow_le _ _ _).trans (hR _ _))
  have h0 := hb 0 (by decide)
  have h1 := hb 1 (by decide)
  have h2 := hb 2 (by decide)
  have h3 := hb 3 (by decide)
  have h4 := hb 4 (by decide)
  have h5 := hb 5 (by decide)
  have h6 := hb 6 (by decide)
  simp only [capacityPairs, List.getD_cons_zero, List.getD_cons_succ,
    Nat.succ_ne_zero, if_true, if_false, vec_xor] at h0 h1 h2 h3 h4 h5 h6
  have hsum := seven_plane_identity f (vec 8 p.x) (vec 8 p.y) (vec 8 nz)
  omega

end Sl3Rank.Sl3

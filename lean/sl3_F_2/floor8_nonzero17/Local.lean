import Sl3Rank.Floor8

namespace Sl3Rank

open Matrix Bits PC Finset
namespace Sl3
local notation "bvec" => Bits.vec

theorem floor8_local_relaxed (f : Fin 17 → Fin 8 → F2) (z w dd flag : ℕ) (wl : List ℕ) (lam mu : List ℤ)
    (hz : z < 256) (hz0 : z ≠ 0)
    (hR : ∀ y, tau.rrank (plane (bvec 8 z) y) ⊤ ⊤ ≤ liveF f (bvec 8 z) y)
    (hF : ∀ y < 256, y ≠ 0 → flv flag y ≤ wtF f (bvec 8 y))
    (hdd : dd ≤ 3) (hnz : 1 < dd → ∀ t, f t ≠ 0)
    (hdist : 2 < dd → ∀ t s, t ≠ s → f t ≠ f s)
    (hc : floor8Check z w dd flag wl lam mu = true) : wtF f (bvec 8 z) ≠ w := by
  intro hw
  set zv := bvec 8 z with hzv
  have hzv0 : zv ≠ 0 := vec_ne_zero (by norm_num; omega) hz0
  set S := univ.filter fun t => f t ⬝ᵥ zv = 0 with hSdef
  have hS : S.card + w = 17 := by rw [← hw]; exact card_S_add f zv
  obtain ⟨n, hn⟩ : ∃ n, n = 17 - w := ⟨_, rfl⟩
  have hSn : S.card = n := by omega
  simp only [floor8Check, Bool.and_eq_true] at hc
  obtain ⟨h1, hfk⟩ := hc
  rw [← hn] at hfk
  by_cases hcase : ∃ y : Fin 8 → F2, y ≠ 0 ∧ y ≠ zv ∧ ∀ t ∈ S, f t ⬝ᵥ y = 0
  · -- Case 1: the factors vanishing at `z` vanish on a plane through `z`
    obtain ⟨y, hy0, hyz, hyS⟩ := hcase
    obtain ⟨ny, hny, rfl⟩ := exists_vec 8 y
    have hny0 : ny ≠ 0 := by rintro rfl; exact hy0 (vec_zero 8)
    have hnyz : ny ≠ z := by rintro rfl; exact hyz rfl
    have hsupp : suppY f S (bvec 8 ny) = ∅ := by
      rw [suppY, Finset.filter_eq_empty_iff]
      intro t ht; rw [hyS t ht]; exact zero_ne_one
    have hlive : liveF f zv (bvec 8 ny) = w := by
      rw [liveF_eq, ← hSdef, hsupp, Finset.card_empty, add_zero, hw]
    have hr := (rlow_le z ny (wl.getD ny 0)).trans ((hR (bvec 8 ny)).trans hlive.le)
    simp only [case1OK, List.all_eq_true, List.mem_range, Bool.or_eq_true, beq_iff_eq,
      decide_eq_true_eq] at h1
    rcases h1 ny (by norm_num at hny; exact hny) with (h | h) | h
    · exact hny0 h
    · exact hnyz h
    · omega
  · -- Case 2: the code `y ↦ (fₜ ⬝ y)_{t ∈ S}` has kernel `{0, z}`
    push Not at hcase
    obtain ⟨kf, hkf⟩ : ∃ kf : (Fin 8 → F2) → ℕ, ∀ y, kf y = (suppY f S y).card := ⟨_, fun _ => rfl⟩
    have hk0 : ∀ y, kf y = 0 ↔ (y = 0 ∨ y = zv) := by
      intro y
      rw [hkf, Finset.card_eq_zero, suppY, Finset.filter_eq_empty_iff]
      constructor
      · intro h
        by_contra hy
        push Not at hy
        obtain ⟨t, htS, ht⟩ := hcase y hy.1 hy.2
        exact h htS ((F2.ne_zero_iff _).1 ht)
      · rintro (rfl | rfl) t ht
        · rw [dotProduct_zero]; exact zero_ne_one
        · rw [(Finset.mem_filter.1 ht).2]; exact zero_ne_one
    have hkle : ∀ y, kf y ≤ n := fun y => by
      rw [hkf, ← hSn]; exact Finset.card_le_card (suppY_subset f S y)
    -- the distribution `aᵢ = #{y : k(y) = i + 1}`
    obtain ⟨a, ha⟩ : ∃ a : ℕ → ℤ, ∀ i, a i = ((univ.filter fun y => kf y = i + 1).card : ℤ) :=
      ⟨_, fun _ => rfl⟩
    have hzero : (univ.filter fun y : Fin 8 → F2 => kf y = 0).card = 2 := by
      have : (univ.filter fun y : Fin 8 → F2 => kf y = 0) = {0, zv} := by
        ext y; simp [hk0 y]
      rw [this, Finset.card_pair (Ne.symm hzv0)]
    have hgroup : ∀ g : ℕ → ℤ, ∑ y : Fin 8 → F2, g (kf y) =
        2 * g 0 + ∑ i ∈ Finset.range n, a i * g (i + 1) := by
      intro g
      have hmaps : ∀ y ∈ (univ : Finset (Fin 8 → F2)), kf y ∈ Finset.range (n + 1) :=
        fun y _ => Finset.mem_range.2 (Nat.lt_succ_of_le (hkle y))
      rw [← Finset.sum_fiberwise_of_maps_to' hmaps, Finset.sum_range_succ']
      simp only [Finset.sum_const, nsmul_eq_mul, hzero, ha]
      push_cast
      ring
    have hmw : ∀ j, ∑ y : Fin 8 → F2, Kr n j (kf y) =
        2 * Kr n j 0 + ∑ i ∈ Finset.range n, a i * Kr n j (i + 1) := fun j => hgroup (Kr n j)
    have hmw' : ∀ j, ∑ y : Fin 8 → F2, Kr n j (kf y) =
        ∑ y : Fin 8 → F2, Kr S.card j (suppY f S y).card := by
      intro j; rw [hSn]; simp only [hkf]
    refine farkas_sound hfk a (fun i _ => by rw [ha]; positivity) ?_ ?_
    · -- inequality rows
      intro row hrow
      simp only [lsum_eq, lpUbC, lpUbR]
      split_ifs with hr
      · have h0 := macwilliams_nonneg f S (dd + row)
        rw [← hmw', hmw] at h0
        have : ∑ i ∈ Finset.range n, -Kr n (dd + row) (i + 1) * a i =
            -∑ i ∈ Finset.range n, a i * Kr n (dd + row) (i + 1) := by
          rw [← Finset.sum_neg_distrib]
          exact Finset.sum_congr rfl fun i _ => by ring
        rw [this]
        linarith
      · set k := row - (n + 1 - dd) + 1 with hk
        have hk1 : 1 ≤ k := by omega
        -- left side = #{y : 1 ≤ k(y) ≤ k}
        have hL : ∑ i ∈ Finset.range n, (if i + 1 ≤ k then (1 : ℤ) else 0) * a i =
            ((univ.filter fun y : Fin 8 → F2 => 1 ≤ kf y ∧ kf y ≤ k).card : ℤ) := by
          have h := hgroup (fun c => if 1 ≤ c ∧ c ≤ k then 1 else 0)
          beta_reduce at h
          rw [Finset.sum_boole] at h
          rw [h, if_neg (by omega), mul_zero, zero_add]
          refine Finset.sum_congr rfl fun i _ => ?_
          by_cases hi : i + 1 ≤ k
          · rw [if_pos hi, if_pos ⟨by omega, hi⟩]; ring
          · rw [if_neg hi, if_neg (fun h => hi h.2)]; ring
        rw [hL]
        -- injection into the integers counted by `Mk`
        have hMk : Mk z w flag wl k = ((Finset.range 256).filter (fun y =>
            (y != 0 && y != z && kOK z w flag wl y k) = true)).card :=
          length_filter_range 256 _
        rw [hMk]
        norm_cast
        classical
        let toN : (Fin 8 → F2) → ℕ := fun y => Classical.choose (exists_vec 8 y)
        have htoN : ∀ y, toN y < 2 ^ 8 ∧ bvec 8 (toN y) = y :=
          fun y => Classical.choose_spec (exists_vec 8 y)
        refine Finset.card_le_card_of_injOn toN ?_ ?_
        · intro y hy
          simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_setOf_eq] at hy
          obtain ⟨hy1, hyk⟩ := hy
          obtain ⟨hlt, hvec⟩ := htoN y
          set ny := toN y
          have hy0 : y ≠ 0 := fun h => by
            have := (hk0 y).2 (Or.inl h); omega
          have hyz : y ≠ zv := fun h => by
            have := (hk0 y).2 (Or.inr h); omega
          have hny0 : ny ≠ 0 := by rintro h; rw [h, vec_zero] at hvec; exact hy0 hvec.symm
          have hnyz : ny ≠ z := by rintro h; rw [h] at hvec; exact hyz hvec.symm
          rw [Finset.mem_coe, Finset.mem_filter, Finset.mem_range]
          refine ⟨by norm_num at hlt; exact hlt, ?_⟩
          simp only [Bool.and_eq_true, bne_iff_ne, ne_eq, kOK, decide_eq_true_eq]
          refine ⟨⟨hny0, hnyz⟩, ⟨?_, ?_⟩, hk1⟩
          · -- rank bound
            have h1 := (rlow_le z ny (wl.getD ny 0)).trans (hR (bvec 8 ny))
            rw [liveF_eq, ← hSdef, hw, hvec, ← hkf] at h1
            omega
          · -- floors
            have hxor : ny ^^^ z < 256 := Nat.xor_lt_two_pow (n := 8) hlt (by norm_num; omega)
            have hxor0 : ny ^^^ z ≠ 0 := by
              intro h; apply hnyz
              calc ny = ny ^^^ (z ^^^ z) := by rw [Nat.xor_self, Nat.xor_zero]
                _ = (ny ^^^ z) ^^^ z := (Nat.xor_assoc _ _ _).symm
                _ = z := by rw [h, Nat.zero_xor]
            have hf1 := hF ny (by norm_num at hlt; exact hlt) hny0
            have hf2 := hF (ny ^^^ z) hxor hxor0
            rw [vec_xor, hvec, ← hzv] at hf2
            rw [hvec] at hf1
            have hp := wt_pair f zv y
            rw [← hSdef, hw, ← hkf] at hp
            omega
        · intro y1 _ y2 _ h
          rw [← (htoN y1).2, ← (htoN y2).2]
          exact congrArg (bvec 8) h
    · -- equality rows
      intro e he
      simp only [lsum_eq, lpEqC, lpEqR]
      split_ifs with he0
      · have := hgroup (fun _ => 1)
        simp only [Finset.sum_const, Finset.card_univ, card_vec8, nsmul_eq_mul, mul_one] at this
        simp only [one_mul]
        push_cast at this
        linarith
      · have hB : ∑ y : Fin 8 → F2, Kr S.card e (suppY f S y).card = 0 := by
          rcases (show e = 1 ∨ e = 2 by omega) with rfl | rfl
          · exact macwilliams_one f S fun t _ => hnz (by omega) t
          · exact macwilliams_two f S fun t _ s _ hts => hdist (by omega) t s hts
        rw [← hmw', hmw] at hB
        have : ∑ i ∈ Finset.range n, Kr n e (i + 1) * a i =
            ∑ i ∈ Finset.range n, a i * Kr n e (i + 1) :=
          Finset.sum_congr rfl fun i _ => by ring
        rw [this]
        linarith


end Sl3
end Sl3Rank


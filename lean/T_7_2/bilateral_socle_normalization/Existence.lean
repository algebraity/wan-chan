import T_7_2.bilateral_socle_normalization.Cleanup
import T_7_2.bilateral_socle_normalization.Sorting

namespace TanukiT72.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem existence_sorted (u v w : Fin 17 → Vec) (he : coefficientExact u v w) :
    ∃ u' v' w' : Fin 17 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 64 ∧ v' 0 = mask 1 ∧ w' 0 = mask 64 ∧
      u' 1 = mask 1 ∧ v' 1 = mask 64 ∧ w' 1 = mask 64 ∧
      (∀ s : Fin 15, u' s.succ.succ 6 = 0 ∧ v' s.succ.succ 6 = 0 ∧
        u' s.succ.succ ≠ 0 ∧ v' s.succ.succ ≠ 0) ∧
      (∀ i j : Fin 15, i.val < j.val →
        (chooseMask (u' i.succ.succ)).val ≤ (chooseMask (u' j.succ.succ)).val) := by
  obtain ⟨un, vn, wn, hen, hu0, _, _⟩ := normalize_seventeen u v w he
  have hec := CanonicalSocle.canonical_exact un vn wn hen hu0
  obtain ⟨hc0a, hc0b, hc0c, hctop⟩ := CanonicalSocle.canonical_conditions un vn wn
  obtain ⟨vr, wr, her, hvr0, hwr0, s, hs0, hsr⟩ := normalize_right
    (CanonicalSocle.canonicalFirst un) (CanonicalSocle.canonicalSecond vn)
    (CanonicalSocle.canonicalOutput wn) hec hc0b hc0c
  have htop' : ∀ t : Fin 17, t ≠ 0 → CanonicalSocle.canonicalFirst un t 6 = 0 := by
    intro t ht
    exact Fin.cases (fun h => False.elim (h rfl)) (fun i _ => hctop i) t ht
  obtain ⟨um, vm, wm, hem, hum0, hvm0, hwm0, _, hvm1, _, hmprop⟩ :=
    BilateralSocleSorting.move_to_one (fun a _ _ => a 6 = 0)
      (CanonicalSocle.canonicalFirst un) vr wr her s hs0 htop'
  have hvm1' : vm 1 = mask 64 := hvm1.trans hsr
  have hum0' := hum0.trans hc0a
  have hvm0' := hvm0.trans hvr0
  have hwm0' := hwm0.trans hwr0
  have hmtop : ∀ i : Fin 16, um i.succ 6 = 0 := by
    intro i
    exact hmprop i.succ (by simp)
  have heright := right_exact um vm wm hem hvm0' hvm1'
  obtain ⟨hr0a, hr0b, hr0c, hr1a, hr1b, hr1c, hrtop, hrsecond⟩ :=
    right_conditions um vm wm hum0' hvm0' hwm0' hmtop
  have hrtail : ∀ i : Fin 15,
      rightFirst um i.succ.succ 6 = 0 ∧ rightSecond vm i.succ.succ 6 = 0 :=
    fun i => ⟨hrtop i.succ, hrsecond i⟩
  let ua := cleanFirst (rightFirst um) (rightSecond vm) (rightOutput wm)
  let va := cleanSecond (rightFirst um) (rightSecond vm) (rightOutput wm)
  let wa := cleanOutput (rightFirst um) (rightSecond vm) (rightOutput wm)
  have heclean : coefficientExact ua va wa := clean_exact _ _ _ heright
  obtain ⟨hca0, hcb0, hcc0, hca1, hcb1, hcc1⟩ :=
    clean_fixed (rightFirst um) (rightSecond vm) (rightOutput wm)
  have hclean := clean_tail (rightFirst um) (rightSecond vm) (rightOutput wm) hrtail
  obtain ⟨us, vs, ws, hes, hs0a, hs0b, hs0c, hs1a, hs1b, hs1c, horder, hproperty⟩ :=
    BilateralSocleSorting.sort_remaining_preserving (fun a => (chooseMask a).val)
      (fun a b _ => a 6 = 0 ∧ b 6 = 0 ∧ a ≠ 0 ∧ b ≠ 0) ua va wa heclean hclean
  exact ⟨us, vs, ws, hes, hs0a.trans (hca0.trans hr0a), hs0b.trans (hcb0.trans hr0b),
    hs0c.trans (hcc0.trans hr0c), hs1a.trans (hca1.trans hr1a),
    hs1b.trans (hcb1.trans hr1b), hs1c.trans (hcc1.trans hr1c), hproperty, horder⟩

#print axioms existence_sorted
end
end TanukiT72.BilateralSocle

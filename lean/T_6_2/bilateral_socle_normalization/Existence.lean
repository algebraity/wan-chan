import T_6_2.bilateral_socle_normalization.Core
import T_6_2.bilateral_socle_normalization.Sorting
import T_6_2.canonical_socle_normalization.Packet
import T_6_2.ker_a2_exclusion_packet.Exclusions

namespace TanukiT62.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem existence_sorted (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ u' v' w' : Fin 13 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 32 ∧ v' 0 = mask 1 ∧ w' 0 = mask 32 ∧
      u' 1 = mask 1 ∧ v' 1 = mask 32 ∧ w' 1 = mask 32 ∧
      (∀ s : Fin 12, u' s.succ 5 = 0) ∧
      (∀ s : Fin 11, v' s.succ.succ 5 = 0) ∧
      (∀ i j : Fin 12, i.val < j.val →
        (chooseMask (u' i.succ)).val ≤ (chooseMask (u' j.succ)).val) := by
  obtain ⟨un,vn,wn,hen,hu0,hv0,hw0,htop,_⟩ := CanonicalSocle.existence_sorted u v w he
  obtain ⟨vr,wr,her,hvr0,hwr0,s,hs0,hsr⟩ := normalize_right un vn wn hen hv0 hw0
  have htop' : ∀ t : Fin 13, t ≠ 0 → un t 5 = 0 := by
    intro t ht
    exact Fin.cases (fun h => False.elim (h rfl)) (fun i _ => htop i) t ht
  obtain ⟨um,vm,wm,hem,hum0,hvm0,hwm0,_,hvm1,_,hmprop⟩ :=
    BilateralSocleSorting.move_to_one (fun a _ _ => a 5 = 0) un vr wr her s hs0 htop'
  have hvm1' : vm 1 = mask 32 := hvm1.trans hsr
  have hum0' := hum0.trans hu0
  have hvm0' := hvm0.trans hvr0
  have hwm0' := hwm0.trans hwr0
  have hmtop : ∀ i : Fin 12, um i.succ 5 = 0 := by
    intro i
    exact hmprop i.succ (by simp)
  have hec := right_exact um vm wm hem hvm0' hvm1'
  obtain ⟨hc0a,hc0b,hc0c,hc1a,hc1b,hc1c,hctop,hcsecond⟩ :=
    right_conditions um vm wm hum0' hvm0' hwm0' hmtop
  have hctail : ∀ i : Fin 11,
      rightFirst um i.succ.succ 5 = 0 ∧ rightSecond vm i.succ.succ 5 = 0 :=
    fun i => ⟨hctop i.succ,hcsecond i⟩
  obtain ⟨us,vs,ws,hes,hs0a,hs0b,hs0c,hs1a,hs1b,hs1c,horder,hproperty⟩ :=
    BilateralSocleSorting.sort_remaining_preserving (fun a => (chooseMask a).val)
      (fun a b _ => a 5 = 0 ∧ b 5 = 0)
      (rightFirst um) (rightSecond vm) (rightOutput wm) hec hctail
  have hu1 : us 1 = mask 1 := hs1a.trans hc1a
  have hpositive : ∀ t : Fin 13, 1 ≤ (chooseMask (us t)).val := by
    intro t
    have hn := KerA2Exclusions.no_first_forbidden us vs ws hes t 0
    have hbad : KerA2Exclusions.firstForbidden 0 = 0 := rfl
    rw [hbad] at hn
    by_contra h
    have hz : (chooseMask (us t)).val = 0 := by omega
    have hz' : chooseMask (us t) = 0 := Fin.ext hz
    have hez : us t = mask 0 := by rw [← chooseMask_correct (us t),hz']
    exact hn hez
  refine ⟨us,vs,ws,hes,hs0a.trans hc0a,hs0b.trans hc0b,hs0c.trans hc0c,
    hu1,hs1b.trans hc1b,hs1c.trans hc1c,?_,(fun i => (hproperty i).2),?_⟩
  · intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · change us 1 5 = 0
      rw [hu1]
      decide
    · exact (hproperty j).1
  · intro i j hij
    refine Fin.cases ?_ (fun i => ?_) i hij
    · intro hij
      change (chooseMask (us 1)).val ≤ (chooseMask (us j.succ)).val
      rw [hu1,chooseMask_mask]
      exact hpositive j.succ
    · intro hij
      refine Fin.cases ?_ (fun j => ?_) j hij
      · intro hij
        simp at hij
      · intro hij
        exact horder i j (by simpa using hij)

#print axioms existence_sorted
end
end TanukiT62.BilateralSocle

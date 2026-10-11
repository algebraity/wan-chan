import T_6_2.canonical_socle_normalization.Core
import T_6_2.canonical_socle_normalization.TailPreserving
import T_6_2.coupled_support_packet.Link
import T_6_2.monomial_slot_weights.Clauses

namespace TanukiT62.CanonicalSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem top_zero_iff : ∀ m : Fin 64, mask m 5 = 0 ↔ m.val.testBit 5 = false := by decide

theorem existence_sorted (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ u' v' w' : Fin 13 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 32 ∧ v' 0 = mask 1 ∧ w' 0 = mask 32 ∧
      (∀ s : Fin 12, u' s.succ 5 = 0) ∧
      (∀ i j : Fin 12, i.val < j.val →
        (chooseMask (u' i.succ)).val ≤ (chooseMask (u' j.succ)).val) := by
  obtain ⟨un,vn,wn,hen,hu,_,_⟩ := normalize_thirteen u v w he
  have hc := canonical_exact un vn wn hen hu
  have hs := canonical_conditions un vn wn
  obtain ⟨us,vs,ws,hes,hus,hvs,hws,horder,hproperty⟩ :=
    CanonicalSocleSorting.sort_tail_preserving (fun a => (chooseMask a).val)
      (fun a _ _ => a 5 = 0)
      (canonicalFirst un) (canonicalSecond vn) (canonicalOutput wn) hc hs.2.2.2
  exact ⟨us,vs,ws,hes,hus.trans hs.1,hvs.trans hs.2.1,hws.trans hs.2.2.1,hproperty,horder⟩

theorem existence_masks (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ a b c : Fin 13 → Fin 64,
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      a 0 = 32 ∧ b 0 = 1 ∧ c 0 = 32 ∧
      (∀ s : Fin 12, (a s.succ).val.testBit 5 = false) ∧
      (∀ i j : Fin 12, i.val < j.val → (a i.succ).val ≤ (a j.succ).val) := by
  obtain ⟨us,vs,ws,hes,hus,hvs,hws,hproperty,horder⟩ := existence_sorted u v w he
  let a := fun s => chooseMask (us s)
  let b := fun s => chooseMask (vs s)
  let c := fun s => chooseMask (ws s)
  refine ⟨a,b,c,?_,?_,?_,?_,?_,horder⟩
  · dsimp only [a,b,c]
    simpa only [chooseMask_correct] using hes
  · change chooseMask (us 0) = 32
    rw [hus,chooseMask_mask]
  · change chooseMask (vs 0) = 1
    rw [hvs,chooseMask_mask]
  · change chooseMask (ws 0) = 32
    rw [hws,chooseMask_mask]
  · intro s
    apply (top_zero_iff _).mp
    change mask (chooseMask (us s.succ)) 5 = 0
    rw [chooseMask_correct]
    exact hproperty s

def newUnits (a b c : Fin 13 → Fin 64) : Prop :=
  (∀ i : Fin 5, (b 0).val.testBit (i.val+1) = false) ∧
  (∀ i : Fin 5, (c 0).val.testBit i.val = false) ∧
  (c 0).val.testBit 5 = true ∧
  ∀ s : Fin 12, (a s.succ).val.testBit 5 = false

theorem canonical_units (a b c : Fin 13 → Fin 64) (hb : b 0 = 1) (hc : c 0 = 32)
    (ha : ∀ s : Fin 12, (a s.succ).val.testBit 5 = false) : newUnits a b c := by
  have b0 : ∀ i : Fin 5, (1 : Nat).testBit (i.val+1) = false := by decide
  have c0 : ∀ i : Fin 5, (32 : Nat).testBit i.val = false := by decide
  refine ⟨?_,?_,?_,ha⟩
  · rw [hb]
    exact b0
  · rw [hc]
    exact c0
  · rw [hc]
    decide

/-- One witness simultaneously satisfies the new23 units, all existing tail
comparators, all coupled flags and every monomial positive-subset clause. -/
theorem packet_preserves_solution (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ (a b c : Fin 13 → Fin 64) (z : Fin 11 → TanukiC62.Comparator.Aux) (flags : Fin 12 → Bool),
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      a 0 = 32 ∧ b 0 = 1 ∧ c 0 = 32 ∧ newUnits a b c ∧
      (∀ i : Fin 11, TanukiC62.Comparator.constraints
        (a i.castSucc.succ) (a i.succ.succ) (z i)) ∧
      (∀ i : Fin 12, CoupledClauses.flagClauses
        (CoupledClauses.lowWord (a i.succ)) (CoupledClauses.lowWord (b i.succ)) (flags i)) ∧
      SubsetCardinality.allSubsetClauses flags 5 ∧
      (∀ i : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits a i) (13-(6-i.val)+1)) ∧
      (∀ i : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits b i) (13-(6-i.val)+1)) ∧
      (∀ k : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits c k) (13-(k.val+1)+1)) := by
  obtain ⟨a,b,c,h,h0a,h0b,h0c,htail,horder⟩ := existence_masks u v w he
  have hz : ∀ i : Fin 11, ∃ z : TanukiC62.Comparator.Aux,
      TanukiC62.Comparator.constraints (a i.castSucc.succ) (a i.succ.succ) z := by
    intro i
    apply (TanukiC62.Comparator.comparator_exact _ _).mpr
    apply horder i.castSucc i.succ
    simp
  choose z hzs using hz
  have hcoupled : coefficientExact
      (fun s => TanukiC62.LocalB.mask (a s).val)
      (fun s => TanukiC62.LocalB.mask (b s).val) (fun s => mask (c s)) := h
  obtain ⟨flags,hflags,hsubsets⟩ := CoupledPacket.packet_extension a b _ hcoupled h0a
  exact ⟨a,b,c,z,flags,h,h0a,h0b,h0c,canonical_units a b c h0b h0c htail,
    hzs,hflags,hsubsets,(fun i => MonomialClauses.first_clauses a b c h i),
    (fun i => MonomialClauses.second_clauses a b c h i),
    (fun k => MonomialClauses.output_clauses a b c h k)⟩

#print axioms existence_sorted
#print axioms existence_masks
#print axioms canonical_units
#print axioms packet_preserves_solution
end
end TanukiT62.CanonicalSocle

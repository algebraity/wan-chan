import T_6_2.bilateral_socle_normalization.Existence
import T_6_2.tail_subspace_pair_clauses.Pairs

namespace TanukiT62.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

theorem existence_masks (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ a b c : Fin 13 → Fin 64,
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      a 0 = 32 ∧ b 0 = 1 ∧ c 0 = 32 ∧
      a 1 = 1 ∧ b 1 = 32 ∧ c 1 = 32 ∧
      (∀ s : Fin 12, (a s.succ).val.testBit 5 = false) ∧
      (∀ s : Fin 11, (b s.succ.succ).val.testBit 5 = false) ∧
      (∀ i j : Fin 12, i.val < j.val → (a i.succ).val ≤ (a j.succ).val) := by
  obtain ⟨us,vs,ws,hes,h0a,h0b,h0c,h1a,h1b,h1c,hatop,hbtop,horder⟩ := existence_sorted u v w he
  let a := fun s => chooseMask (us s)
  let b := fun s => chooseMask (vs s)
  let c := fun s => chooseMask (ws s)
  have ha : ∀ s, mask (a s) = us s := fun s => chooseMask_correct _
  have hb : ∀ s, mask (b s) = vs s := fun s => chooseMask_correct _
  have hc : ∀ s, mask (c s) = ws s := fun s => chooseMask_correct _
  refine ⟨a,b,c,?_,?_,?_,?_,?_,?_,?_,?_,?_,horder⟩
  · simpa only [ha,hb,hc] using hes
  · change chooseMask (us 0) = 32
    rw [h0a,chooseMask_mask]
  · change chooseMask (vs 0) = 1
    rw [h0b,chooseMask_mask]
  · change chooseMask (ws 0) = 32
    rw [h0c,chooseMask_mask]
  · change chooseMask (us 1) = 1
    rw [h1a,chooseMask_mask]
  · change chooseMask (vs 1) = 32
    rw [h1b,chooseMask_mask]
  · change chooseMask (ws 1) = 32
    rw [h1c,chooseMask_mask]
  · intro s
    apply (CanonicalSocle.top_zero_iff _).mp
    rw [ha]
    exact hatop s
  · intro s
    apply (CanonicalSocle.top_zero_iff _).mp
    rw [hb]
    exact hbtop s

def newUnits (a b c : Fin 13 → Fin 64) : Prop :=
  (a 1).val.testBit 0 = true ∧
    (∀ i : Fin 4, (a 1).val.testBit (i.val+1) = false) ∧
    (∀ i : Fin 6, (b 1).val.testBit i.val = decide (i = 5)) ∧
    (∀ i : Fin 6, (c 1).val.testBit i.val = decide (i = 5)) ∧
    ∀ s : Fin 11, (b s.succ.succ).val.testBit 5 = false

theorem canonical_units (a b c : Fin 13 → Fin 64)
    (ha : a 1 = 1) (hb : b 1 = 32) (hc : c 1 = 32)
    (ht : ∀ s : Fin 11, (b s.succ.succ).val.testBit 5 = false) : newUnits a b c := by
  have hlo : ∀ i : Fin 4, (1 : Nat).testBit (i.val+1) = false := by decide
  have h32 : ∀ i : Fin 6, (32 : Nat).testBit i.val = decide (i = 5) := by decide
  refine ⟨?_,?_,?_,?_,ht⟩
  · rw [ha]
    decide
  · rw [ha]
    exact hlo
  · rw [hb]
    exact h32
  · rw [hc]
    exact h32

/-- Every ordinary length13 formula has a new exact primary assignment satisfying
both socle terms, the28 new units and fresh extensions for all earlier auxiliaries.
All necessary count/exclusion/subspace packets are recomputed on that assignment. -/
theorem packet_preserves_solution (u v w : Fin 13 → Vec) (he : coefficientExact u v w) :
    ∃ (a b c : Fin 13 → Fin 64) (z : Fin 11 → TanukiC62.Comparator.Aux) (flags : Fin 12 → Bool),
      coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s)) ∧
      a 0 = 32 ∧ b 0 = 1 ∧ c 0 = 32 ∧
      a 1 = 1 ∧ b 1 = 32 ∧ c 1 = 32 ∧
      CanonicalSocle.newUnits a b c ∧ newUnits a b c ∧
      (∀ i : Fin 11, TanukiC62.Comparator.constraints
        (a i.castSucc.succ) (a i.succ.succ) (z i)) ∧
      (∀ i : Fin 12, CoupledClauses.flagClauses
        (CoupledClauses.lowWord (a i.succ)) (CoupledClauses.lowWord (b i.succ)) (flags i)) ∧
      SubsetCardinality.allSubsetClauses flags 5 ∧
      (∀ i : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits a i) (13-(6-i.val)+1)) ∧
      (∀ i : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits b i) (13-(6-i.val)+1)) ∧
      (∀ k : Fin 6, SubsetCardinality.allSubsetClauses (MonomialClauses.bits c k) (13-(k.val+1)+1)) ∧
      (∀ s m, KerA2Exclusions.differentWordClause (a s) (KerA2Exclusions.firstForbidden m) = true) ∧
      (∀ s m, KerA2Exclusions.differentWordClause (b s) (KerA2Exclusions.firstForbidden m) = true) ∧
      (∀ s m, KerA2Exclusions.differentWordClause (c s) (KerA2Exclusions.outputForbidden m) = true) ∧
      (∀ i j : Fin 12, i ≠ j →
        TailSubspacePairs.clause69 (a i.succ) (a j.succ) = true ∧
          ∀ e f : Bool, TailSubspacePairs.clause70 (a i.succ) (a j.succ) e f = true) := by
  obtain ⟨a,b,c,h,h0a,h0b,h0c,h1a,h1b,h1c,htail,hbtail,horder⟩ := existence_masks u v w he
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
  obtain ⟨hex1,hex2,hex3⟩ := KerA2Exclusions.packet_sound a b c h
  exact ⟨a,b,c,z,flags,h,h0a,h0b,h0c,h1a,h1b,h1c,
    CanonicalSocle.canonical_units a b c h0b h0c htail,
    canonical_units a b c h1a h1b h1c hbtail,hzs,hflags,hsubsets,
    (fun i => MonomialClauses.first_clauses a b c h i),
    (fun i => MonomialClauses.second_clauses a b c h i),
    (fun k => MonomialClauses.output_clauses a b c h k),hex1,hex2,hex3,
    TailSubspacePairs.packet_sound a b c h h0a htail⟩

#print axioms existence_masks
#print axioms canonical_units
#print axioms packet_preserves_solution
end
end TanukiT62.BilateralSocle

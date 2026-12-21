import sl3_F_2.flag_near5_exclusion18.EncodedSourceStep
import sl3_F_2.flag_near5_exclusion18.SourceEquationChain

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 4000000

def slotIndex (t : Fin 12) (i j : Fin 7) : Fin 588 :=
  ⟨49*t.val+7*i.val+j.val,by omega⟩

def originalProducts (a c : Fin 12 → Fin 7 → F2) : Fin 588 → F2 :=
  fun p => a ⟨p.val/49,by omega⟩ ⟨(p.val%49)/7,by omega⟩*
    c ⟨p.val/49,by omega⟩ ⟨p.val%7,by omega⟩

theorem originalProducts_slotIndex (a c : Fin 12 → Fin 7 → F2)
    (t : Fin 12) (i j : Fin 7) : originalProducts a c (slotIndex t i j)=a t i*c t j := by
  have ht : (49*t.val+7*i.val+j.val)/49=t.val := by omega
  have hi : ((49*t.val+7*i.val+j.val)%49)/7=i.val := by omega
  have hj : (49*t.val+7*i.val+j.val)%7=j.val := by omega
  simp only [originalProducts,slotIndex,ht,hi,hj]

structure SlotMinor where
  term : Fin 12
  row0 : Fin 7
  row1 : Fin 7
  col0 : Fin 7
  col1 : Fin 7

def SlotMinor.coordinate (m : SlotMinor) : Fin 4 → Fin 588 :=
  ![slotIndex m.term m.row0 m.col0,slotIndex m.term m.row0 m.col1,
    slotIndex m.term m.row1 m.col0,slotIndex m.term m.row1 m.col1]

/-- Literal masks read entries of the same original seven-by-seven slot
matrix, before every affine substitution and certificate round. -/
def matchesOriginalSlots (s : SourceMinorStep 588) (labels : Fin s.count → SlotMinor) : Prop :=
  ∀ m r,(s.readouts m r).mask=2^((labels m).coordinate r).val

instance (s : SourceMinorStep 588) (labels : Fin s.count → SlotMinor) :
    Decidable (matchesOriginalSlots s labels) := by
  unfold matchesOriginalSlots
  infer_instance

theorem original_slot_readout (a c : Fin 12 → Fin 7 → F2)
    (s : SourceMinorStep 588) (labels : Fin s.count → SlotMinor)
    (hm : matchesOriginalSlots s labels) (m : Fin s.count) (r : Fin 4) :
    vec 588 (s.readouts m r).mask ⬝ᵥ originalProducts a c=
      originalProducts a c ((labels m).coordinate r) := by
  rw [hm m r,vec_two_pow_single,single_dotProduct,one_mul]

/-- Rank-one ordinary products supply every bounded slot-minor premise.
Neither zero factors nor repeated full factors are removed. -/
theorem original_slot_minors (a c : Fin 12 → Fin 7 → F2)
    (s : SourceMinorStep 588) (labels : Fin s.count → SlotMinor)
    (hm : matchesOriginalSlots s labels) :
    ∀ m : Fin s.count,
      (vec 588 (s.readouts m 0).mask ⬝ᵥ originalProducts a c)*
        (vec 588 (s.readouts m 3).mask ⬝ᵥ originalProducts a c)+
      (vec 588 (s.readouts m 1).mask ⬝ᵥ originalProducts a c)*
        (vec 588 (s.readouts m 2).mask ⬝ᵥ originalProducts a c)=0 := by
  intro m
  rw [original_slot_readout a c s labels hm m 0,original_slot_readout a c s labels hm m 3,
    original_slot_readout a c s labels hm m 1,original_slot_readout a c s labels hm m 2]
  change originalProducts a c (slotIndex (labels m).term (labels m).row0 (labels m).col0)*
      originalProducts a c (slotIndex (labels m).term (labels m).row1 (labels m).col1)+
    originalProducts a c (slotIndex (labels m).term (labels m).row0 (labels m).col1)*
      originalProducts a c (slotIndex (labels m).term (labels m).row1 (labels m).col0)=0
  simp only [originalProducts_slotIndex]
  have he : (a (labels m).term (labels m).row0*c (labels m).term (labels m).col0)*
      (a (labels m).term (labels m).row1*c (labels m).term (labels m).col1)=
      (a (labels m).term (labels m).row0*c (labels m).term (labels m).col1)*
      (a (labels m).term (labels m).row1*c (labels m).term (labels m).col0) := by ring
  rw [he,F2.add_self]

theorem original_slot_step_consequence (a c : Fin 12 → Fin 7 → F2)
    (s : SourceMinorStep 588) (labels : Fin s.count → SlotMinor)
    (rows rhs : List ℕ) (hm : matchesOriginalSlots s labels)
    (hg : s.encodedGood rows rhs) (hsource : SourceHolds (originalProducts a c) rows rhs) :
    rowEquation (originalProducts a c) s.targetRow s.targetRhs :=
  s.sound rows rhs (s.good_of_encoded rows rhs hg) (originalProducts a c) hsource
    (original_slot_minors a c s labels hm)

theorem original_slot_chain_sound (a c : Fin 12 → Fin 7 → F2)
    (rows rhs : List ℕ) (steps : ℕ → SourceMinorStep 588)
    (labels : (i : ℕ) → Fin (steps i).count → SlotMinor)
    (hlen : rows.length=rhs.length) (N : ℕ)
    (hsource : SourceHolds (originalProducts a c) rows rhs)
    (hg : ∀ i,i<N → (steps i).encodedGood (sourcePrefix rows steps i) (rhsPrefix rhs steps i))
    (hm : ∀ i,i<N → matchesOriginalSlots (steps i) (labels i)) :
    SourceHolds (originalProducts a c) (sourcePrefix rows steps N) (rhsPrefix rhs steps N) :=
  source_chain_sound rows rhs steps hlen N (originalProducts a c) hsource
    (fun i hi => (steps i).good_of_encoded _ _ (hg i hi))
    (fun i hi => original_slot_minors a c (steps i) (labels i) (hm i hi))

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.originalProducts_slotIndex
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_slot_readout
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_slot_minors
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_slot_step_consequence
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_slot_chain_sound

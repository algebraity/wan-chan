import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.EncodedRows

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 6000000

def slotProfile (t₀ t : Fin 12) : ℕ := if t=t₀ then 1 else 0

theorem slotProfile_value (t₀ t : Fin 12) :
    vec 4 (slotProfile t₀ t) 0=if t=t₀ then 1 else 0 := by
  by_cases h : t=t₀ <;> simp [slotProfile,h,vec,bitF]

def scalarBit (v : F2) : ℕ := if v=0 then 0 else 1

theorem scalarBit_correct (v : F2) : bitF (scalarBit v) 0=v := by
  rcases F2.eq_zero_or_eq_one v with rfl | rfl <;> decide +kernel

def mappedFactor (a : Fin 12 → Fin 7 → F2) (U : Fin 12 → Fin 7 → ℕ)
    (t : Fin 12) : Fin 8 → F2 := ∑ j,a t j • vec 8 (U t j)

/-- This reads a physical full-coordinate entry after the displayed domain lift. -/
def physicalSlotMask (U V : Fin 12 → Fin 7 → ℕ) (t : Fin 12) (i k : Fin 8) : ℕ :=
  packedCoefficientRow (slotProfile t) U V 0 i k

theorem physical_slot_readout (a c : Fin 12 → Fin 7 → F2)
    (U V : Fin 12 → Fin 7 → ℕ) (t₀ : Fin 12) (i k : Fin 8) :
    vec 588 (physicalSlotMask U V t₀ i k) ⬝ᵥ originalProducts a c=
      mappedFactor a U t₀ i*mappedFactor c V t₀ k := by
  let q : Fin 12 → Fin 4 → F2 := fun t => vec 4 (slotProfile t₀ t)
  let af := mappedFactor a U
  let cf := mappedFactor c V
  let T : Tensor3 (Fin 4) (Fin 8) (Fin 8) :=
    fun h i k => ∑ t,q t h*(af t i*cf t k)
  let v := af t₀ i*cf t₀ k
  have hsum : T 0 i k=v := by
    change (∑ t,vec 4 (slotProfile t₀ t) 0*(af t i*cf t k))=v
    simp only [slotProfile_value]
    simp [v]
  have hrow : ∀ p : Fin 588,
      bitF (physicalSlotMask U V t₀ i k) p.val=
        coefficientValue q (fun t j => vec 8 (U t j))
          (fun t j => vec 8 (V t j)) 0 i k p :=
    fun p => packedCoefficientRow_correct (slotProfile t₀) U V 0 i k p
  have he := original_full_factor_coefficient_row q af cf T (by intro h i k;rfl)
    (fun t j => vec 8 (U t j)) (fun t j => vec 8 (V t j)) a c
    (by intro t;rfl) (by intro t;rfl) 0 i k
    (physicalSlotMask U V t₀ i k) (scalarBit v) hrow
    (by rw [scalarBit_correct,hsum])
  change vec 588 (physicalSlotMask U V t₀ i k) ⬝ᵥ originalProducts a c=
    bitF (scalarBit v) 0 at he
  rw [scalarBit_correct] at he
  exact he

structure PhysicalSlotMinor where
  term : Fin 12
  row0 : Fin 8
  row1 : Fin 8
  col0 : Fin 8
  col1 : Fin 8

def PhysicalSlotMinor.coordinates (m : PhysicalSlotMinor) : Fin 4 → Fin 8 × Fin 8 :=
  ![(m.row0,m.col0),(m.row0,m.col1),(m.row1,m.col0),(m.row1,m.col1)]

def matchesOriginalPhysicalSlots (U V : Fin 12 → Fin 7 → ℕ)
    (s : SourceMinorStep 588) (labels : Fin s.count → PhysicalSlotMinor) : Prop :=
  ∀ m r,(s.readouts m r).mask=physicalSlotMask U V (labels m).term
    ((labels m).coordinates r).1 ((labels m).coordinates r).2

instance (U V : Fin 12 → Fin 7 → ℕ) (s : SourceMinorStep 588)
    (labels : Fin s.count → PhysicalSlotMinor) :
    Decidable (matchesOriginalPhysicalSlots U V s labels) := by
  unfold matchesOriginalPhysicalSlots
  infer_instance

theorem physical_labeled_slot_readout (a c : Fin 12 → Fin 7 → F2)
    (U V : Fin 12 → Fin 7 → ℕ) (s : SourceMinorStep 588)
    (labels : Fin s.count → PhysicalSlotMinor)
    (hm : matchesOriginalPhysicalSlots U V s labels) (m : Fin s.count) (r : Fin 4) :
    vec 588 (s.readouts m r).mask ⬝ᵥ originalProducts a c=
      mappedFactor a U (labels m).term ((labels m).coordinates r).1*
        mappedFactor c V (labels m).term ((labels m).coordinates r).2 := by
  rw [hm m r]
  exact physical_slot_readout a c U V _ _ _

/-- Physical minors are taken after the full basis lift, while every equation
still acts on the unchanged original588 coefficient-product vector. -/
theorem physical_slot_minors (a c : Fin 12 → Fin 7 → F2)
    (U V : Fin 12 → Fin 7 → ℕ) (s : SourceMinorStep 588)
    (labels : Fin s.count → PhysicalSlotMinor)
    (hm : matchesOriginalPhysicalSlots U V s labels) :
    ∀ m : Fin s.count,
      (vec 588 (s.readouts m 0).mask ⬝ᵥ originalProducts a c)*
        (vec 588 (s.readouts m 3).mask ⬝ᵥ originalProducts a c)+
      (vec 588 (s.readouts m 1).mask ⬝ᵥ originalProducts a c)*
        (vec 588 (s.readouts m 2).mask ⬝ᵥ originalProducts a c)=0 := by
  intro m
  rw [physical_labeled_slot_readout a c U V s labels hm m 0,
    physical_labeled_slot_readout a c U V s labels hm m 3,
    physical_labeled_slot_readout a c U V s labels hm m 1,
    physical_labeled_slot_readout a c U V s labels hm m 2]
  change (mappedFactor a U (labels m).term (labels m).row0*
      mappedFactor c V (labels m).term (labels m).col0)*
    (mappedFactor a U (labels m).term (labels m).row1*
      mappedFactor c V (labels m).term (labels m).col1)+
    (mappedFactor a U (labels m).term (labels m).row0*
      mappedFactor c V (labels m).term (labels m).col1)*
    (mappedFactor a U (labels m).term (labels m).row1*
      mappedFactor c V (labels m).term (labels m).col0)=0
  have he : (mappedFactor a U (labels m).term (labels m).row0*
      mappedFactor c V (labels m).term (labels m).col0)*
    (mappedFactor a U (labels m).term (labels m).row1*
      mappedFactor c V (labels m).term (labels m).col1)=
    (mappedFactor a U (labels m).term (labels m).row0*
      mappedFactor c V (labels m).term (labels m).col1)*
    (mappedFactor a U (labels m).term (labels m).row1*
      mappedFactor c V (labels m).term (labels m).col0) := by ring
  rw [he,F2.add_self]

theorem physical_slot_step_consequence (a c : Fin 12 → Fin 7 → F2)
    (U V : Fin 12 → Fin 7 → ℕ) (s : SourceMinorStep 588)
    (labels : Fin s.count → PhysicalSlotMinor) (rows rhs : List ℕ)
    (hm : matchesOriginalPhysicalSlots U V s labels)
    (hg : s.encodedGood rows rhs) (hs : SourceHolds (originalProducts a c) rows rhs) :
    rowEquation (originalProducts a c) s.targetRow s.targetRhs :=
  s.sound rows rhs (s.good_of_encoded rows rhs hg) (originalProducts a c) hs
    (physical_slot_minors a c U V s labels hm)

theorem physical_slot_chain_sound (a c : Fin 12 → Fin 7 → F2)
    (U V : Fin 12 → Fin 7 → ℕ) (rows rhs : List ℕ)
    (steps : ℕ → SourceMinorStep 588)
    (labels : (i : ℕ) → Fin (steps i).count → PhysicalSlotMinor)
    (hlen : rows.length=rhs.length) (N : ℕ)
    (hs : SourceHolds (originalProducts a c) rows rhs)
    (hg : ∀ i,i<N → (steps i).encodedGood (sourcePrefix rows steps i) (rhsPrefix rhs steps i))
    (hm : ∀ i,i<N → matchesOriginalPhysicalSlots U V (steps i) (labels i)) :
    SourceHolds (originalProducts a c) (sourcePrefix rows steps N) (rhsPrefix rhs steps N) :=
  source_chain_sound rows rhs steps hlen N (originalProducts a c) hs
    (fun i hi => (steps i).good_of_encoded _ _ (hg i hi))
    (fun i hi => physical_slot_minors a c U V (steps i) (labels i) (hm i hi))

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.slotProfile_value
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.scalarBit_correct
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.physical_slot_readout
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.physical_labeled_slot_readout
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.physical_slot_minors
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.physical_slot_step_consequence
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.physical_slot_chain_sound

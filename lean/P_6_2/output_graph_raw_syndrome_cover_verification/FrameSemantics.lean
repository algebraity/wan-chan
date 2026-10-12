import P_6_2.output_graph_raw_syndrome_cover_verification.FrameFacts
import P_6_2.heavy_syndrome_shape_cover.CanonicalModels
import P_6_2.output_graph_raw_syndrome_cover_verification.CoordinateMaps

namespace TanukiP62.RawSyndromeCover
open BooleanField ThirteenSyndrome HeavyShapeCover CertificateData FrameFacts
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

structure FamilyFrameFields (family : Nat) : Prop where
  rank : (getRawFrame family).heavyRank=familyRank family
  triple : (getRawFrame family).tripleMask=if familyMarked family then 1 else 0
  mass : ∀ p : Point,(getRawFrame family).heavyMass[p.val]! =
    if Nat.testBit (familyHeavy family) p.val then
      (if familyMarked family && (p.val==1) then 3 else 2) else 0
  required : ∀ p : Point,Nat.testBit (getRawFrame family).requiredWord p.val=true ↔
    ∃ j : Fin 5,familyRank family≤j.val ∧ p.val=2^j.val
  excluded : ∀ p : Point,Nat.testBit (getRawFrame family).excludedWord p.val=true ↔
    Nat.testBit (familyHeavy family) p.val=true ∨
      ∃ a b : Point,a.val<b.val ∧ Nat.testBit (familyHeavy family) a.val=true ∧
        Nat.testBit (familyHeavy family) b.val=true ∧ p.val=a.val ^^^ b.val
  available : ∀ p : Point,Nat.testBit (getRawFrame family).availableWord p.val=true ↔
    p.val≠0 ∧ Nat.testBit (getRawFrame family).requiredWord p.val=false ∧
      Nat.testBit (getRawFrame family).excludedWord p.val=false
  singletonSum : (getRawFrame family).singletonCount+
    ((List.range 32).map (fun p => (getRawFrame family).heavyMass[p]!)).sum=13
  singletonCard : (getRawFrame family).singletonCount=
    countBits32 (getRawFrame family).requiredWord+(getRawFrame family).optionalCount
  expected : (getRawFrame family).expectedLength=
    (countBits32 (getRawFrame family).availableWord).choose (getRawFrame family).optionalCount

private theorem all_sound (n : Nat) (f : Nat → Bool) (h : boundedAll n f=true)
    (p : Nat) (hp : p<n) : f p=true := List.all_eq_true.mp h _ (List.mem_range.mpr hp)

private theorem any_sound (n : Nat) (f : Nat → Bool) :
    boundedAny n f=true ↔ ∃ p,p<n ∧ f p=true := by
  simp only [boundedAny,List.any_eq_true,List.mem_range]

/-- Each finite bit identity is lifted to its actual five-bit point meaning. -/
theorem family_frame_fields (family : Nat) (hf : family<14) : FamilyFrameFields family := by
  have h := frame_checked ⟨family,hf⟩
  have hh : (getRawFrame family).heavyRank=familyRank family ∧
      (getRawFrame family).tripleMask=(if familyMarked family then 1 else 0) ∧
      (getRawFrame family).heavyMass.size=32 ∧
      boundedAll 32 (fun p =>
        ((getRawFrame family).heavyMass[p]! == if Nat.testBit (familyHeavy family) p then
          (if familyMarked family && (p==1) then 3 else 2) else 0) &&
        (Nat.testBit (getRawFrame family).requiredWord p == boundedAny 5 (fun j =>
          decide (familyRank family≤j) && (p==2^j))) &&
        (Nat.testBit (getRawFrame family).excludedWord p ==
          (Nat.testBit (familyHeavy family) p || boundedAny 32 (fun a =>
            Nat.testBit (familyHeavy family) a && boundedAny 32 (fun b =>
              decide (a<b) && Nat.testBit (familyHeavy family) b && (p==a ^^^ b))))) &&
        (Nat.testBit (getRawFrame family).availableWord p ==
          ((p != 0) && !Nat.testBit (getRawFrame family).requiredWord p && !Nat.testBit (getRawFrame family).excludedWord p)))=true ∧
      (getRawFrame family).singletonCount+((List.range 32).map (fun p => (getRawFrame family).heavyMass[p]!)).sum=13 ∧
      (getRawFrame family).singletonCount=countBits32 (getRawFrame family).requiredWord+(getRawFrame family).optionalCount ∧
      (getRawFrame family).expectedLength=(countBits32 (getRawFrame family).availableWord).choose (getRawFrame family).optionalCount ∧
      (getRawFrame family).requiredWord<2^32 ∧ (getRawFrame family).excludedWord<2^32 ∧ (getRawFrame family).availableWord<2^32 := by
    simpa only [frameCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  obtain ⟨hr,ht,hs,hall,hsc,hc,he,_⟩ := hh
  have hp (p : Point) := all_sound 32 _ hall p.val p.isLt
  have hparts (p : Point) :
      (getRawFrame family).heavyMass[p.val]! =(if Nat.testBit (familyHeavy family) p.val then
        (if familyMarked family && (p.val==1) then 3 else 2) else 0) ∧
      Nat.testBit (getRawFrame family).requiredWord p.val=boundedAny 5 (fun j => decide (familyRank family≤j) && (p.val==2^j)) ∧
      Nat.testBit (getRawFrame family).excludedWord p.val=(Nat.testBit (familyHeavy family) p.val || boundedAny 32 (fun a =>
        Nat.testBit (familyHeavy family) a && boundedAny 32 (fun b => decide (a<b) && Nat.testBit (familyHeavy family) b && (p.val==a ^^^ b)))) ∧
      Nat.testBit (getRawFrame family).availableWord p.val=((p.val != 0) && !Nat.testBit (getRawFrame family).requiredWord p.val && !Nat.testBit (getRawFrame family).excludedWord p.val) := by
    simpa only [Bool.and_eq_true,beq_iff_eq,and_assoc] using hp p
  refine ⟨hr,ht,fun p => (hparts p).1,?_,?_,?_,hsc,hc,he⟩
  · intro p
    rw [(hparts p).2.1,any_sound]
    simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq]
    constructor
    · rintro ⟨j,hj,hr,he⟩
      exact ⟨⟨j,hj⟩,hr,he⟩
    · rintro ⟨j,hr,he⟩
      exact ⟨j.val,j.isLt,hr,he⟩
  · intro p
    rw [(hparts p).2.2.1,Bool.or_eq_true,any_sound]
    simp only [Bool.and_eq_true]
    constructor
    · rintro (hp | ⟨a,ha,hheavy,hex⟩)
      · exact Or.inl hp
      · obtain ⟨b,hb,hcond⟩ := (any_sound 32 _).mp hex
        have hh : a<b ∧ Nat.testBit (familyHeavy family) b=true ∧ p.val=a ^^^ b := by
          simpa only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc] using hcond
        exact Or.inr ⟨⟨a,ha⟩,⟨b,hb⟩,hh.1,hheavy,hh.2.1,hh.2.2⟩
    · rintro (hp | ⟨a,b,hab,ha,hb,he⟩)
      · exact Or.inl hp
      · refine Or.inr ⟨a.val,a.isLt,ha,?_⟩
        apply (any_sound 32 _).mpr
        exact ⟨b.val,b.isLt,by simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq,and_assoc];exact ⟨hab,hb,he⟩⟩
  · intro p
    rw [(hparts p).2.2.2]
    cases hr : Nat.testBit (getRawFrame family).requiredWord p.val <;>
      cases he : Nat.testBit (getRawFrame family).excludedWord p.val <;> simp [hr,he]

#print axioms family_frame_fields
end
end TanukiP62.RawSyndromeCover

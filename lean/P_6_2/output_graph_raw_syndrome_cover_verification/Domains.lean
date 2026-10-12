import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.heavy_syndrome_shape_cover.Coverage

namespace TanukiP62.RawSyndromeCover
open HeavyShapeCover
noncomputable section
set_option maxHeartbeats 0
set_option linter.constructorNameAsVariable false

theorem domain_check_sound (f : RawChoiceFrame) (w : Nat) (h : domainCheck f w=true) :
    w<2^32 ∧ pointSet f.requiredWord⊆pointSet w ∧
      pointSet w \ pointSet f.requiredWord⊆pointSet f.availableWord ∧
      (pointSet w).card=f.singletonCount := by
  classical
  have hb : w<2^32 ∧ w &&& f.requiredWord=f.requiredWord ∧
      (w &&& f.availableWord) ||| f.requiredWord=w ∧
      (pointList w).length=f.singletonCount := by
    simpa only [domainCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  refine ⟨hb.1,?_,?_,?_⟩
  · intro p hp
    have hp := (mem_pointSet _ _).mp hp
    have hh := congrArg (fun x => Nat.testBit x p.val) hb.2.1
    rw [Nat.testBit_and,hp,Bool.and_true] at hh
    exact (mem_pointSet _ _).mpr hh
  · intro p hp
    obtain ⟨hw,hr⟩ := Finset.mem_sdiff.mp hp
    have hw := (mem_pointSet _ _).mp hw
    have hr : Nat.testBit f.requiredWord p.val=false := by
      cases hh : Nat.testBit f.requiredWord p.val
      · rfl
      · exact False.elim (hr ((mem_pointSet _ _).mpr hh))
    have hh := congrArg (fun x => Nat.testBit x p.val) hb.2.2.1
    rw [Nat.testBit_or,Nat.testBit_and,hw,hr,Bool.true_and,Bool.or_false] at hh
    exact (mem_pointSet _ _).mpr hh
  · rw [← point_list_card,hb.2.2.2]

structure FrameDomain (f : RawChoiceFrame) : Prop where
  disjoint : Disjoint (pointSet f.requiredWord) (pointSet f.availableWord)
  cardinality : f.singletonCount=(pointSet f.requiredWord).card+f.optionalCount

theorem checked_domain_member (f : RawChoiceFrame) (hf : FrameDomain f) (w : Nat)
    (h : domainCheck f w=true) :
    pointSet w ∈ choiceDomain (pointSet f.requiredWord) (pointSet f.availableWord) f.optionalCount := by
  obtain ⟨_,hr,ha,hc⟩ := domain_check_sound f w h
  exact choice_domain_member _ _ _ _ hr ha (hc.trans hf.cardinality)

structure AcceptedFrame (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (N : Nat) (get : Fin N → RawChoiceRecord) : Prop where
  frame : FrameDomain f
  checked : ∀ i,recordCheck f targetCount target (get i)=true
  strict : StrictMono (fun i => (get i).singletonWord)
  cardinality : N=(pointSet f.availableWord).card.choose f.optionalCount

/-- Literal block checks, their adjacent boundaries and exact length certify
all raw choices through the generic finite-cardinality theorem. -/
theorem frame_exhaustive (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (N : Nat) (get : Fin N → RawChoiceRecord) (h : AcceptedFrame f targetCount target N get) :
    ∀ s ∈ choiceDomain (pointSet f.requiredWord) (pointSet f.availableWord) f.optionalCount,
      ∃ i,pointSet (get i).singletonWord=s := by
  classical
  have hd i : domainCheck f (get i).singletonWord=true := by
    have hh := h.checked i
    simp only [recordCheck,Bool.and_eq_true] at hh
    exact hh.1
  apply exhaustive_function _ N (fun i => pointSet (get i).singletonWord)
  · intro i j he
    apply h.strict.injective
    exact point_set_injective (domain_check_sound _ _ (hd i)).1 (domain_check_sound _ _ (hd j)).1 he
  · intro i
    exact checked_domain_member f h.frame _ (hd i)
  · rw [choice_domain_card _ _ _ h.frame.disjoint]
    exact h.cardinality

#print axioms domain_check_sound
#print axioms checked_domain_member
#print axioms frame_exhaustive
end
end TanukiP62.RawSyndromeCover

import P_6_2.output_graph_raw_syndrome_cover_verification.AdjacentListEvaluation

namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open CertificateData
set_option maxHeartbeats 0

theorem swap_transport_target_eq (f : RawChoiceFrame) (count : Nat)
    (t u : Nat → Nat) (h : ∀ i,i<count → t i=u i)
    (program : Nat → SwapProgram) (r : RawChoiceRecord) :
    swapTransportCheck f count t program r=swapTransportCheck f count u program r := by
  by_cases hi : r.targetIndex<count
  · simp only [swapTransportCheck,h r.targetIndex hi]
  · simp only [swapTransportCheck,hi,decide_false,Bool.and_false,Bool.false_and]

theorem swap_record_target_eq (f : RawChoiceFrame) (count : Nat)
    (t u : Nat → Nat) (h : ∀ i,i<count → t i=u i)
    (program : Nat → SwapProgram) (r : RawChoiceRecord) :
    swapRecordCheck f count t program r=swapRecordCheck f count u program r := by
  simp only [swapRecordCheck,swap_transport_target_eq f count t u h]

theorem adjacent_block_target_eq (f : RawChoiceFrame) (count : Nat)
    (t u : Nat → Nat) (h : ∀ i,i<count → t i=u i)
    (program : Nat → SwapProgram) (a : Array RawChoiceRecord) :
    adjacentBlockCheck f count t program a=adjacentBlockCheck f count u program a := by
  have he : swapRecordCheck f count t program=swapRecordCheck f count u program := by
    funext r
    exact swap_record_target_eq f count t u h program r
  simp only [adjacentBlockCheck,he]

theorem adjacent_block_target_sound (f : Nat) (hf : f<14)
    (target : Nat → Nat)
    (ht : ∀ i,i<targetLengths[f]! → target i=getNormalizedTarget f i)
    (a : Array RawChoiceRecord)
    (h : adjacentBlockCheck (getRawFrame f) targetLengths[f]! target (familyProgram f) a=true) :
    blockCheck (getRawFrame f) targetLengths[f]! (getNormalizedTarget f) a=true := by
  rw [adjacent_block_target_eq _ _ target (getNormalizedTarget f) ht] at h
  exact adjacent_block_sound f hf a h

#print axioms adjacent_block_target_eq
#print axioms adjacent_block_target_sound
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation

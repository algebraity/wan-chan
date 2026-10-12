import P_6_2.output_graph_raw_syndrome_cover_verification.WordSwapDataChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.Frames

namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open HeavyShapeCover CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def familyBindingCheck (f n : Nat) : Bool :=
  ((getRawFrame f).coordinateMaps.size==n) &&
  (List.range n).all (fun i => decide (getProgramIndex f i < 120) &&
    ((familyProgram f i).columns==(getRawFrame f).coordinateMaps[i]!))

theorem family_binding_at (f n : Nat) (h : familyBindingCheck f n=true)
    (i : Nat) (hi : i < (getRawFrame f).coordinateMaps.size) :
    getProgramIndex f i < 120 ∧
    (familyProgram f i).columns=(getRawFrame f).coordinateMaps[i]! := by
  have hh : (getRawFrame f).coordinateMaps.size=n ∧
      ∀ i ∈ List.range n,getProgramIndex f i < 120 ∧
        (familyProgram f i).columns=(getRawFrame f).coordinateMaps[i]! := by
    simpa only [familyBindingCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,List.all_eq_true] using h
  exact hh.2 i (List.mem_range.mpr (by omega))

def swapTransportCheck (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram) (r : RawChoiceRecord) : Bool :=
  decide (r.mapIndex < f.coordinateMaps.size) && decide (r.targetIndex < count) &&
    (evalWord (program r.mapIndex).steps r.singletonWord==target r.targetIndex)

def swapRecordCheck (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram) (r : RawChoiceRecord) : Bool :=
  domainCheck f r.singletonWord &&
    (if r.kind==0 then swapTransportCheck f count target program r
      else if r.kind==1 then tripleCheck f r
      else if r.kind==2 then trianglesCheck f r else false)

def swapBlockCheck (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram) (a : Array RawChoiceRecord) : Bool :=
  a.toList.all (swapRecordCheck f count target program) && strictBlockCheck a

theorem swap_transport_eq (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram)
    (h : ∀ i,i < f.coordinateMaps.size → ∀ w,
      evalWord (program i).steps w=imageWord f.coordinateMaps[i]! w)
    (r : RawChoiceRecord) : swapTransportCheck f count target program r=transportCheck f count target r := by
  by_cases hi : r.mapIndex < f.coordinateMaps.size
  · rw [swapTransportCheck,transportCheck,h r.mapIndex hi]
  · simp only [swapTransportCheck,transportCheck,hi,decide_false,Bool.false_and]

theorem swap_record_eq (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram)
    (h : ∀ i,i < f.coordinateMaps.size → ∀ w,
      evalWord (program i).steps w=imageWord f.coordinateMaps[i]! w)
    (r : RawChoiceRecord) : swapRecordCheck f count target program r=recordCheck f count target r := by
  simp only [swapRecordCheck,recordCheck,swap_transport_eq f count target program h]

theorem swap_block_eq (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram)
    (h : ∀ i,i < f.coordinateMaps.size → ∀ w,
      evalWord (program i).steps w=imageWord f.coordinateMaps[i]! w)
    (a : Array RawChoiceRecord) : swapBlockCheck f count target program a=blockCheck f count target a := by
  have he : swapRecordCheck f count target program=recordCheck f count target := by
    funext r
    exact swap_record_eq f count target program h r
  simp only [swapBlockCheck,blockCheck,he]

#print axioms family_binding_at
#print axioms swap_block_eq
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation

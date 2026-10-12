import P_6_2.output_graph_raw_syndrome_cover_verification.Checks

namespace TanukiP62.RawSyndromeCover
open HeavyShapeCover OutputGraphBranchCover.MaskSets
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def cachedImageWord (points : Array Nat) (w : Nat) : Nat :=
  childMask ((pointList w).map (fun p => points[p]!))

theorem cached_image_eq (columns points : Array Nat)
    (h : ∀ p,p<32 → points[p]! =rawAction columns p) (w : Nat) :
    cachedImageWord points w=imageWord columns w := by
  unfold cachedImageWord imageWord
  congr 1
  apply List.map_congr_left
  intro p hp
  exact h p (List.mem_range.mp (List.mem_filter.mp hp).1)

def cachedTransportCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (pointCache : Nat → Array Nat) (r : RawChoiceRecord) : Bool :=
  decide (r.mapIndex<f.coordinateMaps.size) && decide (r.targetIndex<targetCount) &&
    (cachedImageWord (pointCache r.mapIndex) r.singletonWord==target r.targetIndex)

def cachedRecordCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (pointCache : Nat → Array Nat) (r : RawChoiceRecord) : Bool :=
  domainCheck f r.singletonWord &&
    (if r.kind==0 then cachedTransportCheck f targetCount target pointCache r
      else if r.kind==1 then tripleCheck f r
      else if r.kind==2 then trianglesCheck f r else false)

theorem cached_transport_eq (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (pointCache : Nat → Array Nat)
    (h : ∀ i,i<f.coordinateMaps.size → ∀ p,p<32 → (pointCache i)[p]! =rawAction f.coordinateMaps[i]! p)
    (r : RawChoiceRecord) : cachedTransportCheck f targetCount target pointCache r=transportCheck f targetCount target r := by
  by_cases hi : r.mapIndex<f.coordinateMaps.size
  · rw [cachedTransportCheck,transportCheck,cached_image_eq _ _ (h r.mapIndex hi)]
  · simp only [cachedTransportCheck,transportCheck,hi,decide_false,Bool.false_and]

theorem cached_record_eq (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (pointCache : Nat → Array Nat)
    (h : ∀ i,i<f.coordinateMaps.size → ∀ p,p<32 → (pointCache i)[p]! =rawAction f.coordinateMaps[i]! p)
    (r : RawChoiceRecord) : cachedRecordCheck f targetCount target pointCache r=recordCheck f targetCount target r := by
  simp only [cachedRecordCheck,recordCheck,cached_transport_eq f targetCount target pointCache h]

#print axioms cached_image_eq
#print axioms cached_record_eq
end TanukiP62.RawSyndromeCover

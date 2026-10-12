import P_6_2.output_graph_raw_syndrome_cover_verification.Checks

namespace TanukiP62.RawSyndromeCover
open HeavyShapeCover
set_option maxHeartbeats 0

/-- A separately authenticated finite dispatcher avoids rebuilding the
whole coordinate-map array for each row. Its exact getter binding remains
an explicit premise of the generic soundness theorem. -/
def fastTransportCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (r : RawChoiceRecord) : Bool :=
  decide (r.mapIndex<f.coordinateMaps.size) && decide (r.targetIndex<targetCount) &&
    (imageWord (map r.mapIndex) r.singletonWord==target r.targetIndex)

def fastRecordCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (r : RawChoiceRecord) : Bool :=
  domainCheck f r.singletonWord &&
    (if r.kind==0 then fastTransportCheck f targetCount target map r
      else if r.kind==1 then tripleCheck f r
      else if r.kind==2 then trianglesCheck f r else false)

def fastBlockCheck (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (a : Array RawChoiceRecord) : Bool :=
  a.toList.all (fastRecordCheck f targetCount target map) && strictBlockCheck a

theorem fast_transport_sound (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (hm : ∀ i,i<f.coordinateMaps.size → map i=f.coordinateMaps[i]!)
    (r : RawChoiceRecord) (h : fastTransportCheck f targetCount target map r=true) :
    transportCheck f targetCount target r=true := by
  have hh : r.mapIndex<f.coordinateMaps.size ∧ r.targetIndex<targetCount ∧
      imageWord (map r.mapIndex) r.singletonWord=target r.targetIndex := by
    simpa only [fastTransportCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h
  have him := hh.2.2
  rw [hm r.mapIndex hh.1] at him
  simp only [transportCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq]
  exact ⟨⟨hh.1,hh.2.1⟩,him⟩

theorem fast_record_sound (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (hm : ∀ i,i<f.coordinateMaps.size → map i=f.coordinateMaps[i]!)
    (r : RawChoiceRecord) (h : fastRecordCheck f targetCount target map r=true) :
    recordCheck f targetCount target r=true := by
  have hh := h
  simp only [fastRecordCheck,Bool.and_eq_true] at hh
  by_cases hzero : r.kind==0
  · have ht : fastTransportCheck f targetCount target map r=true := by simpa [hzero] using hh.2
    have hc := fast_transport_sound f targetCount target map hm r ht
    simp [recordCheck,hzero,hh.1,hc]
  · simpa only [recordCheck,Bool.and_eq_true,fastRecordCheck,if_neg hzero] using h

theorem fast_block_records (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (map : Nat → Array Nat) (hm : ∀ i,i<f.coordinateMaps.size → map i=f.coordinateMaps[i]!)
    (a : Array RawChoiceRecord) (h : fastBlockCheck f targetCount target map a=true) :
    ∀ r ∈ a.toList,recordCheck f targetCount target r=true := by
  have hh := h
  simp only [fastBlockCheck,Bool.and_eq_true,List.all_eq_true] at hh
  intro r hr
  exact fast_record_sound _ _ _ _ hm r (hh.1 r hr)

#print axioms fast_record_sound
#print axioms fast_block_records
end TanukiP62.RawSyndromeCover

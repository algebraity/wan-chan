import P_6_2.heavy_syndrome_shape_cover.FiniteBlocks
import P_6_2.heavy_syndrome_shape_cover.Coverage

namespace TanukiP62.HeavyShapeCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem block_records_sound (marked : Bool) (k : Nat) (a : Array RawHeavyShapeRecord)
    (h : blockCheck marked k a=true) (i : Nat) (hi : i<a.size) :
    recordCheck marked k a[i]! =true := by
  have hh : a.toList.all (recordCheck marked k)=true ∧ strictBlockCheck marked a=true := by
    simpa only [blockCheck,Bool.and_eq_true] using h
  have hm : a[i]! ∈ a.toList := by
    rw [getElem!_pos a i hi]
    exact Array.getElem_mem_toList hi
  exact List.all_eq_true.mp hh.1 _ hm

theorem block_adjacent_sound (marked : Bool) (k : Nat) (a : Array RawHeavyShapeRecord)
    (h : blockCheck marked k a=true) (i : Nat) (hi : i+1<a.size) :
    recordKey marked a[i]! < recordKey marked a[i+1]! := by
  have hh : a.toList.all (recordCheck marked k)=true ∧ strictBlockCheck marked a=true := by
    simpa only [blockCheck,Bool.and_eq_true] using h
  have hmem : (a[i]!,i) ∈ a.toList.zipIdx := by
    apply List.mk_mem_zipIdx_iff_getElem?.mpr
    rw [Array.getElem?_toList]
    exact Array.getElem?_eq_some_getElem! a i (by omega)
  have hs := List.all_eq_true.mp hh.2 _ hmem
  change (if i+1<a.size then decide (recordKey marked a[i]!<recordKey marked a[i+1]!) else true)=true at hs
  rw [if_pos hi] at hs
  exact of_decide_eq_true hs

theorem accepted_frame_of_stream (marked : Bool) (k N : Nat)
    (blocks : Nat → Array RawHeavyShapeRecord)
    (h : FiniteCertificateBlocks.CheckedStream N blocks (recordCheck marked k) (recordKey marked))
    (hc : N=((31 : Nat).choose k)*(if marked then k else 1)) :
    AcceptedFrame marked k N (fun i => FiniteCertificateBlocks.get blocks i.val) := by
  refine ⟨?_,FiniteCertificateBlocks.get_strict _ _ _ _ h,hc⟩
  intro i
  exact FiniteCertificateBlocks.get_checked _ _ _ _ h i.val i.isLt

#print axioms block_records_sound
#print axioms block_adjacent_sound
#print axioms accepted_frame_of_stream
end TanukiP62.HeavyShapeCover

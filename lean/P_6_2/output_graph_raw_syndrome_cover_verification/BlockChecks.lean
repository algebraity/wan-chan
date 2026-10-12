import P_6_2.output_graph_raw_syndrome_cover_verification.Checks
import P_6_2.heavy_syndrome_shape_cover.FiniteBlocks

namespace TanukiP62.RawSyndromeCover
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem block_record_checked (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (a : Array RawChoiceRecord) (h : blockCheck f targetCount target a=true)
    (i : Nat) (hi : i<a.size) : recordCheck f targetCount target a[i]! =true := by
  have hh : a.toList.all (recordCheck f targetCount target)=true ∧ strictBlockCheck a=true :=
    by simpa only [blockCheck,Bool.and_eq_true] using h
  have hm : a[i]! ∈ a.toList := by
    rw [getElem!_pos a i hi]
    exact Array.getElem_mem_toList hi
  exact List.all_eq_true.mp hh.1 _ hm

theorem block_adjacent_checked (f : RawChoiceFrame) (targetCount : Nat) (target : Nat → Nat)
    (a : Array RawChoiceRecord) (h : blockCheck f targetCount target a=true)
    (i : Nat) (hi : i+1<a.size) : a[i]!.singletonWord<a[i+1]!.singletonWord := by
  have hh : a.toList.all (recordCheck f targetCount target)=true ∧ strictBlockCheck a=true :=
    by simpa only [blockCheck,Bool.and_eq_true] using h
  have hbound : i<a.size := by omega
  have hm : (a[i]!,i) ∈ a.toList.zipIdx := by
    apply List.mk_mem_zipIdx_iff_getElem?.mpr
    apply List.getElem?_eq_some_iff.mpr
    exact ⟨by simpa using hbound,by simp [getElem!_pos a i hbound]⟩
  have hx := List.all_eq_true.mp hh.2 _ hm
  simpa only [if_pos hi,decide_eq_true_eq] using hx

#print axioms block_record_checked
#print axioms block_adjacent_checked
end TanukiP62.RawSyndromeCover

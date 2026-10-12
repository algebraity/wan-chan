import P_6_2.output_graph_raw_syndrome_cover_verification.WordSwapAccepted

namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def adjacentListCheck : List RawChoiceRecord → Bool
  | [] => true
  | [_] => true
  | a :: b :: xs => decide (a.singletonWord < b.singletonWord) && adjacentListCheck (b :: xs)

theorem adjacent_list_at (xs : List RawChoiceRecord) (h : adjacentListCheck xs=true)
    (i : Nat) (hi : i+1<xs.length) : xs[i]!.singletonWord<xs[i+1]!.singletonWord := by
  induction xs generalizing i with
  | nil => simp at hi
  | cons a xs ih =>
    cases xs with
    | nil => simp at hi
    | cons b xs =>
      have hh : a.singletonWord<b.singletonWord ∧ adjacentListCheck (b::xs)=true := by
        simpa only [adjacentListCheck,Bool.and_eq_true,decide_eq_true_eq] using h
      cases i with
      | zero => simpa using hh.1
      | succ i =>
        have hi' : i+1<(b::xs).length := by simpa using hi
        simpa using ih hh.2 i hi'

theorem adjacent_array_sound (a : Array RawChoiceRecord) (h : adjacentListCheck a.toList=true) :
    strictBlockCheck a=true := by
  apply List.all_eq_true.mpr
  intro t ht
  rcases t with ⟨r,i⟩
  have hget : a.toList[i]?=some r := List.mk_mem_zipIdx_iff_getElem?.mp ht
  obtain ⟨hi,he⟩ := List.getElem?_eq_some_iff.mp hget
  have hib : i<a.size := by simpa using hi
  have hr : r=a[i]! := by
    rw [getElem!_pos a i hib]
    simpa using he.symm
  by_cases hn : i+1<a.size
  · have hc := adjacent_list_at a.toList h i (by simpa using hn)
    simpa only [if_pos hn,hr,Array.getElem!_toList,decide_eq_true_eq] using hc
  · simp only [if_neg hn]

def adjacentBlockCheck (f : RawChoiceFrame) (count : Nat) (target : Nat → Nat)
    (program : Nat → SwapProgram) (a : Array RawChoiceRecord) : Bool :=
  a.toList.all (swapRecordCheck f count target program) && adjacentListCheck a.toList

theorem adjacent_block_sound (f : Nat) (hf : f<14) (a : Array RawChoiceRecord)
    (h : adjacentBlockCheck (getRawFrame f) targetLengths[f]! (getNormalizedTarget f)
      (familyProgram f) a=true) :
    blockCheck (getRawFrame f) targetLengths[f]! (getNormalizedTarget f) a=true := by
  have hh : a.toList.all (swapRecordCheck (getRawFrame f) targetLengths[f]!
      (getNormalizedTarget f) (familyProgram f))=true ∧ adjacentListCheck a.toList=true := by
    simpa only [adjacentBlockCheck,Bool.and_eq_true] using h
  rw [← family_swap_block_eq f hf a]
  simpa only [swapBlockCheck,Bool.and_eq_true] using
    And.intro hh.1 (adjacent_array_sound a hh.2)

#print axioms adjacent_list_at
#print axioms adjacent_array_sound
#print axioms adjacent_block_sound
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation

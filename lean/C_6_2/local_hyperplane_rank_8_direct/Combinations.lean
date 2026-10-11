import C_6_2.local_hyperplane_rank_8_direct.Data

namespace TanukiC62.HyperplaneCertificate
open HyperplaneCertificate
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

-- These definitions preserve the original finite certificate interface.
def selectedEquations (c : Fin 904) (t : Fin 8) : List Nat :=
  ((List.finRange 20).filter (fun e => (combination c t).testBit e.val)).map (equationMask c)

def targetEntry (t : Fin 8) : Fin 16 := ⟨4*(t.val/2)+(t.val%2+2), by omega⟩

abbrev CaseRow := Nat × Nat × List Nat × List Nat × List Nat

def rowSelectedEquations (d : CaseRow) (t : Fin 8) : List Nat :=
  ((List.finRange 20).filter
    (fun e => (((d.2.2.2.1)[t.val]?).getD 0).testBit e.val)).map
      (fun e => ((d.2.2.2.2)[e.val]?).getD 0)

def rowValid (d : CaseRow) : Bool :=
  decide (∀ t : Fin 8,
    (rowSelectedEquations d t).foldl Nat.xor 0 = 2^(targetEntry t).val)

theorem case_length : caseData.length = 904 := by decide +kernel

theorem record_mem (c : Fin 904) : record c ∈ caseData := by
  have hc : c.val < caseData.length := by rw [case_length]; exact c.isLt
  unfold record
  rw [List.getElem?_eq_getElem hc]
  simp only [Option.getD_some]
  exact List.getElem_mem hc

theorem selected_record (c : Fin 904) (t : Fin 8) :
    selectedEquations c t = rowSelectedEquations (record c) t := rfl

theorem combinations_of_rows (h : caseData.all rowValid = true) :
    ∀ (c : Fin 904) (t : Fin 8),
      (selectedEquations c t).foldl Nat.xor 0 = 2^(targetEntry t).val := by
  intro c t
  have hv := List.all_eq_true.mp h (record c) (record_mem c)
  have ht : ∀ t : Fin 8,
      (rowSelectedEquations (record c) t).foldl Nat.xor 0 = 2^(targetEntry t).val :=
    of_decide_eq_true hv
  rw [selected_record]
  exact ht t

-- A single traversal checks each stored tuple once, with all eight selectors.
theorem rows_checked : caseData.all rowValid = true := by decide +kernel

theorem combinations_checked : ∀ (c : Fin 904) (t : Fin 8),
    (selectedEquations c t).foldl Nat.xor 0 = 2^(targetEntry t).val :=
  combinations_of_rows rows_checked

#print axioms selected_record
#print axioms combinations_of_rows
#print axioms rows_checked
#print axioms combinations_checked
end
end TanukiC62.HyperplaneCertificate

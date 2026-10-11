import C_6_2.local_hyperplane_rank_8_direct.Data

open scoped BigOperators
namespace TanukiC62.HyperplaneLeftRelations
open LocalGeneric LocalB HyperplaneCertificate
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def truth (b : Bool) : Nat := if b then 1 else 0

theorem truth_product (a b c : Bool) :
    (truth (a && b && c) : F2) =
      (if a then 1 else 0 : F2) *
      (if b then 1 else 0 : F2) *
      (if c then 1 else 0 : F2) := by
  cases a <;> cases b <;> cases c <;> simp [truth]

def leftCount (c : Fin 904) (q : Fin 5) (s : Fin 7) : Nat :=
  ∑ z : Fin 12, truth
    ((leftMask c q).testBit z.val &&
      (firstMask (casePattern c) s).val.testBit (z.val / 4) &&
      (outputMask (casePattern c) (caseFree c) s).testBit (z.val % 4))

theorem count_bridge (c : Fin 904) (q : Fin 5) (s : Fin 7) :
    (leftCount c q s : F2) =
      ∑ z : Fin 12, relation c q z * stacked (casePattern c) (caseFree c) z s := by
  unfold leftCount
  rw [Nat.cast_sum]
  apply Finset.sum_congr rfl
  intro z _
  simpa [relation, stacked, output, mask, mul_assoc] using
    truth_product ((leftMask c q).testBit z.val)
      ((firstMask (casePattern c) s).val.testBit (z.val / 4))
      ((outputMask (casePattern c) (caseFree c) s).testBit (z.val % 4))

theorem even_cast_zero (n : Nat) (h : n % 2 = 0) : (n : F2) = 0 := by
  rw [← ZMod.natCast_mod n 2, h]
  simp

theorem relations_of_parity
    (h : ∀ (c : Fin 904) (q : Fin 5) (s : Fin 7), leftCount c q s % 2 = 0) :
    ∀ (c : Fin 904) (q : Fin 5) (s : Fin 7),
      (∑ z : Fin 12, relation c q z * stacked (casePattern c) (caseFree c) z s) = 0 := by
  intro c q s
  rw [← count_bridge]
  exact even_cast_zero _ (h c q s)

abbrev CertificateRow := Nat × Nat × List Nat × List Nat × List Nat

def rowLeftCount (d : CertificateRow) (q : Fin 5) (s : Fin 7) : Nat :=
  let p : Fin 7 := ⟨d.1 % 7, Nat.mod_lt _ (by decide)⟩
  let f : Fin 4096 := ⟨d.2.1 % 4096, Nat.mod_lt _ (by decide)⟩
  ∑ z : Fin 12, truth
    ((((d.2.2.1)[q.val]?).getD 0).testBit z.val &&
      (firstMask p s).val.testBit (z.val / 4) &&
      (outputMask p f s).testBit (z.val % 4))

def rowValid (d : CertificateRow) : Bool :=
  decide (∀ (q : Fin 5) (s : Fin 7), rowLeftCount d q s % 2 = 0)

theorem case_length : caseData.length = 904 := by decide +kernel

theorem record_mem (c : Fin 904) : record c ∈ caseData := by
  have hc : c.val < caseData.length := by rw [case_length]; exact c.isLt
  unfold record
  rw [List.getElem?_eq_getElem hc]
  simp only [Option.getD_some]
  exact List.getElem_mem hc

theorem leftCount_record (c : Fin 904) (q : Fin 5) (s : Fin 7) :
    leftCount c q s = rowLeftCount (record c) q s := rfl

theorem parity_of_rows (h : caseData.all rowValid = true) :
    ∀ (c : Fin 904) (q : Fin 5) (s : Fin 7), leftCount c q s % 2 = 0 := by
  intro c q s
  have hv := List.all_eq_true.mp h (record c) (record_mem c)
  have hp : ∀ (q : Fin 5) (s : Fin 7), rowLeftCount (record c) q s % 2 = 0 :=
    of_decide_eq_true hv
  rw [leftCount_record]
  exact hp q s

-- Traverse each certificate row once, avoiding repeated large-list indexing.
theorem rows_checked : caseData.all rowValid = true := by decide +kernel

theorem left_relations : ∀ (c : Fin 904) (q : Fin 5) (s : Fin 7),
    (∑ z : Fin 12, relation c q z * stacked (casePattern c) (caseFree c) z s) = 0 :=
  relations_of_parity (parity_of_rows rows_checked)

#print axioms count_bridge
#print axioms parity_of_rows
#print axioms rows_checked
#print axioms left_relations
end
end TanukiC62.HyperplaneLeftRelations

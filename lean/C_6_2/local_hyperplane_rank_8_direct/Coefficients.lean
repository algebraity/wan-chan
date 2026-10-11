import C_6_2.local_hyperplane_rank_8_direct.CoefficientChecks

/-!
The finite relation checks traverse each certificate record once.
The 156 distinct actual-field coefficient identities are checked in ten
separate kernel declarations, with exact membership bridges to caseData.
-/
open scoped BigOperators
namespace TanukiC62.HyperplaneCoefficients
open HyperplaneCertificate LocalGeneric LocalB
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

theorem record_mem (c : Fin 904) : record c ∈ caseData := by
  have hc : c.val < caseData.length := by rw [case_length]; exact c.isLt
  have hs : caseData[c.val]? = some (record c) := by
    unfold record
    rw [List.getElem?_eq_getElem hc]
    rfl
  exact List.mem_of_getElem? hs

theorem group_mem (c : Fin 904) (q : Fin 5) : group (record c) q ∈ qRows := by
  have hrow : caseRowBool (record c) = true :=
    (List.all_eq_true.mp case_rows_checked) (record c) (record_mem c)
  have hg : qRows.contains (group (record c) q) = true :=
    (List.all_eq_true.mp hrow) q (by simp)
  exact List.contains_iff_mem.mp hg

theorem actual_of_mem (d : QRow) (hd : d ∈ qRows) : actualRow d := by
  have h : actualRowBool d = true := (List.all_eq_true.mp actual_rows_checked) d hd
  exact of_decide_eq_true h

theorem group_equation (d : CaseRow) (q : Fin 5) (j : Fin 4) :
    ((group d q).2[j.val]?).getD 0 =
      ((d.2.2.2.2)[4*q.val+j.val]?).getD 0 := by
  change ((List.ofFn (fun i : Fin 4 =>
    ((d.2.2.2.2)[4*q.val+i.val]?).getD 0))[j.val]?).getD 0 = _
  simp only [List.getElem?_ofFn, dif_pos j.isLt, Option.getD_some]

/-- Exact unchanged production signature, extracted symbolically from the two
row traversals. No caseData indexing occurs in either finite field check. -/
theorem coefficients_checked : ∀ (c : Fin 904) (e : Fin 20) (r s : Fin 4),
    coeff c e r s = equationBit c e r s := by
  intro c e r s
  let q : Fin 5 := ⟨e.val/4, by omega⟩
  let j : Fin 4 := ⟨e.val%4, Nat.mod_lt _ (by decide)⟩
  have h := actual_of_mem (group (record c) q) (group_mem c q) j r s
  have he : 4*q.val+j.val = e.val := by dsimp [q, j]; omega
  rw [group_equation, he] at h
  simpa only [group, coeff, relation, leftMask, equationBit, equationMask,
    q, j] using h

#print axioms coefficients_checked
end
end TanukiC62.HyperplaneCoefficients

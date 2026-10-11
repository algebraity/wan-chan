import C_6_2.local_hyperplane_rank_8_direct.CoefficientData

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

theorem actual_checked_0 : qRows0.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_0

theorem actual_checked_1 : qRows1.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_1

theorem actual_checked_2 : qRows2.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_2

theorem actual_checked_3 : qRows3.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_3

theorem actual_checked_4 : qRows4.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_4

theorem actual_checked_5 : qRows5.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_5

theorem actual_checked_6 : qRows6.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_6

theorem actual_checked_7 : qRows7.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_7

theorem actual_checked_8 : qRows8.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_8

theorem actual_checked_9 : qRows9.all actualRowBool = true := by decide +kernel
#print axioms actual_checked_9

theorem actual_rows_checked : qRows.all actualRowBool = true := by
  simp only [qRows, List.all_append,
    actual_checked_0, actual_checked_1, actual_checked_2, actual_checked_3, actual_checked_4, actual_checked_5, actual_checked_6, actual_checked_7, actual_checked_8, actual_checked_9, Bool.true_and]

/-- Integer/list checks only: one traversal of all actual production records. -/
theorem case_rows_checked : caseData.all caseRowBool = true := by decide +kernel
#print axioms case_rows_checked

theorem case_length : caseData.length = 904 := by decide +kernel

end
end TanukiC62.HyperplaneCoefficients

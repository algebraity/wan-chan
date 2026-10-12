import P_6_2.output_graph_raw_syndrome_cover_verification.NormalizedTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.WordSwapBindings
import Mathlib.Tactic.IntervalCases
namespace TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation
open HeavyShapeCover CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def familyMapCount (f : Nat) : Nat := (#[120,24,12,12,24,12,120,24,6,24,6,4,6,4] : Array Nat)[f]!
theorem family00_binding_checked : familyBindingCheck 0 120=true := by decide +kernel
#print axioms family00_binding_checked
theorem family01_binding_checked : familyBindingCheck 1 24=true := by decide +kernel
#print axioms family01_binding_checked
theorem family02_binding_checked : familyBindingCheck 2 12=true := by decide +kernel
#print axioms family02_binding_checked
theorem family03_binding_checked : familyBindingCheck 3 12=true := by decide +kernel
#print axioms family03_binding_checked
theorem family04_binding_checked : familyBindingCheck 4 24=true := by decide +kernel
#print axioms family04_binding_checked
theorem family05_binding_checked : familyBindingCheck 5 12=true := by decide +kernel
#print axioms family05_binding_checked
theorem family06_binding_checked : familyBindingCheck 6 120=true := by decide +kernel
#print axioms family06_binding_checked
theorem family07_binding_checked : familyBindingCheck 7 24=true := by decide +kernel
#print axioms family07_binding_checked
theorem family08_binding_checked : familyBindingCheck 8 6=true := by decide +kernel
#print axioms family08_binding_checked
theorem family09_binding_checked : familyBindingCheck 9 24=true := by decide +kernel
#print axioms family09_binding_checked
theorem family10_binding_checked : familyBindingCheck 10 6=true := by decide +kernel
#print axioms family10_binding_checked
theorem family11_binding_checked : familyBindingCheck 11 4=true := by decide +kernel
#print axioms family11_binding_checked
theorem family12_binding_checked : familyBindingCheck 12 6=true := by decide +kernel
#print axioms family12_binding_checked
theorem family13_binding_checked : familyBindingCheck 13 4=true := by decide +kernel
#print axioms family13_binding_checked
theorem family_binding_all (f : Nat) (hf : f < 14) : familyBindingCheck f (familyMapCount f)=true := by
  interval_cases f
  · exact family00_binding_checked
  · exact family01_binding_checked
  · exact family02_binding_checked
  · exact family03_binding_checked
  · exact family04_binding_checked
  · exact family05_binding_checked
  · exact family06_binding_checked
  · exact family07_binding_checked
  · exact family08_binding_checked
  · exact family09_binding_checked
  · exact family10_binding_checked
  · exact family11_binding_checked
  · exact family12_binding_checked
  · exact family13_binding_checked
theorem family_program_image (f : Nat) (hf : f < 14) (i : Nat)
    (hi : i < (getRawFrame f).coordinateMaps.size) (w : Nat) :
    evalWord (familyProgram f i).steps w=imageWord (getRawFrame f).coordinateMaps[i]! w := by
  have h := family_binding_at f (familyMapCount f) (family_binding_all f hf) i hi
  have he := program_getter_image (getProgramIndex f i) h.1 w
  change evalWord (familyProgram f i).steps w=imageWord (familyProgram f i).columns w at he
  rw [h.2] at he
  exact he

theorem family_swap_block_eq (f : Nat) (hf : f < 14) (a : Array RawChoiceRecord) :
    swapBlockCheck (getRawFrame f) targetLengths[f]! (getNormalizedTarget f)
      (familyProgram f) a=blockCheck (getRawFrame f) targetLengths[f]! (getNormalizedTarget f) a :=
  swap_block_eq _ _ _ _ (family_program_image f hf) a

#print axioms family_program_image
#print axioms family_swap_block_eq
end TanukiP62.RawSyndromeCover.CoordinateSwapEvaluation

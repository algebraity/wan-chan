import P_6_2.prefix_refined_output_code_obstruction.CodeAddressDataTypes
import P_6_2.prefix_refined_output_code_obstruction.RepresentativeDataTypes
import Mathlib.Data.List.FinRange

namespace TanukiP62.OutputGraphObstruction
set_option maxHeartbeats 0

def codeAddressCheck (a : RawCodeAddress) (r : RawRepresentativeCode) : Bool :=
  (a.familyIndex==r.familyIndex) && (a.normalizedIndex==r.normalizedIndex) &&
    (a.singletonWord==r.singletonWord)

theorem code_address_check_sound (a : RawCodeAddress) (r : RawRepresentativeCode)
    (h : codeAddressCheck a r=true) :
    a.familyIndex=r.familyIndex ∧ a.normalizedIndex=r.normalizedIndex ∧ a.singletonWord=r.singletonWord := by
  simpa only [codeAddressCheck,Bool.and_eq_true,beq_iff_eq,and_assoc] using h

theorem range_check_at (N : Nat) (check : Nat → Bool)
    (h : (List.range N).all check=true) (i : Nat) (hi : i < N) : check i=true :=
  List.all_eq_true.mp h i (List.mem_range.mpr hi)

#print axioms code_address_check_sound
#print axioms range_check_at
end TanukiP62.OutputGraphObstruction

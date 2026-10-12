import P_6_2.prefix_refined_output_code_obstruction.RepresentativePayload
import P_6_2.output_graph_raw_syndrome_cover_verification.Checks

namespace TanukiP62.OutputCodeObstruction
open OutputGraphObstruction
set_option maxHeartbeats 0

/-- The family-local normalized target and the actual thirteen columns are
bound separately from matrix and weight acceptance. The global case address
must also equal the row's actual position in the representative stream. -/
def representativeAddressCheck (expectedCase : Nat) (frame : RawSyndromeCover.RawChoiceFrame)
    (targetCount : Nat) (target : Nat → Nat) (r : RawRepresentativeCode) : Bool :=
  (r.caseIndex==expectedCase) && decide (r.normalizedIndex<targetCount) &&
    (r.singletonWord==target r.normalizedIndex) &&
    (r.syndromeColumns==(RawSyndromeCover.literalColumns frame r.singletonWord).toArray)

theorem representative_address_sound (expectedCase : Nat) (frame : RawSyndromeCover.RawChoiceFrame)
    (targetCount : Nat) (target : Nat → Nat) (r : RawRepresentativeCode)
    (h : representativeAddressCheck expectedCase frame targetCount target r=true) :
    r.caseIndex=expectedCase ∧ r.normalizedIndex<targetCount ∧ r.singletonWord=target r.normalizedIndex ∧
      r.syndromeColumns=(RawSyndromeCover.literalColumns frame r.singletonWord).toArray := by
  simpa only [representativeAddressCheck,Bool.and_eq_true,beq_iff_eq,decide_eq_true_eq,and_assoc] using h

#print axioms representative_address_sound
end TanukiP62.OutputCodeObstruction

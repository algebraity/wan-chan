import P_6_2.output_graph_branch_cover_verification.DirectForwardDataTypes
import P_6_2.output_graph_branch_cover_verification.DirectInverseDataTypes
import P_6_2.prefix_refined_output_code_obstruction.CodeAddressDataTypes
import P_6_2.output_graph_raw_syndrome_cover_verification.CoordinateMaps

namespace TanukiP62.OutputGraphBranchCover
open HeavyShapeCover RawSyndromeCover OutputGraphVerification OutputGraphObstruction
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- An actual global vertex address and two-sided GL5 witness carry its
singleton set to the actual selected representative address. -/
def directTransportCheck (family vertex : Nat) (f : RawChoiceFrame) (sourceWord : Nat)
    (r : RawDirectTransport) (inverse : RawDirectTransportInverse) (target : RawCodeAddress) : Bool :=
  decide (family<14) && decide (sourceWord<2^32) && decide (r.representative<2431) &&
    (inverse.normalizedIndex==vertex) && (target.familyIndex==family) &&
    decide (target.singletonWord<2^32) &&
    columnsCheck r.columns && columnsCheck inverse.columns &&
    inverseCheck r.columns inverse.columns && inverseCheck inverse.columns r.columns &&
    (List.ofFn fun p : Point => f.heavyMass[rawAction r.columns p.val]! == f.heavyMass[p.val]!).all id &&
    (rawAction r.columns f.tripleMask==f.tripleMask) &&
    (imageWord r.columns sourceWord==target.singletonWord)

#print axioms directTransportCheck
end TanukiP62.OutputGraphBranchCover

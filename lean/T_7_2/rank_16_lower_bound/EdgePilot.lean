import T_7_2.rank_16_lower_bound.Data
import T_7_2.rank_16_lower_bound.NumericNodes
import T_7_2.rank_16_lower_bound.EdgeCoordinatesPart000
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem edge004_000_equations : EdgeEquations (decodedNode node004) (decodedNode node002) map000 ⟨0, by decide⟩ edgeCoordinates004_000 := by unfold EdgeEquations; decide
#print axioms edge004_000_equations
theorem edge004_001_equations : EdgeEquations (decodedNode node004) (decodedNode node001) map000 ⟨1, by decide⟩ edgeCoordinates004_001 := by unfold EdgeEquations; decide
#print axioms edge004_001_equations
end TanukiT72.InternalRank16

import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.Reduction
import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.Transports
import sl3_F_2.flag_middle_ten_rep5_mode_reduction18.Products
namespace Sl3Rank.BinaryMinor.Rep5
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

/-- Complete actual case5 exclusion. Every full opposite factor is retained;
no catalogue, line choice, matrix rank, or minor equation is a hypothesis. -/
theorem actual_rep5_impossible (C : CompletionAt 5) : False := by
 obtain ⟨i,j,hi,hj⟩ := actual_retained_memberships C
 by_cases h : (pairMask i j).val<583
 · exact ordinary_negative_pair_impossible C.E C.restriction C.prescribed i j hi hj h
 · have hp : (pairMask i j).val=583 := by have := (pairMask i j).isLt;omega
   have he : C.E.eval=smallTarget := by rw [smallTarget_eq];exact C.restriction
   obtain ⟨k,F,hF,hq,hb,hc⟩ := ordinary_positive_pullback C.E he C.prescribed i j hi hj hp
   exact ordinary_product_impossible k F hF hq hb hc
end Sl3Rank.BinaryMinor.Rep5
#print axioms Sl3Rank.BinaryMinor.Rep5.actual_rep5_impossible

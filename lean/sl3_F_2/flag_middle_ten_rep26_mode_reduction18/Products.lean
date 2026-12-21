import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain00Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain01Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain02Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain03Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain04Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain05Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain06Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain07Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain08Main
import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.Chain09Main
namespace Sl3Rank.BinaryMinor.Rep26
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000
theorem ordinary_product_impossible (k : Fin 10)
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
 (he : E.eval=literalTarget196) (hq : ∀ t,E.a t=vec 4 (firstCodes 26 t).val)
 (hu : ∀ t,E.b t∈spanL 7 (canonicalU k t))
 (hv : ∀ t,E.c t∈spanL 7 (canonicalV k t)) : False := by
 fin_cases k
 · exact Rep26Chain00.ordinary_impossible E he hq hu hv
 · exact Rep26Chain01.ordinary_impossible E he hq hu hv
 · exact Rep26Chain02.ordinary_impossible E he hq hu hv
 · exact Rep26Chain03.ordinary_impossible E he hq hu hv
 · exact Rep26Chain04.ordinary_impossible E he hq hu hv
 · exact Rep26Chain05.ordinary_impossible E he hq hu hv
 · exact Rep26Chain06.ordinary_impossible E he hq hu hv
 · exact Rep26Chain07.ordinary_impossible E he hq hu hv
 · exact Rep26Chain08.ordinary_impossible E he hq hu hv
 · exact Rep26Chain09.ordinary_impossible E he hq hu hv
end Sl3Rank.BinaryMinor.Rep26
#print axioms Sl3Rank.BinaryMinor.Rep26.ordinary_product_impossible

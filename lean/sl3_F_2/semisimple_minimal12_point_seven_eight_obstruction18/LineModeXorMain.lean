import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup00
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup01
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup02
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup03
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup04
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup05
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup06
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup07
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup08
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup09
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup10
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LineModeXorGroup11

namespace Sl3Rank.Sl3.Sem12SevenEightLineModes
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem all5670_mode_row_consequences (n : Fin 5670) : ModeRowConsequences n := by
  have hq : n.val/512≤11 := by omega
  interval_cases h : n.val/512
  · exact mode_row_consequences_group00 n (by omega) (by omega)
  · exact mode_row_consequences_group01 n (by omega) (by omega)
  · exact mode_row_consequences_group02 n (by omega) (by omega)
  · exact mode_row_consequences_group03 n (by omega) (by omega)
  · exact mode_row_consequences_group04 n (by omega) (by omega)
  · exact mode_row_consequences_group05 n (by omega) (by omega)
  · exact mode_row_consequences_group06 n (by omega) (by omega)
  · exact mode_row_consequences_group07 n (by omega) (by omega)
  · exact mode_row_consequences_group08 n (by omega) (by omega)
  · exact mode_row_consequences_group09 n (by omega) (by omega)
  · exact mode_row_consequences_group10 n (by omega) (by omega)
  · exact mode_row_consequences_group11 n (by omega) (by omega)

end Sl3Rank.Sl3.Sem12SevenEightLineModes
#print axioms Sl3Rank.Sl3.Sem12SevenEightLineModes.all5670_mode_row_consequences

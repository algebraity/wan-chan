import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck06
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ProductCheck07

namespace Sl3Rank.BinaryMinor.Rep14Products
open Bits Matrix CodeTightDomains
set_option maxHeartbeats 2400000

theorem all_good : ∀ i : Fin 64,(leaves i).good := by
  intro i
  fin_cases i
  · exact good000
  · exact good001
  · exact good002
  · exact good003
  · exact good004
  · exact good005
  · exact good006
  · exact good007
  · exact good008
  · exact good009
  · exact good010
  · exact good011
  · exact good012
  · exact good013
  · exact good014
  · exact good015
  · exact good016
  · exact good017
  · exact good018
  · exact good019
  · exact good020
  · exact good021
  · exact good022
  · exact good023
  · exact good024
  · exact good025
  · exact good026
  · exact good027
  · exact good028
  · exact good029
  · exact good030
  · exact good031
  · exact good032
  · exact good033
  · exact good034
  · exact good035
  · exact good036
  · exact good037
  · exact good038
  · exact good039
  · exact good040
  · exact good041
  · exact good042
  · exact good043
  · exact good044
  · exact good045
  · exact good046
  · exact good047
  · exact good048
  · exact good049
  · exact good050
  · exact good051
  · exact good052
  · exact good053
  · exact good054
  · exact good055
  · exact good056
  · exact good057
  · exact good058
  · exact good059
  · exact good060
  · exact good061
  · exact good062
  · exact good063

/-- All 64 product leaves, conditional only on their explicit original 196
coefficient equations and a necessary ordinary rank-one slot minor. -/
theorem all_coefficient_leaves_impossible (i : Fin 64) (v : Fin (leaves i).dimension → F2)
    (h : ∀ j,j<196 → rowEquation v ((leaves i).rows.getD j 0) ((leaves i).rhs.getD j 0))
    (hm : (vec (leaves i).dimension ((leaves i).readoutMasks 0) ⬝ᵥ v)*(vec (leaves i).dimension ((leaves i).readoutMasks 3) ⬝ᵥ v)+
      (vec (leaves i).dimension ((leaves i).readoutMasks 1) ⬝ᵥ v)*(vec (leaves i).dimension ((leaves i).readoutMasks 2) ⬝ᵥ v)=0) : False :=
  (leaves i).impossible (all_good i) v h hm

end Sl3Rank.BinaryMinor.Rep14Products
#print axioms Sl3Rank.BinaryMinor.Rep14Products.all_coefficient_leaves_impossible

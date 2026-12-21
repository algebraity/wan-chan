import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections00
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections01
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections02
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections03
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections04
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections05
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections06
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections07
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections08
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections09
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections10
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections11
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections12
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections13
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections14
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections15
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections16
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections17
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections18
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections19
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections20
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections21
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections22
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections23
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections24
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections25
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections26
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections27
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections28
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections29
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections30
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections31
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections32
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections33
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections34
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections35
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections36
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections37
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections38
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections39
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections40
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections41
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections42
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections43
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections44
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections45
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections46
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections47
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections48
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections49
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections50
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections51
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections52
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections53
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections54
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections55
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections56
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections57
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections58
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections59
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections60
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections61
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections62
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections63
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections64
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections65
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections66
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections67
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections68
import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.Selections69
namespace Sl3Rank.Sl3.FlagFour.Finite
set_option maxRecDepth 100000
set_option maxHeartbeats 3000000
def selections (j : Fin 70) : List (ℕ × List ℕ) :=
  if j.val=0 then selections00 else
  if j.val=1 then selections01 else
  if j.val=2 then selections02 else
  if j.val=3 then selections03 else
  if j.val=4 then selections04 else
  if j.val=5 then selections05 else
  if j.val=6 then selections06 else
  if j.val=7 then selections07 else
  if j.val=8 then selections08 else
  if j.val=9 then selections09 else
  if j.val=10 then selections10 else
  if j.val=11 then selections11 else
  if j.val=12 then selections12 else
  if j.val=13 then selections13 else
  if j.val=14 then selections14 else
  if j.val=15 then selections15 else
  if j.val=16 then selections16 else
  if j.val=17 then selections17 else
  if j.val=18 then selections18 else
  if j.val=19 then selections19 else
  if j.val=20 then selections20 else
  if j.val=21 then selections21 else
  if j.val=22 then selections22 else
  if j.val=23 then selections23 else
  if j.val=24 then selections24 else
  if j.val=25 then selections25 else
  if j.val=26 then selections26 else
  if j.val=27 then selections27 else
  if j.val=28 then selections28 else
  if j.val=29 then selections29 else
  if j.val=30 then selections30 else
  if j.val=31 then selections31 else
  if j.val=32 then selections32 else
  if j.val=33 then selections33 else
  if j.val=34 then selections34 else
  if j.val=35 then selections35 else
  if j.val=36 then selections36 else
  if j.val=37 then selections37 else
  if j.val=38 then selections38 else
  if j.val=39 then selections39 else
  if j.val=40 then selections40 else
  if j.val=41 then selections41 else
  if j.val=42 then selections42 else
  if j.val=43 then selections43 else
  if j.val=44 then selections44 else
  if j.val=45 then selections45 else
  if j.val=46 then selections46 else
  if j.val=47 then selections47 else
  if j.val=48 then selections48 else
  if j.val=49 then selections49 else
  if j.val=50 then selections50 else
  if j.val=51 then selections51 else
  if j.val=52 then selections52 else
  if j.val=53 then selections53 else
  if j.val=54 then selections54 else
  if j.val=55 then selections55 else
  if j.val=56 then selections56 else
  if j.val=57 then selections57 else
  if j.val=58 then selections58 else
  if j.val=59 then selections59 else
  if j.val=60 then selections60 else
  if j.val=61 then selections61 else
  if j.val=62 then selections62 else
  if j.val=63 then selections63 else
  if j.val=64 then selections64 else
  if j.val=65 then selections65 else
  if j.val=66 then selections66 else
  if j.val=67 then selections67 else
  if j.val=68 then selections68 else
  selections69
theorem selections_complete (j : Fin 70) : (selections j).map Prod.snd=(eligible j).points.sublistsLen 9 := by
  fin_cases j
  · exact selections00_complete
  · exact selections01_complete
  · exact selections02_complete
  · exact selections03_complete
  · exact selections04_complete
  · exact selections05_complete
  · exact selections06_complete
  · exact selections07_complete
  · exact selections08_complete
  · exact selections09_complete
  · exact selections10_complete
  · exact selections11_complete
  · exact selections12_complete
  · exact selections13_complete
  · exact selections14_complete
  · exact selections15_complete
  · exact selections16_complete
  · exact selections17_complete
  · exact selections18_complete
  · exact selections19_complete
  · exact selections20_complete
  · exact selections21_complete
  · exact selections22_complete
  · exact selections23_complete
  · exact selections24_complete
  · exact selections25_complete
  · exact selections26_complete
  · exact selections27_complete
  · exact selections28_complete
  · exact selections29_complete
  · exact selections30_complete
  · exact selections31_complete
  · exact selections32_complete
  · exact selections33_complete
  · exact selections34_complete
  · exact selections35_complete
  · exact selections36_complete
  · exact selections37_complete
  · exact selections38_complete
  · exact selections39_complete
  · exact selections40_complete
  · exact selections41_complete
  · exact selections42_complete
  · exact selections43_complete
  · exact selections44_complete
  · exact selections45_complete
  · exact selections46_complete
  · exact selections47_complete
  · exact selections48_complete
  · exact selections49_complete
  · exact selections50_complete
  · exact selections51_complete
  · exact selections52_complete
  · exact selections53_complete
  · exact selections54_complete
  · exact selections55_complete
  · exact selections56_complete
  · exact selections57_complete
  · exact selections58_complete
  · exact selections59_complete
  · exact selections60_complete
  · exact selections61_complete
  · exact selections62_complete
  · exact selections63_complete
  · exact selections64_complete
  · exact selections65_complete
  · exact selections66_complete
  · exact selections67_complete
  · exact selections68_complete
  · exact selections69_complete
theorem selections_indices (j : Fin 70) : ∀ r∈selections j,r.1<6202 := by
  fin_cases j
  · exact selections00_indices
  · exact selections01_indices
  · exact selections02_indices
  · exact selections03_indices
  · exact selections04_indices
  · exact selections05_indices
  · exact selections06_indices
  · exact selections07_indices
  · exact selections08_indices
  · exact selections09_indices
  · exact selections10_indices
  · exact selections11_indices
  · exact selections12_indices
  · exact selections13_indices
  · exact selections14_indices
  · exact selections15_indices
  · exact selections16_indices
  · exact selections17_indices
  · exact selections18_indices
  · exact selections19_indices
  · exact selections20_indices
  · exact selections21_indices
  · exact selections22_indices
  · exact selections23_indices
  · exact selections24_indices
  · exact selections25_indices
  · exact selections26_indices
  · exact selections27_indices
  · exact selections28_indices
  · exact selections29_indices
  · exact selections30_indices
  · exact selections31_indices
  · exact selections32_indices
  · exact selections33_indices
  · exact selections34_indices
  · exact selections35_indices
  · exact selections36_indices
  · exact selections37_indices
  · exact selections38_indices
  · exact selections39_indices
  · exact selections40_indices
  · exact selections41_indices
  · exact selections42_indices
  · exact selections43_indices
  · exact selections44_indices
  · exact selections45_indices
  · exact selections46_indices
  · exact selections47_indices
  · exact selections48_indices
  · exact selections49_indices
  · exact selections50_indices
  · exact selections51_indices
  · exact selections52_indices
  · exact selections53_indices
  · exact selections54_indices
  · exact selections55_indices
  · exact selections56_indices
  · exact selections57_indices
  · exact selections58_indices
  · exact selections59_indices
  · exact selections60_indices
  · exact selections61_indices
  · exact selections62_indices
  · exact selections63_indices
  · exact selections64_indices
  · exact selections65_indices
  · exact selections66_indices
  · exact selections67_indices
  · exact selections68_indices
  · exact selections69_indices
end Sl3Rank.Sl3.FlagFour.Finite
#print axioms Sl3Rank.Sl3.FlagFour.Finite.selections_complete

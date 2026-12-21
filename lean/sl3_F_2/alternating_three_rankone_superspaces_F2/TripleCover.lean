import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover00
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover01
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover02
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover03
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover04
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover05
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover06
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover07
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover08
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover09
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover10
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover11
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover12
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover13
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover14
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover15
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover16
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover17
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover18
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover19
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover20
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover21
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover22
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover23
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover24
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover25
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover26
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover27
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover28
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover29
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover30
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover31
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover32
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover33
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover34
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover35
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover36
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover37
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover38
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover39
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover40
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover41
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover42
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover43
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover44
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover45
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover46
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover47
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover48
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover49
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover50
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover51
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover52
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover53
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover54
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover55
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover56
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover57
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover58
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover59
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover60
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover61
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover62
import sl3_F_2.alternating_three_rankone_superspaces_F2.Cover63
namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits
set_option maxRecDepth 100000
set_option maxHeartbeats 10000000
def lookup (a : Fin 64) (b c : ℕ) : ℕ :=
  (![lookupA00,lookupA01,lookupA02,lookupA03,lookupA04,lookupA05,lookupA06,lookupA07,lookupA08,lookupA09,lookupA10,lookupA11,lookupA12,lookupA13,lookupA14,lookupA15,lookupA16,lookupA17,lookupA18,lookupA19,lookupA20,lookupA21,lookupA22,lookupA23,lookupA24,lookupA25,lookupA26,lookupA27,lookupA28,lookupA29,lookupA30,lookupA31,lookupA32,lookupA33,lookupA34,lookupA35,lookupA36,lookupA37,lookupA38,lookupA39,lookupA40,lookupA41,lookupA42,lookupA43,lookupA44,lookupA45,lookupA46,lookupA47,lookupA48,lookupA49,lookupA50,lookupA51,lookupA52,lookupA53,lookupA54,lookupA55,lookupA56,lookupA57,lookupA58,lookupA59,lookupA60,lookupA61,lookupA62,lookupA63] : Fin 64 → ℕ → ℕ → ℕ) a b c
theorem basis_triple_cover (a b c : Fin 64) (ha : 0<a.val) (hab : a.val<b.val) (hbc : b.val<c.val) :
  ∀ z∈(getRecord (lookup a b.val c.val)).annihilators,
    vec 6 z ⬝ᵥ vec 6 a.val=0 ∧ vec 6 z ⬝ᵥ vec 6 b.val=0 ∧ vec 6 z ⬝ᵥ vec 6 c.val=0 := by
  fin_cases a
  · exact cover00_checked b c ha hab hbc
  · exact cover01_checked b c ha hab hbc
  · exact cover02_checked b c ha hab hbc
  · exact cover03_checked b c ha hab hbc
  · exact cover04_checked b c ha hab hbc
  · exact cover05_checked b c ha hab hbc
  · exact cover06_checked b c ha hab hbc
  · exact cover07_checked b c ha hab hbc
  · exact cover08_checked b c ha hab hbc
  · exact cover09_checked b c ha hab hbc
  · exact cover10_checked b c ha hab hbc
  · exact cover11_checked b c ha hab hbc
  · exact cover12_checked b c ha hab hbc
  · exact cover13_checked b c ha hab hbc
  · exact cover14_checked b c ha hab hbc
  · exact cover15_checked b c ha hab hbc
  · exact cover16_checked b c ha hab hbc
  · exact cover17_checked b c ha hab hbc
  · exact cover18_checked b c ha hab hbc
  · exact cover19_checked b c ha hab hbc
  · exact cover20_checked b c ha hab hbc
  · exact cover21_checked b c ha hab hbc
  · exact cover22_checked b c ha hab hbc
  · exact cover23_checked b c ha hab hbc
  · exact cover24_checked b c ha hab hbc
  · exact cover25_checked b c ha hab hbc
  · exact cover26_checked b c ha hab hbc
  · exact cover27_checked b c ha hab hbc
  · exact cover28_checked b c ha hab hbc
  · exact cover29_checked b c ha hab hbc
  · exact cover30_checked b c ha hab hbc
  · exact cover31_checked b c ha hab hbc
  · exact cover32_checked b c ha hab hbc
  · exact cover33_checked b c ha hab hbc
  · exact cover34_checked b c ha hab hbc
  · exact cover35_checked b c ha hab hbc
  · exact cover36_checked b c ha hab hbc
  · exact cover37_checked b c ha hab hbc
  · exact cover38_checked b c ha hab hbc
  · exact cover39_checked b c ha hab hbc
  · exact cover40_checked b c ha hab hbc
  · exact cover41_checked b c ha hab hbc
  · exact cover42_checked b c ha hab hbc
  · exact cover43_checked b c ha hab hbc
  · exact cover44_checked b c ha hab hbc
  · exact cover45_checked b c ha hab hbc
  · exact cover46_checked b c ha hab hbc
  · exact cover47_checked b c ha hab hbc
  · exact cover48_checked b c ha hab hbc
  · exact cover49_checked b c ha hab hbc
  · exact cover50_checked b c ha hab hbc
  · exact cover51_checked b c ha hab hbc
  · exact cover52_checked b c ha hab hbc
  · exact cover53_checked b c ha hab hbc
  · exact cover54_checked b c ha hab hbc
  · exact cover55_checked b c ha hab hbc
  · exact cover56_checked b c ha hab hbc
  · exact cover57_checked b c ha hab hbc
  · exact cover58_checked b c ha hab hbc
  · exact cover59_checked b c ha hab hbc
  · exact cover60_checked b c ha hab hbc
  · exact cover61_checked b c ha hab hbc
  · exact cover62_checked b c ha hab hbc
  · exact cover63_checked b c ha hab hbc
end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.basis_triple_cover

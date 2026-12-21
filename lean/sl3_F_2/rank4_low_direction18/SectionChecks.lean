import sl3_F_2.rank4_low_direction18.SectionCheck00
import sl3_F_2.rank4_low_direction18.SectionCheck01
import sl3_F_2.rank4_low_direction18.SectionCheck02
import sl3_F_2.rank4_low_direction18.SectionCheck03
import sl3_F_2.rank4_low_direction18.SectionCheck04
import sl3_F_2.rank4_low_direction18.SectionCheck05
import sl3_F_2.rank4_low_direction18.SectionCheck06
import sl3_F_2.rank4_low_direction18.SectionCheck07
import sl3_F_2.rank4_low_direction18.SectionCheck08
import sl3_F_2.rank4_low_direction18.SectionCheck09
import sl3_F_2.rank4_low_direction18.SectionCheck10
import sl3_F_2.rank4_low_direction18.SectionCheck11
import sl3_F_2.rank4_low_direction18.SectionCheck12
import sl3_F_2.rank4_low_direction18.SectionCheck13
import sl3_F_2.rank4_low_direction18.SectionCheck14
import sl3_F_2.rank4_low_direction18.SectionCheck15
import sl3_F_2.rank4_low_direction18.SectionCheck16
import sl3_F_2.rank4_low_direction18.SectionCheck17
import sl3_F_2.rank4_low_direction18.SectionCheck18
import sl3_F_2.rank4_low_direction18.SectionCheck19
import sl3_F_2.rank4_low_direction18.SectionCheck20
import sl3_F_2.rank4_low_direction18.SectionCheck21
import sl3_F_2.rank4_low_direction18.SectionCheck22
import sl3_F_2.rank4_low_direction18.SectionCheck23
import sl3_F_2.rank4_low_direction18.SectionCheck24
import sl3_F_2.rank4_low_direction18.SectionCheck25
import sl3_F_2.rank4_low_direction18.SectionCheck26
import sl3_F_2.rank4_low_direction18.SectionCheck27
import sl3_F_2.rank4_low_direction18.SectionCheck28
import sl3_F_2.rank4_low_direction18.SectionCheck29
import sl3_F_2.rank4_low_direction18.SectionCheck30
import sl3_F_2.rank4_low_direction18.SectionCheck31
namespace Sl3Rank.Sl3.Rank4LowDirection
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000
def sectionRanges : List (List ℕ) := [List.range' 0 8,List.range' 8 8,List.range' 16 8,List.range' 24 8,List.range' 32 8,List.range' 40 8,List.range' 48 8,List.range' 56 8,List.range' 64 8,List.range' 72 8,List.range' 80 8,List.range' 88 8,List.range' 96 8,List.range' 104 8,List.range' 112 8,List.range' 120 8,List.range' 128 8,List.range' 136 8,List.range' 144 8,List.range' 152 8,List.range' 160 8,List.range' 168 8,List.range' 176 8,List.range' 184 8,List.range' 192 8,List.range' 200 8,List.range' 208 8,List.range' 216 8,List.range' 224 8,List.range' 232 8,List.range' 240 8,List.range' 248 8]
theorem sectionRanges_flatten : sectionRanges.flatten=List.range 256 := by rfl
theorem sections_checked : (List.range 256).all sectionPredicate=true := by
  rw [← sectionRanges_flatten]
  simp only [List.all_flatten,sectionRanges,List.all_cons,List.all_nil,section0_checked,section1_checked,section2_checked,section3_checked,section4_checked,section5_checked,section6_checked,section7_checked,section8_checked,section9_checked,section10_checked,section11_checked,section12_checked,section13_checked,section14_checked,section15_checked,section16_checked,section17_checked,section18_checked,section19_checked,section20_checked,section21_checked,section22_checked,section23_checked,section24_checked,section25_checked,section26_checked,section27_checked,section28_checked,section29_checked,section30_checked,section31_checked,Bool.and_true]
end Sl3Rank.Sl3.Rank4LowDirection

import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.BaseSeparator07
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator00_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator01_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator02_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator03_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator04_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_00
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_01
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_02
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_03
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_04
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_05
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.LineSeparator05_06
import sl3_F_2.flag_middle_ten_rep4_mode_reduction18.Domains
namespace Sl3Rank.BinaryMinor.Rep4Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_base_separators4 (m : Fin 64) (h : baseSeparators4 m≠0) :
 separatorGood4 (baseSeparators4 m) (baseBasis4 m true) (baseBasis4 m false) := by
 by_cases h0 : m.val<8
 · exact base_separator_00 m (by omega) h0 h
 by_cases h1 : m.val<16
 · exact base_separator_01 m (by omega) h1 h
 by_cases h2 : m.val<24
 · exact base_separator_02 m (by omega) h2 h
 by_cases h3 : m.val<32
 · exact base_separator_03 m (by omega) h3 h
 by_cases h4 : m.val<40
 · exact base_separator_04 m (by omega) h4 h
 by_cases h5 : m.val<48
 · exact base_separator_05 m (by omega) h5 h
 by_cases h6 : m.val<56
 · exact base_separator_06 m (by omega) h6 h
 exact base_separator_07 m (by omega) m.isLt h

theorem all_line_separators4 (i : Fin 6) (a b : Fin 7) :
 separatorGood4 (lineSeparators4 i a b) (lineBasis4 i true a) (lineBasis4 i false b) := by
 fin_cases i <;> fin_cases a
 · exact line_separator_00_00 b
 · exact line_separator_00_01 b
 · exact line_separator_00_02 b
 · exact line_separator_00_03 b
 · exact line_separator_00_04 b
 · exact line_separator_00_05 b
 · exact line_separator_00_06 b
 · exact line_separator_01_00 b
 · exact line_separator_01_01 b
 · exact line_separator_01_02 b
 · exact line_separator_01_03 b
 · exact line_separator_01_04 b
 · exact line_separator_01_05 b
 · exact line_separator_01_06 b
 · exact line_separator_02_00 b
 · exact line_separator_02_01 b
 · exact line_separator_02_02 b
 · exact line_separator_02_03 b
 · exact line_separator_02_04 b
 · exact line_separator_02_05 b
 · exact line_separator_02_06 b
 · exact line_separator_03_00 b
 · exact line_separator_03_01 b
 · exact line_separator_03_02 b
 · exact line_separator_03_03 b
 · exact line_separator_03_04 b
 · exact line_separator_03_05 b
 · exact line_separator_03_06 b
 · exact line_separator_04_00 b
 · exact line_separator_04_01 b
 · exact line_separator_04_02 b
 · exact line_separator_04_03 b
 · exact line_separator_04_04 b
 · exact line_separator_04_05 b
 · exact line_separator_04_06 b
 · exact line_separator_05_00 b
 · exact line_separator_05_01 b
 · exact line_separator_05_02 b
 · exact line_separator_05_03 b
 · exact line_separator_05_04 b
 · exact line_separator_05_05 b
 · exact line_separator_05_06 b

theorem literal_target4 : tau.map R Q Q=literalTarget196 := by
 ext k i j
 exact (target196_checked k i j).symm

theorem ordinary_separator4 (C : CompletionAt 4) (mask : ℕ) (U V : Fin 13 → List ℕ)
 (hb : ∀ t,C.E.b t∈spanL 7 (U t)) (hc : ∀ t,C.E.c t∈spanL 7 (V t))
 (hg : separatorGood4 mask U V) : False := by
 apply two_mode_separator_impossible mask C.E literalTarget196
   (C.restriction.trans literal_target4) U V hb hc _ hg.1
 intro t u hu v hv
 rw [C.prescribed]
 exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1 (hg.2 t) u hu) v hv)

/-- Full ordinary actual representative4 is impossible: complete near and
nonzero-line choices, every full covector lift, no minor or capacity premise. -/
theorem actual_rep4_impossible (C : CompletionAt 4) : False := by
 obtain ⟨m,a,b,hb,hc,hl⟩ := actual_domain_memberships4 C
 rcases partition4 m with hsep | hcap | hret
 · exact ordinary_separator4 C _ _ _ hb hc (all_base_separators4 m hsep)
 · cases hs : capSide4 m
   · have hu := third_weight_le_basis_capacity C.E (baseBasis4 m false) hc (vec 7 1)
     have hlo := C.insideC_ge_six
     simp only [hs] at hcap
     omega
   · have hu := opposite_weight_le_basis_capacity C.E (baseBasis4 m true) hb (vec 7 1)
     have hlo := C.insideB_ge_six
     simp only [hs] at hcap
     omega
 · obtain ⟨i,hi⟩ := hret
   obtain ⟨hB,hC⟩ := hl i hi
   exact ordinary_separator4 C _ _ _ hB hC (all_line_separators4 i a b)
end Sl3Rank.BinaryMinor.Rep4Domains
#print axioms Sl3Rank.BinaryMinor.Rep4Domains.actual_rep4_impossible

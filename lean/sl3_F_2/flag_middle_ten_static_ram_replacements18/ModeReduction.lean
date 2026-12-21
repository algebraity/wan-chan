import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck06
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck07
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck08
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck09
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck10
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck11
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck12
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck13
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck14
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck15
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck16
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck17
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck18
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck19
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck20
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeSeparatorCheck21
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PointCapacity
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem all_mode_separators_good14 (c : Fin 343) (hc : modeSeparators14 c≠0) :
    modeSeparatorGood14 c := by
  by_cases h0 : c.val<16
  · exact mode_separator_good_00 c (by omega) h0 hc
  by_cases h1 : c.val<32
  · exact mode_separator_good_01 c (by omega) h1 hc
  by_cases h2 : c.val<48
  · exact mode_separator_good_02 c (by omega) h2 hc
  by_cases h3 : c.val<64
  · exact mode_separator_good_03 c (by omega) h3 hc
  by_cases h4 : c.val<80
  · exact mode_separator_good_04 c (by omega) h4 hc
  by_cases h5 : c.val<96
  · exact mode_separator_good_05 c (by omega) h5 hc
  by_cases h6 : c.val<112
  · exact mode_separator_good_06 c (by omega) h6 hc
  by_cases h7 : c.val<128
  · exact mode_separator_good_07 c (by omega) h7 hc
  by_cases h8 : c.val<144
  · exact mode_separator_good_08 c (by omega) h8 hc
  by_cases h9 : c.val<160
  · exact mode_separator_good_09 c (by omega) h9 hc
  by_cases h10 : c.val<176
  · exact mode_separator_good_10 c (by omega) h10 hc
  by_cases h11 : c.val<192
  · exact mode_separator_good_11 c (by omega) h11 hc
  by_cases h12 : c.val<208
  · exact mode_separator_good_12 c (by omega) h12 hc
  by_cases h13 : c.val<224
  · exact mode_separator_good_13 c (by omega) h13 hc
  by_cases h14 : c.val<240
  · exact mode_separator_good_14 c (by omega) h14 hc
  by_cases h15 : c.val<256
  · exact mode_separator_good_15 c (by omega) h15 hc
  by_cases h16 : c.val<272
  · exact mode_separator_good_16 c (by omega) h16 hc
  by_cases h17 : c.val<288
  · exact mode_separator_good_17 c (by omega) h17 hc
  by_cases h18 : c.val<304
  · exact mode_separator_good_18 c (by omega) h18 hc
  by_cases h19 : c.val<320
  · exact mode_separator_good_19 c (by omega) h19 hc
  by_cases h20 : c.val<336
  · exact mode_separator_good_20 c (by omega) h20 hc
  exact mode_separator_good_21 c (by omega) c.isLt hc

theorem mode_choice_cases14 (c : Fin 343) :
    modeSeparators14 c≠0 ∨ c∈failedPointChoices14 ∨ c∈retainedModeChoices14 := by
  revert c
  decide +kernel

theorem literal_target14 : tau.map R Q Q=literalTarget196 := by
  ext k i j
  exact (target196_checked k i j).symm

theorem linear_mode_B_impossible14 (C : CompletionAt 14) (c : Fin 343)
    (hc : modeSeparators14 c≠0)
    (hm : ∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) : False := by
  have hg := all_mode_separators_good14 c hc
  apply one_mode_separator_impossible (modeSeparators14 c) C.E literalTarget196
    (C.restriction.trans literal_target14) _ hm _ hg.1
  intro t b hb j
  rw [C.prescribed]
  exact of_decide_eq_true (List.all_eq_true.1 (hg.2 t j) b hb)

theorem linear_mode_C_impossible14 (C : CompletionAt 14) (c : Fin 343)
    (hc : modeSeparators14 c≠0)
    (hm : ∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) : False := by
  have hg := all_mode_separators_good14 c hc
  have he : C.E.swap23.eval=literalTarget196 := by
    rw [Decomp.eval_swap23,C.restriction,Tensor3.map_swap23,tau_isSymm.swap23_eq]
    exact literal_target14
  apply one_mode_separator_impossible (modeSeparators14 c) C.E.swap23 literalTarget196
    he _ hm _ hg.1
  intro t b hb j
  change vec 7 b ⬝ᵥ separatorRow (modeSeparators14 c) (C.E.a t) j=0
  rw [C.prescribed]
  exact of_decide_eq_true (List.all_eq_true.1 (hg.2 t j) b hb)

theorem actual_retained_B14 (C : CompletionAt 14) (c : Fin 343)
    (hm : ∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) :
    c∈retainedModeChoices14 := by
  rcases mode_choice_cases14 c with h | h | h
  · exact False.elim (linear_mode_B_impossible14 C c h hm)
  · exact False.elim (failed_point_choice_B_impossible14 C c h hm)
  · exact h

theorem actual_retained_C14 (C : CompletionAt 14) (c : Fin 343)
    (hm : ∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 c t)).basisMasks) :
    c∈retainedModeChoices14 := by
  rcases mode_choice_cases14 c with h | h | h
  · exact False.elim (linear_mode_C_impossible14 C c h hm)
  · exact False.elim (failed_point_choice_C_impossible14 C c h hm)
  · exact h

/-- Every actual rep14 completion reduces to the sixteen retained choices
in each opposite family; all domains and rejections are derived. -/
theorem actual_sixteen_by_sixteen_domains14 (C : CompletionAt 14) :
    ∃ a b : Fin 343,a∈retainedModeChoices14 ∧ b∈retainedModeChoices14 ∧
      (∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 a t)).basisMasks) ∧
      (∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 b t)).basisMasks) := by
  obtain ⟨a,b,ha,hb⟩ := actual_domain_memberships14 C
  let ca := choiceIndex14 (a 0) (a 1) (a 2)
  let cb := choiceIndex14 (b 0) (b 1) (b 2)
  exact ⟨ca,cb,actual_retained_B14 C ca ha,actual_retained_C14 C cb hb,ha,hb⟩
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.actual_sixteen_by_sixteen_domains14

import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck06
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck07
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck08
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck09
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck10
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck11
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck12
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck13
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck14
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairSeparatorCheck15
import sl3_F_2.flag_middle_ten_static_ram_replacements18.ModeReduction
namespace Sl3Rank.BinaryMinor.Rep14Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem all_pair_separators_good14 (a b : Fin 16) (h : pairSeparators14 a b≠0) :
    pairSeparatorGood14 a b := by
  fin_cases a
  · exact pair_separator_good_00 b h
  · exact pair_separator_good_01 b h
  · exact pair_separator_good_02 b h
  · exact pair_separator_good_03 b h
  · exact pair_separator_good_04 b h
  · exact pair_separator_good_05 b h
  · exact pair_separator_good_06 b h
  · exact pair_separator_good_07 b h
  · exact pair_separator_good_08 b h
  · exact pair_separator_good_09 b h
  · exact pair_separator_good_10 b h
  · exact pair_separator_good_11 b h
  · exact pair_separator_good_12 b h
  · exact pair_separator_good_13 b h
  · exact pair_separator_good_14 b h
  · exact pair_separator_good_15 b h

theorem retained_choice_index14 (c : Fin 343) (h : c∈retainedModeChoices14) :
    ∃ i : Fin 16,retainedAt14 i=c := by
  revert c
  decide +kernel

theorem linear_pair_impossible14 (C : CompletionAt 14) (a b : Fin 16)
    (h : pairSeparators14 a b≠0)
    (hu : ∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 (retainedAt14 a) t)).basisMasks)
    (hv : ∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 (retainedAt14 b) t)).basisMasks) : False := by
  have hg := all_pair_separators_good14 a b h
  apply two_mode_separator_impossible (pairSeparators14 a b) C.E literalTarget196
    (C.restriction.trans literal_target14) _ _ hu hv _ hg.1
  intro t u hu v hv
  rw [C.prescribed]
  exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1 (hg.2 t) u hu) v hv)

/-- The actual ordinary completion reaches only the64 product pairs,
after all192 linear pair separators and both complete single-mode covers. -/
theorem actual_product_pair_domains14 (C : CompletionAt 14) :
    ∃ a b : Fin 16,pairSeparators14 a b=0 ∧
      (∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 (retainedAt14 a) t)).basisMasks) ∧
      (∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 (retainedAt14 b) t)).basisMasks) := by
  obtain ⟨a,b,ha,hb,hu,hv⟩ := actual_sixteen_by_sixteen_domains14 C
  obtain ⟨i,hi⟩ := retained_choice_index14 a ha
  obtain ⟨j,hj⟩ := retained_choice_index14 b hb
  subst a
  subst b
  refine ⟨i,j,?_,hu,hv⟩
  by_contra h
  exact linear_pair_impossible14 C i j h hu hv
end Sl3Rank.BinaryMinor.Rep14Domains
#print axioms Sl3Rank.BinaryMinor.Rep14Domains.actual_product_pair_domains14

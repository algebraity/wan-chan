import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck00
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck01
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck02
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck03
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck04
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck05
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck06
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.SeparatorCheck07
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain18Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain19Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain21Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain27Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain28Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain35Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain36Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain42Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain44Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Chain45Main
import sl3_F_2.flag_middle_ten_rep27_mode_reduction18.Domains
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionPairs
namespace Sl3Rank.BinaryMinor.Rep27Domains
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_separators_good27 (m : Fin 64) (h : separators27 m≠0) : separatorGood27 m := by
 by_cases h0 : m.val<8
 · exact separator_good_00 m (by omega) h0 h
 by_cases h1 : m.val<16
 · exact separator_good_01 m (by omega) h1 h
 by_cases h2 : m.val<24
 · exact separator_good_02 m (by omega) h2 h
 by_cases h3 : m.val<32
 · exact separator_good_03 m (by omega) h3 h
 by_cases h4 : m.val<40
 · exact separator_good_04 m (by omega) h4 h
 by_cases h5 : m.val<48
 · exact separator_good_05 m (by omega) h5 h
 by_cases h6 : m.val<56
 · exact separator_good_06 m (by omega) h6 h
 exact separator_good_07 m (by omega) m.isLt h

theorem literal_target27 : tau.map R Q Q=literalTarget196 := by
 ext k i j
 exact (target196_checked k i j).symm

theorem retained_impossible27 (i : Fin 10)
 (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (heval : E.eval=literalTarget196)
 (hfirst : ∀ t,E.a t=vec 4 (firstCodes 27 t).val)
 (hb : ∀ t,E.b t∈spanL 7 (basisAt27 (retainedChoices27 i) true t))
 (hc : ∀ t,E.c t∈spanL 7 (basisAt27 (retainedChoices27 i) false t)) : False := by
 fin_cases i
 · exact Rep27Chain18.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain19.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain21.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain27.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain28.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain35.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain36.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain42.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain44.ordinary_impossible E heval hfirst hb hc
 · exact Rep27Chain45.ordinary_impossible E heval hfirst hb hc

/-- Complete actual rep27 contradiction. All64 global near-slice orientations
are interpreted on the original ordinary full factors; no matrix-relaxation
or polynomial-minor premise remains in the conclusion. -/
theorem actual_rep27_impossible (C : CompletionAt 27) : False := by
 obtain ⟨m,hb,hc⟩ := actual_domains27 C
 rcases partition27 m with hsep | hcap | hret
 · have hg := all_separators_good27 m hsep
   apply two_mode_separator_impossible (separators27 m) C.E literalTarget196
     (C.restriction.trans literal_target27) (basisAt27 m true) (basisAt27 m false) hb hc _ hg.1
   intro t u hu v hv
   rw [C.prescribed]
   exact of_decide_eq_true (List.all_eq_true.1 (List.all_eq_true.1 (hg.2 t) u hu) v hv)
 · have hq := hcap.1
   have hh := hcap.2
   cases hs : capacitySide27 m
   · have hu := third_weight_le_basis_capacity C.E (basisAt27 m false) hc
       (vec 7 (capacityPoint27 m))
     have hl := C.insideC_paired_ge_three _ hq
     simp only [hs] at hh
     omega
   · have hu := opposite_weight_le_basis_capacity C.E (basisAt27 m true) hb
       (vec 7 (capacityPoint27 m))
     have hl := C.insideB_paired_ge_three _ hq
     simp only [hs] at hh
     omega
 · obtain ⟨i,hi⟩ := hret
   apply retained_impossible27 i C.E (C.restriction.trans literal_target27) C.prescribed
   · rw [hi]
     exact hb
   · rw [hi]
     exact hc
end Sl3Rank.BinaryMinor.Rep27Domains
#print axioms Sl3Rank.BinaryMinor.Rep27Domains.actual_rep27_impossible

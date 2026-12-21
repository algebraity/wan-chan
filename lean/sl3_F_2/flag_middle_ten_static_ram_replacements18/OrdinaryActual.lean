import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck00
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck01
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck02
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck03
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck04
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck05
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck06
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck07
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck08
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck09
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck10
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck11
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck12
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck13
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck14
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck15
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck16
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck17
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck18
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck19
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck20
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck21
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck22
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck23
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck24
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck25
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck26
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck27
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck28
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck29
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck30
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck31
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck32
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck33
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck34
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck35
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck36
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck37
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck38
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck39
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck40
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck41
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck42
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck43
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck44
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck45
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck46
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck47
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck48
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck49
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck50
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck51
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck52
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck53
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck54
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck55
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck56
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck57
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck58
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck59
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck60
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck61
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck62
import sl3_F_2.flag_middle_ten_static_ram_replacements18.OrdinarySourceCheck63
import sl3_F_2.flag_middle_ten_static_ram_replacements18.Products
import sl3_F_2.flag_middle_ten_static_ram_replacements18.PairReduction
namespace Sl3Rank.BinaryMinor.Rep14Sources
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Rep14Products Rep14Domains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem all_actual_sources_good14 (i : Fin 64) : (sources14 i).good
    (fun t => (domains14 (slotDomain14 (sourceChoicesU14 i) t)).basisMasks)
    (fun t => (domains14 (slotDomain14 (sourceChoicesV14 i) t)).basisMasks)
    (fun t => vec 4 (firstCodes 14 t).val) literalTarget196 := by
  fin_cases i
  · exact actual_source_good_000
  · exact actual_source_good_001
  · exact actual_source_good_002
  · exact actual_source_good_003
  · exact actual_source_good_004
  · exact actual_source_good_005
  · exact actual_source_good_006
  · exact actual_source_good_007
  · exact actual_source_good_008
  · exact actual_source_good_009
  · exact actual_source_good_010
  · exact actual_source_good_011
  · exact actual_source_good_012
  · exact actual_source_good_013
  · exact actual_source_good_014
  · exact actual_source_good_015
  · exact actual_source_good_016
  · exact actual_source_good_017
  · exact actual_source_good_018
  · exact actual_source_good_019
  · exact actual_source_good_020
  · exact actual_source_good_021
  · exact actual_source_good_022
  · exact actual_source_good_023
  · exact actual_source_good_024
  · exact actual_source_good_025
  · exact actual_source_good_026
  · exact actual_source_good_027
  · exact actual_source_good_028
  · exact actual_source_good_029
  · exact actual_source_good_030
  · exact actual_source_good_031
  · exact actual_source_good_032
  · exact actual_source_good_033
  · exact actual_source_good_034
  · exact actual_source_good_035
  · exact actual_source_good_036
  · exact actual_source_good_037
  · exact actual_source_good_038
  · exact actual_source_good_039
  · exact actual_source_good_040
  · exact actual_source_good_041
  · exact actual_source_good_042
  · exact actual_source_good_043
  · exact actual_source_good_044
  · exact actual_source_good_045
  · exact actual_source_good_046
  · exact actual_source_good_047
  · exact actual_source_good_048
  · exact actual_source_good_049
  · exact actual_source_good_050
  · exact actual_source_good_051
  · exact actual_source_good_052
  · exact actual_source_good_053
  · exact actual_source_good_054
  · exact actual_source_good_055
  · exact actual_source_good_056
  · exact actual_source_good_057
  · exact actual_source_good_058
  · exact actual_source_good_059
  · exact actual_source_good_060
  · exact actual_source_good_061
  · exact actual_source_good_062
  · exact actual_source_good_063

theorem pair_product_source_choices14 : ∀ a b : Fin 16,pairSeparators14 a b=0 →
    sourceChoicesU14 (pairProductIndex14 a b)=retainedAt14 a ∧
    sourceChoicesV14 (pairProductIndex14 a b)=retainedAt14 b := by
  decide +kernel

/-- The full actual rep14 ordinary completion is impossible. Membership,
coefficient equations and zero minors are all instantiated from its factors. -/
theorem actual_rep14_impossible (C : CompletionAt 14) : False := by
  obtain ⟨a,b,hzero,hu,hv⟩ := actual_product_pair_domains14 C
  let i := pairProductIndex14 a b
  have hp : sourceChoicesU14 i=retainedAt14 a ∧ sourceChoicesV14 i=retainedAt14 b :=
    pair_product_source_choices14 a b hzero
  have hu' : ∀ t,C.E.b t∈spanL 7 (domains14 (slotDomain14 (sourceChoicesU14 i) t)).basisMasks := by
    simpa only [hp.1] using hu
  have hv' : ∀ t,C.E.c t∈spanL 7 (domains14 (slotDomain14 (sourceChoicesV14 i) t)).basisMasks := by
    simpa only [hp.2] using hv
  have hg := all_actual_sources_good14 i
  exact (sources14 i).actual_impossible (Rep14Products.all_good i) C.E
    (fun t => vec 4 (firstCodes 14 t).val) (funext C.prescribed) literalTarget196
    (C.restriction.trans literal_target14) _ _ hu' hv' hg.1 hg.2.1 hg.2.2
end Sl3Rank.BinaryMinor.Rep14Sources
#print axioms Sl3Rank.BinaryMinor.Rep14Sources.actual_rep14_impossible

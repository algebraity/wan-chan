import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4FastTargets
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality00
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality01
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality02
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality03
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality04
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality05
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality06
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality07
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality08
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality09
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality10
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality11
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality12
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetFamilyEquality13
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem fastTarget_eq (f : Nat) (hf : f<14) (i : Nat) (hi : i<targetLengths[f]!) : fastTarget f i=getNormalizedTarget f i := by
  by_cases h7 : f<7
  ·
    by_cases h3 : f<3
    ·
      by_cases h1 : f<1
      ·
        have he : f=0 := by omega
        subst f
        change fastFamily00 i=getNormalizedTarget 0 i
        exact fast_family_bound00 i hi
      ·
        by_cases h2 : f<2
        ·
          have he : f=1 := by omega
          subst f
          change fastFamily01 i=getNormalizedTarget 1 i
          exact fast_family_bound01 i hi
        ·
          have he : f=2 := by omega
          subst f
          change fastFamily02 i=getNormalizedTarget 2 i
          exact fast_family_bound02 i hi
    ·
      by_cases h5 : f<5
      ·
        by_cases h4 : f<4
        ·
          have he : f=3 := by omega
          subst f
          change fastFamily03 i=getNormalizedTarget 3 i
          exact fast_family_bound03 i hi
        ·
          have he : f=4 := by omega
          subst f
          change fastFamily04 i=getNormalizedTarget 4 i
          exact fast_family_bound04 i hi
      ·
        by_cases h6 : f<6
        ·
          have he : f=5 := by omega
          subst f
          change fastFamily05 i=getNormalizedTarget 5 i
          exact fast_family_bound05 i hi
        ·
          have he : f=6 := by omega
          subst f
          change fastFamily06 i=getNormalizedTarget 6 i
          exact fast_family_bound06 i hi
  ·
    by_cases h10 : f<10
    ·
      by_cases h8 : f<8
      ·
        have he : f=7 := by omega
        subst f
        change fastFamily07 i=getNormalizedTarget 7 i
        exact fast_family_bound07 i hi
      ·
        by_cases h9 : f<9
        ·
          have he : f=8 := by omega
          subst f
          change fastFamily08 i=getNormalizedTarget 8 i
          exact fast_family_bound08 i hi
        ·
          have he : f=9 := by omega
          subst f
          change fastFamily09 i=getNormalizedTarget 9 i
          exact fast_family_bound09 i hi
    ·
      by_cases h12 : f<12
      ·
        by_cases h11 : f<11
        ·
          have he : f=10 := by omega
          subst f
          change fastFamily10 i=getNormalizedTarget 10 i
          exact fast_family_bound10 i hi
        ·
          have he : f=11 := by omega
          subst f
          change fastFamily11 i=getNormalizedTarget 11 i
          exact fast_family_bound11 i hi
      ·
        by_cases h13 : f<13
        ·
          have he : f=12 := by omega
          subst f
          change fastFamily12 i=getNormalizedTarget 12 i
          exact fast_family_bound12 i hi
        ·
          have he : f=13 := by omega
          subst f
          change fastFamily13 i=getNormalizedTarget 13 i
          exact fast_family_bound13 i hi

#print axioms fastTarget_eq

end TanukiP62.RawSyndromeCover.TargetLookup

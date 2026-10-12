import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind10_0010
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks10 (b : Nat) (hb : b<(2788+255)/256) : blockEqualityCheck fastFamily10 (256*b) (targetBlock 10 b)=true := by
  change b<11 at hb
  by_cases h5 : b<5
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockEqualityCheck fastFamily10 0 targetFrame10Block0000=true
        exact target_bind10_0000
      ·
        have he : b=1 := by omega
        subst b
        change blockEqualityCheck fastFamily10 256 targetFrame10Block0001=true
        exact target_bind10_0001
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockEqualityCheck fastFamily10 512 targetFrame10Block0002=true
        exact target_bind10_0002
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockEqualityCheck fastFamily10 768 targetFrame10Block0003=true
          exact target_bind10_0003
        ·
          have he : b=4 := by omega
          subst b
          change blockEqualityCheck fastFamily10 1024 targetFrame10Block0004=true
          exact target_bind10_0004
  ·
    by_cases h8 : b<8
    ·
      by_cases h6 : b<6
      ·
        have he : b=5 := by omega
        subst b
        change blockEqualityCheck fastFamily10 1280 targetFrame10Block0005=true
        exact target_bind10_0005
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change blockEqualityCheck fastFamily10 1536 targetFrame10Block0006=true
          exact target_bind10_0006
        ·
          have he : b=7 := by omega
          subst b
          change blockEqualityCheck fastFamily10 1792 targetFrame10Block0007=true
          exact target_bind10_0007
    ·
      by_cases h9 : b<9
      ·
        have he : b=8 := by omega
        subst b
        change blockEqualityCheck fastFamily10 2048 targetFrame10Block0008=true
        exact target_bind10_0008
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change blockEqualityCheck fastFamily10 2304 targetFrame10Block0009=true
          exact target_bind10_0009
        ·
          have he : b=10 := by omega
          subst b
          change blockEqualityCheck fastFamily10 2560 targetFrame10Block0010=true
          exact target_bind10_0010

theorem target_family_sizes10 : originalSizesCheck 2788 (targetBlock 10)=true := by decide +kernel
#print axioms target_family_sizes10

theorem fast_family_bound10 (i : Nat) (hi : i<targetLengths[10]!) : fastFamily10 i=getNormalizedTarget 10 i := by
  change i<2788 at hi
  exact bounded_getter_equality fastFamily10 (targetBlock 10) 2788 target_family_blocks10 (checked_original_sizes _ _ target_family_sizes10) i hi
#print axioms fast_family_bound10

end TanukiP62.RawSyndromeCover.TargetLookup

import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0005
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0006
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0007
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0008
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0009
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0010
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0011
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0012
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind03_0013
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks03 (b : Nat) (hb : b<(3363+255)/256) : blockEqualityCheck fastFamily03 (256*b) (targetBlock 3 b)=true := by
  change b<14 at hb
  by_cases h7 : b<7
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockEqualityCheck fastFamily03 0 targetFrame03Block0000=true
        exact target_bind03_0000
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockEqualityCheck fastFamily03 256 targetFrame03Block0001=true
          exact target_bind03_0001
        ·
          have he : b=2 := by omega
          subst b
          change blockEqualityCheck fastFamily03 512 targetFrame03Block0002=true
          exact target_bind03_0002
    ·
      by_cases h5 : b<5
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockEqualityCheck fastFamily03 768 targetFrame03Block0003=true
          exact target_bind03_0003
        ·
          have he : b=4 := by omega
          subst b
          change blockEqualityCheck fastFamily03 1024 targetFrame03Block0004=true
          exact target_bind03_0004
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockEqualityCheck fastFamily03 1280 targetFrame03Block0005=true
          exact target_bind03_0005
        ·
          have he : b=6 := by omega
          subst b
          change blockEqualityCheck fastFamily03 1536 targetFrame03Block0006=true
          exact target_bind03_0006
  ·
    by_cases h10 : b<10
    ·
      by_cases h8 : b<8
      ·
        have he : b=7 := by omega
        subst b
        change blockEqualityCheck fastFamily03 1792 targetFrame03Block0007=true
        exact target_bind03_0007
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change blockEqualityCheck fastFamily03 2048 targetFrame03Block0008=true
          exact target_bind03_0008
        ·
          have he : b=9 := by omega
          subst b
          change blockEqualityCheck fastFamily03 2304 targetFrame03Block0009=true
          exact target_bind03_0009
    ·
      by_cases h12 : b<12
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change blockEqualityCheck fastFamily03 2560 targetFrame03Block0010=true
          exact target_bind03_0010
        ·
          have he : b=11 := by omega
          subst b
          change blockEqualityCheck fastFamily03 2816 targetFrame03Block0011=true
          exact target_bind03_0011
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change blockEqualityCheck fastFamily03 3072 targetFrame03Block0012=true
          exact target_bind03_0012
        ·
          have he : b=13 := by omega
          subst b
          change blockEqualityCheck fastFamily03 3328 targetFrame03Block0013=true
          exact target_bind03_0013

theorem target_family_sizes03 : originalSizesCheck 3363 (targetBlock 3)=true := by decide +kernel
#print axioms target_family_sizes03

theorem fast_family_bound03 (i : Nat) (hi : i<targetLengths[3]!) : fastFamily03 i=getNormalizedTarget 3 i := by
  change i<3363 at hi
  exact bounded_getter_equality fastFamily03 (targetBlock 3) 3363 target_family_blocks03 (checked_original_sizes _ _ target_family_sizes03) i hi
#print axioms fast_family_bound03

end TanukiP62.RawSyndromeCover.TargetLookup

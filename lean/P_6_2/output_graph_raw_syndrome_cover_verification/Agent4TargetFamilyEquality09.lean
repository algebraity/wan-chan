import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0004
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind09_0005
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks09 (b : Nat) (hb : b<(1520+255)/256) : blockEqualityCheck fastFamily09 (256*b) (targetBlock 9 b)=true := by
  change b<6 at hb
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockEqualityCheck fastFamily09 0 targetFrame09Block0000=true
      exact target_bind09_0000
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockEqualityCheck fastFamily09 256 targetFrame09Block0001=true
        exact target_bind09_0001
      ·
        have he : b=2 := by omega
        subst b
        change blockEqualityCheck fastFamily09 512 targetFrame09Block0002=true
        exact target_bind09_0002
  ·
    by_cases h4 : b<4
    ·
      have he : b=3 := by omega
      subst b
      change blockEqualityCheck fastFamily09 768 targetFrame09Block0003=true
      exact target_bind09_0003
    ·
      by_cases h5 : b<5
      ·
        have he : b=4 := by omega
        subst b
        change blockEqualityCheck fastFamily09 1024 targetFrame09Block0004=true
        exact target_bind09_0004
      ·
        have he : b=5 := by omega
        subst b
        change blockEqualityCheck fastFamily09 1280 targetFrame09Block0005=true
        exact target_bind09_0005

theorem target_family_sizes09 : originalSizesCheck 1520 (targetBlock 9)=true := by decide +kernel
#print axioms target_family_sizes09

theorem fast_family_bound09 (i : Nat) (hi : i<targetLengths[9]!) : fastFamily09 i=getNormalizedTarget 9 i := by
  change i<1520 at hi
  exact bounded_getter_equality fastFamily09 (targetBlock 9) 1520 target_family_blocks09 (checked_original_sizes _ _ target_family_sizes09) i hi
#print axioms fast_family_bound09

end TanukiP62.RawSyndromeCover.TargetLookup

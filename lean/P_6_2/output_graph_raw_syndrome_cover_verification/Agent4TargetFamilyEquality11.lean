import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind11_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind11_0001
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind11_0002
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind11_0003
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind11_0004
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks11 (b : Nat) (hb : b<(1228+255)/256) : blockEqualityCheck fastFamily11 (256*b) (targetBlock 11 b)=true := by
  change b<5 at hb
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockEqualityCheck fastFamily11 0 targetFrame11Block0000=true
      exact target_bind11_0000
    ·
      have he : b=1 := by omega
      subst b
      change blockEqualityCheck fastFamily11 256 targetFrame11Block0001=true
      exact target_bind11_0001
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change blockEqualityCheck fastFamily11 512 targetFrame11Block0002=true
      exact target_bind11_0002
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change blockEqualityCheck fastFamily11 768 targetFrame11Block0003=true
        exact target_bind11_0003
      ·
        have he : b=4 := by omega
        subst b
        change blockEqualityCheck fastFamily11 1024 targetFrame11Block0004=true
        exact target_bind11_0004

theorem target_family_sizes11 : originalSizesCheck 1228 (targetBlock 11)=true := by decide +kernel
#print axioms target_family_sizes11

theorem fast_family_bound11 (i : Nat) (hi : i<targetLengths[11]!) : fastFamily11 i=getNormalizedTarget 11 i := by
  change i<1228 at hi
  exact bounded_getter_equality fastFamily11 (targetBlock 11) 1228 target_family_blocks11 (checked_original_sizes _ _ target_family_sizes11) i hi
#print axioms fast_family_bound11

end TanukiP62.RawSyndromeCover.TargetLookup

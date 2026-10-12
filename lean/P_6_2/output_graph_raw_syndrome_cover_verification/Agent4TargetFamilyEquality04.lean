import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind04_0000
import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind04_0001
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks04 (b : Nat) (hb : b<(334+255)/256) : blockEqualityCheck fastFamily04 (256*b) (targetBlock 4 b)=true := by
  change b<2 at hb
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockEqualityCheck fastFamily04 0 targetFrame04Block0000=true
    exact target_bind04_0000
  ·
    have he : b=1 := by omega
    subst b
    change blockEqualityCheck fastFamily04 256 targetFrame04Block0001=true
    exact target_bind04_0001

theorem target_family_sizes04 : originalSizesCheck 334 (targetBlock 4)=true := by decide +kernel
#print axioms target_family_sizes04

theorem fast_family_bound04 (i : Nat) (hi : i<targetLengths[4]!) : fastFamily04 i=getNormalizedTarget 4 i := by
  change i<334 at hi
  exact bounded_getter_equality fastFamily04 (targetBlock 4) 334 target_family_blocks04 (checked_original_sizes _ _ target_family_sizes04) i hi
#print axioms fast_family_bound04

end TanukiP62.RawSyndromeCover.TargetLookup

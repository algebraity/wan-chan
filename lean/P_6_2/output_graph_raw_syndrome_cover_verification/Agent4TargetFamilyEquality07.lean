import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind07_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks07 (b : Nat) (hb : b<(13+255)/256) : blockEqualityCheck fastFamily07 (256*b) (targetBlock 7 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily07 0 targetFrame07Block0000=true
  exact target_bind07_0000

theorem target_family_sizes07 : originalSizesCheck 13 (targetBlock 7)=true := by decide +kernel
#print axioms target_family_sizes07

theorem fast_family_bound07 (i : Nat) (hi : i<targetLengths[7]!) : fastFamily07 i=getNormalizedTarget 7 i := by
  change i<13 at hi
  exact bounded_getter_equality fastFamily07 (targetBlock 7) 13 target_family_blocks07 (checked_original_sizes _ _ target_family_sizes07) i hi
#print axioms fast_family_bound07

end TanukiP62.RawSyndromeCover.TargetLookup

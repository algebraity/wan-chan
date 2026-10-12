import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind05_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks05 (b : Nat) (hb : b<(195+255)/256) : blockEqualityCheck fastFamily05 (256*b) (targetBlock 5 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily05 0 targetFrame05Block0000=true
  exact target_bind05_0000

theorem target_family_sizes05 : originalSizesCheck 195 (targetBlock 5)=true := by decide +kernel
#print axioms target_family_sizes05

theorem fast_family_bound05 (i : Nat) (hi : i<targetLengths[5]!) : fastFamily05 i=getNormalizedTarget 5 i := by
  change i<195 at hi
  exact bounded_getter_equality fastFamily05 (targetBlock 5) 195 target_family_blocks05 (checked_original_sizes _ _ target_family_sizes05) i hi
#print axioms fast_family_bound05

end TanukiP62.RawSyndromeCover.TargetLookup

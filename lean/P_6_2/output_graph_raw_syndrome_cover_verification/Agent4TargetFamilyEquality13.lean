import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind13_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks13 (b : Nat) (hb : b<(63+255)/256) : blockEqualityCheck fastFamily13 (256*b) (targetBlock 13 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily13 0 targetFrame13Block0000=true
  exact target_bind13_0000

theorem target_family_sizes13 : originalSizesCheck 63 (targetBlock 13)=true := by decide +kernel
#print axioms target_family_sizes13

theorem fast_family_bound13 (i : Nat) (hi : i<targetLengths[13]!) : fastFamily13 i=getNormalizedTarget 13 i := by
  change i<63 at hi
  exact bounded_getter_equality fastFamily13 (targetBlock 13) 63 target_family_blocks13 (checked_original_sizes _ _ target_family_sizes13) i hi
#print axioms fast_family_bound13

end TanukiP62.RawSyndromeCover.TargetLookup

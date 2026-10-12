import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind06_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks06 (b : Nat) (hb : b<(18+255)/256) : blockEqualityCheck fastFamily06 (256*b) (targetBlock 6 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily06 0 targetFrame06Block0000=true
  exact target_bind06_0000

theorem target_family_sizes06 : originalSizesCheck 18 (targetBlock 6)=true := by decide +kernel
#print axioms target_family_sizes06

theorem fast_family_bound06 (i : Nat) (hi : i<targetLengths[6]!) : fastFamily06 i=getNormalizedTarget 6 i := by
  change i<18 at hi
  exact bounded_getter_equality fastFamily06 (targetBlock 6) 18 target_family_blocks06 (checked_original_sizes _ _ target_family_sizes06) i hi
#print axioms fast_family_bound06

end TanukiP62.RawSyndromeCover.TargetLookup

import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind08_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks08 (b : Nat) (hb : b<(43+255)/256) : blockEqualityCheck fastFamily08 (256*b) (targetBlock 8 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily08 0 targetFrame08Block0000=true
  exact target_bind08_0000

theorem target_family_sizes08 : originalSizesCheck 43 (targetBlock 8)=true := by decide +kernel
#print axioms target_family_sizes08

theorem fast_family_bound08 (i : Nat) (hi : i<targetLengths[8]!) : fastFamily08 i=getNormalizedTarget 8 i := by
  change i<43 at hi
  exact bounded_getter_equality fastFamily08 (targetBlock 8) 43 target_family_blocks08 (checked_original_sizes _ _ target_family_sizes08) i hi
#print axioms fast_family_bound08

end TanukiP62.RawSyndromeCover.TargetLookup

import P_6_2.output_graph_raw_syndrome_cover_verification.Agent4TargetBind12_0000
namespace TanukiP62.RawSyndromeCover.TargetLookup
open CertificateData
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem target_family_blocks12 (b : Nat) (hb : b<(191+255)/256) : blockEqualityCheck fastFamily12 (256*b) (targetBlock 12 b)=true := by
  change b<1 at hb
  have he : b=0 := by omega
  subst b
  change blockEqualityCheck fastFamily12 0 targetFrame12Block0000=true
  exact target_bind12_0000

theorem target_family_sizes12 : originalSizesCheck 191 (targetBlock 12)=true := by decide +kernel
#print axioms target_family_sizes12

theorem fast_family_bound12 (i : Nat) (hi : i<targetLengths[12]!) : fastFamily12 i=getNormalizedTarget 12 i := by
  change i<191 at hi
  exact bounded_getter_equality fastFamily12 (targetBlock 12) 191 target_family_blocks12 (checked_original_sizes _ _ target_family_sizes12) i hi
#print axioms fast_family_bound12

end TanukiP62.RawSyndromeCover.TargetLookup

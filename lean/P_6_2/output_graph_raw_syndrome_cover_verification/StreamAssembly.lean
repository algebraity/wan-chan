import P_6_2.output_graph_raw_syndrome_cover_verification.BlockChecks
import P_6_2.output_graph_raw_syndrome_cover_verification.FamilyDomains

namespace TanukiP62.RawSyndromeCover
open CertificateData FiniteCertificateBlocks
noncomputable section
set_option maxHeartbeats 0

/-- Exact block lengths, genuine checks, and global order establish the
complete raw domain through the saved fourteen-family cardinality facts. -/
theorem accepted_frame_of_stream (family : Nat) (hf : family < 14)
    (targetCount : Nat) (target : Nat → Nat) (blocks : Nat → Array RawChoiceRecord)
    (h : CheckedStream (getRawFrame family).expectedLength blocks
      (recordCheck (getRawFrame family) targetCount target) (fun r => r.singletonWord)) :
    AcceptedFrame (getRawFrame family) targetCount target (getRawFrame family).expectedLength
      (fun i => FiniteCertificateBlocks.get blocks i.val) where
  frame := family_frame_domain family hf
  checked i := get_checked _ _ _ _ h i.val i.isLt
  strict := get_strict _ _ _ _ h
  cardinality := family_expected_cardinality family hf

#print axioms accepted_frame_of_stream
end
end TanukiP62.RawSyndromeCover

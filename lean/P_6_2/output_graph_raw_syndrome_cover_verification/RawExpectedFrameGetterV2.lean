import P_6_2.output_graph_raw_syndrome_cover_verification.RawAcceptedFramesV2

namespace TanukiP62.RawSyndromeCover.CertificateData
open FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem hierarchical_length_expected (f : Nat) (hf : f<14) :
    hierarchicalRawLength f=(getRawFrame f).expectedLength := by
  interval_cases f <;> decide +kernel

def expectedFrameRawGet (f : Nat) (i : Fin (getRawFrame f).expectedLength) : RawChoiceRecord :=
  FiniteCertificateBlocks.get (hierarchicalRawBlocks f) i.val

theorem expected_frame_raw_accepted (f : Nat) (hf : f<14) :
    AcceptedFrame (getRawFrame f) targetLengths[f]! (getNormalizedTarget f)
      (getRawFrame f).expectedLength (expectedFrameRawGet f) := by
  have h := hierarchical_raw_accepted f hf
  exact accepted_frame_length_transfer (getRawFrame f) targetLengths[f]! (getNormalizedTarget f)
    (FiniteCertificateBlocks.get (hierarchicalRawBlocks f)) (hierarchical_length_expected f hf) h

#print axioms hierarchical_length_expected
#print axioms expected_frame_raw_accepted
end TanukiP62.RawSyndromeCover.CertificateData

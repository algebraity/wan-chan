import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily13AcceptedV2
import P_6_2.output_graph_raw_syndrome_cover_verification.RawExpectedLengthFacts

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def rawFamily13ExpectedGet (i : Fin (getRawFrame 13).expectedLength) : RawChoiceRecord :=
  FiniteCertificateBlocks.get (joinedBlocks rawFamily13Parts) i.val

theorem rawFamily13_expected_accepted :
    AcceptedFrame (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13)
      (getRawFrame 13).expectedLength rawFamily13ExpectedGet := by
  have hN : (getRawFrame 13).expectedLength=231 := by
    have h := raw_expected_count_frame 13 (by decide)
    change 231=(getRawFrame 13).expectedLength at h
    exact h.symm
  have h := rawFamily13_accepted
  exact accepted_frame_length_transfer (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily13Parts)) hN.symm h

#print axioms rawFamily13_expected_accepted
end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily07Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart07000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily07_parts_checked (p b : Nat) : blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) (rawFamily07Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) (rawPart07000Lookup b)=true
    exact RawPart07000_checked b
  ·
    rw [show rawFamily07Parts p b=#[] by simp only [rawFamily07Parts,if_neg hp]]
    rfl

theorem rawFamily07_parts_size (p b : Nat) (hb : b<32) : (rawFamily07Parts p b).size=min 256 (105-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart07000Lookup b).size=min 256 (105-256*(32*0+b))
    exact RawPart07000_size b hb
  ·
    have he : 105≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily07Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily07_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<105) :
    ((if b=0 then rawFamily07Previous p else rawFamily07Parts p (b-1))[255]!).singletonWord <
      ((rawFamily07Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart07000Previous else rawPart07000Lookup (b-1))[255]!).singletonWord<((rawPart07000Lookup b)[0]!).singletonWord
  exact RawPart07000_boundary b hb hpos hactive

theorem rawFamily07_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<105) : rawFamily07Parts (p-1) 31=rawFamily07Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily07_checkedParts : CheckedParts (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) 105 rawFamily07Parts rawFamily07Previous where
  checked := rawFamily07_parts_checked
  size := rawFamily07_parts_size
  boundary := rawFamily07_parts_boundary
  previous_eq := rawFamily07_previous_eq

theorem rawFamily07_stream : CheckedStream 105 (joinedBlocks rawFamily07Parts) (recordCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily07_checkedParts

theorem rawFamily07_accepted : AcceptedFrame (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) 105 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily07Parts) i.val) := by
  have hN : (getRawFrame 7).expectedLength=105 := by decide +kernel
  have hs : CheckedStream (getRawFrame 7).expectedLength (joinedBlocks rawFamily07Parts) (recordCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily07_stream
  have h := accepted_frame_of_stream 7 (by decide) targetLengths[7]! (getNormalizedTarget 7) (joinedBlocks rawFamily07Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily07Parts)) hN h

#print axioms rawFamily07_stream
#print axioms rawFamily07_accepted

end TanukiP62.RawSyndromeCover.CertificateData

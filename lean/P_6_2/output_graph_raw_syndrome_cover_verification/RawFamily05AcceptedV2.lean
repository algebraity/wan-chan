import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily05Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart05000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily05_parts_checked (p b : Nat) : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (rawFamily05Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (rawPart05000Lookup b)=true
    exact RawPart05000_checked b
  ·
    rw [show rawFamily05Parts p b=#[] by simp only [rawFamily05Parts,if_neg hp]]
    rfl

theorem rawFamily05_parts_size (p b : Nat) (hb : b<32) : (rawFamily05Parts p b).size=min 256 (1540-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart05000Lookup b).size=min 256 (1540-256*(32*0+b))
    exact RawPart05000_size b hb
  ·
    have he : 1540≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily05Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily05_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<1540) :
    ((if b=0 then rawFamily05Previous p else rawFamily05Parts p (b-1))[255]!).singletonWord <
      ((rawFamily05Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart05000Previous else rawPart05000Lookup (b-1))[255]!).singletonWord<((rawPart05000Lookup b)[0]!).singletonWord
  exact RawPart05000_boundary b hb hpos hactive

theorem rawFamily05_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<1540) : rawFamily05Parts (p-1) 31=rawFamily05Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily05_checkedParts : CheckedParts (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) 1540 rawFamily05Parts rawFamily05Previous where
  checked := rawFamily05_parts_checked
  size := rawFamily05_parts_size
  boundary := rawFamily05_parts_boundary
  previous_eq := rawFamily05_previous_eq

theorem rawFamily05_stream : CheckedStream 1540 (joinedBlocks rawFamily05Parts) (recordCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily05_checkedParts

theorem rawFamily05_accepted : AcceptedFrame (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) 1540 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily05Parts) i.val) := by
  have hN : (getRawFrame 5).expectedLength=1540 := by decide +kernel
  have hs : CheckedStream (getRawFrame 5).expectedLength (joinedBlocks rawFamily05Parts) (recordCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily05_stream
  have h := accepted_frame_of_stream 5 (by decide) targetLengths[5]! (getNormalizedTarget 5) (joinedBlocks rawFamily05Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily05Parts)) hN h

#print axioms rawFamily05_stream
#print axioms rawFamily05_accepted

end TanukiP62.RawSyndromeCover.CertificateData

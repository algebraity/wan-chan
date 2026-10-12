import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily12Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart12000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily12_parts_checked (p b : Nat) : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (rawFamily12Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (rawPart12000Lookup b)=true
    exact RawPart12000_checked b
  ·
    rw [show rawFamily12Parts p b=#[] by simp only [rawFamily12Parts,if_neg hp]]
    rfl

theorem rawFamily12_parts_size (p b : Nat) (hb : b<32) : (rawFamily12Parts p b).size=min 256 (1140-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart12000Lookup b).size=min 256 (1140-256*(32*0+b))
    exact RawPart12000_size b hb
  ·
    have he : 1140≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily12Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily12_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<1140) :
    ((if b=0 then rawFamily12Previous p else rawFamily12Parts p (b-1))[255]!).singletonWord <
      ((rawFamily12Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart12000Previous else rawPart12000Lookup (b-1))[255]!).singletonWord<((rawPart12000Lookup b)[0]!).singletonWord
  exact RawPart12000_boundary b hb hpos hactive

theorem rawFamily12_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<1140) : rawFamily12Parts (p-1) 31=rawFamily12Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily12_checkedParts : CheckedParts (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) 1140 rawFamily12Parts rawFamily12Previous where
  checked := rawFamily12_parts_checked
  size := rawFamily12_parts_size
  boundary := rawFamily12_parts_boundary
  previous_eq := rawFamily12_previous_eq

theorem rawFamily12_stream : CheckedStream 1140 (joinedBlocks rawFamily12Parts) (recordCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily12_checkedParts

theorem rawFamily12_accepted : AcceptedFrame (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) 1140 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily12Parts) i.val) := by
  have hN : (getRawFrame 12).expectedLength=1140 := by decide +kernel
  have hs : CheckedStream (getRawFrame 12).expectedLength (joinedBlocks rawFamily12Parts) (recordCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily12_stream
  have h := accepted_frame_of_stream 12 (by decide) targetLengths[12]! (getNormalizedTarget 12) (joinedBlocks rawFamily12Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily12Parts)) hN h

#print axioms rawFamily12_stream
#print axioms rawFamily12_accepted

end TanukiP62.RawSyndromeCover.CertificateData

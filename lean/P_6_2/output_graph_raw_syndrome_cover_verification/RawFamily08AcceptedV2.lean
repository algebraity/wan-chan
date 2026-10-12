import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily08Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart08000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily08_parts_checked (p b : Nat) : blockCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) (rawFamily08Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) (rawPart08000Lookup b)=true
    exact RawPart08000_checked b
  ·
    rw [show rawFamily08Parts p b=#[] by simp only [rawFamily08Parts,if_neg hp]]
    rfl

theorem rawFamily08_parts_size (p b : Nat) (hb : b<32) : (rawFamily08Parts p b).size=min 256 (153-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart08000Lookup b).size=min 256 (153-256*(32*0+b))
    exact RawPart08000_size b hb
  ·
    have he : 153≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily08Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily08_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<153) :
    ((if b=0 then rawFamily08Previous p else rawFamily08Parts p (b-1))[255]!).singletonWord <
      ((rawFamily08Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart08000Previous else rawPart08000Lookup (b-1))[255]!).singletonWord<((rawPart08000Lookup b)[0]!).singletonWord
  exact RawPart08000_boundary b hb hpos hactive

theorem rawFamily08_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<153) : rawFamily08Parts (p-1) 31=rawFamily08Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily08_checkedParts : CheckedParts (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) 153 rawFamily08Parts rawFamily08Previous where
  checked := rawFamily08_parts_checked
  size := rawFamily08_parts_size
  boundary := rawFamily08_parts_boundary
  previous_eq := rawFamily08_previous_eq

theorem rawFamily08_stream : CheckedStream 153 (joinedBlocks rawFamily08Parts) (recordCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily08_checkedParts

theorem rawFamily08_accepted : AcceptedFrame (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8) 153 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily08Parts) i.val) := by
  have hN : (getRawFrame 8).expectedLength=153 := by decide +kernel
  have hs : CheckedStream (getRawFrame 8).expectedLength (joinedBlocks rawFamily08Parts) (recordCheck (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily08_stream
  have h := accepted_frame_of_stream 8 (by decide) targetLengths[8]! (getNormalizedTarget 8) (joinedBlocks rawFamily08Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 8) targetLengths[8]! (getNormalizedTarget 8)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily08Parts)) hN h

#print axioms rawFamily08_stream
#print axioms rawFamily08_accepted

end TanukiP62.RawSyndromeCover.CertificateData

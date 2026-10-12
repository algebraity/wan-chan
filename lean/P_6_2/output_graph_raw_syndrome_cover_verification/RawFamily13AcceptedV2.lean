import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily13Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart13000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily13_parts_checked (p b : Nat) : blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) (rawFamily13Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) (rawPart13000Lookup b)=true
    exact RawPart13000_checked b
  ·
    rw [show rawFamily13Parts p b=#[] by simp only [rawFamily13Parts,if_neg hp]]
    rfl

theorem rawFamily13_parts_size (p b : Nat) (hb : b<32) : (rawFamily13Parts p b).size=min 256 (231-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart13000Lookup b).size=min 256 (231-256*(32*0+b))
    exact RawPart13000_size b hb
  ·
    have he : 231≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily13Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily13_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<231) :
    ((if b=0 then rawFamily13Previous p else rawFamily13Parts p (b-1))[255]!).singletonWord <
      ((rawFamily13Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart13000Previous else rawPart13000Lookup (b-1))[255]!).singletonWord<((rawPart13000Lookup b)[0]!).singletonWord
  exact RawPart13000_boundary b hb hpos hactive

theorem rawFamily13_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<231) : rawFamily13Parts (p-1) 31=rawFamily13Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily13_checkedParts : CheckedParts (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) 231 rawFamily13Parts rawFamily13Previous where
  checked := rawFamily13_parts_checked
  size := rawFamily13_parts_size
  boundary := rawFamily13_parts_boundary
  previous_eq := rawFamily13_previous_eq

theorem rawFamily13_stream : CheckedStream 231 (joinedBlocks rawFamily13Parts) (recordCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily13_checkedParts

theorem rawFamily13_accepted : AcceptedFrame (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) 231 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily13Parts) i.val) := by
  have hN : (getRawFrame 13).expectedLength=231 := by decide +kernel
  have hs : CheckedStream (getRawFrame 13).expectedLength (joinedBlocks rawFamily13Parts) (recordCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily13_stream
  have h := accepted_frame_of_stream 13 (by decide) targetLengths[13]! (getNormalizedTarget 13) (joinedBlocks rawFamily13Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily13Parts)) hN h

#print axioms rawFamily13_stream
#print axioms rawFamily13_accepted

end TanukiP62.RawSyndromeCover.CertificateData

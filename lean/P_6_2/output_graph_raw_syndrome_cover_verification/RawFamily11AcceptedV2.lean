import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily11Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart11000Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart11001Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily11_parts_checked (p b : Nat) : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (rawFamily11Parts p b)=true := by
  by_cases hp : p<2
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (rawPart11000Lookup b)=true
      exact RawPart11000_checked b
    ·
      have he : p=1 := by omega
      subst p
      change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (rawPart11001Lookup b)=true
      exact RawPart11001_checked b
  ·
    rw [show rawFamily11Parts p b=#[] by simp only [rawFamily11Parts,if_neg hp]]
    rfl

theorem rawFamily11_parts_size (p b : Nat) (hb : b<32) : (rawFamily11Parts p b).size=min 256 (8855-256*(32*p+b)) := by
  by_cases hp : p<2
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      change (rawPart11000Lookup b).size=min 256 (8855-256*(32*0+b))
      exact RawPart11000_size b hb
    ·
      have he : p=1 := by omega
      subst p
      change (rawPart11001Lookup b).size=min 256 (8855-256*(32*1+b))
      exact RawPart11001_size b hb
  ·
    have he : 8855≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily11Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily11_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<8855) :
    ((if b=0 then rawFamily11Previous p else rawFamily11Parts p (b-1))[255]!).singletonWord <
      ((rawFamily11Parts p b)[0]!).singletonWord := by
  have hp : p<2 := by omega
  by_cases h1 : p<1
  ·
    have he : p=0 := by omega
    subst p
    change ((if b=0 then rawPart11000Previous else rawPart11000Lookup (b-1))[255]!).singletonWord<((rawPart11000Lookup b)[0]!).singletonWord
    exact RawPart11000_boundary b hb hpos hactive
  ·
    have he : p=1 := by omega
    subst p
    change ((if b=0 then rawPart11001Previous else rawPart11001Lookup (b-1))[255]!).singletonWord<((rawPart11001Lookup b)[0]!).singletonWord
    exact RawPart11001_boundary b hb hpos hactive

theorem rawFamily11_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<8855) : rawFamily11Parts (p-1) 31=rawFamily11Previous p := by
  have hp : p<2 := by omega
  by_cases h1 : p<1
  ·
    have he : p=0 := by omega
    subst p
    omega
  ·
    have he : p=1 := by omega
    subst p
    change rawPart11000Lookup 31=rawPart11001Previous
    rfl

def rawFamily11_checkedParts : CheckedParts (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) 8855 rawFamily11Parts rawFamily11Previous where
  checked := rawFamily11_parts_checked
  size := rawFamily11_parts_size
  boundary := rawFamily11_parts_boundary
  previous_eq := rawFamily11_previous_eq

theorem rawFamily11_stream : CheckedStream 8855 (joinedBlocks rawFamily11Parts) (recordCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily11_checkedParts

theorem rawFamily11_accepted : AcceptedFrame (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) 8855 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily11Parts) i.val) := by
  have hN : (getRawFrame 11).expectedLength=8855 := by decide +kernel
  have hs : CheckedStream (getRawFrame 11).expectedLength (joinedBlocks rawFamily11Parts) (recordCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily11_stream
  have h := accepted_frame_of_stream 11 (by decide) targetLengths[11]! (getNormalizedTarget 11) (joinedBlocks rawFamily11Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily11Parts)) hN h

#print axioms rawFamily11_stream
#print axioms rawFamily11_accepted

end TanukiP62.RawSyndromeCover.CertificateData

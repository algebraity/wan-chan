import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily04Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart04000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily04_parts_checked (p b : Nat) : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (rawFamily04Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (rawPart04000Lookup b)=true
    exact RawPart04000_checked b
  ·
    rw [show rawFamily04Parts p b=#[] by simp only [rawFamily04Parts,if_neg hp]]
    rfl

theorem rawFamily04_parts_size (p b : Nat) (hb : b<32) : (rawFamily04Parts p b).size=min 256 (4845-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart04000Lookup b).size=min 256 (4845-256*(32*0+b))
    exact RawPart04000_size b hb
  ·
    have he : 4845≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily04Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily04_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<4845) :
    ((if b=0 then rawFamily04Previous p else rawFamily04Parts p (b-1))[255]!).singletonWord <
      ((rawFamily04Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart04000Previous else rawPart04000Lookup (b-1))[255]!).singletonWord<((rawPart04000Lookup b)[0]!).singletonWord
  exact RawPart04000_boundary b hb hpos hactive

theorem rawFamily04_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<4845) : rawFamily04Parts (p-1) 31=rawFamily04Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily04_checkedParts : CheckedParts (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) 4845 rawFamily04Parts rawFamily04Previous where
  checked := rawFamily04_parts_checked
  size := rawFamily04_parts_size
  boundary := rawFamily04_parts_boundary
  previous_eq := rawFamily04_previous_eq

theorem rawFamily04_stream : CheckedStream 4845 (joinedBlocks rawFamily04Parts) (recordCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily04_checkedParts

theorem rawFamily04_accepted : AcceptedFrame (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) 4845 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily04Parts) i.val) := by
  have hN : (getRawFrame 4).expectedLength=4845 := by decide +kernel
  have hs : CheckedStream (getRawFrame 4).expectedLength (joinedBlocks rawFamily04Parts) (recordCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily04_stream
  have h := accepted_frame_of_stream 4 (by decide) targetLengths[4]! (getNormalizedTarget 4) (joinedBlocks rawFamily04Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily04Parts)) hN h

#print axioms rawFamily04_stream
#print axioms rawFamily04_accepted

end TanukiP62.RawSyndromeCover.CertificateData

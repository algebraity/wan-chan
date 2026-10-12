import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily06Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart06000Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily06_parts_checked (p b : Nat) : blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (rawFamily06Parts p b)=true := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (rawPart06000Lookup b)=true
    exact RawPart06000_checked b
  ·
    rw [show rawFamily06Parts p b=#[] by simp only [rawFamily06Parts,if_neg hp]]
    rfl

theorem rawFamily06_parts_size (p b : Nat) (hb : b<32) : (rawFamily06Parts p b).size=min 256 (560-256*(32*p+b)) := by
  by_cases hp : p<1
  ·
    have he : p=0 := by omega
    subst p
    change (rawPart06000Lookup b).size=min 256 (560-256*(32*0+b))
    exact RawPart06000_size b hb
  ·
    have he : 560≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily06Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily06_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<560) :
    ((if b=0 then rawFamily06Previous p else rawFamily06Parts p (b-1))[255]!).singletonWord <
      ((rawFamily06Parts p b)[0]!).singletonWord := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  change ((if b=0 then rawPart06000Previous else rawPart06000Lookup (b-1))[255]!).singletonWord<((rawPart06000Lookup b)[0]!).singletonWord
  exact RawPart06000_boundary b hb hpos hactive

theorem rawFamily06_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<560) : rawFamily06Parts (p-1) 31=rawFamily06Previous p := by
  have hp : p<1 := by omega
  have he : p=0 := by omega
  subst p
  omega

def rawFamily06_checkedParts : CheckedParts (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) 560 rawFamily06Parts rawFamily06Previous where
  checked := rawFamily06_parts_checked
  size := rawFamily06_parts_size
  boundary := rawFamily06_parts_boundary
  previous_eq := rawFamily06_previous_eq

theorem rawFamily06_stream : CheckedStream 560 (joinedBlocks rawFamily06Parts) (recordCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily06_checkedParts

theorem rawFamily06_accepted : AcceptedFrame (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) 560 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily06Parts) i.val) := by
  have hN : (getRawFrame 6).expectedLength=560 := by decide +kernel
  have hs : CheckedStream (getRawFrame 6).expectedLength (joinedBlocks rawFamily06Parts) (recordCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily06_stream
  have h := accepted_frame_of_stream 6 (by decide) targetLengths[6]! (getNormalizedTarget 6) (joinedBlocks rawFamily06Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily06Parts)) hN h

#print axioms rawFamily06_stream
#print axioms rawFamily06_accepted

end TanukiP62.RawSyndromeCover.CertificateData

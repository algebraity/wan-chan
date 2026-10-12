import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily03Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03000Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03001Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03002Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03003Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03004Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily03_parts_checked (p b : Nat) : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawFamily03Parts p b)=true := by
  by_cases hp : p<5
  ·
    by_cases h2 : p<2
    ·
      by_cases h1 : p<1
      ·
        have he : p=0 := by omega
        subst p
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03000Lookup b)=true
        exact RawPart03000_checked b
      ·
        have he : p=1 := by omega
        subst p
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03001Lookup b)=true
        exact RawPart03001_checked b
    ·
      by_cases h3 : p<3
      ·
        have he : p=2 := by omega
        subst p
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03002Lookup b)=true
        exact RawPart03002_checked b
      ·
        by_cases h4 : p<4
        ·
          have he : p=3 := by omega
          subst p
          change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03003Lookup b)=true
          exact RawPart03003_checked b
        ·
          have he : p=4 := by omega
          subst p
          change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03004Lookup b)=true
          exact RawPart03004_checked b
  ·
    rw [show rawFamily03Parts p b=#[] by simp only [rawFamily03Parts,if_neg hp]]
    rfl

theorem rawFamily03_parts_size (p b : Nat) (hb : b<32) : (rawFamily03Parts p b).size=min 256 (33649-256*(32*p+b)) := by
  by_cases hp : p<5
  ·
    by_cases h2 : p<2
    ·
      by_cases h1 : p<1
      ·
        have he : p=0 := by omega
        subst p
        change (rawPart03000Lookup b).size=min 256 (33649-256*(32*0+b))
        exact RawPart03000_size b hb
      ·
        have he : p=1 := by omega
        subst p
        change (rawPart03001Lookup b).size=min 256 (33649-256*(32*1+b))
        exact RawPart03001_size b hb
    ·
      by_cases h3 : p<3
      ·
        have he : p=2 := by omega
        subst p
        change (rawPart03002Lookup b).size=min 256 (33649-256*(32*2+b))
        exact RawPart03002_size b hb
      ·
        by_cases h4 : p<4
        ·
          have he : p=3 := by omega
          subst p
          change (rawPart03003Lookup b).size=min 256 (33649-256*(32*3+b))
          exact RawPart03003_size b hb
        ·
          have he : p=4 := by omega
          subst p
          change (rawPart03004Lookup b).size=min 256 (33649-256*(32*4+b))
          exact RawPart03004_size b hb
  ·
    have he : 33649≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily03Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily03_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<33649) :
    ((if b=0 then rawFamily03Previous p else rawFamily03Parts p (b-1))[255]!).singletonWord <
      ((rawFamily03Parts p b)[0]!).singletonWord := by
  have hp : p<5 := by omega
  by_cases h2 : p<2
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      change ((if b=0 then rawPart03000Previous else rawPart03000Lookup (b-1))[255]!).singletonWord<((rawPart03000Lookup b)[0]!).singletonWord
      exact RawPart03000_boundary b hb hpos hactive
    ·
      have he : p=1 := by omega
      subst p
      change ((if b=0 then rawPart03001Previous else rawPart03001Lookup (b-1))[255]!).singletonWord<((rawPart03001Lookup b)[0]!).singletonWord
      exact RawPart03001_boundary b hb hpos hactive
  ·
    by_cases h3 : p<3
    ·
      have he : p=2 := by omega
      subst p
      change ((if b=0 then rawPart03002Previous else rawPart03002Lookup (b-1))[255]!).singletonWord<((rawPart03002Lookup b)[0]!).singletonWord
      exact RawPart03002_boundary b hb hpos hactive
    ·
      by_cases h4 : p<4
      ·
        have he : p=3 := by omega
        subst p
        change ((if b=0 then rawPart03003Previous else rawPart03003Lookup (b-1))[255]!).singletonWord<((rawPart03003Lookup b)[0]!).singletonWord
        exact RawPart03003_boundary b hb hpos hactive
      ·
        have he : p=4 := by omega
        subst p
        change ((if b=0 then rawPart03004Previous else rawPart03004Lookup (b-1))[255]!).singletonWord<((rawPart03004Lookup b)[0]!).singletonWord
        exact RawPart03004_boundary b hb hpos hactive

theorem rawFamily03_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<33649) : rawFamily03Parts (p-1) 31=rawFamily03Previous p := by
  have hp : p<5 := by omega
  by_cases h2 : p<2
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      omega
    ·
      have he : p=1 := by omega
      subst p
      change rawPart03000Lookup 31=rawPart03001Previous
      rfl
  ·
    by_cases h3 : p<3
    ·
      have he : p=2 := by omega
      subst p
      change rawPart03001Lookup 31=rawPart03002Previous
      rfl
    ·
      by_cases h4 : p<4
      ·
        have he : p=3 := by omega
        subst p
        change rawPart03002Lookup 31=rawPart03003Previous
        rfl
      ·
        have he : p=4 := by omega
        subst p
        change rawPart03003Lookup 31=rawPart03004Previous
        rfl

def rawFamily03_checkedParts : CheckedParts (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) 33649 rawFamily03Parts rawFamily03Previous where
  checked := rawFamily03_parts_checked
  size := rawFamily03_parts_size
  boundary := rawFamily03_parts_boundary
  previous_eq := rawFamily03_previous_eq

theorem rawFamily03_stream : CheckedStream 33649 (joinedBlocks rawFamily03Parts) (recordCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily03_checkedParts

theorem rawFamily03_accepted : AcceptedFrame (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) 33649 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily03Parts) i.val) := by
  have hN : (getRawFrame 3).expectedLength=33649 := by decide +kernel
  have hs : CheckedStream (getRawFrame 3).expectedLength (joinedBlocks rawFamily03Parts) (recordCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily03_stream
  have h := accepted_frame_of_stream 3 (by decide) targetLengths[3]! (getNormalizedTarget 3) (joinedBlocks rawFamily03Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily03Parts)) hN h

#print axioms rawFamily03_stream
#print axioms rawFamily03_accepted

end TanukiP62.RawSyndromeCover.CertificateData

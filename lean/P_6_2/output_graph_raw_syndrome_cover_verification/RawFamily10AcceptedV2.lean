import P_6_2.output_graph_raw_syndrome_cover_verification.RawLengthTransfer
import P_6_2.output_graph_raw_syndrome_cover_verification.RawFamily10Parts
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10000Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10001Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10002Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10003Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10004Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10005Accepted
import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10006Accepted

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem rawFamily10_parts_checked (p b : Nat) : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawFamily10Parts p b)=true := by
  by_cases hp : p<7
  ·
    by_cases h3 : p<3
    ·
      by_cases h1 : p<1
      ·
        have he : p=0 := by omega
        subst p
        change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10000Lookup b)=true
        exact RawPart10000_checked b
      ·
        by_cases h2 : p<2
        ·
          have he : p=1 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10001Lookup b)=true
          exact RawPart10001_checked b
        ·
          have he : p=2 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10002Lookup b)=true
          exact RawPart10002_checked b
    ·
      by_cases h5 : p<5
      ·
        by_cases h4 : p<4
        ·
          have he : p=3 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10003Lookup b)=true
          exact RawPart10003_checked b
        ·
          have he : p=4 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10004Lookup b)=true
          exact RawPart10004_checked b
      ·
        by_cases h6 : p<6
        ·
          have he : p=5 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10005Lookup b)=true
          exact RawPart10005_checked b
        ·
          have he : p=6 := by omega
          subst p
          change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10006Lookup b)=true
          exact RawPart10006_checked b
  ·
    rw [show rawFamily10Parts p b=#[] by simp only [rawFamily10Parts,if_neg hp]]
    rfl

theorem rawFamily10_parts_size (p b : Nat) (hb : b<32) : (rawFamily10Parts p b).size=min 256 (53130-256*(32*p+b)) := by
  by_cases hp : p<7
  ·
    by_cases h3 : p<3
    ·
      by_cases h1 : p<1
      ·
        have he : p=0 := by omega
        subst p
        change (rawPart10000Lookup b).size=min 256 (53130-256*(32*0+b))
        exact RawPart10000_size b hb
      ·
        by_cases h2 : p<2
        ·
          have he : p=1 := by omega
          subst p
          change (rawPart10001Lookup b).size=min 256 (53130-256*(32*1+b))
          exact RawPart10001_size b hb
        ·
          have he : p=2 := by omega
          subst p
          change (rawPart10002Lookup b).size=min 256 (53130-256*(32*2+b))
          exact RawPart10002_size b hb
    ·
      by_cases h5 : p<5
      ·
        by_cases h4 : p<4
        ·
          have he : p=3 := by omega
          subst p
          change (rawPart10003Lookup b).size=min 256 (53130-256*(32*3+b))
          exact RawPart10003_size b hb
        ·
          have he : p=4 := by omega
          subst p
          change (rawPart10004Lookup b).size=min 256 (53130-256*(32*4+b))
          exact RawPart10004_size b hb
      ·
        by_cases h6 : p<6
        ·
          have he : p=5 := by omega
          subst p
          change (rawPart10005Lookup b).size=min 256 (53130-256*(32*5+b))
          exact RawPart10005_size b hb
        ·
          have he : p=6 := by omega
          subst p
          change (rawPart10006Lookup b).size=min 256 (53130-256*(32*6+b))
          exact RawPart10006_size b hb
  ·
    have he : 53130≤256*(32*p+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawFamily10Parts,if_neg hp,Array.size_empty,Nat.min_zero]

theorem rawFamily10_parts_boundary (p b : Nat) (hb : b<32) (hpos : 0<32*p+b) (hactive : 256*(32*p+b)<53130) :
    ((if b=0 then rawFamily10Previous p else rawFamily10Parts p (b-1))[255]!).singletonWord <
      ((rawFamily10Parts p b)[0]!).singletonWord := by
  have hp : p<7 := by omega
  by_cases h3 : p<3
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      change ((if b=0 then rawPart10000Previous else rawPart10000Lookup (b-1))[255]!).singletonWord<((rawPart10000Lookup b)[0]!).singletonWord
      exact RawPart10000_boundary b hb hpos hactive
    ·
      by_cases h2 : p<2
      ·
        have he : p=1 := by omega
        subst p
        change ((if b=0 then rawPart10001Previous else rawPart10001Lookup (b-1))[255]!).singletonWord<((rawPart10001Lookup b)[0]!).singletonWord
        exact RawPart10001_boundary b hb hpos hactive
      ·
        have he : p=2 := by omega
        subst p
        change ((if b=0 then rawPart10002Previous else rawPart10002Lookup (b-1))[255]!).singletonWord<((rawPart10002Lookup b)[0]!).singletonWord
        exact RawPart10002_boundary b hb hpos hactive
  ·
    by_cases h5 : p<5
    ·
      by_cases h4 : p<4
      ·
        have he : p=3 := by omega
        subst p
        change ((if b=0 then rawPart10003Previous else rawPart10003Lookup (b-1))[255]!).singletonWord<((rawPart10003Lookup b)[0]!).singletonWord
        exact RawPart10003_boundary b hb hpos hactive
      ·
        have he : p=4 := by omega
        subst p
        change ((if b=0 then rawPart10004Previous else rawPart10004Lookup (b-1))[255]!).singletonWord<((rawPart10004Lookup b)[0]!).singletonWord
        exact RawPart10004_boundary b hb hpos hactive
    ·
      by_cases h6 : p<6
      ·
        have he : p=5 := by omega
        subst p
        change ((if b=0 then rawPart10005Previous else rawPart10005Lookup (b-1))[255]!).singletonWord<((rawPart10005Lookup b)[0]!).singletonWord
        exact RawPart10005_boundary b hb hpos hactive
      ·
        have he : p=6 := by omega
        subst p
        change ((if b=0 then rawPart10006Previous else rawPart10006Lookup (b-1))[255]!).singletonWord<((rawPart10006Lookup b)[0]!).singletonWord
        exact RawPart10006_boundary b hb hpos hactive

theorem rawFamily10_previous_eq (p : Nat) (hp0 : 0<p) (hactive : 256*(32*p)<53130) : rawFamily10Parts (p-1) 31=rawFamily10Previous p := by
  have hp : p<7 := by omega
  by_cases h3 : p<3
  ·
    by_cases h1 : p<1
    ·
      have he : p=0 := by omega
      subst p
      omega
    ·
      by_cases h2 : p<2
      ·
        have he : p=1 := by omega
        subst p
        change rawPart10000Lookup 31=rawPart10001Previous
        rfl
      ·
        have he : p=2 := by omega
        subst p
        change rawPart10001Lookup 31=rawPart10002Previous
        rfl
  ·
    by_cases h5 : p<5
    ·
      by_cases h4 : p<4
      ·
        have he : p=3 := by omega
        subst p
        change rawPart10002Lookup 31=rawPart10003Previous
        rfl
      ·
        have he : p=4 := by omega
        subst p
        change rawPart10003Lookup 31=rawPart10004Previous
        rfl
    ·
      by_cases h6 : p<6
      ·
        have he : p=5 := by omega
        subst p
        change rawPart10004Lookup 31=rawPart10005Previous
        rfl
      ·
        have he : p=6 := by omega
        subst p
        change rawPart10005Lookup 31=rawPart10006Previous
        rfl

def rawFamily10_checkedParts : CheckedParts (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) 53130 rawFamily10Parts rawFamily10Previous where
  checked := rawFamily10_parts_checked
  size := rawFamily10_parts_size
  boundary := rawFamily10_parts_boundary
  previous_eq := rawFamily10_previous_eq

theorem rawFamily10_stream : CheckedStream 53130 (joinedBlocks rawFamily10Parts) (recordCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10)) (fun r => r.singletonWord) :=
  checked_stream_of_parts _ _ _ _ _ _ rawFamily10_checkedParts

theorem rawFamily10_accepted : AcceptedFrame (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) 53130 (fun i => FiniteCertificateBlocks.get (joinedBlocks rawFamily10Parts) i.val) := by
  have hN : (getRawFrame 10).expectedLength=53130 := by decide +kernel
  have hs : CheckedStream (getRawFrame 10).expectedLength (joinedBlocks rawFamily10Parts) (recordCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10)) (fun r => r.singletonWord) := by
    rw [hN]
    exact rawFamily10_stream
  have h := accepted_frame_of_stream 10 (by decide) targetLengths[10]! (getNormalizedTarget 10) (joinedBlocks rawFamily10Parts) hs
  exact accepted_frame_length_transfer (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10)
    (FiniteCertificateBlocks.get (joinedBlocks rawFamily10Parts)) hN h

#print axioms rawFamily10_stream
#print axioms rawFamily10_accepted

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart07000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame07Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart07000_checked (b : Nat) : blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) (rawPart07000Lookup b)=true := by
  by_cases hc : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) rawFrame07Block0000=true
    exact rawFrame07Block0000_checked
  ·
    change blockCheck (getRawFrame 7) targetLengths[7]! (getNormalizedTarget 7) (rawPart07000Lookup b)=true
    rw [show rawPart07000Lookup b=#[] by simp only [rawPart07000Lookup,if_neg hc]]
    rfl

theorem RawPart07000_size (b : Nat) (hb : b<32) : (rawPart07000Lookup b).size=min 256 (105-256*(0+b)) := by
  by_cases hc : b<1
  ·
    have he : b=0 := by omega
    subst b
    change rawFrame07Block0000.size=min 256 (105-256*(0+0))
    have he : min 256 (105-256*(0+0))=105 := by decide +kernel
    rw [he]
    exact beq_iff_eq.mp rawFrame07Block0000_size_checked
  ·
    have he : 105≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart07000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart07000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<105) :
    ((if b=0 then rawPart07000Previous else rawPart07000Lookup (b-1))[255]!).singletonWord <
      ((rawPart07000Lookup b)[0]!).singletonWord := by
  have hc : b<1 := by omega
  have he : b=0 := by omega
  subst b
  omega
#print axioms RawPart07000_checked
#print axioms RawPart07000_size
#print axioms RawPart07000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart13000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame13Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart13000_checked (b : Nat) : blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) (rawPart13000Lookup b)=true := by
  by_cases hc : b<1
  ·
    have he : b=0 := by omega
    subst b
    change blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) rawFrame13Block0000=true
    exact rawFrame13Block0000_checked
  ·
    change blockCheck (getRawFrame 13) targetLengths[13]! (getNormalizedTarget 13) (rawPart13000Lookup b)=true
    rw [show rawPart13000Lookup b=#[] by simp only [rawPart13000Lookup,if_neg hc]]
    rfl

theorem RawPart13000_size (b : Nat) (hb : b<32) : (rawPart13000Lookup b).size=min 256 (231-256*(0+b)) := by
  by_cases hc : b<1
  ·
    have he : b=0 := by omega
    subst b
    change rawFrame13Block0000.size=min 256 (231-256*(0+0))
    have he : min 256 (231-256*(0+0))=231 := by decide +kernel
    rw [he]
    exact beq_iff_eq.mp rawFrame13Block0000_size_checked
  ·
    have he : 231≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart13000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart13000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<231) :
    ((if b=0 then rawPart13000Previous else rawPart13000Lookup (b-1))[255]!).singletonWord <
      ((rawPart13000Lookup b)[0]!).singletonWord := by
  have hc : b<1 := by omega
  have he : b=0 := by omega
  subst b
  omega
#print axioms RawPart13000_checked
#print axioms RawPart13000_size
#print axioms RawPart13000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

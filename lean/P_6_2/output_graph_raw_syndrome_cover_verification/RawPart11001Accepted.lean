import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart11001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part001Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame11Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart11001_checked (b : Nat) : blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (rawPart11001Lookup b)=true := by
  by_cases hc : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0032=true
      exact rawFrame11Block0032_checked
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0033=true
        exact rawFrame11Block0033_checked
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) rawFrame11Block0034=true
        exact rawFrame11Block0034_checked
  ·
    change blockCheck (getRawFrame 11) targetLengths[11]! (getNormalizedTarget 11) (rawPart11001Lookup b)=true
    rw [show rawPart11001Lookup b=#[] by simp only [rawPart11001Lookup,if_neg hc]]
    rfl

theorem RawPart11001_size (b : Nat) (hb : b<32) : (rawPart11001Lookup b).size=min 256 (8855-256*(32+b)) := by
  by_cases hc : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change rawFrame11Block0032.size=min 256 (8855-256*(32+0))
      have he : min 256 (8855-256*(32+0))=256 := by decide +kernel
      rw [he]
      exact beq_iff_eq.mp rawFrame11Block0032_size_checked
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change rawFrame11Block0033.size=min 256 (8855-256*(32+1))
        have he : min 256 (8855-256*(32+1))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame11Block0033_size_checked
      ·
        have he : b=2 := by omega
        subst b
        change rawFrame11Block0034.size=min 256 (8855-256*(32+2))
        have he : min 256 (8855-256*(32+2))=151 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame11Block0034_size_checked
  ·
    have he : 8855≤256*(32+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart11001Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart11001_boundary (b : Nat) (hb : b<32) (hpos : 0<32+b) (hactive : 256*(32+b)<8855) :
    ((if b=0 then rawPart11001Previous else rawPart11001Lookup (b-1))[255]!).singletonWord <
      ((rawPart11001Lookup b)[0]!).singletonWord := by
  have hc : b<3 := by omega
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    change (rawFrame11Block0031[255]!).singletonWord<(rawFrame11Block0032[0]!).singletonWord
    have hs : rawFrame11Block0031.size=256 := beq_iff_eq.mp rawFrame11Block0031_size_checked
    have hh := of_decide_eq_true rawFrame11Block0032_boundary_checked
    simpa only [hs] using hh
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change (rawFrame11Block0032[255]!).singletonWord<(rawFrame11Block0033[0]!).singletonWord
      have hs : rawFrame11Block0032.size=256 := beq_iff_eq.mp rawFrame11Block0032_size_checked
      have hh := of_decide_eq_true rawFrame11Block0033_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=2 := by omega
      subst b
      change (rawFrame11Block0033[255]!).singletonWord<(rawFrame11Block0034[0]!).singletonWord
      have hs : rawFrame11Block0033.size=256 := beq_iff_eq.mp rawFrame11Block0033_size_checked
      have hh := of_decide_eq_true rawFrame11Block0034_boundary_checked
      simpa only [hs] using hh
#print axioms RawPart11001_checked
#print axioms RawPart11001_size
#print axioms RawPart11001_boundary

end TanukiP62.RawSyndromeCover.CertificateData

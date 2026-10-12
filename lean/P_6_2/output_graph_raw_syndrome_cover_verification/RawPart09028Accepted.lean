import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09028Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part028Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part027Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart09028_checked (b : Nat) : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09028Lookup b)=true := by
  by_cases hc : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0896=true
        exact rawFrame09Block0896_checked
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0897=true
        exact rawFrame09Block0897_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0898=true
        exact rawFrame09Block0898_checked
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0899=true
        exact rawFrame09Block0899_checked
  ·
    change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09028Lookup b)=true
    rw [show rawPart09028Lookup b=#[] by simp only [rawPart09028Lookup,if_neg hc]]
    rfl

theorem RawPart09028_size (b : Nat) (hb : b<32) : (rawPart09028Lookup b).size=min 256 (230230-256*(896+b)) := by
  by_cases hc : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change rawFrame09Block0896.size=min 256 (230230-256*(896+0))
        have he : min 256 (230230-256*(896+0))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame09Block0896_size_checked
      ·
        have he : b=1 := by omega
        subst b
        change rawFrame09Block0897.size=min 256 (230230-256*(896+1))
        have he : min 256 (230230-256*(896+1))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame09Block0897_size_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change rawFrame09Block0898.size=min 256 (230230-256*(896+2))
        have he : min 256 (230230-256*(896+2))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame09Block0898_size_checked
      ·
        have he : b=3 := by omega
        subst b
        change rawFrame09Block0899.size=min 256 (230230-256*(896+3))
        have he : min 256 (230230-256*(896+3))=86 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame09Block0899_size_checked
  ·
    have he : 230230≤256*(896+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart09028Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart09028_boundary (b : Nat) (hb : b<32) (hpos : 0<896+b) (hactive : 256*(896+b)<230230) :
    ((if b=0 then rawPart09028Previous else rawPart09028Lookup (b-1))[255]!).singletonWord <
      ((rawPart09028Lookup b)[0]!).singletonWord := by
  have hc : b<4 := by omega
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change (rawFrame09Block0895[255]!).singletonWord<(rawFrame09Block0896[0]!).singletonWord
      have hs : rawFrame09Block0895.size=256 := beq_iff_eq.mp rawFrame09Block0895_size_checked
      have hh := of_decide_eq_true rawFrame09Block0896_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=1 := by omega
      subst b
      change (rawFrame09Block0896[255]!).singletonWord<(rawFrame09Block0897[0]!).singletonWord
      have hs : rawFrame09Block0896.size=256 := beq_iff_eq.mp rawFrame09Block0896_size_checked
      have hh := of_decide_eq_true rawFrame09Block0897_boundary_checked
      simpa only [hs] using hh
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change (rawFrame09Block0897[255]!).singletonWord<(rawFrame09Block0898[0]!).singletonWord
      have hs : rawFrame09Block0897.size=256 := beq_iff_eq.mp rawFrame09Block0897_size_checked
      have hh := of_decide_eq_true rawFrame09Block0898_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=3 := by omega
      subst b
      change (rawFrame09Block0898[255]!).singletonWord<(rawFrame09Block0899[0]!).singletonWord
      have hs : rawFrame09Block0898.size=256 := beq_iff_eq.mp rawFrame09Block0898_size_checked
      have hh := of_decide_eq_true rawFrame09Block0899_boundary_checked
      simpa only [hs] using hh
#print axioms RawPart09028_checked
#print axioms RawPart09028_size
#print axioms RawPart09028_boundary

end TanukiP62.RawSyndromeCover.CertificateData

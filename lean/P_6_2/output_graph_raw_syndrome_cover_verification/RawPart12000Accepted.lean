import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart12000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame12Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart12000_checked (b : Nat) : blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (rawPart12000Lookup b)=true := by
  by_cases hc : b<5
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0000=true
        exact rawFrame12Block0000_checked
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0001=true
        exact rawFrame12Block0001_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0002=true
        exact rawFrame12Block0002_checked
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0003=true
          exact rawFrame12Block0003_checked
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) rawFrame12Block0004=true
          exact rawFrame12Block0004_checked
  ·
    change blockCheck (getRawFrame 12) targetLengths[12]! (getNormalizedTarget 12) (rawPart12000Lookup b)=true
    rw [show rawPart12000Lookup b=#[] by simp only [rawPart12000Lookup,if_neg hc]]
    rfl

theorem RawPart12000_size (b : Nat) (hb : b<32) : (rawPart12000Lookup b).size=min 256 (1140-256*(0+b)) := by
  by_cases hc : b<5
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change rawFrame12Block0000.size=min 256 (1140-256*(0+0))
        have he : min 256 (1140-256*(0+0))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame12Block0000_size_checked
      ·
        have he : b=1 := by omega
        subst b
        change rawFrame12Block0001.size=min 256 (1140-256*(0+1))
        have he : min 256 (1140-256*(0+1))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame12Block0001_size_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change rawFrame12Block0002.size=min 256 (1140-256*(0+2))
        have he : min 256 (1140-256*(0+2))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame12Block0002_size_checked
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change rawFrame12Block0003.size=min 256 (1140-256*(0+3))
          have he : min 256 (1140-256*(0+3))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame12Block0003_size_checked
        ·
          have he : b=4 := by omega
          subst b
          change rawFrame12Block0004.size=min 256 (1140-256*(0+4))
          have he : min 256 (1140-256*(0+4))=116 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame12Block0004_size_checked
  ·
    have he : 1140≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart12000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart12000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<1140) :
    ((if b=0 then rawPart12000Previous else rawPart12000Lookup (b-1))[255]!).singletonWord <
      ((rawPart12000Lookup b)[0]!).singletonWord := by
  have hc : b<5 := by omega
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      omega
    ·
      have he : b=1 := by omega
      subst b
      change (rawFrame12Block0000[255]!).singletonWord<(rawFrame12Block0001[0]!).singletonWord
      have hs : rawFrame12Block0000.size=256 := beq_iff_eq.mp rawFrame12Block0000_size_checked
      have hh := of_decide_eq_true rawFrame12Block0001_boundary_checked
      simpa only [hs] using hh
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change (rawFrame12Block0001[255]!).singletonWord<(rawFrame12Block0002[0]!).singletonWord
      have hs : rawFrame12Block0001.size=256 := beq_iff_eq.mp rawFrame12Block0001_size_checked
      have hh := of_decide_eq_true rawFrame12Block0002_boundary_checked
      simpa only [hs] using hh
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change (rawFrame12Block0002[255]!).singletonWord<(rawFrame12Block0003[0]!).singletonWord
        have hs : rawFrame12Block0002.size=256 := beq_iff_eq.mp rawFrame12Block0002_size_checked
        have hh := of_decide_eq_true rawFrame12Block0003_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=4 := by omega
        subst b
        change (rawFrame12Block0003[255]!).singletonWord<(rawFrame12Block0004[0]!).singletonWord
        have hs : rawFrame12Block0003.size=256 := beq_iff_eq.mp rawFrame12Block0003_size_checked
        have hh := of_decide_eq_true rawFrame12Block0004_boundary_checked
        simpa only [hs] using hh
#print axioms RawPart12000_checked
#print axioms RawPart12000_size
#print axioms RawPart12000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

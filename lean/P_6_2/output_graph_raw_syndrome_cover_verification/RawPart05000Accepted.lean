import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart05000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame05Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart05000_checked (b : Nat) : blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (rawPart05000Lookup b)=true := by
  by_cases hc : b<7
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0000=true
        exact rawFrame05Block0000_checked
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0001=true
          exact rawFrame05Block0001_checked
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0002=true
          exact rawFrame05Block0002_checked
    ·
      by_cases h5 : b<5
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0003=true
          exact rawFrame05Block0003_checked
        ·
          have he : b=4 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0004=true
          exact rawFrame05Block0004_checked
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0005=true
          exact rawFrame05Block0005_checked
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) rawFrame05Block0006=true
          exact rawFrame05Block0006_checked
  ·
    change blockCheck (getRawFrame 5) targetLengths[5]! (getNormalizedTarget 5) (rawPart05000Lookup b)=true
    rw [show rawPart05000Lookup b=#[] by simp only [rawPart05000Lookup,if_neg hc]]
    rfl

theorem RawPart05000_size (b : Nat) (hb : b<32) : (rawPart05000Lookup b).size=min 256 (1540-256*(0+b)) := by
  by_cases hc : b<7
  ·
    by_cases h3 : b<3
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change rawFrame05Block0000.size=min 256 (1540-256*(0+0))
        have he : min 256 (1540-256*(0+0))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame05Block0000_size_checked
      ·
        by_cases h2 : b<2
        ·
          have he : b=1 := by omega
          subst b
          change rawFrame05Block0001.size=min 256 (1540-256*(0+1))
          have he : min 256 (1540-256*(0+1))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0001_size_checked
        ·
          have he : b=2 := by omega
          subst b
          change rawFrame05Block0002.size=min 256 (1540-256*(0+2))
          have he : min 256 (1540-256*(0+2))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0002_size_checked
    ·
      by_cases h5 : b<5
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change rawFrame05Block0003.size=min 256 (1540-256*(0+3))
          have he : min 256 (1540-256*(0+3))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0003_size_checked
        ·
          have he : b=4 := by omega
          subst b
          change rawFrame05Block0004.size=min 256 (1540-256*(0+4))
          have he : min 256 (1540-256*(0+4))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0004_size_checked
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change rawFrame05Block0005.size=min 256 (1540-256*(0+5))
          have he : min 256 (1540-256*(0+5))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0005_size_checked
        ·
          have he : b=6 := by omega
          subst b
          change rawFrame05Block0006.size=min 256 (1540-256*(0+6))
          have he : min 256 (1540-256*(0+6))=4 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame05Block0006_size_checked
  ·
    have he : 1540≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart05000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart05000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<1540) :
    ((if b=0 then rawPart05000Previous else rawPart05000Lookup (b-1))[255]!).singletonWord <
      ((rawPart05000Lookup b)[0]!).singletonWord := by
  have hc : b<7 := by omega
  by_cases h3 : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      omega
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change (rawFrame05Block0000[255]!).singletonWord<(rawFrame05Block0001[0]!).singletonWord
        have hs : rawFrame05Block0000.size=256 := beq_iff_eq.mp rawFrame05Block0000_size_checked
        have hh := of_decide_eq_true rawFrame05Block0001_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=2 := by omega
        subst b
        change (rawFrame05Block0001[255]!).singletonWord<(rawFrame05Block0002[0]!).singletonWord
        have hs : rawFrame05Block0001.size=256 := beq_iff_eq.mp rawFrame05Block0001_size_checked
        have hh := of_decide_eq_true rawFrame05Block0002_boundary_checked
        simpa only [hs] using hh
  ·
    by_cases h5 : b<5
    ·
      by_cases h4 : b<4
      ·
        have he : b=3 := by omega
        subst b
        change (rawFrame05Block0002[255]!).singletonWord<(rawFrame05Block0003[0]!).singletonWord
        have hs : rawFrame05Block0002.size=256 := beq_iff_eq.mp rawFrame05Block0002_size_checked
        have hh := of_decide_eq_true rawFrame05Block0003_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=4 := by omega
        subst b
        change (rawFrame05Block0003[255]!).singletonWord<(rawFrame05Block0004[0]!).singletonWord
        have hs : rawFrame05Block0003.size=256 := beq_iff_eq.mp rawFrame05Block0003_size_checked
        have hh := of_decide_eq_true rawFrame05Block0004_boundary_checked
        simpa only [hs] using hh
    ·
      by_cases h6 : b<6
      ·
        have he : b=5 := by omega
        subst b
        change (rawFrame05Block0004[255]!).singletonWord<(rawFrame05Block0005[0]!).singletonWord
        have hs : rawFrame05Block0004.size=256 := beq_iff_eq.mp rawFrame05Block0004_size_checked
        have hh := of_decide_eq_true rawFrame05Block0005_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=6 := by omega
        subst b
        change (rawFrame05Block0005[255]!).singletonWord<(rawFrame05Block0006[0]!).singletonWord
        have hs : rawFrame05Block0005.size=256 := beq_iff_eq.mp rawFrame05Block0005_size_checked
        have hh := of_decide_eq_true rawFrame05Block0006_boundary_checked
        simpa only [hs] using hh
#print axioms RawPart05000_checked
#print axioms RawPart05000_size
#print axioms RawPart05000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

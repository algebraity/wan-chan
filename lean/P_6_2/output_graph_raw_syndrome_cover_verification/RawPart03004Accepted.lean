import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart03004Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part004Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame03Part003Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart03004_checked (b : Nat) : blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03004Lookup b)=true := by
  by_cases hc : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0128=true
        exact rawFrame03Block0128_checked
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0129=true
        exact rawFrame03Block0129_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0130=true
        exact rawFrame03Block0130_checked
      ·
        have he : b=3 := by omega
        subst b
        change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) rawFrame03Block0131=true
        exact rawFrame03Block0131_checked
  ·
    change blockCheck (getRawFrame 3) targetLengths[3]! (getNormalizedTarget 3) (rawPart03004Lookup b)=true
    rw [show rawPart03004Lookup b=#[] by simp only [rawPart03004Lookup,if_neg hc]]
    rfl

theorem RawPart03004_size (b : Nat) (hb : b<32) : (rawPart03004Lookup b).size=min 256 (33649-256*(128+b)) := by
  by_cases hc : b<4
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change rawFrame03Block0128.size=min 256 (33649-256*(128+0))
        have he : min 256 (33649-256*(128+0))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame03Block0128_size_checked
      ·
        have he : b=1 := by omega
        subst b
        change rawFrame03Block0129.size=min 256 (33649-256*(128+1))
        have he : min 256 (33649-256*(128+1))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame03Block0129_size_checked
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change rawFrame03Block0130.size=min 256 (33649-256*(128+2))
        have he : min 256 (33649-256*(128+2))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame03Block0130_size_checked
      ·
        have he : b=3 := by omega
        subst b
        change rawFrame03Block0131.size=min 256 (33649-256*(128+3))
        have he : min 256 (33649-256*(128+3))=113 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame03Block0131_size_checked
  ·
    have he : 33649≤256*(128+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart03004Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart03004_boundary (b : Nat) (hb : b<32) (hpos : 0<128+b) (hactive : 256*(128+b)<33649) :
    ((if b=0 then rawPart03004Previous else rawPart03004Lookup (b-1))[255]!).singletonWord <
      ((rawPart03004Lookup b)[0]!).singletonWord := by
  have hc : b<4 := by omega
  by_cases h2 : b<2
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change (rawFrame03Block0127[255]!).singletonWord<(rawFrame03Block0128[0]!).singletonWord
      have hs : rawFrame03Block0127.size=256 := beq_iff_eq.mp rawFrame03Block0127_size_checked
      have hh := of_decide_eq_true rawFrame03Block0128_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=1 := by omega
      subst b
      change (rawFrame03Block0128[255]!).singletonWord<(rawFrame03Block0129[0]!).singletonWord
      have hs : rawFrame03Block0128.size=256 := beq_iff_eq.mp rawFrame03Block0128_size_checked
      have hh := of_decide_eq_true rawFrame03Block0129_boundary_checked
      simpa only [hs] using hh
  ·
    by_cases h3 : b<3
    ·
      have he : b=2 := by omega
      subst b
      change (rawFrame03Block0129[255]!).singletonWord<(rawFrame03Block0130[0]!).singletonWord
      have hs : rawFrame03Block0129.size=256 := beq_iff_eq.mp rawFrame03Block0129_size_checked
      have hh := of_decide_eq_true rawFrame03Block0130_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=3 := by omega
      subst b
      change (rawFrame03Block0130[255]!).singletonWord<(rawFrame03Block0131[0]!).singletonWord
      have hs : rawFrame03Block0130.size=256 := beq_iff_eq.mp rawFrame03Block0130_size_checked
      have hh := of_decide_eq_true rawFrame03Block0131_boundary_checked
      simpa only [hs] using hh
#print axioms RawPart03004_checked
#print axioms RawPart03004_size
#print axioms RawPart03004_boundary

end TanukiP62.RawSyndromeCover.CertificateData

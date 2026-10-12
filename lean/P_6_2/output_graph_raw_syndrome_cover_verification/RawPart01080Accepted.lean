import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01080Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part080Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part079Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01080_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01080Lookup b)=true := by
  by_cases hc : b<10
  ·
    by_cases h5 : b<5
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2560=true
          exact rawFrame01Block2560_checked
        ·
          have he : b=1 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2561=true
          exact rawFrame01Block2561_checked
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2562=true
          exact rawFrame01Block2562_checked
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2563=true
            exact rawFrame01Block2563_checked
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2564=true
            exact rawFrame01Block2564_checked
    ·
      by_cases h7 : b<7
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2565=true
          exact rawFrame01Block2565_checked
        ·
          have he : b=6 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2566=true
          exact rawFrame01Block2566_checked
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2567=true
          exact rawFrame01Block2567_checked
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2568=true
            exact rawFrame01Block2568_checked
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2569=true
            exact rawFrame01Block2569_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01080Lookup b)=true
    rw [show rawPart01080Lookup b=#[] by simp only [rawPart01080Lookup,if_neg hc]]
    rfl

theorem RawPart01080_size (b : Nat) (hb : b<32) : (rawPart01080Lookup b).size=min 256 (657800-256*(2560+b)) := by
  by_cases hc : b<10
  ·
    by_cases h5 : b<5
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change rawFrame01Block2560.size=min 256 (657800-256*(2560+0))
          have he : min 256 (657800-256*(2560+0))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2560_size_checked
        ·
          have he : b=1 := by omega
          subst b
          change rawFrame01Block2561.size=min 256 (657800-256*(2560+1))
          have he : min 256 (657800-256*(2560+1))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2561_size_checked
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change rawFrame01Block2562.size=min 256 (657800-256*(2560+2))
          have he : min 256 (657800-256*(2560+2))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2562_size_checked
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change rawFrame01Block2563.size=min 256 (657800-256*(2560+3))
            have he : min 256 (657800-256*(2560+3))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame01Block2563_size_checked
          ·
            have he : b=4 := by omega
            subst b
            change rawFrame01Block2564.size=min 256 (657800-256*(2560+4))
            have he : min 256 (657800-256*(2560+4))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame01Block2564_size_checked
    ·
      by_cases h7 : b<7
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change rawFrame01Block2565.size=min 256 (657800-256*(2560+5))
          have he : min 256 (657800-256*(2560+5))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2565_size_checked
        ·
          have he : b=6 := by omega
          subst b
          change rawFrame01Block2566.size=min 256 (657800-256*(2560+6))
          have he : min 256 (657800-256*(2560+6))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2566_size_checked
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change rawFrame01Block2567.size=min 256 (657800-256*(2560+7))
          have he : min 256 (657800-256*(2560+7))=256 := by decide +kernel
          rw [he]
          exact beq_iff_eq.mp rawFrame01Block2567_size_checked
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change rawFrame01Block2568.size=min 256 (657800-256*(2560+8))
            have he : min 256 (657800-256*(2560+8))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame01Block2568_size_checked
          ·
            have he : b=9 := by omega
            subst b
            change rawFrame01Block2569.size=min 256 (657800-256*(2560+9))
            have he : min 256 (657800-256*(2560+9))=136 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame01Block2569_size_checked
  ·
    have he : 657800≤256*(2560+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01080Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01080_boundary (b : Nat) (hb : b<32) (hpos : 0<2560+b) (hactive : 256*(2560+b)<657800) :
    ((if b=0 then rawPart01080Previous else rawPart01080Lookup (b-1))[255]!).singletonWord <
      ((rawPart01080Lookup b)[0]!).singletonWord := by
  have hc : b<10 := by omega
  by_cases h5 : b<5
  ·
    by_cases h2 : b<2
    ·
      by_cases h1 : b<1
      ·
        have he : b=0 := by omega
        subst b
        change (rawFrame01Block2559[255]!).singletonWord<(rawFrame01Block2560[0]!).singletonWord
        have hs : rawFrame01Block2559.size=256 := beq_iff_eq.mp rawFrame01Block2559_size_checked
        have hh := of_decide_eq_true rawFrame01Block2560_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=1 := by omega
        subst b
        change (rawFrame01Block2560[255]!).singletonWord<(rawFrame01Block2561[0]!).singletonWord
        have hs : rawFrame01Block2560.size=256 := beq_iff_eq.mp rawFrame01Block2560_size_checked
        have hh := of_decide_eq_true rawFrame01Block2561_boundary_checked
        simpa only [hs] using hh
    ·
      by_cases h3 : b<3
      ·
        have he : b=2 := by omega
        subst b
        change (rawFrame01Block2561[255]!).singletonWord<(rawFrame01Block2562[0]!).singletonWord
        have hs : rawFrame01Block2561.size=256 := beq_iff_eq.mp rawFrame01Block2561_size_checked
        have hh := of_decide_eq_true rawFrame01Block2562_boundary_checked
        simpa only [hs] using hh
      ·
        by_cases h4 : b<4
        ·
          have he : b=3 := by omega
          subst b
          change (rawFrame01Block2562[255]!).singletonWord<(rawFrame01Block2563[0]!).singletonWord
          have hs : rawFrame01Block2562.size=256 := beq_iff_eq.mp rawFrame01Block2562_size_checked
          have hh := of_decide_eq_true rawFrame01Block2563_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=4 := by omega
          subst b
          change (rawFrame01Block2563[255]!).singletonWord<(rawFrame01Block2564[0]!).singletonWord
          have hs : rawFrame01Block2563.size=256 := beq_iff_eq.mp rawFrame01Block2563_size_checked
          have hh := of_decide_eq_true rawFrame01Block2564_boundary_checked
          simpa only [hs] using hh
  ·
    by_cases h7 : b<7
    ·
      by_cases h6 : b<6
      ·
        have he : b=5 := by omega
        subst b
        change (rawFrame01Block2564[255]!).singletonWord<(rawFrame01Block2565[0]!).singletonWord
        have hs : rawFrame01Block2564.size=256 := beq_iff_eq.mp rawFrame01Block2564_size_checked
        have hh := of_decide_eq_true rawFrame01Block2565_boundary_checked
        simpa only [hs] using hh
      ·
        have he : b=6 := by omega
        subst b
        change (rawFrame01Block2565[255]!).singletonWord<(rawFrame01Block2566[0]!).singletonWord
        have hs : rawFrame01Block2565.size=256 := beq_iff_eq.mp rawFrame01Block2565_size_checked
        have hh := of_decide_eq_true rawFrame01Block2566_boundary_checked
        simpa only [hs] using hh
    ·
      by_cases h8 : b<8
      ·
        have he : b=7 := by omega
        subst b
        change (rawFrame01Block2566[255]!).singletonWord<(rawFrame01Block2567[0]!).singletonWord
        have hs : rawFrame01Block2566.size=256 := beq_iff_eq.mp rawFrame01Block2566_size_checked
        have hh := of_decide_eq_true rawFrame01Block2567_boundary_checked
        simpa only [hs] using hh
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change (rawFrame01Block2567[255]!).singletonWord<(rawFrame01Block2568[0]!).singletonWord
          have hs : rawFrame01Block2567.size=256 := beq_iff_eq.mp rawFrame01Block2567_size_checked
          have hh := of_decide_eq_true rawFrame01Block2568_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=9 := by omega
          subst b
          change (rawFrame01Block2568[255]!).singletonWord<(rawFrame01Block2569[0]!).singletonWord
          have hs : rawFrame01Block2568.size=256 := beq_iff_eq.mp rawFrame01Block2568_size_checked
          have hh := of_decide_eq_true rawFrame01Block2569_boundary_checked
          simpa only [hs] using hh
#print axioms RawPart01080_checked
#print axioms RawPart01080_size
#print axioms RawPart01080_boundary

end TanukiP62.RawSyndromeCover.CertificateData

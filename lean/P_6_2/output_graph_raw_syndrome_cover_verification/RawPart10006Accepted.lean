import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart10006Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part006Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame10Part005Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart10006_checked (b : Nat) : blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10006Lookup b)=true := by
  by_cases hc : b<16
  ·
    by_cases h8 : b<8
    ·
      by_cases h4 : b<4
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0192=true
            exact rawFrame10Block0192_checked
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0193=true
            exact rawFrame10Block0193_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0194=true
            exact rawFrame10Block0194_checked
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0195=true
            exact rawFrame10Block0195_checked
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0196=true
            exact rawFrame10Block0196_checked
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0197=true
            exact rawFrame10Block0197_checked
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0198=true
            exact rawFrame10Block0198_checked
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0199=true
            exact rawFrame10Block0199_checked
    ·
      by_cases h12 : b<12
      ·
        by_cases h10 : b<10
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0200=true
            exact rawFrame10Block0200_checked
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0201=true
            exact rawFrame10Block0201_checked
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0202=true
            exact rawFrame10Block0202_checked
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0203=true
            exact rawFrame10Block0203_checked
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0204=true
            exact rawFrame10Block0204_checked
          ·
            have he : b=13 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0205=true
            exact rawFrame10Block0205_checked
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0206=true
            exact rawFrame10Block0206_checked
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) rawFrame10Block0207=true
            exact rawFrame10Block0207_checked
  ·
    change blockCheck (getRawFrame 10) targetLengths[10]! (getNormalizedTarget 10) (rawPart10006Lookup b)=true
    rw [show rawPart10006Lookup b=#[] by simp only [rawPart10006Lookup,if_neg hc]]
    rfl

theorem RawPart10006_size (b : Nat) (hb : b<32) : (rawPart10006Lookup b).size=min 256 (53130-256*(192+b)) := by
  by_cases hc : b<16
  ·
    by_cases h8 : b<8
    ·
      by_cases h4 : b<4
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change rawFrame10Block0192.size=min 256 (53130-256*(192+0))
            have he : min 256 (53130-256*(192+0))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0192_size_checked
          ·
            have he : b=1 := by omega
            subst b
            change rawFrame10Block0193.size=min 256 (53130-256*(192+1))
            have he : min 256 (53130-256*(192+1))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0193_size_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change rawFrame10Block0194.size=min 256 (53130-256*(192+2))
            have he : min 256 (53130-256*(192+2))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0194_size_checked
          ·
            have he : b=3 := by omega
            subst b
            change rawFrame10Block0195.size=min 256 (53130-256*(192+3))
            have he : min 256 (53130-256*(192+3))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0195_size_checked
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change rawFrame10Block0196.size=min 256 (53130-256*(192+4))
            have he : min 256 (53130-256*(192+4))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0196_size_checked
          ·
            have he : b=5 := by omega
            subst b
            change rawFrame10Block0197.size=min 256 (53130-256*(192+5))
            have he : min 256 (53130-256*(192+5))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0197_size_checked
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change rawFrame10Block0198.size=min 256 (53130-256*(192+6))
            have he : min 256 (53130-256*(192+6))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0198_size_checked
          ·
            have he : b=7 := by omega
            subst b
            change rawFrame10Block0199.size=min 256 (53130-256*(192+7))
            have he : min 256 (53130-256*(192+7))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0199_size_checked
    ·
      by_cases h12 : b<12
      ·
        by_cases h10 : b<10
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change rawFrame10Block0200.size=min 256 (53130-256*(192+8))
            have he : min 256 (53130-256*(192+8))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0200_size_checked
          ·
            have he : b=9 := by omega
            subst b
            change rawFrame10Block0201.size=min 256 (53130-256*(192+9))
            have he : min 256 (53130-256*(192+9))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0201_size_checked
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change rawFrame10Block0202.size=min 256 (53130-256*(192+10))
            have he : min 256 (53130-256*(192+10))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0202_size_checked
          ·
            have he : b=11 := by omega
            subst b
            change rawFrame10Block0203.size=min 256 (53130-256*(192+11))
            have he : min 256 (53130-256*(192+11))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0203_size_checked
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change rawFrame10Block0204.size=min 256 (53130-256*(192+12))
            have he : min 256 (53130-256*(192+12))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0204_size_checked
          ·
            have he : b=13 := by omega
            subst b
            change rawFrame10Block0205.size=min 256 (53130-256*(192+13))
            have he : min 256 (53130-256*(192+13))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0205_size_checked
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change rawFrame10Block0206.size=min 256 (53130-256*(192+14))
            have he : min 256 (53130-256*(192+14))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0206_size_checked
          ·
            have he : b=15 := by omega
            subst b
            change rawFrame10Block0207.size=min 256 (53130-256*(192+15))
            have he : min 256 (53130-256*(192+15))=138 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame10Block0207_size_checked
  ·
    have he : 53130≤256*(192+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart10006Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart10006_boundary (b : Nat) (hb : b<32) (hpos : 0<192+b) (hactive : 256*(192+b)<53130) :
    ((if b=0 then rawPart10006Previous else rawPart10006Lookup (b-1))[255]!).singletonWord <
      ((rawPart10006Lookup b)[0]!).singletonWord := by
  have hc : b<16 := by omega
  by_cases h8 : b<8
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change (rawFrame10Block0191[255]!).singletonWord<(rawFrame10Block0192[0]!).singletonWord
          have hs : rawFrame10Block0191.size=256 := beq_iff_eq.mp rawFrame10Block0191_size_checked
          have hh := of_decide_eq_true rawFrame10Block0192_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=1 := by omega
          subst b
          change (rawFrame10Block0192[255]!).singletonWord<(rawFrame10Block0193[0]!).singletonWord
          have hs : rawFrame10Block0192.size=256 := beq_iff_eq.mp rawFrame10Block0192_size_checked
          have hh := of_decide_eq_true rawFrame10Block0193_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change (rawFrame10Block0193[255]!).singletonWord<(rawFrame10Block0194[0]!).singletonWord
          have hs : rawFrame10Block0193.size=256 := beq_iff_eq.mp rawFrame10Block0193_size_checked
          have hh := of_decide_eq_true rawFrame10Block0194_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=3 := by omega
          subst b
          change (rawFrame10Block0194[255]!).singletonWord<(rawFrame10Block0195[0]!).singletonWord
          have hs : rawFrame10Block0194.size=256 := beq_iff_eq.mp rawFrame10Block0194_size_checked
          have hh := of_decide_eq_true rawFrame10Block0195_boundary_checked
          simpa only [hs] using hh
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change (rawFrame10Block0195[255]!).singletonWord<(rawFrame10Block0196[0]!).singletonWord
          have hs : rawFrame10Block0195.size=256 := beq_iff_eq.mp rawFrame10Block0195_size_checked
          have hh := of_decide_eq_true rawFrame10Block0196_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=5 := by omega
          subst b
          change (rawFrame10Block0196[255]!).singletonWord<(rawFrame10Block0197[0]!).singletonWord
          have hs : rawFrame10Block0196.size=256 := beq_iff_eq.mp rawFrame10Block0196_size_checked
          have hh := of_decide_eq_true rawFrame10Block0197_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change (rawFrame10Block0197[255]!).singletonWord<(rawFrame10Block0198[0]!).singletonWord
          have hs : rawFrame10Block0197.size=256 := beq_iff_eq.mp rawFrame10Block0197_size_checked
          have hh := of_decide_eq_true rawFrame10Block0198_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=7 := by omega
          subst b
          change (rawFrame10Block0198[255]!).singletonWord<(rawFrame10Block0199[0]!).singletonWord
          have hs : rawFrame10Block0198.size=256 := beq_iff_eq.mp rawFrame10Block0198_size_checked
          have hh := of_decide_eq_true rawFrame10Block0199_boundary_checked
          simpa only [hs] using hh
  ·
    by_cases h12 : b<12
    ·
      by_cases h10 : b<10
      ·
        by_cases h9 : b<9
        ·
          have he : b=8 := by omega
          subst b
          change (rawFrame10Block0199[255]!).singletonWord<(rawFrame10Block0200[0]!).singletonWord
          have hs : rawFrame10Block0199.size=256 := beq_iff_eq.mp rawFrame10Block0199_size_checked
          have hh := of_decide_eq_true rawFrame10Block0200_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=9 := by omega
          subst b
          change (rawFrame10Block0200[255]!).singletonWord<(rawFrame10Block0201[0]!).singletonWord
          have hs : rawFrame10Block0200.size=256 := beq_iff_eq.mp rawFrame10Block0200_size_checked
          have hh := of_decide_eq_true rawFrame10Block0201_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change (rawFrame10Block0201[255]!).singletonWord<(rawFrame10Block0202[0]!).singletonWord
          have hs : rawFrame10Block0201.size=256 := beq_iff_eq.mp rawFrame10Block0201_size_checked
          have hh := of_decide_eq_true rawFrame10Block0202_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=11 := by omega
          subst b
          change (rawFrame10Block0202[255]!).singletonWord<(rawFrame10Block0203[0]!).singletonWord
          have hs : rawFrame10Block0202.size=256 := beq_iff_eq.mp rawFrame10Block0202_size_checked
          have hh := of_decide_eq_true rawFrame10Block0203_boundary_checked
          simpa only [hs] using hh
    ·
      by_cases h14 : b<14
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change (rawFrame10Block0203[255]!).singletonWord<(rawFrame10Block0204[0]!).singletonWord
          have hs : rawFrame10Block0203.size=256 := beq_iff_eq.mp rawFrame10Block0203_size_checked
          have hh := of_decide_eq_true rawFrame10Block0204_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=13 := by omega
          subst b
          change (rawFrame10Block0204[255]!).singletonWord<(rawFrame10Block0205[0]!).singletonWord
          have hs : rawFrame10Block0204.size=256 := beq_iff_eq.mp rawFrame10Block0204_size_checked
          have hh := of_decide_eq_true rawFrame10Block0205_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change (rawFrame10Block0205[255]!).singletonWord<(rawFrame10Block0206[0]!).singletonWord
          have hs : rawFrame10Block0205.size=256 := beq_iff_eq.mp rawFrame10Block0205_size_checked
          have hh := of_decide_eq_true rawFrame10Block0206_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=15 := by omega
          subst b
          change (rawFrame10Block0206[255]!).singletonWord<(rawFrame10Block0207[0]!).singletonWord
          have hs : rawFrame10Block0206.size=256 := beq_iff_eq.mp rawFrame10Block0206_size_checked
          have hh := of_decide_eq_true rawFrame10Block0207_boundary_checked
          simpa only [hs] using hh
#print axioms RawPart10006_checked
#print axioms RawPart10006_size
#print axioms RawPart10006_boundary

end TanukiP62.RawSyndromeCover.CertificateData

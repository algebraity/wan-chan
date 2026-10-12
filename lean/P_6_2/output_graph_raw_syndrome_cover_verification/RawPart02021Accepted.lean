import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart02021Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part021Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame02Part020Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart02021_checked (b : Nat) : blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02021Lookup b)=true := by
  by_cases hc : b<20
  ·
    by_cases h10 : b<10
    ·
      by_cases h5 : b<5
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0672=true
            exact rawFrame02Block0672_checked
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0673=true
            exact rawFrame02Block0673_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0674=true
            exact rawFrame02Block0674_checked
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0675=true
              exact rawFrame02Block0675_checked
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0676=true
              exact rawFrame02Block0676_checked
      ·
        by_cases h7 : b<7
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0677=true
            exact rawFrame02Block0677_checked
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0678=true
            exact rawFrame02Block0678_checked
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0679=true
            exact rawFrame02Block0679_checked
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0680=true
              exact rawFrame02Block0680_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0681=true
              exact rawFrame02Block0681_checked
    ·
      by_cases h15 : b<15
      ·
        by_cases h12 : b<12
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0682=true
            exact rawFrame02Block0682_checked
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0683=true
            exact rawFrame02Block0683_checked
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0684=true
            exact rawFrame02Block0684_checked
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0685=true
              exact rawFrame02Block0685_checked
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0686=true
              exact rawFrame02Block0686_checked
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0687=true
            exact rawFrame02Block0687_checked
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0688=true
            exact rawFrame02Block0688_checked
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0689=true
            exact rawFrame02Block0689_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0690=true
              exact rawFrame02Block0690_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) rawFrame02Block0691=true
              exact rawFrame02Block0691_checked
  ·
    change blockCheck (getRawFrame 2) targetLengths[2]! (getNormalizedTarget 2) (rawPart02021Lookup b)=true
    rw [show rawPart02021Lookup b=#[] by simp only [rawPart02021Lookup,if_neg hc]]
    rfl

theorem RawPart02021_size (b : Nat) (hb : b<32) : (rawPart02021Lookup b).size=min 256 (177100-256*(672+b)) := by
  by_cases hc : b<20
  ·
    by_cases h10 : b<10
    ·
      by_cases h5 : b<5
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change rawFrame02Block0672.size=min 256 (177100-256*(672+0))
            have he : min 256 (177100-256*(672+0))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0672_size_checked
          ·
            have he : b=1 := by omega
            subst b
            change rawFrame02Block0673.size=min 256 (177100-256*(672+1))
            have he : min 256 (177100-256*(672+1))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0673_size_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change rawFrame02Block0674.size=min 256 (177100-256*(672+2))
            have he : min 256 (177100-256*(672+2))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0674_size_checked
          ·
            by_cases h4 : b<4
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame02Block0675.size=min 256 (177100-256*(672+3))
              have he : min 256 (177100-256*(672+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0675_size_checked
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame02Block0676.size=min 256 (177100-256*(672+4))
              have he : min 256 (177100-256*(672+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0676_size_checked
      ·
        by_cases h7 : b<7
        ·
          by_cases h6 : b<6
          ·
            have he : b=5 := by omega
            subst b
            change rawFrame02Block0677.size=min 256 (177100-256*(672+5))
            have he : min 256 (177100-256*(672+5))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0677_size_checked
          ·
            have he : b=6 := by omega
            subst b
            change rawFrame02Block0678.size=min 256 (177100-256*(672+6))
            have he : min 256 (177100-256*(672+6))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0678_size_checked
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change rawFrame02Block0679.size=min 256 (177100-256*(672+7))
            have he : min 256 (177100-256*(672+7))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0679_size_checked
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame02Block0680.size=min 256 (177100-256*(672+8))
              have he : min 256 (177100-256*(672+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0680_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame02Block0681.size=min 256 (177100-256*(672+9))
              have he : min 256 (177100-256*(672+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0681_size_checked
    ·
      by_cases h15 : b<15
      ·
        by_cases h12 : b<12
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change rawFrame02Block0682.size=min 256 (177100-256*(672+10))
            have he : min 256 (177100-256*(672+10))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0682_size_checked
          ·
            have he : b=11 := by omega
            subst b
            change rawFrame02Block0683.size=min 256 (177100-256*(672+11))
            have he : min 256 (177100-256*(672+11))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0683_size_checked
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change rawFrame02Block0684.size=min 256 (177100-256*(672+12))
            have he : min 256 (177100-256*(672+12))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0684_size_checked
          ·
            by_cases h14 : b<14
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame02Block0685.size=min 256 (177100-256*(672+13))
              have he : min 256 (177100-256*(672+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0685_size_checked
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame02Block0686.size=min 256 (177100-256*(672+14))
              have he : min 256 (177100-256*(672+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0686_size_checked
      ·
        by_cases h17 : b<17
        ·
          by_cases h16 : b<16
          ·
            have he : b=15 := by omega
            subst b
            change rawFrame02Block0687.size=min 256 (177100-256*(672+15))
            have he : min 256 (177100-256*(672+15))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0687_size_checked
          ·
            have he : b=16 := by omega
            subst b
            change rawFrame02Block0688.size=min 256 (177100-256*(672+16))
            have he : min 256 (177100-256*(672+16))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0688_size_checked
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change rawFrame02Block0689.size=min 256 (177100-256*(672+17))
            have he : min 256 (177100-256*(672+17))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame02Block0689_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame02Block0690.size=min 256 (177100-256*(672+18))
              have he : min 256 (177100-256*(672+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0690_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame02Block0691.size=min 256 (177100-256*(672+19))
              have he : min 256 (177100-256*(672+19))=204 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame02Block0691_size_checked
  ·
    have he : 177100≤256*(672+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart02021Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart02021_boundary (b : Nat) (hb : b<32) (hpos : 0<672+b) (hactive : 256*(672+b)<177100) :
    ((if b=0 then rawPart02021Previous else rawPart02021Lookup (b-1))[255]!).singletonWord <
      ((rawPart02021Lookup b)[0]!).singletonWord := by
  have hc : b<20 := by omega
  by_cases h10 : b<10
  ·
    by_cases h5 : b<5
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          change (rawFrame02Block0671[255]!).singletonWord<(rawFrame02Block0672[0]!).singletonWord
          have hs : rawFrame02Block0671.size=256 := beq_iff_eq.mp rawFrame02Block0671_size_checked
          have hh := of_decide_eq_true rawFrame02Block0672_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=1 := by omega
          subst b
          change (rawFrame02Block0672[255]!).singletonWord<(rawFrame02Block0673[0]!).singletonWord
          have hs : rawFrame02Block0672.size=256 := beq_iff_eq.mp rawFrame02Block0672_size_checked
          have hh := of_decide_eq_true rawFrame02Block0673_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change (rawFrame02Block0673[255]!).singletonWord<(rawFrame02Block0674[0]!).singletonWord
          have hs : rawFrame02Block0673.size=256 := beq_iff_eq.mp rawFrame02Block0673_size_checked
          have hh := of_decide_eq_true rawFrame02Block0674_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h4 : b<4
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame02Block0674[255]!).singletonWord<(rawFrame02Block0675[0]!).singletonWord
            have hs : rawFrame02Block0674.size=256 := beq_iff_eq.mp rawFrame02Block0674_size_checked
            have hh := of_decide_eq_true rawFrame02Block0675_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame02Block0675[255]!).singletonWord<(rawFrame02Block0676[0]!).singletonWord
            have hs : rawFrame02Block0675.size=256 := beq_iff_eq.mp rawFrame02Block0675_size_checked
            have hh := of_decide_eq_true rawFrame02Block0676_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h7 : b<7
      ·
        by_cases h6 : b<6
        ·
          have he : b=5 := by omega
          subst b
          change (rawFrame02Block0676[255]!).singletonWord<(rawFrame02Block0677[0]!).singletonWord
          have hs : rawFrame02Block0676.size=256 := beq_iff_eq.mp rawFrame02Block0676_size_checked
          have hh := of_decide_eq_true rawFrame02Block0677_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=6 := by omega
          subst b
          change (rawFrame02Block0677[255]!).singletonWord<(rawFrame02Block0678[0]!).singletonWord
          have hs : rawFrame02Block0677.size=256 := beq_iff_eq.mp rawFrame02Block0677_size_checked
          have hh := of_decide_eq_true rawFrame02Block0678_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h8 : b<8
        ·
          have he : b=7 := by omega
          subst b
          change (rawFrame02Block0678[255]!).singletonWord<(rawFrame02Block0679[0]!).singletonWord
          have hs : rawFrame02Block0678.size=256 := beq_iff_eq.mp rawFrame02Block0678_size_checked
          have hh := of_decide_eq_true rawFrame02Block0679_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h9 : b<9
          ·
            have he : b=8 := by omega
            subst b
            change (rawFrame02Block0679[255]!).singletonWord<(rawFrame02Block0680[0]!).singletonWord
            have hs : rawFrame02Block0679.size=256 := beq_iff_eq.mp rawFrame02Block0679_size_checked
            have hh := of_decide_eq_true rawFrame02Block0680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame02Block0680[255]!).singletonWord<(rawFrame02Block0681[0]!).singletonWord
            have hs : rawFrame02Block0680.size=256 := beq_iff_eq.mp rawFrame02Block0680_size_checked
            have hh := of_decide_eq_true rawFrame02Block0681_boundary_checked
            simpa only [hs] using hh
  ·
    by_cases h15 : b<15
    ·
      by_cases h12 : b<12
      ·
        by_cases h11 : b<11
        ·
          have he : b=10 := by omega
          subst b
          change (rawFrame02Block0681[255]!).singletonWord<(rawFrame02Block0682[0]!).singletonWord
          have hs : rawFrame02Block0681.size=256 := beq_iff_eq.mp rawFrame02Block0681_size_checked
          have hh := of_decide_eq_true rawFrame02Block0682_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=11 := by omega
          subst b
          change (rawFrame02Block0682[255]!).singletonWord<(rawFrame02Block0683[0]!).singletonWord
          have hs : rawFrame02Block0682.size=256 := beq_iff_eq.mp rawFrame02Block0682_size_checked
          have hh := of_decide_eq_true rawFrame02Block0683_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h13 : b<13
        ·
          have he : b=12 := by omega
          subst b
          change (rawFrame02Block0683[255]!).singletonWord<(rawFrame02Block0684[0]!).singletonWord
          have hs : rawFrame02Block0683.size=256 := beq_iff_eq.mp rawFrame02Block0683_size_checked
          have hh := of_decide_eq_true rawFrame02Block0684_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h14 : b<14
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame02Block0684[255]!).singletonWord<(rawFrame02Block0685[0]!).singletonWord
            have hs : rawFrame02Block0684.size=256 := beq_iff_eq.mp rawFrame02Block0684_size_checked
            have hh := of_decide_eq_true rawFrame02Block0685_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame02Block0685[255]!).singletonWord<(rawFrame02Block0686[0]!).singletonWord
            have hs : rawFrame02Block0685.size=256 := beq_iff_eq.mp rawFrame02Block0685_size_checked
            have hh := of_decide_eq_true rawFrame02Block0686_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h17 : b<17
      ·
        by_cases h16 : b<16
        ·
          have he : b=15 := by omega
          subst b
          change (rawFrame02Block0686[255]!).singletonWord<(rawFrame02Block0687[0]!).singletonWord
          have hs : rawFrame02Block0686.size=256 := beq_iff_eq.mp rawFrame02Block0686_size_checked
          have hh := of_decide_eq_true rawFrame02Block0687_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=16 := by omega
          subst b
          change (rawFrame02Block0687[255]!).singletonWord<(rawFrame02Block0688[0]!).singletonWord
          have hs : rawFrame02Block0687.size=256 := beq_iff_eq.mp rawFrame02Block0687_size_checked
          have hh := of_decide_eq_true rawFrame02Block0688_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h18 : b<18
        ·
          have he : b=17 := by omega
          subst b
          change (rawFrame02Block0688[255]!).singletonWord<(rawFrame02Block0689[0]!).singletonWord
          have hs : rawFrame02Block0688.size=256 := beq_iff_eq.mp rawFrame02Block0688_size_checked
          have hh := of_decide_eq_true rawFrame02Block0689_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame02Block0689[255]!).singletonWord<(rawFrame02Block0690[0]!).singletonWord
            have hs : rawFrame02Block0689.size=256 := beq_iff_eq.mp rawFrame02Block0689_size_checked
            have hh := of_decide_eq_true rawFrame02Block0690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame02Block0690[255]!).singletonWord<(rawFrame02Block0691[0]!).singletonWord
            have hs : rawFrame02Block0690.size=256 := beq_iff_eq.mp rawFrame02Block0690_size_checked
            have hh := of_decide_eq_true rawFrame02Block0691_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart02021_checked
#print axioms RawPart02021_size
#print axioms RawPart02021_boundary

end TanukiP62.RawSyndromeCover.CertificateData

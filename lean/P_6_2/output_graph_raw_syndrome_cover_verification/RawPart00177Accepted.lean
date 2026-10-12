import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00177Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part176Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00177_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00177Lookup b)=true := by
  by_cases hc : b<32
  ·
    by_cases h16 : b<16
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5664=true
              exact rawFrame00Block5664_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5665=true
              exact rawFrame00Block5665_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5666=true
              exact rawFrame00Block5666_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5667=true
              exact rawFrame00Block5667_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5668=true
              exact rawFrame00Block5668_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5669=true
              exact rawFrame00Block5669_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5670=true
              exact rawFrame00Block5670_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5671=true
              exact rawFrame00Block5671_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5672=true
              exact rawFrame00Block5672_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5673=true
              exact rawFrame00Block5673_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5674=true
              exact rawFrame00Block5674_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5675=true
              exact rawFrame00Block5675_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5676=true
              exact rawFrame00Block5676_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5677=true
              exact rawFrame00Block5677_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5678=true
              exact rawFrame00Block5678_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5679=true
              exact rawFrame00Block5679_checked
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5680=true
              exact rawFrame00Block5680_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5681=true
              exact rawFrame00Block5681_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5682=true
              exact rawFrame00Block5682_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5683=true
              exact rawFrame00Block5683_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5684=true
              exact rawFrame00Block5684_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5685=true
              exact rawFrame00Block5685_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5686=true
              exact rawFrame00Block5686_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5687=true
              exact rawFrame00Block5687_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5688=true
              exact rawFrame00Block5688_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5689=true
              exact rawFrame00Block5689_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5690=true
              exact rawFrame00Block5690_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5691=true
              exact rawFrame00Block5691_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5692=true
              exact rawFrame00Block5692_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5693=true
              exact rawFrame00Block5693_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5694=true
              exact rawFrame00Block5694_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5695=true
              exact rawFrame00Block5695_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00177Lookup b)=true
    rw [show rawPart00177Lookup b=#[] by simp only [rawPart00177Lookup,if_neg hc]]
    rfl

theorem RawPart00177_size (b : Nat) (hb : b<32) : (rawPart00177Lookup b).size=min 256 (1562275-256*(5664+b)) := by
  by_cases hc : b<32
  ·
    by_cases h16 : b<16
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
              change rawFrame00Block5664.size=min 256 (1562275-256*(5664+0))
              have he : min 256 (1562275-256*(5664+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5664_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5665.size=min 256 (1562275-256*(5664+1))
              have he : min 256 (1562275-256*(5664+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5665_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5666.size=min 256 (1562275-256*(5664+2))
              have he : min 256 (1562275-256*(5664+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5666_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5667.size=min 256 (1562275-256*(5664+3))
              have he : min 256 (1562275-256*(5664+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5667_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5668.size=min 256 (1562275-256*(5664+4))
              have he : min 256 (1562275-256*(5664+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5668_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5669.size=min 256 (1562275-256*(5664+5))
              have he : min 256 (1562275-256*(5664+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5669_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5670.size=min 256 (1562275-256*(5664+6))
              have he : min 256 (1562275-256*(5664+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5670_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5671.size=min 256 (1562275-256*(5664+7))
              have he : min 256 (1562275-256*(5664+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5671_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5672.size=min 256 (1562275-256*(5664+8))
              have he : min 256 (1562275-256*(5664+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5672_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5673.size=min 256 (1562275-256*(5664+9))
              have he : min 256 (1562275-256*(5664+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5673_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5674.size=min 256 (1562275-256*(5664+10))
              have he : min 256 (1562275-256*(5664+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5674_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5675.size=min 256 (1562275-256*(5664+11))
              have he : min 256 (1562275-256*(5664+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5675_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5676.size=min 256 (1562275-256*(5664+12))
              have he : min 256 (1562275-256*(5664+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5676_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5677.size=min 256 (1562275-256*(5664+13))
              have he : min 256 (1562275-256*(5664+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5677_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5678.size=min 256 (1562275-256*(5664+14))
              have he : min 256 (1562275-256*(5664+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5678_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5679.size=min 256 (1562275-256*(5664+15))
              have he : min 256 (1562275-256*(5664+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5679_size_checked
    ·
      by_cases h24 : b<24
      ·
        by_cases h20 : b<20
        ·
          by_cases h18 : b<18
          ·
            by_cases h17 : b<17
            ·
              have he : b=16 := by omega
              subst b
              change rawFrame00Block5680.size=min 256 (1562275-256*(5664+16))
              have he : min 256 (1562275-256*(5664+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5680_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5681.size=min 256 (1562275-256*(5664+17))
              have he : min 256 (1562275-256*(5664+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5681_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5682.size=min 256 (1562275-256*(5664+18))
              have he : min 256 (1562275-256*(5664+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5682_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5683.size=min 256 (1562275-256*(5664+19))
              have he : min 256 (1562275-256*(5664+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5683_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5684.size=min 256 (1562275-256*(5664+20))
              have he : min 256 (1562275-256*(5664+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5684_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5685.size=min 256 (1562275-256*(5664+21))
              have he : min 256 (1562275-256*(5664+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5685_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5686.size=min 256 (1562275-256*(5664+22))
              have he : min 256 (1562275-256*(5664+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5686_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5687.size=min 256 (1562275-256*(5664+23))
              have he : min 256 (1562275-256*(5664+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5687_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5688.size=min 256 (1562275-256*(5664+24))
              have he : min 256 (1562275-256*(5664+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5688_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5689.size=min 256 (1562275-256*(5664+25))
              have he : min 256 (1562275-256*(5664+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5689_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5690.size=min 256 (1562275-256*(5664+26))
              have he : min 256 (1562275-256*(5664+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5690_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5691.size=min 256 (1562275-256*(5664+27))
              have he : min 256 (1562275-256*(5664+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5691_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5692.size=min 256 (1562275-256*(5664+28))
              have he : min 256 (1562275-256*(5664+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5692_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5693.size=min 256 (1562275-256*(5664+29))
              have he : min 256 (1562275-256*(5664+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5693_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5694.size=min 256 (1562275-256*(5664+30))
              have he : min 256 (1562275-256*(5664+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5694_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5695.size=min 256 (1562275-256*(5664+31))
              have he : min 256 (1562275-256*(5664+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5695_size_checked
  ·
    have he : 1562275≤256*(5664+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00177Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00177_boundary (b : Nat) (hb : b<32) (hpos : 0<5664+b) (hactive : 256*(5664+b)<1562275) :
    ((if b=0 then rawPart00177Previous else rawPart00177Lookup (b-1))[255]!).singletonWord <
      ((rawPart00177Lookup b)[0]!).singletonWord := by
  have hc : b<32 := by omega
  by_cases h16 : b<16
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
            change (rawFrame00Block5663[255]!).singletonWord<(rawFrame00Block5664[0]!).singletonWord
            have hs : rawFrame00Block5663.size=256 := beq_iff_eq.mp rawFrame00Block5663_size_checked
            have hh := of_decide_eq_true rawFrame00Block5664_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5664[255]!).singletonWord<(rawFrame00Block5665[0]!).singletonWord
            have hs : rawFrame00Block5664.size=256 := beq_iff_eq.mp rawFrame00Block5664_size_checked
            have hh := of_decide_eq_true rawFrame00Block5665_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5665[255]!).singletonWord<(rawFrame00Block5666[0]!).singletonWord
            have hs : rawFrame00Block5665.size=256 := beq_iff_eq.mp rawFrame00Block5665_size_checked
            have hh := of_decide_eq_true rawFrame00Block5666_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5666[255]!).singletonWord<(rawFrame00Block5667[0]!).singletonWord
            have hs : rawFrame00Block5666.size=256 := beq_iff_eq.mp rawFrame00Block5666_size_checked
            have hh := of_decide_eq_true rawFrame00Block5667_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5667[255]!).singletonWord<(rawFrame00Block5668[0]!).singletonWord
            have hs : rawFrame00Block5667.size=256 := beq_iff_eq.mp rawFrame00Block5667_size_checked
            have hh := of_decide_eq_true rawFrame00Block5668_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5668[255]!).singletonWord<(rawFrame00Block5669[0]!).singletonWord
            have hs : rawFrame00Block5668.size=256 := beq_iff_eq.mp rawFrame00Block5668_size_checked
            have hh := of_decide_eq_true rawFrame00Block5669_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5669[255]!).singletonWord<(rawFrame00Block5670[0]!).singletonWord
            have hs : rawFrame00Block5669.size=256 := beq_iff_eq.mp rawFrame00Block5669_size_checked
            have hh := of_decide_eq_true rawFrame00Block5670_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5670[255]!).singletonWord<(rawFrame00Block5671[0]!).singletonWord
            have hs : rawFrame00Block5670.size=256 := beq_iff_eq.mp rawFrame00Block5670_size_checked
            have hh := of_decide_eq_true rawFrame00Block5671_boundary_checked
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
            change (rawFrame00Block5671[255]!).singletonWord<(rawFrame00Block5672[0]!).singletonWord
            have hs : rawFrame00Block5671.size=256 := beq_iff_eq.mp rawFrame00Block5671_size_checked
            have hh := of_decide_eq_true rawFrame00Block5672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5672[255]!).singletonWord<(rawFrame00Block5673[0]!).singletonWord
            have hs : rawFrame00Block5672.size=256 := beq_iff_eq.mp rawFrame00Block5672_size_checked
            have hh := of_decide_eq_true rawFrame00Block5673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5673[255]!).singletonWord<(rawFrame00Block5674[0]!).singletonWord
            have hs : rawFrame00Block5673.size=256 := beq_iff_eq.mp rawFrame00Block5673_size_checked
            have hh := of_decide_eq_true rawFrame00Block5674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5674[255]!).singletonWord<(rawFrame00Block5675[0]!).singletonWord
            have hs : rawFrame00Block5674.size=256 := beq_iff_eq.mp rawFrame00Block5674_size_checked
            have hh := of_decide_eq_true rawFrame00Block5675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5675[255]!).singletonWord<(rawFrame00Block5676[0]!).singletonWord
            have hs : rawFrame00Block5675.size=256 := beq_iff_eq.mp rawFrame00Block5675_size_checked
            have hh := of_decide_eq_true rawFrame00Block5676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5676[255]!).singletonWord<(rawFrame00Block5677[0]!).singletonWord
            have hs : rawFrame00Block5676.size=256 := beq_iff_eq.mp rawFrame00Block5676_size_checked
            have hh := of_decide_eq_true rawFrame00Block5677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5677[255]!).singletonWord<(rawFrame00Block5678[0]!).singletonWord
            have hs : rawFrame00Block5677.size=256 := beq_iff_eq.mp rawFrame00Block5677_size_checked
            have hh := of_decide_eq_true rawFrame00Block5678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5678[255]!).singletonWord<(rawFrame00Block5679[0]!).singletonWord
            have hs : rawFrame00Block5678.size=256 := beq_iff_eq.mp rawFrame00Block5678_size_checked
            have hh := of_decide_eq_true rawFrame00Block5679_boundary_checked
            simpa only [hs] using hh
  ·
    by_cases h24 : b<24
    ·
      by_cases h20 : b<20
      ·
        by_cases h18 : b<18
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change (rawFrame00Block5679[255]!).singletonWord<(rawFrame00Block5680[0]!).singletonWord
            have hs : rawFrame00Block5679.size=256 := beq_iff_eq.mp rawFrame00Block5679_size_checked
            have hh := of_decide_eq_true rawFrame00Block5680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5680[255]!).singletonWord<(rawFrame00Block5681[0]!).singletonWord
            have hs : rawFrame00Block5680.size=256 := beq_iff_eq.mp rawFrame00Block5680_size_checked
            have hh := of_decide_eq_true rawFrame00Block5681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5681[255]!).singletonWord<(rawFrame00Block5682[0]!).singletonWord
            have hs : rawFrame00Block5681.size=256 := beq_iff_eq.mp rawFrame00Block5681_size_checked
            have hh := of_decide_eq_true rawFrame00Block5682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5682[255]!).singletonWord<(rawFrame00Block5683[0]!).singletonWord
            have hs : rawFrame00Block5682.size=256 := beq_iff_eq.mp rawFrame00Block5682_size_checked
            have hh := of_decide_eq_true rawFrame00Block5683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5683[255]!).singletonWord<(rawFrame00Block5684[0]!).singletonWord
            have hs : rawFrame00Block5683.size=256 := beq_iff_eq.mp rawFrame00Block5683_size_checked
            have hh := of_decide_eq_true rawFrame00Block5684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5684[255]!).singletonWord<(rawFrame00Block5685[0]!).singletonWord
            have hs : rawFrame00Block5684.size=256 := beq_iff_eq.mp rawFrame00Block5684_size_checked
            have hh := of_decide_eq_true rawFrame00Block5685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5685[255]!).singletonWord<(rawFrame00Block5686[0]!).singletonWord
            have hs : rawFrame00Block5685.size=256 := beq_iff_eq.mp rawFrame00Block5685_size_checked
            have hh := of_decide_eq_true rawFrame00Block5686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5686[255]!).singletonWord<(rawFrame00Block5687[0]!).singletonWord
            have hs : rawFrame00Block5686.size=256 := beq_iff_eq.mp rawFrame00Block5686_size_checked
            have hh := of_decide_eq_true rawFrame00Block5687_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h28 : b<28
      ·
        by_cases h26 : b<26
        ·
          by_cases h25 : b<25
          ·
            have he : b=24 := by omega
            subst b
            change (rawFrame00Block5687[255]!).singletonWord<(rawFrame00Block5688[0]!).singletonWord
            have hs : rawFrame00Block5687.size=256 := beq_iff_eq.mp rawFrame00Block5687_size_checked
            have hh := of_decide_eq_true rawFrame00Block5688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5688[255]!).singletonWord<(rawFrame00Block5689[0]!).singletonWord
            have hs : rawFrame00Block5688.size=256 := beq_iff_eq.mp rawFrame00Block5688_size_checked
            have hh := of_decide_eq_true rawFrame00Block5689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5689[255]!).singletonWord<(rawFrame00Block5690[0]!).singletonWord
            have hs : rawFrame00Block5689.size=256 := beq_iff_eq.mp rawFrame00Block5689_size_checked
            have hh := of_decide_eq_true rawFrame00Block5690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5690[255]!).singletonWord<(rawFrame00Block5691[0]!).singletonWord
            have hs : rawFrame00Block5690.size=256 := beq_iff_eq.mp rawFrame00Block5690_size_checked
            have hh := of_decide_eq_true rawFrame00Block5691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5691[255]!).singletonWord<(rawFrame00Block5692[0]!).singletonWord
            have hs : rawFrame00Block5691.size=256 := beq_iff_eq.mp rawFrame00Block5691_size_checked
            have hh := of_decide_eq_true rawFrame00Block5692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5692[255]!).singletonWord<(rawFrame00Block5693[0]!).singletonWord
            have hs : rawFrame00Block5692.size=256 := beq_iff_eq.mp rawFrame00Block5692_size_checked
            have hh := of_decide_eq_true rawFrame00Block5693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5693[255]!).singletonWord<(rawFrame00Block5694[0]!).singletonWord
            have hs : rawFrame00Block5693.size=256 := beq_iff_eq.mp rawFrame00Block5693_size_checked
            have hh := of_decide_eq_true rawFrame00Block5694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5694[255]!).singletonWord<(rawFrame00Block5695[0]!).singletonWord
            have hs : rawFrame00Block5694.size=256 := beq_iff_eq.mp rawFrame00Block5694_size_checked
            have hh := of_decide_eq_true rawFrame00Block5695_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00177_checked
#print axioms RawPart00177_size
#print axioms RawPart00177_boundary

end TanukiP62.RawSyndromeCover.CertificateData

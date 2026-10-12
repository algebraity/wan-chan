import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00021Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part021Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part020Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00021_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00021Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0672=true
              exact rawFrame00Block0672_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0673=true
              exact rawFrame00Block0673_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0674=true
              exact rawFrame00Block0674_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0675=true
              exact rawFrame00Block0675_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0676=true
              exact rawFrame00Block0676_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0677=true
              exact rawFrame00Block0677_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0678=true
              exact rawFrame00Block0678_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0679=true
              exact rawFrame00Block0679_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0680=true
              exact rawFrame00Block0680_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0681=true
              exact rawFrame00Block0681_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0682=true
              exact rawFrame00Block0682_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0683=true
              exact rawFrame00Block0683_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0684=true
              exact rawFrame00Block0684_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0685=true
              exact rawFrame00Block0685_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0686=true
              exact rawFrame00Block0686_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0687=true
              exact rawFrame00Block0687_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0688=true
              exact rawFrame00Block0688_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0689=true
              exact rawFrame00Block0689_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0690=true
              exact rawFrame00Block0690_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0691=true
              exact rawFrame00Block0691_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0692=true
              exact rawFrame00Block0692_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0693=true
              exact rawFrame00Block0693_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0694=true
              exact rawFrame00Block0694_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0695=true
              exact rawFrame00Block0695_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0696=true
              exact rawFrame00Block0696_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0697=true
              exact rawFrame00Block0697_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0698=true
              exact rawFrame00Block0698_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0699=true
              exact rawFrame00Block0699_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0700=true
              exact rawFrame00Block0700_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0701=true
              exact rawFrame00Block0701_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0702=true
              exact rawFrame00Block0702_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0703=true
              exact rawFrame00Block0703_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00021Lookup b)=true
    rw [show rawPart00021Lookup b=#[] by simp only [rawPart00021Lookup,if_neg hc]]
    rfl

theorem RawPart00021_size (b : Nat) (hb : b<32) : (rawPart00021Lookup b).size=min 256 (1562275-256*(672+b)) := by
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
              change rawFrame00Block0672.size=min 256 (1562275-256*(672+0))
              have he : min 256 (1562275-256*(672+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0672_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0673.size=min 256 (1562275-256*(672+1))
              have he : min 256 (1562275-256*(672+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0673_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0674.size=min 256 (1562275-256*(672+2))
              have he : min 256 (1562275-256*(672+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0674_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0675.size=min 256 (1562275-256*(672+3))
              have he : min 256 (1562275-256*(672+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0675_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0676.size=min 256 (1562275-256*(672+4))
              have he : min 256 (1562275-256*(672+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0676_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0677.size=min 256 (1562275-256*(672+5))
              have he : min 256 (1562275-256*(672+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0677_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0678.size=min 256 (1562275-256*(672+6))
              have he : min 256 (1562275-256*(672+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0678_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0679.size=min 256 (1562275-256*(672+7))
              have he : min 256 (1562275-256*(672+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0679_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0680.size=min 256 (1562275-256*(672+8))
              have he : min 256 (1562275-256*(672+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0680_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0681.size=min 256 (1562275-256*(672+9))
              have he : min 256 (1562275-256*(672+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0681_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0682.size=min 256 (1562275-256*(672+10))
              have he : min 256 (1562275-256*(672+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0682_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0683.size=min 256 (1562275-256*(672+11))
              have he : min 256 (1562275-256*(672+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0683_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0684.size=min 256 (1562275-256*(672+12))
              have he : min 256 (1562275-256*(672+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0684_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0685.size=min 256 (1562275-256*(672+13))
              have he : min 256 (1562275-256*(672+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0685_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0686.size=min 256 (1562275-256*(672+14))
              have he : min 256 (1562275-256*(672+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0686_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0687.size=min 256 (1562275-256*(672+15))
              have he : min 256 (1562275-256*(672+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0687_size_checked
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
              change rawFrame00Block0688.size=min 256 (1562275-256*(672+16))
              have he : min 256 (1562275-256*(672+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0688_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0689.size=min 256 (1562275-256*(672+17))
              have he : min 256 (1562275-256*(672+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0689_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0690.size=min 256 (1562275-256*(672+18))
              have he : min 256 (1562275-256*(672+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0690_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0691.size=min 256 (1562275-256*(672+19))
              have he : min 256 (1562275-256*(672+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0691_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0692.size=min 256 (1562275-256*(672+20))
              have he : min 256 (1562275-256*(672+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0692_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0693.size=min 256 (1562275-256*(672+21))
              have he : min 256 (1562275-256*(672+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0693_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0694.size=min 256 (1562275-256*(672+22))
              have he : min 256 (1562275-256*(672+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0694_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0695.size=min 256 (1562275-256*(672+23))
              have he : min 256 (1562275-256*(672+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0695_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0696.size=min 256 (1562275-256*(672+24))
              have he : min 256 (1562275-256*(672+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0696_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0697.size=min 256 (1562275-256*(672+25))
              have he : min 256 (1562275-256*(672+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0697_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0698.size=min 256 (1562275-256*(672+26))
              have he : min 256 (1562275-256*(672+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0698_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0699.size=min 256 (1562275-256*(672+27))
              have he : min 256 (1562275-256*(672+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0699_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0700.size=min 256 (1562275-256*(672+28))
              have he : min 256 (1562275-256*(672+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0700_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0701.size=min 256 (1562275-256*(672+29))
              have he : min 256 (1562275-256*(672+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0701_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0702.size=min 256 (1562275-256*(672+30))
              have he : min 256 (1562275-256*(672+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0702_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0703.size=min 256 (1562275-256*(672+31))
              have he : min 256 (1562275-256*(672+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0703_size_checked
  ·
    have he : 1562275≤256*(672+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00021Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00021_boundary (b : Nat) (hb : b<32) (hpos : 0<672+b) (hactive : 256*(672+b)<1562275) :
    ((if b=0 then rawPart00021Previous else rawPart00021Lookup (b-1))[255]!).singletonWord <
      ((rawPart00021Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0671[255]!).singletonWord<(rawFrame00Block0672[0]!).singletonWord
            have hs : rawFrame00Block0671.size=256 := beq_iff_eq.mp rawFrame00Block0671_size_checked
            have hh := of_decide_eq_true rawFrame00Block0672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0672[255]!).singletonWord<(rawFrame00Block0673[0]!).singletonWord
            have hs : rawFrame00Block0672.size=256 := beq_iff_eq.mp rawFrame00Block0672_size_checked
            have hh := of_decide_eq_true rawFrame00Block0673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0673[255]!).singletonWord<(rawFrame00Block0674[0]!).singletonWord
            have hs : rawFrame00Block0673.size=256 := beq_iff_eq.mp rawFrame00Block0673_size_checked
            have hh := of_decide_eq_true rawFrame00Block0674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0674[255]!).singletonWord<(rawFrame00Block0675[0]!).singletonWord
            have hs : rawFrame00Block0674.size=256 := beq_iff_eq.mp rawFrame00Block0674_size_checked
            have hh := of_decide_eq_true rawFrame00Block0675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0675[255]!).singletonWord<(rawFrame00Block0676[0]!).singletonWord
            have hs : rawFrame00Block0675.size=256 := beq_iff_eq.mp rawFrame00Block0675_size_checked
            have hh := of_decide_eq_true rawFrame00Block0676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0676[255]!).singletonWord<(rawFrame00Block0677[0]!).singletonWord
            have hs : rawFrame00Block0676.size=256 := beq_iff_eq.mp rawFrame00Block0676_size_checked
            have hh := of_decide_eq_true rawFrame00Block0677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0677[255]!).singletonWord<(rawFrame00Block0678[0]!).singletonWord
            have hs : rawFrame00Block0677.size=256 := beq_iff_eq.mp rawFrame00Block0677_size_checked
            have hh := of_decide_eq_true rawFrame00Block0678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0678[255]!).singletonWord<(rawFrame00Block0679[0]!).singletonWord
            have hs : rawFrame00Block0678.size=256 := beq_iff_eq.mp rawFrame00Block0678_size_checked
            have hh := of_decide_eq_true rawFrame00Block0679_boundary_checked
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
            change (rawFrame00Block0679[255]!).singletonWord<(rawFrame00Block0680[0]!).singletonWord
            have hs : rawFrame00Block0679.size=256 := beq_iff_eq.mp rawFrame00Block0679_size_checked
            have hh := of_decide_eq_true rawFrame00Block0680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0680[255]!).singletonWord<(rawFrame00Block0681[0]!).singletonWord
            have hs : rawFrame00Block0680.size=256 := beq_iff_eq.mp rawFrame00Block0680_size_checked
            have hh := of_decide_eq_true rawFrame00Block0681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0681[255]!).singletonWord<(rawFrame00Block0682[0]!).singletonWord
            have hs : rawFrame00Block0681.size=256 := beq_iff_eq.mp rawFrame00Block0681_size_checked
            have hh := of_decide_eq_true rawFrame00Block0682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0682[255]!).singletonWord<(rawFrame00Block0683[0]!).singletonWord
            have hs : rawFrame00Block0682.size=256 := beq_iff_eq.mp rawFrame00Block0682_size_checked
            have hh := of_decide_eq_true rawFrame00Block0683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0683[255]!).singletonWord<(rawFrame00Block0684[0]!).singletonWord
            have hs : rawFrame00Block0683.size=256 := beq_iff_eq.mp rawFrame00Block0683_size_checked
            have hh := of_decide_eq_true rawFrame00Block0684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0684[255]!).singletonWord<(rawFrame00Block0685[0]!).singletonWord
            have hs : rawFrame00Block0684.size=256 := beq_iff_eq.mp rawFrame00Block0684_size_checked
            have hh := of_decide_eq_true rawFrame00Block0685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0685[255]!).singletonWord<(rawFrame00Block0686[0]!).singletonWord
            have hs : rawFrame00Block0685.size=256 := beq_iff_eq.mp rawFrame00Block0685_size_checked
            have hh := of_decide_eq_true rawFrame00Block0686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0686[255]!).singletonWord<(rawFrame00Block0687[0]!).singletonWord
            have hs : rawFrame00Block0686.size=256 := beq_iff_eq.mp rawFrame00Block0686_size_checked
            have hh := of_decide_eq_true rawFrame00Block0687_boundary_checked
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
            change (rawFrame00Block0687[255]!).singletonWord<(rawFrame00Block0688[0]!).singletonWord
            have hs : rawFrame00Block0687.size=256 := beq_iff_eq.mp rawFrame00Block0687_size_checked
            have hh := of_decide_eq_true rawFrame00Block0688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0688[255]!).singletonWord<(rawFrame00Block0689[0]!).singletonWord
            have hs : rawFrame00Block0688.size=256 := beq_iff_eq.mp rawFrame00Block0688_size_checked
            have hh := of_decide_eq_true rawFrame00Block0689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0689[255]!).singletonWord<(rawFrame00Block0690[0]!).singletonWord
            have hs : rawFrame00Block0689.size=256 := beq_iff_eq.mp rawFrame00Block0689_size_checked
            have hh := of_decide_eq_true rawFrame00Block0690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0690[255]!).singletonWord<(rawFrame00Block0691[0]!).singletonWord
            have hs : rawFrame00Block0690.size=256 := beq_iff_eq.mp rawFrame00Block0690_size_checked
            have hh := of_decide_eq_true rawFrame00Block0691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0691[255]!).singletonWord<(rawFrame00Block0692[0]!).singletonWord
            have hs : rawFrame00Block0691.size=256 := beq_iff_eq.mp rawFrame00Block0691_size_checked
            have hh := of_decide_eq_true rawFrame00Block0692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0692[255]!).singletonWord<(rawFrame00Block0693[0]!).singletonWord
            have hs : rawFrame00Block0692.size=256 := beq_iff_eq.mp rawFrame00Block0692_size_checked
            have hh := of_decide_eq_true rawFrame00Block0693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0693[255]!).singletonWord<(rawFrame00Block0694[0]!).singletonWord
            have hs : rawFrame00Block0693.size=256 := beq_iff_eq.mp rawFrame00Block0693_size_checked
            have hh := of_decide_eq_true rawFrame00Block0694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0694[255]!).singletonWord<(rawFrame00Block0695[0]!).singletonWord
            have hs : rawFrame00Block0694.size=256 := beq_iff_eq.mp rawFrame00Block0694_size_checked
            have hh := of_decide_eq_true rawFrame00Block0695_boundary_checked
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
            change (rawFrame00Block0695[255]!).singletonWord<(rawFrame00Block0696[0]!).singletonWord
            have hs : rawFrame00Block0695.size=256 := beq_iff_eq.mp rawFrame00Block0695_size_checked
            have hh := of_decide_eq_true rawFrame00Block0696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0696[255]!).singletonWord<(rawFrame00Block0697[0]!).singletonWord
            have hs : rawFrame00Block0696.size=256 := beq_iff_eq.mp rawFrame00Block0696_size_checked
            have hh := of_decide_eq_true rawFrame00Block0697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0697[255]!).singletonWord<(rawFrame00Block0698[0]!).singletonWord
            have hs : rawFrame00Block0697.size=256 := beq_iff_eq.mp rawFrame00Block0697_size_checked
            have hh := of_decide_eq_true rawFrame00Block0698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0698[255]!).singletonWord<(rawFrame00Block0699[0]!).singletonWord
            have hs : rawFrame00Block0698.size=256 := beq_iff_eq.mp rawFrame00Block0698_size_checked
            have hh := of_decide_eq_true rawFrame00Block0699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0699[255]!).singletonWord<(rawFrame00Block0700[0]!).singletonWord
            have hs : rawFrame00Block0699.size=256 := beq_iff_eq.mp rawFrame00Block0699_size_checked
            have hh := of_decide_eq_true rawFrame00Block0700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0700[255]!).singletonWord<(rawFrame00Block0701[0]!).singletonWord
            have hs : rawFrame00Block0700.size=256 := beq_iff_eq.mp rawFrame00Block0700_size_checked
            have hh := of_decide_eq_true rawFrame00Block0701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0701[255]!).singletonWord<(rawFrame00Block0702[0]!).singletonWord
            have hs : rawFrame00Block0701.size=256 := beq_iff_eq.mp rawFrame00Block0701_size_checked
            have hh := of_decide_eq_true rawFrame00Block0702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0702[255]!).singletonWord<(rawFrame00Block0703[0]!).singletonWord
            have hs : rawFrame00Block0702.size=256 := beq_iff_eq.mp rawFrame00Block0702_size_checked
            have hh := of_decide_eq_true rawFrame00Block0703_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00021_checked
#print axioms RawPart00021_size
#print axioms RawPart00021_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00013Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part013Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part012Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00013_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00013Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0416=true
              exact rawFrame00Block0416_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0417=true
              exact rawFrame00Block0417_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0418=true
              exact rawFrame00Block0418_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0419=true
              exact rawFrame00Block0419_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0420=true
              exact rawFrame00Block0420_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0421=true
              exact rawFrame00Block0421_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0422=true
              exact rawFrame00Block0422_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0423=true
              exact rawFrame00Block0423_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0424=true
              exact rawFrame00Block0424_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0425=true
              exact rawFrame00Block0425_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0426=true
              exact rawFrame00Block0426_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0427=true
              exact rawFrame00Block0427_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0428=true
              exact rawFrame00Block0428_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0429=true
              exact rawFrame00Block0429_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0430=true
              exact rawFrame00Block0430_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0431=true
              exact rawFrame00Block0431_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0432=true
              exact rawFrame00Block0432_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0433=true
              exact rawFrame00Block0433_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0434=true
              exact rawFrame00Block0434_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0435=true
              exact rawFrame00Block0435_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0436=true
              exact rawFrame00Block0436_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0437=true
              exact rawFrame00Block0437_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0438=true
              exact rawFrame00Block0438_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0439=true
              exact rawFrame00Block0439_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0440=true
              exact rawFrame00Block0440_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0441=true
              exact rawFrame00Block0441_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0442=true
              exact rawFrame00Block0442_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0443=true
              exact rawFrame00Block0443_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0444=true
              exact rawFrame00Block0444_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0445=true
              exact rawFrame00Block0445_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0446=true
              exact rawFrame00Block0446_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0447=true
              exact rawFrame00Block0447_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00013Lookup b)=true
    rw [show rawPart00013Lookup b=#[] by simp only [rawPart00013Lookup,if_neg hc]]
    rfl

theorem RawPart00013_size (b : Nat) (hb : b<32) : (rawPart00013Lookup b).size=min 256 (1562275-256*(416+b)) := by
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
              change rawFrame00Block0416.size=min 256 (1562275-256*(416+0))
              have he : min 256 (1562275-256*(416+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0416_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0417.size=min 256 (1562275-256*(416+1))
              have he : min 256 (1562275-256*(416+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0417_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0418.size=min 256 (1562275-256*(416+2))
              have he : min 256 (1562275-256*(416+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0418_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0419.size=min 256 (1562275-256*(416+3))
              have he : min 256 (1562275-256*(416+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0419_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0420.size=min 256 (1562275-256*(416+4))
              have he : min 256 (1562275-256*(416+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0420_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0421.size=min 256 (1562275-256*(416+5))
              have he : min 256 (1562275-256*(416+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0421_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0422.size=min 256 (1562275-256*(416+6))
              have he : min 256 (1562275-256*(416+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0422_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0423.size=min 256 (1562275-256*(416+7))
              have he : min 256 (1562275-256*(416+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0423_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0424.size=min 256 (1562275-256*(416+8))
              have he : min 256 (1562275-256*(416+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0424_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0425.size=min 256 (1562275-256*(416+9))
              have he : min 256 (1562275-256*(416+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0425_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0426.size=min 256 (1562275-256*(416+10))
              have he : min 256 (1562275-256*(416+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0426_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0427.size=min 256 (1562275-256*(416+11))
              have he : min 256 (1562275-256*(416+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0427_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0428.size=min 256 (1562275-256*(416+12))
              have he : min 256 (1562275-256*(416+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0428_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0429.size=min 256 (1562275-256*(416+13))
              have he : min 256 (1562275-256*(416+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0429_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0430.size=min 256 (1562275-256*(416+14))
              have he : min 256 (1562275-256*(416+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0430_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0431.size=min 256 (1562275-256*(416+15))
              have he : min 256 (1562275-256*(416+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0431_size_checked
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
              change rawFrame00Block0432.size=min 256 (1562275-256*(416+16))
              have he : min 256 (1562275-256*(416+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0432_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0433.size=min 256 (1562275-256*(416+17))
              have he : min 256 (1562275-256*(416+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0433_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0434.size=min 256 (1562275-256*(416+18))
              have he : min 256 (1562275-256*(416+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0434_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0435.size=min 256 (1562275-256*(416+19))
              have he : min 256 (1562275-256*(416+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0435_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0436.size=min 256 (1562275-256*(416+20))
              have he : min 256 (1562275-256*(416+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0436_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0437.size=min 256 (1562275-256*(416+21))
              have he : min 256 (1562275-256*(416+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0437_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0438.size=min 256 (1562275-256*(416+22))
              have he : min 256 (1562275-256*(416+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0438_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0439.size=min 256 (1562275-256*(416+23))
              have he : min 256 (1562275-256*(416+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0439_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0440.size=min 256 (1562275-256*(416+24))
              have he : min 256 (1562275-256*(416+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0440_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0441.size=min 256 (1562275-256*(416+25))
              have he : min 256 (1562275-256*(416+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0441_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0442.size=min 256 (1562275-256*(416+26))
              have he : min 256 (1562275-256*(416+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0442_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0443.size=min 256 (1562275-256*(416+27))
              have he : min 256 (1562275-256*(416+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0443_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0444.size=min 256 (1562275-256*(416+28))
              have he : min 256 (1562275-256*(416+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0444_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0445.size=min 256 (1562275-256*(416+29))
              have he : min 256 (1562275-256*(416+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0445_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0446.size=min 256 (1562275-256*(416+30))
              have he : min 256 (1562275-256*(416+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0446_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0447.size=min 256 (1562275-256*(416+31))
              have he : min 256 (1562275-256*(416+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0447_size_checked
  ·
    have he : 1562275≤256*(416+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00013Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00013_boundary (b : Nat) (hb : b<32) (hpos : 0<416+b) (hactive : 256*(416+b)<1562275) :
    ((if b=0 then rawPart00013Previous else rawPart00013Lookup (b-1))[255]!).singletonWord <
      ((rawPart00013Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0415[255]!).singletonWord<(rawFrame00Block0416[0]!).singletonWord
            have hs : rawFrame00Block0415.size=256 := beq_iff_eq.mp rawFrame00Block0415_size_checked
            have hh := of_decide_eq_true rawFrame00Block0416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0416[255]!).singletonWord<(rawFrame00Block0417[0]!).singletonWord
            have hs : rawFrame00Block0416.size=256 := beq_iff_eq.mp rawFrame00Block0416_size_checked
            have hh := of_decide_eq_true rawFrame00Block0417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0417[255]!).singletonWord<(rawFrame00Block0418[0]!).singletonWord
            have hs : rawFrame00Block0417.size=256 := beq_iff_eq.mp rawFrame00Block0417_size_checked
            have hh := of_decide_eq_true rawFrame00Block0418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0418[255]!).singletonWord<(rawFrame00Block0419[0]!).singletonWord
            have hs : rawFrame00Block0418.size=256 := beq_iff_eq.mp rawFrame00Block0418_size_checked
            have hh := of_decide_eq_true rawFrame00Block0419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0419[255]!).singletonWord<(rawFrame00Block0420[0]!).singletonWord
            have hs : rawFrame00Block0419.size=256 := beq_iff_eq.mp rawFrame00Block0419_size_checked
            have hh := of_decide_eq_true rawFrame00Block0420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0420[255]!).singletonWord<(rawFrame00Block0421[0]!).singletonWord
            have hs : rawFrame00Block0420.size=256 := beq_iff_eq.mp rawFrame00Block0420_size_checked
            have hh := of_decide_eq_true rawFrame00Block0421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0421[255]!).singletonWord<(rawFrame00Block0422[0]!).singletonWord
            have hs : rawFrame00Block0421.size=256 := beq_iff_eq.mp rawFrame00Block0421_size_checked
            have hh := of_decide_eq_true rawFrame00Block0422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0422[255]!).singletonWord<(rawFrame00Block0423[0]!).singletonWord
            have hs : rawFrame00Block0422.size=256 := beq_iff_eq.mp rawFrame00Block0422_size_checked
            have hh := of_decide_eq_true rawFrame00Block0423_boundary_checked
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
            change (rawFrame00Block0423[255]!).singletonWord<(rawFrame00Block0424[0]!).singletonWord
            have hs : rawFrame00Block0423.size=256 := beq_iff_eq.mp rawFrame00Block0423_size_checked
            have hh := of_decide_eq_true rawFrame00Block0424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0424[255]!).singletonWord<(rawFrame00Block0425[0]!).singletonWord
            have hs : rawFrame00Block0424.size=256 := beq_iff_eq.mp rawFrame00Block0424_size_checked
            have hh := of_decide_eq_true rawFrame00Block0425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0425[255]!).singletonWord<(rawFrame00Block0426[0]!).singletonWord
            have hs : rawFrame00Block0425.size=256 := beq_iff_eq.mp rawFrame00Block0425_size_checked
            have hh := of_decide_eq_true rawFrame00Block0426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0426[255]!).singletonWord<(rawFrame00Block0427[0]!).singletonWord
            have hs : rawFrame00Block0426.size=256 := beq_iff_eq.mp rawFrame00Block0426_size_checked
            have hh := of_decide_eq_true rawFrame00Block0427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0427[255]!).singletonWord<(rawFrame00Block0428[0]!).singletonWord
            have hs : rawFrame00Block0427.size=256 := beq_iff_eq.mp rawFrame00Block0427_size_checked
            have hh := of_decide_eq_true rawFrame00Block0428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0428[255]!).singletonWord<(rawFrame00Block0429[0]!).singletonWord
            have hs : rawFrame00Block0428.size=256 := beq_iff_eq.mp rawFrame00Block0428_size_checked
            have hh := of_decide_eq_true rawFrame00Block0429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0429[255]!).singletonWord<(rawFrame00Block0430[0]!).singletonWord
            have hs : rawFrame00Block0429.size=256 := beq_iff_eq.mp rawFrame00Block0429_size_checked
            have hh := of_decide_eq_true rawFrame00Block0430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0430[255]!).singletonWord<(rawFrame00Block0431[0]!).singletonWord
            have hs : rawFrame00Block0430.size=256 := beq_iff_eq.mp rawFrame00Block0430_size_checked
            have hh := of_decide_eq_true rawFrame00Block0431_boundary_checked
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
            change (rawFrame00Block0431[255]!).singletonWord<(rawFrame00Block0432[0]!).singletonWord
            have hs : rawFrame00Block0431.size=256 := beq_iff_eq.mp rawFrame00Block0431_size_checked
            have hh := of_decide_eq_true rawFrame00Block0432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0432[255]!).singletonWord<(rawFrame00Block0433[0]!).singletonWord
            have hs : rawFrame00Block0432.size=256 := beq_iff_eq.mp rawFrame00Block0432_size_checked
            have hh := of_decide_eq_true rawFrame00Block0433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0433[255]!).singletonWord<(rawFrame00Block0434[0]!).singletonWord
            have hs : rawFrame00Block0433.size=256 := beq_iff_eq.mp rawFrame00Block0433_size_checked
            have hh := of_decide_eq_true rawFrame00Block0434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0434[255]!).singletonWord<(rawFrame00Block0435[0]!).singletonWord
            have hs : rawFrame00Block0434.size=256 := beq_iff_eq.mp rawFrame00Block0434_size_checked
            have hh := of_decide_eq_true rawFrame00Block0435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0435[255]!).singletonWord<(rawFrame00Block0436[0]!).singletonWord
            have hs : rawFrame00Block0435.size=256 := beq_iff_eq.mp rawFrame00Block0435_size_checked
            have hh := of_decide_eq_true rawFrame00Block0436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0436[255]!).singletonWord<(rawFrame00Block0437[0]!).singletonWord
            have hs : rawFrame00Block0436.size=256 := beq_iff_eq.mp rawFrame00Block0436_size_checked
            have hh := of_decide_eq_true rawFrame00Block0437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0437[255]!).singletonWord<(rawFrame00Block0438[0]!).singletonWord
            have hs : rawFrame00Block0437.size=256 := beq_iff_eq.mp rawFrame00Block0437_size_checked
            have hh := of_decide_eq_true rawFrame00Block0438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0438[255]!).singletonWord<(rawFrame00Block0439[0]!).singletonWord
            have hs : rawFrame00Block0438.size=256 := beq_iff_eq.mp rawFrame00Block0438_size_checked
            have hh := of_decide_eq_true rawFrame00Block0439_boundary_checked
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
            change (rawFrame00Block0439[255]!).singletonWord<(rawFrame00Block0440[0]!).singletonWord
            have hs : rawFrame00Block0439.size=256 := beq_iff_eq.mp rawFrame00Block0439_size_checked
            have hh := of_decide_eq_true rawFrame00Block0440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0440[255]!).singletonWord<(rawFrame00Block0441[0]!).singletonWord
            have hs : rawFrame00Block0440.size=256 := beq_iff_eq.mp rawFrame00Block0440_size_checked
            have hh := of_decide_eq_true rawFrame00Block0441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0441[255]!).singletonWord<(rawFrame00Block0442[0]!).singletonWord
            have hs : rawFrame00Block0441.size=256 := beq_iff_eq.mp rawFrame00Block0441_size_checked
            have hh := of_decide_eq_true rawFrame00Block0442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0442[255]!).singletonWord<(rawFrame00Block0443[0]!).singletonWord
            have hs : rawFrame00Block0442.size=256 := beq_iff_eq.mp rawFrame00Block0442_size_checked
            have hh := of_decide_eq_true rawFrame00Block0443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0443[255]!).singletonWord<(rawFrame00Block0444[0]!).singletonWord
            have hs : rawFrame00Block0443.size=256 := beq_iff_eq.mp rawFrame00Block0443_size_checked
            have hh := of_decide_eq_true rawFrame00Block0444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0444[255]!).singletonWord<(rawFrame00Block0445[0]!).singletonWord
            have hs : rawFrame00Block0444.size=256 := beq_iff_eq.mp rawFrame00Block0444_size_checked
            have hh := of_decide_eq_true rawFrame00Block0445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0445[255]!).singletonWord<(rawFrame00Block0446[0]!).singletonWord
            have hs : rawFrame00Block0445.size=256 := beq_iff_eq.mp rawFrame00Block0445_size_checked
            have hh := of_decide_eq_true rawFrame00Block0446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0446[255]!).singletonWord<(rawFrame00Block0447[0]!).singletonWord
            have hs : rawFrame00Block0446.size=256 := beq_iff_eq.mp rawFrame00Block0446_size_checked
            have hh := of_decide_eq_true rawFrame00Block0447_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00013_checked
#print axioms RawPart00013_size
#print axioms RawPart00013_boundary

end TanukiP62.RawSyndromeCover.CertificateData

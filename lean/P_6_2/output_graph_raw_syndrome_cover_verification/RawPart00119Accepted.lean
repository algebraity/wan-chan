import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00119Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part119Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part118Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00119_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00119Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3808=true
              exact rawFrame00Block3808_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3809=true
              exact rawFrame00Block3809_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3810=true
              exact rawFrame00Block3810_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3811=true
              exact rawFrame00Block3811_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3812=true
              exact rawFrame00Block3812_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3813=true
              exact rawFrame00Block3813_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3814=true
              exact rawFrame00Block3814_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3815=true
              exact rawFrame00Block3815_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3816=true
              exact rawFrame00Block3816_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3817=true
              exact rawFrame00Block3817_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3818=true
              exact rawFrame00Block3818_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3819=true
              exact rawFrame00Block3819_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3820=true
              exact rawFrame00Block3820_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3821=true
              exact rawFrame00Block3821_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3822=true
              exact rawFrame00Block3822_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3823=true
              exact rawFrame00Block3823_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3824=true
              exact rawFrame00Block3824_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3825=true
              exact rawFrame00Block3825_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3826=true
              exact rawFrame00Block3826_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3827=true
              exact rawFrame00Block3827_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3828=true
              exact rawFrame00Block3828_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3829=true
              exact rawFrame00Block3829_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3830=true
              exact rawFrame00Block3830_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3831=true
              exact rawFrame00Block3831_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3832=true
              exact rawFrame00Block3832_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3833=true
              exact rawFrame00Block3833_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3834=true
              exact rawFrame00Block3834_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3835=true
              exact rawFrame00Block3835_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3836=true
              exact rawFrame00Block3836_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3837=true
              exact rawFrame00Block3837_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3838=true
              exact rawFrame00Block3838_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3839=true
              exact rawFrame00Block3839_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00119Lookup b)=true
    rw [show rawPart00119Lookup b=#[] by simp only [rawPart00119Lookup,if_neg hc]]
    rfl

theorem RawPart00119_size (b : Nat) (hb : b<32) : (rawPart00119Lookup b).size=min 256 (1562275-256*(3808+b)) := by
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
              change rawFrame00Block3808.size=min 256 (1562275-256*(3808+0))
              have he : min 256 (1562275-256*(3808+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3808_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3809.size=min 256 (1562275-256*(3808+1))
              have he : min 256 (1562275-256*(3808+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3809_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3810.size=min 256 (1562275-256*(3808+2))
              have he : min 256 (1562275-256*(3808+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3810_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3811.size=min 256 (1562275-256*(3808+3))
              have he : min 256 (1562275-256*(3808+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3811_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3812.size=min 256 (1562275-256*(3808+4))
              have he : min 256 (1562275-256*(3808+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3812_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3813.size=min 256 (1562275-256*(3808+5))
              have he : min 256 (1562275-256*(3808+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3813_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3814.size=min 256 (1562275-256*(3808+6))
              have he : min 256 (1562275-256*(3808+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3814_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3815.size=min 256 (1562275-256*(3808+7))
              have he : min 256 (1562275-256*(3808+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3815_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3816.size=min 256 (1562275-256*(3808+8))
              have he : min 256 (1562275-256*(3808+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3816_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3817.size=min 256 (1562275-256*(3808+9))
              have he : min 256 (1562275-256*(3808+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3817_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3818.size=min 256 (1562275-256*(3808+10))
              have he : min 256 (1562275-256*(3808+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3818_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3819.size=min 256 (1562275-256*(3808+11))
              have he : min 256 (1562275-256*(3808+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3819_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3820.size=min 256 (1562275-256*(3808+12))
              have he : min 256 (1562275-256*(3808+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3820_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3821.size=min 256 (1562275-256*(3808+13))
              have he : min 256 (1562275-256*(3808+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3821_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3822.size=min 256 (1562275-256*(3808+14))
              have he : min 256 (1562275-256*(3808+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3822_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3823.size=min 256 (1562275-256*(3808+15))
              have he : min 256 (1562275-256*(3808+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3823_size_checked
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
              change rawFrame00Block3824.size=min 256 (1562275-256*(3808+16))
              have he : min 256 (1562275-256*(3808+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3824_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3825.size=min 256 (1562275-256*(3808+17))
              have he : min 256 (1562275-256*(3808+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3825_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3826.size=min 256 (1562275-256*(3808+18))
              have he : min 256 (1562275-256*(3808+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3826_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3827.size=min 256 (1562275-256*(3808+19))
              have he : min 256 (1562275-256*(3808+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3827_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3828.size=min 256 (1562275-256*(3808+20))
              have he : min 256 (1562275-256*(3808+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3828_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3829.size=min 256 (1562275-256*(3808+21))
              have he : min 256 (1562275-256*(3808+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3829_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3830.size=min 256 (1562275-256*(3808+22))
              have he : min 256 (1562275-256*(3808+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3830_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3831.size=min 256 (1562275-256*(3808+23))
              have he : min 256 (1562275-256*(3808+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3831_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3832.size=min 256 (1562275-256*(3808+24))
              have he : min 256 (1562275-256*(3808+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3832_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3833.size=min 256 (1562275-256*(3808+25))
              have he : min 256 (1562275-256*(3808+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3833_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3834.size=min 256 (1562275-256*(3808+26))
              have he : min 256 (1562275-256*(3808+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3834_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3835.size=min 256 (1562275-256*(3808+27))
              have he : min 256 (1562275-256*(3808+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3835_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3836.size=min 256 (1562275-256*(3808+28))
              have he : min 256 (1562275-256*(3808+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3836_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3837.size=min 256 (1562275-256*(3808+29))
              have he : min 256 (1562275-256*(3808+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3837_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3838.size=min 256 (1562275-256*(3808+30))
              have he : min 256 (1562275-256*(3808+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3838_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3839.size=min 256 (1562275-256*(3808+31))
              have he : min 256 (1562275-256*(3808+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3839_size_checked
  ·
    have he : 1562275≤256*(3808+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00119Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00119_boundary (b : Nat) (hb : b<32) (hpos : 0<3808+b) (hactive : 256*(3808+b)<1562275) :
    ((if b=0 then rawPart00119Previous else rawPart00119Lookup (b-1))[255]!).singletonWord <
      ((rawPart00119Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3807[255]!).singletonWord<(rawFrame00Block3808[0]!).singletonWord
            have hs : rawFrame00Block3807.size=256 := beq_iff_eq.mp rawFrame00Block3807_size_checked
            have hh := of_decide_eq_true rawFrame00Block3808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3808[255]!).singletonWord<(rawFrame00Block3809[0]!).singletonWord
            have hs : rawFrame00Block3808.size=256 := beq_iff_eq.mp rawFrame00Block3808_size_checked
            have hh := of_decide_eq_true rawFrame00Block3809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3809[255]!).singletonWord<(rawFrame00Block3810[0]!).singletonWord
            have hs : rawFrame00Block3809.size=256 := beq_iff_eq.mp rawFrame00Block3809_size_checked
            have hh := of_decide_eq_true rawFrame00Block3810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3810[255]!).singletonWord<(rawFrame00Block3811[0]!).singletonWord
            have hs : rawFrame00Block3810.size=256 := beq_iff_eq.mp rawFrame00Block3810_size_checked
            have hh := of_decide_eq_true rawFrame00Block3811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3811[255]!).singletonWord<(rawFrame00Block3812[0]!).singletonWord
            have hs : rawFrame00Block3811.size=256 := beq_iff_eq.mp rawFrame00Block3811_size_checked
            have hh := of_decide_eq_true rawFrame00Block3812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3812[255]!).singletonWord<(rawFrame00Block3813[0]!).singletonWord
            have hs : rawFrame00Block3812.size=256 := beq_iff_eq.mp rawFrame00Block3812_size_checked
            have hh := of_decide_eq_true rawFrame00Block3813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3813[255]!).singletonWord<(rawFrame00Block3814[0]!).singletonWord
            have hs : rawFrame00Block3813.size=256 := beq_iff_eq.mp rawFrame00Block3813_size_checked
            have hh := of_decide_eq_true rawFrame00Block3814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3814[255]!).singletonWord<(rawFrame00Block3815[0]!).singletonWord
            have hs : rawFrame00Block3814.size=256 := beq_iff_eq.mp rawFrame00Block3814_size_checked
            have hh := of_decide_eq_true rawFrame00Block3815_boundary_checked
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
            change (rawFrame00Block3815[255]!).singletonWord<(rawFrame00Block3816[0]!).singletonWord
            have hs : rawFrame00Block3815.size=256 := beq_iff_eq.mp rawFrame00Block3815_size_checked
            have hh := of_decide_eq_true rawFrame00Block3816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3816[255]!).singletonWord<(rawFrame00Block3817[0]!).singletonWord
            have hs : rawFrame00Block3816.size=256 := beq_iff_eq.mp rawFrame00Block3816_size_checked
            have hh := of_decide_eq_true rawFrame00Block3817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3817[255]!).singletonWord<(rawFrame00Block3818[0]!).singletonWord
            have hs : rawFrame00Block3817.size=256 := beq_iff_eq.mp rawFrame00Block3817_size_checked
            have hh := of_decide_eq_true rawFrame00Block3818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3818[255]!).singletonWord<(rawFrame00Block3819[0]!).singletonWord
            have hs : rawFrame00Block3818.size=256 := beq_iff_eq.mp rawFrame00Block3818_size_checked
            have hh := of_decide_eq_true rawFrame00Block3819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3819[255]!).singletonWord<(rawFrame00Block3820[0]!).singletonWord
            have hs : rawFrame00Block3819.size=256 := beq_iff_eq.mp rawFrame00Block3819_size_checked
            have hh := of_decide_eq_true rawFrame00Block3820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3820[255]!).singletonWord<(rawFrame00Block3821[0]!).singletonWord
            have hs : rawFrame00Block3820.size=256 := beq_iff_eq.mp rawFrame00Block3820_size_checked
            have hh := of_decide_eq_true rawFrame00Block3821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3821[255]!).singletonWord<(rawFrame00Block3822[0]!).singletonWord
            have hs : rawFrame00Block3821.size=256 := beq_iff_eq.mp rawFrame00Block3821_size_checked
            have hh := of_decide_eq_true rawFrame00Block3822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3822[255]!).singletonWord<(rawFrame00Block3823[0]!).singletonWord
            have hs : rawFrame00Block3822.size=256 := beq_iff_eq.mp rawFrame00Block3822_size_checked
            have hh := of_decide_eq_true rawFrame00Block3823_boundary_checked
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
            change (rawFrame00Block3823[255]!).singletonWord<(rawFrame00Block3824[0]!).singletonWord
            have hs : rawFrame00Block3823.size=256 := beq_iff_eq.mp rawFrame00Block3823_size_checked
            have hh := of_decide_eq_true rawFrame00Block3824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3824[255]!).singletonWord<(rawFrame00Block3825[0]!).singletonWord
            have hs : rawFrame00Block3824.size=256 := beq_iff_eq.mp rawFrame00Block3824_size_checked
            have hh := of_decide_eq_true rawFrame00Block3825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3825[255]!).singletonWord<(rawFrame00Block3826[0]!).singletonWord
            have hs : rawFrame00Block3825.size=256 := beq_iff_eq.mp rawFrame00Block3825_size_checked
            have hh := of_decide_eq_true rawFrame00Block3826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3826[255]!).singletonWord<(rawFrame00Block3827[0]!).singletonWord
            have hs : rawFrame00Block3826.size=256 := beq_iff_eq.mp rawFrame00Block3826_size_checked
            have hh := of_decide_eq_true rawFrame00Block3827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3827[255]!).singletonWord<(rawFrame00Block3828[0]!).singletonWord
            have hs : rawFrame00Block3827.size=256 := beq_iff_eq.mp rawFrame00Block3827_size_checked
            have hh := of_decide_eq_true rawFrame00Block3828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3828[255]!).singletonWord<(rawFrame00Block3829[0]!).singletonWord
            have hs : rawFrame00Block3828.size=256 := beq_iff_eq.mp rawFrame00Block3828_size_checked
            have hh := of_decide_eq_true rawFrame00Block3829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3829[255]!).singletonWord<(rawFrame00Block3830[0]!).singletonWord
            have hs : rawFrame00Block3829.size=256 := beq_iff_eq.mp rawFrame00Block3829_size_checked
            have hh := of_decide_eq_true rawFrame00Block3830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3830[255]!).singletonWord<(rawFrame00Block3831[0]!).singletonWord
            have hs : rawFrame00Block3830.size=256 := beq_iff_eq.mp rawFrame00Block3830_size_checked
            have hh := of_decide_eq_true rawFrame00Block3831_boundary_checked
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
            change (rawFrame00Block3831[255]!).singletonWord<(rawFrame00Block3832[0]!).singletonWord
            have hs : rawFrame00Block3831.size=256 := beq_iff_eq.mp rawFrame00Block3831_size_checked
            have hh := of_decide_eq_true rawFrame00Block3832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3832[255]!).singletonWord<(rawFrame00Block3833[0]!).singletonWord
            have hs : rawFrame00Block3832.size=256 := beq_iff_eq.mp rawFrame00Block3832_size_checked
            have hh := of_decide_eq_true rawFrame00Block3833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3833[255]!).singletonWord<(rawFrame00Block3834[0]!).singletonWord
            have hs : rawFrame00Block3833.size=256 := beq_iff_eq.mp rawFrame00Block3833_size_checked
            have hh := of_decide_eq_true rawFrame00Block3834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3834[255]!).singletonWord<(rawFrame00Block3835[0]!).singletonWord
            have hs : rawFrame00Block3834.size=256 := beq_iff_eq.mp rawFrame00Block3834_size_checked
            have hh := of_decide_eq_true rawFrame00Block3835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3835[255]!).singletonWord<(rawFrame00Block3836[0]!).singletonWord
            have hs : rawFrame00Block3835.size=256 := beq_iff_eq.mp rawFrame00Block3835_size_checked
            have hh := of_decide_eq_true rawFrame00Block3836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3836[255]!).singletonWord<(rawFrame00Block3837[0]!).singletonWord
            have hs : rawFrame00Block3836.size=256 := beq_iff_eq.mp rawFrame00Block3836_size_checked
            have hh := of_decide_eq_true rawFrame00Block3837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3837[255]!).singletonWord<(rawFrame00Block3838[0]!).singletonWord
            have hs : rawFrame00Block3837.size=256 := beq_iff_eq.mp rawFrame00Block3837_size_checked
            have hh := of_decide_eq_true rawFrame00Block3838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3838[255]!).singletonWord<(rawFrame00Block3839[0]!).singletonWord
            have hs : rawFrame00Block3838.size=256 := beq_iff_eq.mp rawFrame00Block3838_size_checked
            have hh := of_decide_eq_true rawFrame00Block3839_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00119_checked
#print axioms RawPart00119_size
#print axioms RawPart00119_boundary

end TanukiP62.RawSyndromeCover.CertificateData

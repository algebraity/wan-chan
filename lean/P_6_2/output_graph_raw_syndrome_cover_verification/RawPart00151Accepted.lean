import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00151Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part151Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00151_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00151Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4832=true
              exact rawFrame00Block4832_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4833=true
              exact rawFrame00Block4833_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4834=true
              exact rawFrame00Block4834_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4835=true
              exact rawFrame00Block4835_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4836=true
              exact rawFrame00Block4836_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4837=true
              exact rawFrame00Block4837_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4838=true
              exact rawFrame00Block4838_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4839=true
              exact rawFrame00Block4839_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4840=true
              exact rawFrame00Block4840_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4841=true
              exact rawFrame00Block4841_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4842=true
              exact rawFrame00Block4842_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4843=true
              exact rawFrame00Block4843_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4844=true
              exact rawFrame00Block4844_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4845=true
              exact rawFrame00Block4845_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4846=true
              exact rawFrame00Block4846_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4847=true
              exact rawFrame00Block4847_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4848=true
              exact rawFrame00Block4848_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4849=true
              exact rawFrame00Block4849_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4850=true
              exact rawFrame00Block4850_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4851=true
              exact rawFrame00Block4851_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4852=true
              exact rawFrame00Block4852_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4853=true
              exact rawFrame00Block4853_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4854=true
              exact rawFrame00Block4854_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4855=true
              exact rawFrame00Block4855_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4856=true
              exact rawFrame00Block4856_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4857=true
              exact rawFrame00Block4857_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4858=true
              exact rawFrame00Block4858_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4859=true
              exact rawFrame00Block4859_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4860=true
              exact rawFrame00Block4860_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4861=true
              exact rawFrame00Block4861_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4862=true
              exact rawFrame00Block4862_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4863=true
              exact rawFrame00Block4863_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00151Lookup b)=true
    rw [show rawPart00151Lookup b=#[] by simp only [rawPart00151Lookup,if_neg hc]]
    rfl

theorem RawPart00151_size (b : Nat) (hb : b<32) : (rawPart00151Lookup b).size=min 256 (1562275-256*(4832+b)) := by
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
              change rawFrame00Block4832.size=min 256 (1562275-256*(4832+0))
              have he : min 256 (1562275-256*(4832+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4832_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4833.size=min 256 (1562275-256*(4832+1))
              have he : min 256 (1562275-256*(4832+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4833_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4834.size=min 256 (1562275-256*(4832+2))
              have he : min 256 (1562275-256*(4832+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4834_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4835.size=min 256 (1562275-256*(4832+3))
              have he : min 256 (1562275-256*(4832+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4835_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4836.size=min 256 (1562275-256*(4832+4))
              have he : min 256 (1562275-256*(4832+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4836_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4837.size=min 256 (1562275-256*(4832+5))
              have he : min 256 (1562275-256*(4832+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4837_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4838.size=min 256 (1562275-256*(4832+6))
              have he : min 256 (1562275-256*(4832+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4838_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4839.size=min 256 (1562275-256*(4832+7))
              have he : min 256 (1562275-256*(4832+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4839_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4840.size=min 256 (1562275-256*(4832+8))
              have he : min 256 (1562275-256*(4832+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4840_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4841.size=min 256 (1562275-256*(4832+9))
              have he : min 256 (1562275-256*(4832+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4841_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4842.size=min 256 (1562275-256*(4832+10))
              have he : min 256 (1562275-256*(4832+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4842_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4843.size=min 256 (1562275-256*(4832+11))
              have he : min 256 (1562275-256*(4832+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4843_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4844.size=min 256 (1562275-256*(4832+12))
              have he : min 256 (1562275-256*(4832+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4844_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4845.size=min 256 (1562275-256*(4832+13))
              have he : min 256 (1562275-256*(4832+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4845_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4846.size=min 256 (1562275-256*(4832+14))
              have he : min 256 (1562275-256*(4832+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4846_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4847.size=min 256 (1562275-256*(4832+15))
              have he : min 256 (1562275-256*(4832+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4847_size_checked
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
              change rawFrame00Block4848.size=min 256 (1562275-256*(4832+16))
              have he : min 256 (1562275-256*(4832+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4848_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4849.size=min 256 (1562275-256*(4832+17))
              have he : min 256 (1562275-256*(4832+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4849_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4850.size=min 256 (1562275-256*(4832+18))
              have he : min 256 (1562275-256*(4832+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4850_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4851.size=min 256 (1562275-256*(4832+19))
              have he : min 256 (1562275-256*(4832+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4851_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4852.size=min 256 (1562275-256*(4832+20))
              have he : min 256 (1562275-256*(4832+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4852_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4853.size=min 256 (1562275-256*(4832+21))
              have he : min 256 (1562275-256*(4832+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4853_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4854.size=min 256 (1562275-256*(4832+22))
              have he : min 256 (1562275-256*(4832+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4854_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4855.size=min 256 (1562275-256*(4832+23))
              have he : min 256 (1562275-256*(4832+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4855_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4856.size=min 256 (1562275-256*(4832+24))
              have he : min 256 (1562275-256*(4832+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4856_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4857.size=min 256 (1562275-256*(4832+25))
              have he : min 256 (1562275-256*(4832+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4857_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4858.size=min 256 (1562275-256*(4832+26))
              have he : min 256 (1562275-256*(4832+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4858_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4859.size=min 256 (1562275-256*(4832+27))
              have he : min 256 (1562275-256*(4832+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4859_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4860.size=min 256 (1562275-256*(4832+28))
              have he : min 256 (1562275-256*(4832+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4860_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4861.size=min 256 (1562275-256*(4832+29))
              have he : min 256 (1562275-256*(4832+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4861_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4862.size=min 256 (1562275-256*(4832+30))
              have he : min 256 (1562275-256*(4832+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4862_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4863.size=min 256 (1562275-256*(4832+31))
              have he : min 256 (1562275-256*(4832+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4863_size_checked
  ·
    have he : 1562275≤256*(4832+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00151Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00151_boundary (b : Nat) (hb : b<32) (hpos : 0<4832+b) (hactive : 256*(4832+b)<1562275) :
    ((if b=0 then rawPart00151Previous else rawPart00151Lookup (b-1))[255]!).singletonWord <
      ((rawPart00151Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4831[255]!).singletonWord<(rawFrame00Block4832[0]!).singletonWord
            have hs : rawFrame00Block4831.size=256 := beq_iff_eq.mp rawFrame00Block4831_size_checked
            have hh := of_decide_eq_true rawFrame00Block4832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4832[255]!).singletonWord<(rawFrame00Block4833[0]!).singletonWord
            have hs : rawFrame00Block4832.size=256 := beq_iff_eq.mp rawFrame00Block4832_size_checked
            have hh := of_decide_eq_true rawFrame00Block4833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4833[255]!).singletonWord<(rawFrame00Block4834[0]!).singletonWord
            have hs : rawFrame00Block4833.size=256 := beq_iff_eq.mp rawFrame00Block4833_size_checked
            have hh := of_decide_eq_true rawFrame00Block4834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4834[255]!).singletonWord<(rawFrame00Block4835[0]!).singletonWord
            have hs : rawFrame00Block4834.size=256 := beq_iff_eq.mp rawFrame00Block4834_size_checked
            have hh := of_decide_eq_true rawFrame00Block4835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4835[255]!).singletonWord<(rawFrame00Block4836[0]!).singletonWord
            have hs : rawFrame00Block4835.size=256 := beq_iff_eq.mp rawFrame00Block4835_size_checked
            have hh := of_decide_eq_true rawFrame00Block4836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4836[255]!).singletonWord<(rawFrame00Block4837[0]!).singletonWord
            have hs : rawFrame00Block4836.size=256 := beq_iff_eq.mp rawFrame00Block4836_size_checked
            have hh := of_decide_eq_true rawFrame00Block4837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4837[255]!).singletonWord<(rawFrame00Block4838[0]!).singletonWord
            have hs : rawFrame00Block4837.size=256 := beq_iff_eq.mp rawFrame00Block4837_size_checked
            have hh := of_decide_eq_true rawFrame00Block4838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4838[255]!).singletonWord<(rawFrame00Block4839[0]!).singletonWord
            have hs : rawFrame00Block4838.size=256 := beq_iff_eq.mp rawFrame00Block4838_size_checked
            have hh := of_decide_eq_true rawFrame00Block4839_boundary_checked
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
            change (rawFrame00Block4839[255]!).singletonWord<(rawFrame00Block4840[0]!).singletonWord
            have hs : rawFrame00Block4839.size=256 := beq_iff_eq.mp rawFrame00Block4839_size_checked
            have hh := of_decide_eq_true rawFrame00Block4840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4840[255]!).singletonWord<(rawFrame00Block4841[0]!).singletonWord
            have hs : rawFrame00Block4840.size=256 := beq_iff_eq.mp rawFrame00Block4840_size_checked
            have hh := of_decide_eq_true rawFrame00Block4841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4841[255]!).singletonWord<(rawFrame00Block4842[0]!).singletonWord
            have hs : rawFrame00Block4841.size=256 := beq_iff_eq.mp rawFrame00Block4841_size_checked
            have hh := of_decide_eq_true rawFrame00Block4842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4842[255]!).singletonWord<(rawFrame00Block4843[0]!).singletonWord
            have hs : rawFrame00Block4842.size=256 := beq_iff_eq.mp rawFrame00Block4842_size_checked
            have hh := of_decide_eq_true rawFrame00Block4843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4843[255]!).singletonWord<(rawFrame00Block4844[0]!).singletonWord
            have hs : rawFrame00Block4843.size=256 := beq_iff_eq.mp rawFrame00Block4843_size_checked
            have hh := of_decide_eq_true rawFrame00Block4844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4844[255]!).singletonWord<(rawFrame00Block4845[0]!).singletonWord
            have hs : rawFrame00Block4844.size=256 := beq_iff_eq.mp rawFrame00Block4844_size_checked
            have hh := of_decide_eq_true rawFrame00Block4845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4845[255]!).singletonWord<(rawFrame00Block4846[0]!).singletonWord
            have hs : rawFrame00Block4845.size=256 := beq_iff_eq.mp rawFrame00Block4845_size_checked
            have hh := of_decide_eq_true rawFrame00Block4846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4846[255]!).singletonWord<(rawFrame00Block4847[0]!).singletonWord
            have hs : rawFrame00Block4846.size=256 := beq_iff_eq.mp rawFrame00Block4846_size_checked
            have hh := of_decide_eq_true rawFrame00Block4847_boundary_checked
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
            change (rawFrame00Block4847[255]!).singletonWord<(rawFrame00Block4848[0]!).singletonWord
            have hs : rawFrame00Block4847.size=256 := beq_iff_eq.mp rawFrame00Block4847_size_checked
            have hh := of_decide_eq_true rawFrame00Block4848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4848[255]!).singletonWord<(rawFrame00Block4849[0]!).singletonWord
            have hs : rawFrame00Block4848.size=256 := beq_iff_eq.mp rawFrame00Block4848_size_checked
            have hh := of_decide_eq_true rawFrame00Block4849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4849[255]!).singletonWord<(rawFrame00Block4850[0]!).singletonWord
            have hs : rawFrame00Block4849.size=256 := beq_iff_eq.mp rawFrame00Block4849_size_checked
            have hh := of_decide_eq_true rawFrame00Block4850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4850[255]!).singletonWord<(rawFrame00Block4851[0]!).singletonWord
            have hs : rawFrame00Block4850.size=256 := beq_iff_eq.mp rawFrame00Block4850_size_checked
            have hh := of_decide_eq_true rawFrame00Block4851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4851[255]!).singletonWord<(rawFrame00Block4852[0]!).singletonWord
            have hs : rawFrame00Block4851.size=256 := beq_iff_eq.mp rawFrame00Block4851_size_checked
            have hh := of_decide_eq_true rawFrame00Block4852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4852[255]!).singletonWord<(rawFrame00Block4853[0]!).singletonWord
            have hs : rawFrame00Block4852.size=256 := beq_iff_eq.mp rawFrame00Block4852_size_checked
            have hh := of_decide_eq_true rawFrame00Block4853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4853[255]!).singletonWord<(rawFrame00Block4854[0]!).singletonWord
            have hs : rawFrame00Block4853.size=256 := beq_iff_eq.mp rawFrame00Block4853_size_checked
            have hh := of_decide_eq_true rawFrame00Block4854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4854[255]!).singletonWord<(rawFrame00Block4855[0]!).singletonWord
            have hs : rawFrame00Block4854.size=256 := beq_iff_eq.mp rawFrame00Block4854_size_checked
            have hh := of_decide_eq_true rawFrame00Block4855_boundary_checked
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
            change (rawFrame00Block4855[255]!).singletonWord<(rawFrame00Block4856[0]!).singletonWord
            have hs : rawFrame00Block4855.size=256 := beq_iff_eq.mp rawFrame00Block4855_size_checked
            have hh := of_decide_eq_true rawFrame00Block4856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4856[255]!).singletonWord<(rawFrame00Block4857[0]!).singletonWord
            have hs : rawFrame00Block4856.size=256 := beq_iff_eq.mp rawFrame00Block4856_size_checked
            have hh := of_decide_eq_true rawFrame00Block4857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4857[255]!).singletonWord<(rawFrame00Block4858[0]!).singletonWord
            have hs : rawFrame00Block4857.size=256 := beq_iff_eq.mp rawFrame00Block4857_size_checked
            have hh := of_decide_eq_true rawFrame00Block4858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4858[255]!).singletonWord<(rawFrame00Block4859[0]!).singletonWord
            have hs : rawFrame00Block4858.size=256 := beq_iff_eq.mp rawFrame00Block4858_size_checked
            have hh := of_decide_eq_true rawFrame00Block4859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4859[255]!).singletonWord<(rawFrame00Block4860[0]!).singletonWord
            have hs : rawFrame00Block4859.size=256 := beq_iff_eq.mp rawFrame00Block4859_size_checked
            have hh := of_decide_eq_true rawFrame00Block4860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4860[255]!).singletonWord<(rawFrame00Block4861[0]!).singletonWord
            have hs : rawFrame00Block4860.size=256 := beq_iff_eq.mp rawFrame00Block4860_size_checked
            have hh := of_decide_eq_true rawFrame00Block4861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4861[255]!).singletonWord<(rawFrame00Block4862[0]!).singletonWord
            have hs : rawFrame00Block4861.size=256 := beq_iff_eq.mp rawFrame00Block4861_size_checked
            have hh := of_decide_eq_true rawFrame00Block4862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4862[255]!).singletonWord<(rawFrame00Block4863[0]!).singletonWord
            have hs : rawFrame00Block4862.size=256 := beq_iff_eq.mp rawFrame00Block4862_size_checked
            have hh := of_decide_eq_true rawFrame00Block4863_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00151_checked
#print axioms RawPart00151_size
#print axioms RawPart00151_boundary

end TanukiP62.RawSyndromeCover.CertificateData

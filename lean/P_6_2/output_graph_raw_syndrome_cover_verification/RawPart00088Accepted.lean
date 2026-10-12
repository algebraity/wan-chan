import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00088Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00088_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00088Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2816=true
              exact rawFrame00Block2816_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2817=true
              exact rawFrame00Block2817_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2818=true
              exact rawFrame00Block2818_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2819=true
              exact rawFrame00Block2819_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2820=true
              exact rawFrame00Block2820_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2821=true
              exact rawFrame00Block2821_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2822=true
              exact rawFrame00Block2822_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2823=true
              exact rawFrame00Block2823_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2824=true
              exact rawFrame00Block2824_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2825=true
              exact rawFrame00Block2825_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2826=true
              exact rawFrame00Block2826_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2827=true
              exact rawFrame00Block2827_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2828=true
              exact rawFrame00Block2828_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2829=true
              exact rawFrame00Block2829_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2830=true
              exact rawFrame00Block2830_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2831=true
              exact rawFrame00Block2831_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2832=true
              exact rawFrame00Block2832_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2833=true
              exact rawFrame00Block2833_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2834=true
              exact rawFrame00Block2834_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2835=true
              exact rawFrame00Block2835_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2836=true
              exact rawFrame00Block2836_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2837=true
              exact rawFrame00Block2837_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2838=true
              exact rawFrame00Block2838_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2839=true
              exact rawFrame00Block2839_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2840=true
              exact rawFrame00Block2840_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2841=true
              exact rawFrame00Block2841_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2842=true
              exact rawFrame00Block2842_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2843=true
              exact rawFrame00Block2843_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2844=true
              exact rawFrame00Block2844_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2845=true
              exact rawFrame00Block2845_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2846=true
              exact rawFrame00Block2846_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2847=true
              exact rawFrame00Block2847_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00088Lookup b)=true
    rw [show rawPart00088Lookup b=#[] by simp only [rawPart00088Lookup,if_neg hc]]
    rfl

theorem RawPart00088_size (b : Nat) (hb : b<32) : (rawPart00088Lookup b).size=min 256 (1562275-256*(2816+b)) := by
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
              change rawFrame00Block2816.size=min 256 (1562275-256*(2816+0))
              have he : min 256 (1562275-256*(2816+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2816_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2817.size=min 256 (1562275-256*(2816+1))
              have he : min 256 (1562275-256*(2816+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2817_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2818.size=min 256 (1562275-256*(2816+2))
              have he : min 256 (1562275-256*(2816+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2818_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2819.size=min 256 (1562275-256*(2816+3))
              have he : min 256 (1562275-256*(2816+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2819_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2820.size=min 256 (1562275-256*(2816+4))
              have he : min 256 (1562275-256*(2816+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2820_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2821.size=min 256 (1562275-256*(2816+5))
              have he : min 256 (1562275-256*(2816+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2821_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2822.size=min 256 (1562275-256*(2816+6))
              have he : min 256 (1562275-256*(2816+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2822_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2823.size=min 256 (1562275-256*(2816+7))
              have he : min 256 (1562275-256*(2816+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2823_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2824.size=min 256 (1562275-256*(2816+8))
              have he : min 256 (1562275-256*(2816+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2824_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2825.size=min 256 (1562275-256*(2816+9))
              have he : min 256 (1562275-256*(2816+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2825_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2826.size=min 256 (1562275-256*(2816+10))
              have he : min 256 (1562275-256*(2816+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2826_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2827.size=min 256 (1562275-256*(2816+11))
              have he : min 256 (1562275-256*(2816+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2827_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2828.size=min 256 (1562275-256*(2816+12))
              have he : min 256 (1562275-256*(2816+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2828_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2829.size=min 256 (1562275-256*(2816+13))
              have he : min 256 (1562275-256*(2816+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2829_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2830.size=min 256 (1562275-256*(2816+14))
              have he : min 256 (1562275-256*(2816+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2830_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2831.size=min 256 (1562275-256*(2816+15))
              have he : min 256 (1562275-256*(2816+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2831_size_checked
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
              change rawFrame00Block2832.size=min 256 (1562275-256*(2816+16))
              have he : min 256 (1562275-256*(2816+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2832_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2833.size=min 256 (1562275-256*(2816+17))
              have he : min 256 (1562275-256*(2816+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2833_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2834.size=min 256 (1562275-256*(2816+18))
              have he : min 256 (1562275-256*(2816+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2834_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2835.size=min 256 (1562275-256*(2816+19))
              have he : min 256 (1562275-256*(2816+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2835_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2836.size=min 256 (1562275-256*(2816+20))
              have he : min 256 (1562275-256*(2816+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2836_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2837.size=min 256 (1562275-256*(2816+21))
              have he : min 256 (1562275-256*(2816+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2837_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2838.size=min 256 (1562275-256*(2816+22))
              have he : min 256 (1562275-256*(2816+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2838_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2839.size=min 256 (1562275-256*(2816+23))
              have he : min 256 (1562275-256*(2816+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2839_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2840.size=min 256 (1562275-256*(2816+24))
              have he : min 256 (1562275-256*(2816+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2840_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2841.size=min 256 (1562275-256*(2816+25))
              have he : min 256 (1562275-256*(2816+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2841_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2842.size=min 256 (1562275-256*(2816+26))
              have he : min 256 (1562275-256*(2816+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2842_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2843.size=min 256 (1562275-256*(2816+27))
              have he : min 256 (1562275-256*(2816+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2843_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2844.size=min 256 (1562275-256*(2816+28))
              have he : min 256 (1562275-256*(2816+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2844_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2845.size=min 256 (1562275-256*(2816+29))
              have he : min 256 (1562275-256*(2816+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2845_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2846.size=min 256 (1562275-256*(2816+30))
              have he : min 256 (1562275-256*(2816+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2846_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2847.size=min 256 (1562275-256*(2816+31))
              have he : min 256 (1562275-256*(2816+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2847_size_checked
  ·
    have he : 1562275≤256*(2816+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00088Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00088_boundary (b : Nat) (hb : b<32) (hpos : 0<2816+b) (hactive : 256*(2816+b)<1562275) :
    ((if b=0 then rawPart00088Previous else rawPart00088Lookup (b-1))[255]!).singletonWord <
      ((rawPart00088Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2815[255]!).singletonWord<(rawFrame00Block2816[0]!).singletonWord
            have hs : rawFrame00Block2815.size=256 := beq_iff_eq.mp rawFrame00Block2815_size_checked
            have hh := of_decide_eq_true rawFrame00Block2816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2816[255]!).singletonWord<(rawFrame00Block2817[0]!).singletonWord
            have hs : rawFrame00Block2816.size=256 := beq_iff_eq.mp rawFrame00Block2816_size_checked
            have hh := of_decide_eq_true rawFrame00Block2817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2817[255]!).singletonWord<(rawFrame00Block2818[0]!).singletonWord
            have hs : rawFrame00Block2817.size=256 := beq_iff_eq.mp rawFrame00Block2817_size_checked
            have hh := of_decide_eq_true rawFrame00Block2818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2818[255]!).singletonWord<(rawFrame00Block2819[0]!).singletonWord
            have hs : rawFrame00Block2818.size=256 := beq_iff_eq.mp rawFrame00Block2818_size_checked
            have hh := of_decide_eq_true rawFrame00Block2819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2819[255]!).singletonWord<(rawFrame00Block2820[0]!).singletonWord
            have hs : rawFrame00Block2819.size=256 := beq_iff_eq.mp rawFrame00Block2819_size_checked
            have hh := of_decide_eq_true rawFrame00Block2820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2820[255]!).singletonWord<(rawFrame00Block2821[0]!).singletonWord
            have hs : rawFrame00Block2820.size=256 := beq_iff_eq.mp rawFrame00Block2820_size_checked
            have hh := of_decide_eq_true rawFrame00Block2821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2821[255]!).singletonWord<(rawFrame00Block2822[0]!).singletonWord
            have hs : rawFrame00Block2821.size=256 := beq_iff_eq.mp rawFrame00Block2821_size_checked
            have hh := of_decide_eq_true rawFrame00Block2822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2822[255]!).singletonWord<(rawFrame00Block2823[0]!).singletonWord
            have hs : rawFrame00Block2822.size=256 := beq_iff_eq.mp rawFrame00Block2822_size_checked
            have hh := of_decide_eq_true rawFrame00Block2823_boundary_checked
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
            change (rawFrame00Block2823[255]!).singletonWord<(rawFrame00Block2824[0]!).singletonWord
            have hs : rawFrame00Block2823.size=256 := beq_iff_eq.mp rawFrame00Block2823_size_checked
            have hh := of_decide_eq_true rawFrame00Block2824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2824[255]!).singletonWord<(rawFrame00Block2825[0]!).singletonWord
            have hs : rawFrame00Block2824.size=256 := beq_iff_eq.mp rawFrame00Block2824_size_checked
            have hh := of_decide_eq_true rawFrame00Block2825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2825[255]!).singletonWord<(rawFrame00Block2826[0]!).singletonWord
            have hs : rawFrame00Block2825.size=256 := beq_iff_eq.mp rawFrame00Block2825_size_checked
            have hh := of_decide_eq_true rawFrame00Block2826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2826[255]!).singletonWord<(rawFrame00Block2827[0]!).singletonWord
            have hs : rawFrame00Block2826.size=256 := beq_iff_eq.mp rawFrame00Block2826_size_checked
            have hh := of_decide_eq_true rawFrame00Block2827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2827[255]!).singletonWord<(rawFrame00Block2828[0]!).singletonWord
            have hs : rawFrame00Block2827.size=256 := beq_iff_eq.mp rawFrame00Block2827_size_checked
            have hh := of_decide_eq_true rawFrame00Block2828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2828[255]!).singletonWord<(rawFrame00Block2829[0]!).singletonWord
            have hs : rawFrame00Block2828.size=256 := beq_iff_eq.mp rawFrame00Block2828_size_checked
            have hh := of_decide_eq_true rawFrame00Block2829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2829[255]!).singletonWord<(rawFrame00Block2830[0]!).singletonWord
            have hs : rawFrame00Block2829.size=256 := beq_iff_eq.mp rawFrame00Block2829_size_checked
            have hh := of_decide_eq_true rawFrame00Block2830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2830[255]!).singletonWord<(rawFrame00Block2831[0]!).singletonWord
            have hs : rawFrame00Block2830.size=256 := beq_iff_eq.mp rawFrame00Block2830_size_checked
            have hh := of_decide_eq_true rawFrame00Block2831_boundary_checked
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
            change (rawFrame00Block2831[255]!).singletonWord<(rawFrame00Block2832[0]!).singletonWord
            have hs : rawFrame00Block2831.size=256 := beq_iff_eq.mp rawFrame00Block2831_size_checked
            have hh := of_decide_eq_true rawFrame00Block2832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2832[255]!).singletonWord<(rawFrame00Block2833[0]!).singletonWord
            have hs : rawFrame00Block2832.size=256 := beq_iff_eq.mp rawFrame00Block2832_size_checked
            have hh := of_decide_eq_true rawFrame00Block2833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2833[255]!).singletonWord<(rawFrame00Block2834[0]!).singletonWord
            have hs : rawFrame00Block2833.size=256 := beq_iff_eq.mp rawFrame00Block2833_size_checked
            have hh := of_decide_eq_true rawFrame00Block2834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2834[255]!).singletonWord<(rawFrame00Block2835[0]!).singletonWord
            have hs : rawFrame00Block2834.size=256 := beq_iff_eq.mp rawFrame00Block2834_size_checked
            have hh := of_decide_eq_true rawFrame00Block2835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2835[255]!).singletonWord<(rawFrame00Block2836[0]!).singletonWord
            have hs : rawFrame00Block2835.size=256 := beq_iff_eq.mp rawFrame00Block2835_size_checked
            have hh := of_decide_eq_true rawFrame00Block2836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2836[255]!).singletonWord<(rawFrame00Block2837[0]!).singletonWord
            have hs : rawFrame00Block2836.size=256 := beq_iff_eq.mp rawFrame00Block2836_size_checked
            have hh := of_decide_eq_true rawFrame00Block2837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2837[255]!).singletonWord<(rawFrame00Block2838[0]!).singletonWord
            have hs : rawFrame00Block2837.size=256 := beq_iff_eq.mp rawFrame00Block2837_size_checked
            have hh := of_decide_eq_true rawFrame00Block2838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2838[255]!).singletonWord<(rawFrame00Block2839[0]!).singletonWord
            have hs : rawFrame00Block2838.size=256 := beq_iff_eq.mp rawFrame00Block2838_size_checked
            have hh := of_decide_eq_true rawFrame00Block2839_boundary_checked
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
            change (rawFrame00Block2839[255]!).singletonWord<(rawFrame00Block2840[0]!).singletonWord
            have hs : rawFrame00Block2839.size=256 := beq_iff_eq.mp rawFrame00Block2839_size_checked
            have hh := of_decide_eq_true rawFrame00Block2840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2840[255]!).singletonWord<(rawFrame00Block2841[0]!).singletonWord
            have hs : rawFrame00Block2840.size=256 := beq_iff_eq.mp rawFrame00Block2840_size_checked
            have hh := of_decide_eq_true rawFrame00Block2841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2841[255]!).singletonWord<(rawFrame00Block2842[0]!).singletonWord
            have hs : rawFrame00Block2841.size=256 := beq_iff_eq.mp rawFrame00Block2841_size_checked
            have hh := of_decide_eq_true rawFrame00Block2842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2842[255]!).singletonWord<(rawFrame00Block2843[0]!).singletonWord
            have hs : rawFrame00Block2842.size=256 := beq_iff_eq.mp rawFrame00Block2842_size_checked
            have hh := of_decide_eq_true rawFrame00Block2843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2843[255]!).singletonWord<(rawFrame00Block2844[0]!).singletonWord
            have hs : rawFrame00Block2843.size=256 := beq_iff_eq.mp rawFrame00Block2843_size_checked
            have hh := of_decide_eq_true rawFrame00Block2844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2844[255]!).singletonWord<(rawFrame00Block2845[0]!).singletonWord
            have hs : rawFrame00Block2844.size=256 := beq_iff_eq.mp rawFrame00Block2844_size_checked
            have hh := of_decide_eq_true rawFrame00Block2845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2845[255]!).singletonWord<(rawFrame00Block2846[0]!).singletonWord
            have hs : rawFrame00Block2845.size=256 := beq_iff_eq.mp rawFrame00Block2845_size_checked
            have hh := of_decide_eq_true rawFrame00Block2846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2846[255]!).singletonWord<(rawFrame00Block2847[0]!).singletonWord
            have hs : rawFrame00Block2846.size=256 := beq_iff_eq.mp rawFrame00Block2846_size_checked
            have hh := of_decide_eq_true rawFrame00Block2847_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00088_checked
#print axioms RawPart00088_size
#print axioms RawPart00088_boundary

end TanukiP62.RawSyndromeCover.CertificateData

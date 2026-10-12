import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00089Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part088Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00089_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00089Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2848=true
              exact rawFrame00Block2848_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2849=true
              exact rawFrame00Block2849_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2850=true
              exact rawFrame00Block2850_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2851=true
              exact rawFrame00Block2851_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2852=true
              exact rawFrame00Block2852_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2853=true
              exact rawFrame00Block2853_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2854=true
              exact rawFrame00Block2854_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2855=true
              exact rawFrame00Block2855_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2856=true
              exact rawFrame00Block2856_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2857=true
              exact rawFrame00Block2857_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2858=true
              exact rawFrame00Block2858_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2859=true
              exact rawFrame00Block2859_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2860=true
              exact rawFrame00Block2860_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2861=true
              exact rawFrame00Block2861_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2862=true
              exact rawFrame00Block2862_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2863=true
              exact rawFrame00Block2863_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2864=true
              exact rawFrame00Block2864_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2865=true
              exact rawFrame00Block2865_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2866=true
              exact rawFrame00Block2866_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2867=true
              exact rawFrame00Block2867_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2868=true
              exact rawFrame00Block2868_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2869=true
              exact rawFrame00Block2869_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2870=true
              exact rawFrame00Block2870_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2871=true
              exact rawFrame00Block2871_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2872=true
              exact rawFrame00Block2872_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2873=true
              exact rawFrame00Block2873_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2874=true
              exact rawFrame00Block2874_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2875=true
              exact rawFrame00Block2875_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2876=true
              exact rawFrame00Block2876_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2877=true
              exact rawFrame00Block2877_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2878=true
              exact rawFrame00Block2878_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2879=true
              exact rawFrame00Block2879_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00089Lookup b)=true
    rw [show rawPart00089Lookup b=#[] by simp only [rawPart00089Lookup,if_neg hc]]
    rfl

theorem RawPart00089_size (b : Nat) (hb : b<32) : (rawPart00089Lookup b).size=min 256 (1562275-256*(2848+b)) := by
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
              change rawFrame00Block2848.size=min 256 (1562275-256*(2848+0))
              have he : min 256 (1562275-256*(2848+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2848_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2849.size=min 256 (1562275-256*(2848+1))
              have he : min 256 (1562275-256*(2848+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2849_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2850.size=min 256 (1562275-256*(2848+2))
              have he : min 256 (1562275-256*(2848+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2850_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2851.size=min 256 (1562275-256*(2848+3))
              have he : min 256 (1562275-256*(2848+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2851_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2852.size=min 256 (1562275-256*(2848+4))
              have he : min 256 (1562275-256*(2848+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2852_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2853.size=min 256 (1562275-256*(2848+5))
              have he : min 256 (1562275-256*(2848+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2853_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2854.size=min 256 (1562275-256*(2848+6))
              have he : min 256 (1562275-256*(2848+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2854_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2855.size=min 256 (1562275-256*(2848+7))
              have he : min 256 (1562275-256*(2848+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2855_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2856.size=min 256 (1562275-256*(2848+8))
              have he : min 256 (1562275-256*(2848+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2856_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2857.size=min 256 (1562275-256*(2848+9))
              have he : min 256 (1562275-256*(2848+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2857_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2858.size=min 256 (1562275-256*(2848+10))
              have he : min 256 (1562275-256*(2848+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2858_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2859.size=min 256 (1562275-256*(2848+11))
              have he : min 256 (1562275-256*(2848+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2859_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2860.size=min 256 (1562275-256*(2848+12))
              have he : min 256 (1562275-256*(2848+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2860_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2861.size=min 256 (1562275-256*(2848+13))
              have he : min 256 (1562275-256*(2848+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2861_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2862.size=min 256 (1562275-256*(2848+14))
              have he : min 256 (1562275-256*(2848+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2862_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2863.size=min 256 (1562275-256*(2848+15))
              have he : min 256 (1562275-256*(2848+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2863_size_checked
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
              change rawFrame00Block2864.size=min 256 (1562275-256*(2848+16))
              have he : min 256 (1562275-256*(2848+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2864_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2865.size=min 256 (1562275-256*(2848+17))
              have he : min 256 (1562275-256*(2848+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2865_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2866.size=min 256 (1562275-256*(2848+18))
              have he : min 256 (1562275-256*(2848+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2866_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2867.size=min 256 (1562275-256*(2848+19))
              have he : min 256 (1562275-256*(2848+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2867_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2868.size=min 256 (1562275-256*(2848+20))
              have he : min 256 (1562275-256*(2848+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2868_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2869.size=min 256 (1562275-256*(2848+21))
              have he : min 256 (1562275-256*(2848+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2869_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2870.size=min 256 (1562275-256*(2848+22))
              have he : min 256 (1562275-256*(2848+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2870_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2871.size=min 256 (1562275-256*(2848+23))
              have he : min 256 (1562275-256*(2848+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2871_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2872.size=min 256 (1562275-256*(2848+24))
              have he : min 256 (1562275-256*(2848+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2872_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2873.size=min 256 (1562275-256*(2848+25))
              have he : min 256 (1562275-256*(2848+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2873_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2874.size=min 256 (1562275-256*(2848+26))
              have he : min 256 (1562275-256*(2848+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2874_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2875.size=min 256 (1562275-256*(2848+27))
              have he : min 256 (1562275-256*(2848+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2875_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2876.size=min 256 (1562275-256*(2848+28))
              have he : min 256 (1562275-256*(2848+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2876_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2877.size=min 256 (1562275-256*(2848+29))
              have he : min 256 (1562275-256*(2848+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2877_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2878.size=min 256 (1562275-256*(2848+30))
              have he : min 256 (1562275-256*(2848+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2878_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2879.size=min 256 (1562275-256*(2848+31))
              have he : min 256 (1562275-256*(2848+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2879_size_checked
  ·
    have he : 1562275≤256*(2848+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00089Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00089_boundary (b : Nat) (hb : b<32) (hpos : 0<2848+b) (hactive : 256*(2848+b)<1562275) :
    ((if b=0 then rawPart00089Previous else rawPart00089Lookup (b-1))[255]!).singletonWord <
      ((rawPart00089Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2847[255]!).singletonWord<(rawFrame00Block2848[0]!).singletonWord
            have hs : rawFrame00Block2847.size=256 := beq_iff_eq.mp rawFrame00Block2847_size_checked
            have hh := of_decide_eq_true rawFrame00Block2848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2848[255]!).singletonWord<(rawFrame00Block2849[0]!).singletonWord
            have hs : rawFrame00Block2848.size=256 := beq_iff_eq.mp rawFrame00Block2848_size_checked
            have hh := of_decide_eq_true rawFrame00Block2849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2849[255]!).singletonWord<(rawFrame00Block2850[0]!).singletonWord
            have hs : rawFrame00Block2849.size=256 := beq_iff_eq.mp rawFrame00Block2849_size_checked
            have hh := of_decide_eq_true rawFrame00Block2850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2850[255]!).singletonWord<(rawFrame00Block2851[0]!).singletonWord
            have hs : rawFrame00Block2850.size=256 := beq_iff_eq.mp rawFrame00Block2850_size_checked
            have hh := of_decide_eq_true rawFrame00Block2851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2851[255]!).singletonWord<(rawFrame00Block2852[0]!).singletonWord
            have hs : rawFrame00Block2851.size=256 := beq_iff_eq.mp rawFrame00Block2851_size_checked
            have hh := of_decide_eq_true rawFrame00Block2852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2852[255]!).singletonWord<(rawFrame00Block2853[0]!).singletonWord
            have hs : rawFrame00Block2852.size=256 := beq_iff_eq.mp rawFrame00Block2852_size_checked
            have hh := of_decide_eq_true rawFrame00Block2853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2853[255]!).singletonWord<(rawFrame00Block2854[0]!).singletonWord
            have hs : rawFrame00Block2853.size=256 := beq_iff_eq.mp rawFrame00Block2853_size_checked
            have hh := of_decide_eq_true rawFrame00Block2854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2854[255]!).singletonWord<(rawFrame00Block2855[0]!).singletonWord
            have hs : rawFrame00Block2854.size=256 := beq_iff_eq.mp rawFrame00Block2854_size_checked
            have hh := of_decide_eq_true rawFrame00Block2855_boundary_checked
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
            change (rawFrame00Block2855[255]!).singletonWord<(rawFrame00Block2856[0]!).singletonWord
            have hs : rawFrame00Block2855.size=256 := beq_iff_eq.mp rawFrame00Block2855_size_checked
            have hh := of_decide_eq_true rawFrame00Block2856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2856[255]!).singletonWord<(rawFrame00Block2857[0]!).singletonWord
            have hs : rawFrame00Block2856.size=256 := beq_iff_eq.mp rawFrame00Block2856_size_checked
            have hh := of_decide_eq_true rawFrame00Block2857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2857[255]!).singletonWord<(rawFrame00Block2858[0]!).singletonWord
            have hs : rawFrame00Block2857.size=256 := beq_iff_eq.mp rawFrame00Block2857_size_checked
            have hh := of_decide_eq_true rawFrame00Block2858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2858[255]!).singletonWord<(rawFrame00Block2859[0]!).singletonWord
            have hs : rawFrame00Block2858.size=256 := beq_iff_eq.mp rawFrame00Block2858_size_checked
            have hh := of_decide_eq_true rawFrame00Block2859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2859[255]!).singletonWord<(rawFrame00Block2860[0]!).singletonWord
            have hs : rawFrame00Block2859.size=256 := beq_iff_eq.mp rawFrame00Block2859_size_checked
            have hh := of_decide_eq_true rawFrame00Block2860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2860[255]!).singletonWord<(rawFrame00Block2861[0]!).singletonWord
            have hs : rawFrame00Block2860.size=256 := beq_iff_eq.mp rawFrame00Block2860_size_checked
            have hh := of_decide_eq_true rawFrame00Block2861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2861[255]!).singletonWord<(rawFrame00Block2862[0]!).singletonWord
            have hs : rawFrame00Block2861.size=256 := beq_iff_eq.mp rawFrame00Block2861_size_checked
            have hh := of_decide_eq_true rawFrame00Block2862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2862[255]!).singletonWord<(rawFrame00Block2863[0]!).singletonWord
            have hs : rawFrame00Block2862.size=256 := beq_iff_eq.mp rawFrame00Block2862_size_checked
            have hh := of_decide_eq_true rawFrame00Block2863_boundary_checked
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
            change (rawFrame00Block2863[255]!).singletonWord<(rawFrame00Block2864[0]!).singletonWord
            have hs : rawFrame00Block2863.size=256 := beq_iff_eq.mp rawFrame00Block2863_size_checked
            have hh := of_decide_eq_true rawFrame00Block2864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2864[255]!).singletonWord<(rawFrame00Block2865[0]!).singletonWord
            have hs : rawFrame00Block2864.size=256 := beq_iff_eq.mp rawFrame00Block2864_size_checked
            have hh := of_decide_eq_true rawFrame00Block2865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2865[255]!).singletonWord<(rawFrame00Block2866[0]!).singletonWord
            have hs : rawFrame00Block2865.size=256 := beq_iff_eq.mp rawFrame00Block2865_size_checked
            have hh := of_decide_eq_true rawFrame00Block2866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2866[255]!).singletonWord<(rawFrame00Block2867[0]!).singletonWord
            have hs : rawFrame00Block2866.size=256 := beq_iff_eq.mp rawFrame00Block2866_size_checked
            have hh := of_decide_eq_true rawFrame00Block2867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2867[255]!).singletonWord<(rawFrame00Block2868[0]!).singletonWord
            have hs : rawFrame00Block2867.size=256 := beq_iff_eq.mp rawFrame00Block2867_size_checked
            have hh := of_decide_eq_true rawFrame00Block2868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2868[255]!).singletonWord<(rawFrame00Block2869[0]!).singletonWord
            have hs : rawFrame00Block2868.size=256 := beq_iff_eq.mp rawFrame00Block2868_size_checked
            have hh := of_decide_eq_true rawFrame00Block2869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2869[255]!).singletonWord<(rawFrame00Block2870[0]!).singletonWord
            have hs : rawFrame00Block2869.size=256 := beq_iff_eq.mp rawFrame00Block2869_size_checked
            have hh := of_decide_eq_true rawFrame00Block2870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2870[255]!).singletonWord<(rawFrame00Block2871[0]!).singletonWord
            have hs : rawFrame00Block2870.size=256 := beq_iff_eq.mp rawFrame00Block2870_size_checked
            have hh := of_decide_eq_true rawFrame00Block2871_boundary_checked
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
            change (rawFrame00Block2871[255]!).singletonWord<(rawFrame00Block2872[0]!).singletonWord
            have hs : rawFrame00Block2871.size=256 := beq_iff_eq.mp rawFrame00Block2871_size_checked
            have hh := of_decide_eq_true rawFrame00Block2872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2872[255]!).singletonWord<(rawFrame00Block2873[0]!).singletonWord
            have hs : rawFrame00Block2872.size=256 := beq_iff_eq.mp rawFrame00Block2872_size_checked
            have hh := of_decide_eq_true rawFrame00Block2873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2873[255]!).singletonWord<(rawFrame00Block2874[0]!).singletonWord
            have hs : rawFrame00Block2873.size=256 := beq_iff_eq.mp rawFrame00Block2873_size_checked
            have hh := of_decide_eq_true rawFrame00Block2874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2874[255]!).singletonWord<(rawFrame00Block2875[0]!).singletonWord
            have hs : rawFrame00Block2874.size=256 := beq_iff_eq.mp rawFrame00Block2874_size_checked
            have hh := of_decide_eq_true rawFrame00Block2875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2875[255]!).singletonWord<(rawFrame00Block2876[0]!).singletonWord
            have hs : rawFrame00Block2875.size=256 := beq_iff_eq.mp rawFrame00Block2875_size_checked
            have hh := of_decide_eq_true rawFrame00Block2876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2876[255]!).singletonWord<(rawFrame00Block2877[0]!).singletonWord
            have hs : rawFrame00Block2876.size=256 := beq_iff_eq.mp rawFrame00Block2876_size_checked
            have hh := of_decide_eq_true rawFrame00Block2877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2877[255]!).singletonWord<(rawFrame00Block2878[0]!).singletonWord
            have hs : rawFrame00Block2877.size=256 := beq_iff_eq.mp rawFrame00Block2877_size_checked
            have hh := of_decide_eq_true rawFrame00Block2878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2878[255]!).singletonWord<(rawFrame00Block2879[0]!).singletonWord
            have hs : rawFrame00Block2878.size=256 := beq_iff_eq.mp rawFrame00Block2878_size_checked
            have hh := of_decide_eq_true rawFrame00Block2879_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00089_checked
#print axioms RawPart00089_size
#print axioms RawPart00089_boundary

end TanukiP62.RawSyndromeCover.CertificateData

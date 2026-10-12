import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00087Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part087Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part086Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00087_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00087Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2784=true
              exact rawFrame00Block2784_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2785=true
              exact rawFrame00Block2785_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2786=true
              exact rawFrame00Block2786_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2787=true
              exact rawFrame00Block2787_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2788=true
              exact rawFrame00Block2788_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2789=true
              exact rawFrame00Block2789_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2790=true
              exact rawFrame00Block2790_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2791=true
              exact rawFrame00Block2791_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2792=true
              exact rawFrame00Block2792_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2793=true
              exact rawFrame00Block2793_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2794=true
              exact rawFrame00Block2794_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2795=true
              exact rawFrame00Block2795_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2796=true
              exact rawFrame00Block2796_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2797=true
              exact rawFrame00Block2797_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2798=true
              exact rawFrame00Block2798_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2799=true
              exact rawFrame00Block2799_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2800=true
              exact rawFrame00Block2800_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2801=true
              exact rawFrame00Block2801_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2802=true
              exact rawFrame00Block2802_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2803=true
              exact rawFrame00Block2803_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2804=true
              exact rawFrame00Block2804_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2805=true
              exact rawFrame00Block2805_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2806=true
              exact rawFrame00Block2806_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2807=true
              exact rawFrame00Block2807_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2808=true
              exact rawFrame00Block2808_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2809=true
              exact rawFrame00Block2809_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2810=true
              exact rawFrame00Block2810_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2811=true
              exact rawFrame00Block2811_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2812=true
              exact rawFrame00Block2812_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2813=true
              exact rawFrame00Block2813_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2814=true
              exact rawFrame00Block2814_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2815=true
              exact rawFrame00Block2815_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00087Lookup b)=true
    rw [show rawPart00087Lookup b=#[] by simp only [rawPart00087Lookup,if_neg hc]]
    rfl

theorem RawPart00087_size (b : Nat) (hb : b<32) : (rawPart00087Lookup b).size=min 256 (1562275-256*(2784+b)) := by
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
              change rawFrame00Block2784.size=min 256 (1562275-256*(2784+0))
              have he : min 256 (1562275-256*(2784+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2784_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2785.size=min 256 (1562275-256*(2784+1))
              have he : min 256 (1562275-256*(2784+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2785_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2786.size=min 256 (1562275-256*(2784+2))
              have he : min 256 (1562275-256*(2784+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2786_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2787.size=min 256 (1562275-256*(2784+3))
              have he : min 256 (1562275-256*(2784+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2787_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2788.size=min 256 (1562275-256*(2784+4))
              have he : min 256 (1562275-256*(2784+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2788_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2789.size=min 256 (1562275-256*(2784+5))
              have he : min 256 (1562275-256*(2784+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2789_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2790.size=min 256 (1562275-256*(2784+6))
              have he : min 256 (1562275-256*(2784+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2790_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2791.size=min 256 (1562275-256*(2784+7))
              have he : min 256 (1562275-256*(2784+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2791_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2792.size=min 256 (1562275-256*(2784+8))
              have he : min 256 (1562275-256*(2784+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2792_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2793.size=min 256 (1562275-256*(2784+9))
              have he : min 256 (1562275-256*(2784+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2793_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2794.size=min 256 (1562275-256*(2784+10))
              have he : min 256 (1562275-256*(2784+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2794_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2795.size=min 256 (1562275-256*(2784+11))
              have he : min 256 (1562275-256*(2784+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2795_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2796.size=min 256 (1562275-256*(2784+12))
              have he : min 256 (1562275-256*(2784+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2796_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2797.size=min 256 (1562275-256*(2784+13))
              have he : min 256 (1562275-256*(2784+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2797_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2798.size=min 256 (1562275-256*(2784+14))
              have he : min 256 (1562275-256*(2784+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2798_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2799.size=min 256 (1562275-256*(2784+15))
              have he : min 256 (1562275-256*(2784+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2799_size_checked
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
              change rawFrame00Block2800.size=min 256 (1562275-256*(2784+16))
              have he : min 256 (1562275-256*(2784+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2800_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2801.size=min 256 (1562275-256*(2784+17))
              have he : min 256 (1562275-256*(2784+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2801_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2802.size=min 256 (1562275-256*(2784+18))
              have he : min 256 (1562275-256*(2784+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2802_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2803.size=min 256 (1562275-256*(2784+19))
              have he : min 256 (1562275-256*(2784+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2803_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2804.size=min 256 (1562275-256*(2784+20))
              have he : min 256 (1562275-256*(2784+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2804_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2805.size=min 256 (1562275-256*(2784+21))
              have he : min 256 (1562275-256*(2784+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2805_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2806.size=min 256 (1562275-256*(2784+22))
              have he : min 256 (1562275-256*(2784+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2806_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2807.size=min 256 (1562275-256*(2784+23))
              have he : min 256 (1562275-256*(2784+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2807_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2808.size=min 256 (1562275-256*(2784+24))
              have he : min 256 (1562275-256*(2784+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2808_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2809.size=min 256 (1562275-256*(2784+25))
              have he : min 256 (1562275-256*(2784+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2809_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2810.size=min 256 (1562275-256*(2784+26))
              have he : min 256 (1562275-256*(2784+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2810_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2811.size=min 256 (1562275-256*(2784+27))
              have he : min 256 (1562275-256*(2784+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2811_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2812.size=min 256 (1562275-256*(2784+28))
              have he : min 256 (1562275-256*(2784+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2812_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2813.size=min 256 (1562275-256*(2784+29))
              have he : min 256 (1562275-256*(2784+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2813_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2814.size=min 256 (1562275-256*(2784+30))
              have he : min 256 (1562275-256*(2784+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2814_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2815.size=min 256 (1562275-256*(2784+31))
              have he : min 256 (1562275-256*(2784+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2815_size_checked
  ·
    have he : 1562275≤256*(2784+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00087Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00087_boundary (b : Nat) (hb : b<32) (hpos : 0<2784+b) (hactive : 256*(2784+b)<1562275) :
    ((if b=0 then rawPart00087Previous else rawPart00087Lookup (b-1))[255]!).singletonWord <
      ((rawPart00087Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2783[255]!).singletonWord<(rawFrame00Block2784[0]!).singletonWord
            have hs : rawFrame00Block2783.size=256 := beq_iff_eq.mp rawFrame00Block2783_size_checked
            have hh := of_decide_eq_true rawFrame00Block2784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2784[255]!).singletonWord<(rawFrame00Block2785[0]!).singletonWord
            have hs : rawFrame00Block2784.size=256 := beq_iff_eq.mp rawFrame00Block2784_size_checked
            have hh := of_decide_eq_true rawFrame00Block2785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2785[255]!).singletonWord<(rawFrame00Block2786[0]!).singletonWord
            have hs : rawFrame00Block2785.size=256 := beq_iff_eq.mp rawFrame00Block2785_size_checked
            have hh := of_decide_eq_true rawFrame00Block2786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2786[255]!).singletonWord<(rawFrame00Block2787[0]!).singletonWord
            have hs : rawFrame00Block2786.size=256 := beq_iff_eq.mp rawFrame00Block2786_size_checked
            have hh := of_decide_eq_true rawFrame00Block2787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2787[255]!).singletonWord<(rawFrame00Block2788[0]!).singletonWord
            have hs : rawFrame00Block2787.size=256 := beq_iff_eq.mp rawFrame00Block2787_size_checked
            have hh := of_decide_eq_true rawFrame00Block2788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2788[255]!).singletonWord<(rawFrame00Block2789[0]!).singletonWord
            have hs : rawFrame00Block2788.size=256 := beq_iff_eq.mp rawFrame00Block2788_size_checked
            have hh := of_decide_eq_true rawFrame00Block2789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2789[255]!).singletonWord<(rawFrame00Block2790[0]!).singletonWord
            have hs : rawFrame00Block2789.size=256 := beq_iff_eq.mp rawFrame00Block2789_size_checked
            have hh := of_decide_eq_true rawFrame00Block2790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2790[255]!).singletonWord<(rawFrame00Block2791[0]!).singletonWord
            have hs : rawFrame00Block2790.size=256 := beq_iff_eq.mp rawFrame00Block2790_size_checked
            have hh := of_decide_eq_true rawFrame00Block2791_boundary_checked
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
            change (rawFrame00Block2791[255]!).singletonWord<(rawFrame00Block2792[0]!).singletonWord
            have hs : rawFrame00Block2791.size=256 := beq_iff_eq.mp rawFrame00Block2791_size_checked
            have hh := of_decide_eq_true rawFrame00Block2792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2792[255]!).singletonWord<(rawFrame00Block2793[0]!).singletonWord
            have hs : rawFrame00Block2792.size=256 := beq_iff_eq.mp rawFrame00Block2792_size_checked
            have hh := of_decide_eq_true rawFrame00Block2793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2793[255]!).singletonWord<(rawFrame00Block2794[0]!).singletonWord
            have hs : rawFrame00Block2793.size=256 := beq_iff_eq.mp rawFrame00Block2793_size_checked
            have hh := of_decide_eq_true rawFrame00Block2794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2794[255]!).singletonWord<(rawFrame00Block2795[0]!).singletonWord
            have hs : rawFrame00Block2794.size=256 := beq_iff_eq.mp rawFrame00Block2794_size_checked
            have hh := of_decide_eq_true rawFrame00Block2795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2795[255]!).singletonWord<(rawFrame00Block2796[0]!).singletonWord
            have hs : rawFrame00Block2795.size=256 := beq_iff_eq.mp rawFrame00Block2795_size_checked
            have hh := of_decide_eq_true rawFrame00Block2796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2796[255]!).singletonWord<(rawFrame00Block2797[0]!).singletonWord
            have hs : rawFrame00Block2796.size=256 := beq_iff_eq.mp rawFrame00Block2796_size_checked
            have hh := of_decide_eq_true rawFrame00Block2797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2797[255]!).singletonWord<(rawFrame00Block2798[0]!).singletonWord
            have hs : rawFrame00Block2797.size=256 := beq_iff_eq.mp rawFrame00Block2797_size_checked
            have hh := of_decide_eq_true rawFrame00Block2798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2798[255]!).singletonWord<(rawFrame00Block2799[0]!).singletonWord
            have hs : rawFrame00Block2798.size=256 := beq_iff_eq.mp rawFrame00Block2798_size_checked
            have hh := of_decide_eq_true rawFrame00Block2799_boundary_checked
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
            change (rawFrame00Block2799[255]!).singletonWord<(rawFrame00Block2800[0]!).singletonWord
            have hs : rawFrame00Block2799.size=256 := beq_iff_eq.mp rawFrame00Block2799_size_checked
            have hh := of_decide_eq_true rawFrame00Block2800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2800[255]!).singletonWord<(rawFrame00Block2801[0]!).singletonWord
            have hs : rawFrame00Block2800.size=256 := beq_iff_eq.mp rawFrame00Block2800_size_checked
            have hh := of_decide_eq_true rawFrame00Block2801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2801[255]!).singletonWord<(rawFrame00Block2802[0]!).singletonWord
            have hs : rawFrame00Block2801.size=256 := beq_iff_eq.mp rawFrame00Block2801_size_checked
            have hh := of_decide_eq_true rawFrame00Block2802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2802[255]!).singletonWord<(rawFrame00Block2803[0]!).singletonWord
            have hs : rawFrame00Block2802.size=256 := beq_iff_eq.mp rawFrame00Block2802_size_checked
            have hh := of_decide_eq_true rawFrame00Block2803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2803[255]!).singletonWord<(rawFrame00Block2804[0]!).singletonWord
            have hs : rawFrame00Block2803.size=256 := beq_iff_eq.mp rawFrame00Block2803_size_checked
            have hh := of_decide_eq_true rawFrame00Block2804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2804[255]!).singletonWord<(rawFrame00Block2805[0]!).singletonWord
            have hs : rawFrame00Block2804.size=256 := beq_iff_eq.mp rawFrame00Block2804_size_checked
            have hh := of_decide_eq_true rawFrame00Block2805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2805[255]!).singletonWord<(rawFrame00Block2806[0]!).singletonWord
            have hs : rawFrame00Block2805.size=256 := beq_iff_eq.mp rawFrame00Block2805_size_checked
            have hh := of_decide_eq_true rawFrame00Block2806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2806[255]!).singletonWord<(rawFrame00Block2807[0]!).singletonWord
            have hs : rawFrame00Block2806.size=256 := beq_iff_eq.mp rawFrame00Block2806_size_checked
            have hh := of_decide_eq_true rawFrame00Block2807_boundary_checked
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
            change (rawFrame00Block2807[255]!).singletonWord<(rawFrame00Block2808[0]!).singletonWord
            have hs : rawFrame00Block2807.size=256 := beq_iff_eq.mp rawFrame00Block2807_size_checked
            have hh := of_decide_eq_true rawFrame00Block2808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2808[255]!).singletonWord<(rawFrame00Block2809[0]!).singletonWord
            have hs : rawFrame00Block2808.size=256 := beq_iff_eq.mp rawFrame00Block2808_size_checked
            have hh := of_decide_eq_true rawFrame00Block2809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2809[255]!).singletonWord<(rawFrame00Block2810[0]!).singletonWord
            have hs : rawFrame00Block2809.size=256 := beq_iff_eq.mp rawFrame00Block2809_size_checked
            have hh := of_decide_eq_true rawFrame00Block2810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2810[255]!).singletonWord<(rawFrame00Block2811[0]!).singletonWord
            have hs : rawFrame00Block2810.size=256 := beq_iff_eq.mp rawFrame00Block2810_size_checked
            have hh := of_decide_eq_true rawFrame00Block2811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2811[255]!).singletonWord<(rawFrame00Block2812[0]!).singletonWord
            have hs : rawFrame00Block2811.size=256 := beq_iff_eq.mp rawFrame00Block2811_size_checked
            have hh := of_decide_eq_true rawFrame00Block2812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2812[255]!).singletonWord<(rawFrame00Block2813[0]!).singletonWord
            have hs : rawFrame00Block2812.size=256 := beq_iff_eq.mp rawFrame00Block2812_size_checked
            have hh := of_decide_eq_true rawFrame00Block2813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2813[255]!).singletonWord<(rawFrame00Block2814[0]!).singletonWord
            have hs : rawFrame00Block2813.size=256 := beq_iff_eq.mp rawFrame00Block2813_size_checked
            have hh := of_decide_eq_true rawFrame00Block2814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2814[255]!).singletonWord<(rawFrame00Block2815[0]!).singletonWord
            have hs : rawFrame00Block2814.size=256 := beq_iff_eq.mp rawFrame00Block2814_size_checked
            have hh := of_decide_eq_true rawFrame00Block2815_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00087_checked
#print axioms RawPart00087_size
#print axioms RawPart00087_boundary

end TanukiP62.RawSyndromeCover.CertificateData

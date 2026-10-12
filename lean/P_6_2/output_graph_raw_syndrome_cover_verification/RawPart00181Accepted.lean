import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00181Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part181Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part180Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00181_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00181Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5792=true
              exact rawFrame00Block5792_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5793=true
              exact rawFrame00Block5793_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5794=true
              exact rawFrame00Block5794_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5795=true
              exact rawFrame00Block5795_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5796=true
              exact rawFrame00Block5796_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5797=true
              exact rawFrame00Block5797_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5798=true
              exact rawFrame00Block5798_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5799=true
              exact rawFrame00Block5799_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5800=true
              exact rawFrame00Block5800_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5801=true
              exact rawFrame00Block5801_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5802=true
              exact rawFrame00Block5802_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5803=true
              exact rawFrame00Block5803_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5804=true
              exact rawFrame00Block5804_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5805=true
              exact rawFrame00Block5805_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5806=true
              exact rawFrame00Block5806_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5807=true
              exact rawFrame00Block5807_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5808=true
              exact rawFrame00Block5808_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5809=true
              exact rawFrame00Block5809_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5810=true
              exact rawFrame00Block5810_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5811=true
              exact rawFrame00Block5811_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5812=true
              exact rawFrame00Block5812_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5813=true
              exact rawFrame00Block5813_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5814=true
              exact rawFrame00Block5814_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5815=true
              exact rawFrame00Block5815_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5816=true
              exact rawFrame00Block5816_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5817=true
              exact rawFrame00Block5817_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5818=true
              exact rawFrame00Block5818_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5819=true
              exact rawFrame00Block5819_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5820=true
              exact rawFrame00Block5820_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5821=true
              exact rawFrame00Block5821_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5822=true
              exact rawFrame00Block5822_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5823=true
              exact rawFrame00Block5823_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00181Lookup b)=true
    rw [show rawPart00181Lookup b=#[] by simp only [rawPart00181Lookup,if_neg hc]]
    rfl

theorem RawPart00181_size (b : Nat) (hb : b<32) : (rawPart00181Lookup b).size=min 256 (1562275-256*(5792+b)) := by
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
              change rawFrame00Block5792.size=min 256 (1562275-256*(5792+0))
              have he : min 256 (1562275-256*(5792+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5792_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5793.size=min 256 (1562275-256*(5792+1))
              have he : min 256 (1562275-256*(5792+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5793_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5794.size=min 256 (1562275-256*(5792+2))
              have he : min 256 (1562275-256*(5792+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5794_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5795.size=min 256 (1562275-256*(5792+3))
              have he : min 256 (1562275-256*(5792+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5795_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5796.size=min 256 (1562275-256*(5792+4))
              have he : min 256 (1562275-256*(5792+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5796_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5797.size=min 256 (1562275-256*(5792+5))
              have he : min 256 (1562275-256*(5792+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5797_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5798.size=min 256 (1562275-256*(5792+6))
              have he : min 256 (1562275-256*(5792+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5798_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5799.size=min 256 (1562275-256*(5792+7))
              have he : min 256 (1562275-256*(5792+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5799_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5800.size=min 256 (1562275-256*(5792+8))
              have he : min 256 (1562275-256*(5792+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5800_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5801.size=min 256 (1562275-256*(5792+9))
              have he : min 256 (1562275-256*(5792+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5801_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5802.size=min 256 (1562275-256*(5792+10))
              have he : min 256 (1562275-256*(5792+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5802_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5803.size=min 256 (1562275-256*(5792+11))
              have he : min 256 (1562275-256*(5792+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5803_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5804.size=min 256 (1562275-256*(5792+12))
              have he : min 256 (1562275-256*(5792+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5804_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5805.size=min 256 (1562275-256*(5792+13))
              have he : min 256 (1562275-256*(5792+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5805_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5806.size=min 256 (1562275-256*(5792+14))
              have he : min 256 (1562275-256*(5792+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5806_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5807.size=min 256 (1562275-256*(5792+15))
              have he : min 256 (1562275-256*(5792+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5807_size_checked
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
              change rawFrame00Block5808.size=min 256 (1562275-256*(5792+16))
              have he : min 256 (1562275-256*(5792+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5808_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5809.size=min 256 (1562275-256*(5792+17))
              have he : min 256 (1562275-256*(5792+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5809_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5810.size=min 256 (1562275-256*(5792+18))
              have he : min 256 (1562275-256*(5792+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5810_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5811.size=min 256 (1562275-256*(5792+19))
              have he : min 256 (1562275-256*(5792+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5811_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5812.size=min 256 (1562275-256*(5792+20))
              have he : min 256 (1562275-256*(5792+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5812_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5813.size=min 256 (1562275-256*(5792+21))
              have he : min 256 (1562275-256*(5792+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5813_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5814.size=min 256 (1562275-256*(5792+22))
              have he : min 256 (1562275-256*(5792+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5814_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5815.size=min 256 (1562275-256*(5792+23))
              have he : min 256 (1562275-256*(5792+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5815_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5816.size=min 256 (1562275-256*(5792+24))
              have he : min 256 (1562275-256*(5792+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5816_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5817.size=min 256 (1562275-256*(5792+25))
              have he : min 256 (1562275-256*(5792+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5817_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5818.size=min 256 (1562275-256*(5792+26))
              have he : min 256 (1562275-256*(5792+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5818_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5819.size=min 256 (1562275-256*(5792+27))
              have he : min 256 (1562275-256*(5792+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5819_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5820.size=min 256 (1562275-256*(5792+28))
              have he : min 256 (1562275-256*(5792+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5820_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5821.size=min 256 (1562275-256*(5792+29))
              have he : min 256 (1562275-256*(5792+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5821_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5822.size=min 256 (1562275-256*(5792+30))
              have he : min 256 (1562275-256*(5792+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5822_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5823.size=min 256 (1562275-256*(5792+31))
              have he : min 256 (1562275-256*(5792+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5823_size_checked
  ·
    have he : 1562275≤256*(5792+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00181Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00181_boundary (b : Nat) (hb : b<32) (hpos : 0<5792+b) (hactive : 256*(5792+b)<1562275) :
    ((if b=0 then rawPart00181Previous else rawPart00181Lookup (b-1))[255]!).singletonWord <
      ((rawPart00181Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5791[255]!).singletonWord<(rawFrame00Block5792[0]!).singletonWord
            have hs : rawFrame00Block5791.size=256 := beq_iff_eq.mp rawFrame00Block5791_size_checked
            have hh := of_decide_eq_true rawFrame00Block5792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5792[255]!).singletonWord<(rawFrame00Block5793[0]!).singletonWord
            have hs : rawFrame00Block5792.size=256 := beq_iff_eq.mp rawFrame00Block5792_size_checked
            have hh := of_decide_eq_true rawFrame00Block5793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5793[255]!).singletonWord<(rawFrame00Block5794[0]!).singletonWord
            have hs : rawFrame00Block5793.size=256 := beq_iff_eq.mp rawFrame00Block5793_size_checked
            have hh := of_decide_eq_true rawFrame00Block5794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5794[255]!).singletonWord<(rawFrame00Block5795[0]!).singletonWord
            have hs : rawFrame00Block5794.size=256 := beq_iff_eq.mp rawFrame00Block5794_size_checked
            have hh := of_decide_eq_true rawFrame00Block5795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5795[255]!).singletonWord<(rawFrame00Block5796[0]!).singletonWord
            have hs : rawFrame00Block5795.size=256 := beq_iff_eq.mp rawFrame00Block5795_size_checked
            have hh := of_decide_eq_true rawFrame00Block5796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5796[255]!).singletonWord<(rawFrame00Block5797[0]!).singletonWord
            have hs : rawFrame00Block5796.size=256 := beq_iff_eq.mp rawFrame00Block5796_size_checked
            have hh := of_decide_eq_true rawFrame00Block5797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5797[255]!).singletonWord<(rawFrame00Block5798[0]!).singletonWord
            have hs : rawFrame00Block5797.size=256 := beq_iff_eq.mp rawFrame00Block5797_size_checked
            have hh := of_decide_eq_true rawFrame00Block5798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5798[255]!).singletonWord<(rawFrame00Block5799[0]!).singletonWord
            have hs : rawFrame00Block5798.size=256 := beq_iff_eq.mp rawFrame00Block5798_size_checked
            have hh := of_decide_eq_true rawFrame00Block5799_boundary_checked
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
            change (rawFrame00Block5799[255]!).singletonWord<(rawFrame00Block5800[0]!).singletonWord
            have hs : rawFrame00Block5799.size=256 := beq_iff_eq.mp rawFrame00Block5799_size_checked
            have hh := of_decide_eq_true rawFrame00Block5800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5800[255]!).singletonWord<(rawFrame00Block5801[0]!).singletonWord
            have hs : rawFrame00Block5800.size=256 := beq_iff_eq.mp rawFrame00Block5800_size_checked
            have hh := of_decide_eq_true rawFrame00Block5801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5801[255]!).singletonWord<(rawFrame00Block5802[0]!).singletonWord
            have hs : rawFrame00Block5801.size=256 := beq_iff_eq.mp rawFrame00Block5801_size_checked
            have hh := of_decide_eq_true rawFrame00Block5802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5802[255]!).singletonWord<(rawFrame00Block5803[0]!).singletonWord
            have hs : rawFrame00Block5802.size=256 := beq_iff_eq.mp rawFrame00Block5802_size_checked
            have hh := of_decide_eq_true rawFrame00Block5803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5803[255]!).singletonWord<(rawFrame00Block5804[0]!).singletonWord
            have hs : rawFrame00Block5803.size=256 := beq_iff_eq.mp rawFrame00Block5803_size_checked
            have hh := of_decide_eq_true rawFrame00Block5804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5804[255]!).singletonWord<(rawFrame00Block5805[0]!).singletonWord
            have hs : rawFrame00Block5804.size=256 := beq_iff_eq.mp rawFrame00Block5804_size_checked
            have hh := of_decide_eq_true rawFrame00Block5805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5805[255]!).singletonWord<(rawFrame00Block5806[0]!).singletonWord
            have hs : rawFrame00Block5805.size=256 := beq_iff_eq.mp rawFrame00Block5805_size_checked
            have hh := of_decide_eq_true rawFrame00Block5806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5806[255]!).singletonWord<(rawFrame00Block5807[0]!).singletonWord
            have hs : rawFrame00Block5806.size=256 := beq_iff_eq.mp rawFrame00Block5806_size_checked
            have hh := of_decide_eq_true rawFrame00Block5807_boundary_checked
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
            change (rawFrame00Block5807[255]!).singletonWord<(rawFrame00Block5808[0]!).singletonWord
            have hs : rawFrame00Block5807.size=256 := beq_iff_eq.mp rawFrame00Block5807_size_checked
            have hh := of_decide_eq_true rawFrame00Block5808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5808[255]!).singletonWord<(rawFrame00Block5809[0]!).singletonWord
            have hs : rawFrame00Block5808.size=256 := beq_iff_eq.mp rawFrame00Block5808_size_checked
            have hh := of_decide_eq_true rawFrame00Block5809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5809[255]!).singletonWord<(rawFrame00Block5810[0]!).singletonWord
            have hs : rawFrame00Block5809.size=256 := beq_iff_eq.mp rawFrame00Block5809_size_checked
            have hh := of_decide_eq_true rawFrame00Block5810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5810[255]!).singletonWord<(rawFrame00Block5811[0]!).singletonWord
            have hs : rawFrame00Block5810.size=256 := beq_iff_eq.mp rawFrame00Block5810_size_checked
            have hh := of_decide_eq_true rawFrame00Block5811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5811[255]!).singletonWord<(rawFrame00Block5812[0]!).singletonWord
            have hs : rawFrame00Block5811.size=256 := beq_iff_eq.mp rawFrame00Block5811_size_checked
            have hh := of_decide_eq_true rawFrame00Block5812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5812[255]!).singletonWord<(rawFrame00Block5813[0]!).singletonWord
            have hs : rawFrame00Block5812.size=256 := beq_iff_eq.mp rawFrame00Block5812_size_checked
            have hh := of_decide_eq_true rawFrame00Block5813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5813[255]!).singletonWord<(rawFrame00Block5814[0]!).singletonWord
            have hs : rawFrame00Block5813.size=256 := beq_iff_eq.mp rawFrame00Block5813_size_checked
            have hh := of_decide_eq_true rawFrame00Block5814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5814[255]!).singletonWord<(rawFrame00Block5815[0]!).singletonWord
            have hs : rawFrame00Block5814.size=256 := beq_iff_eq.mp rawFrame00Block5814_size_checked
            have hh := of_decide_eq_true rawFrame00Block5815_boundary_checked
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
            change (rawFrame00Block5815[255]!).singletonWord<(rawFrame00Block5816[0]!).singletonWord
            have hs : rawFrame00Block5815.size=256 := beq_iff_eq.mp rawFrame00Block5815_size_checked
            have hh := of_decide_eq_true rawFrame00Block5816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5816[255]!).singletonWord<(rawFrame00Block5817[0]!).singletonWord
            have hs : rawFrame00Block5816.size=256 := beq_iff_eq.mp rawFrame00Block5816_size_checked
            have hh := of_decide_eq_true rawFrame00Block5817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5817[255]!).singletonWord<(rawFrame00Block5818[0]!).singletonWord
            have hs : rawFrame00Block5817.size=256 := beq_iff_eq.mp rawFrame00Block5817_size_checked
            have hh := of_decide_eq_true rawFrame00Block5818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5818[255]!).singletonWord<(rawFrame00Block5819[0]!).singletonWord
            have hs : rawFrame00Block5818.size=256 := beq_iff_eq.mp rawFrame00Block5818_size_checked
            have hh := of_decide_eq_true rawFrame00Block5819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5819[255]!).singletonWord<(rawFrame00Block5820[0]!).singletonWord
            have hs : rawFrame00Block5819.size=256 := beq_iff_eq.mp rawFrame00Block5819_size_checked
            have hh := of_decide_eq_true rawFrame00Block5820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5820[255]!).singletonWord<(rawFrame00Block5821[0]!).singletonWord
            have hs : rawFrame00Block5820.size=256 := beq_iff_eq.mp rawFrame00Block5820_size_checked
            have hh := of_decide_eq_true rawFrame00Block5821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5821[255]!).singletonWord<(rawFrame00Block5822[0]!).singletonWord
            have hs : rawFrame00Block5821.size=256 := beq_iff_eq.mp rawFrame00Block5821_size_checked
            have hh := of_decide_eq_true rawFrame00Block5822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5822[255]!).singletonWord<(rawFrame00Block5823[0]!).singletonWord
            have hs : rawFrame00Block5822.size=256 := beq_iff_eq.mp rawFrame00Block5822_size_checked
            have hh := of_decide_eq_true rawFrame00Block5823_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00181_checked
#print axioms RawPart00181_size
#print axioms RawPart00181_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00183Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part182Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00183_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00183Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5856=true
              exact rawFrame00Block5856_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5857=true
              exact rawFrame00Block5857_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5858=true
              exact rawFrame00Block5858_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5859=true
              exact rawFrame00Block5859_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5860=true
              exact rawFrame00Block5860_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5861=true
              exact rawFrame00Block5861_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5862=true
              exact rawFrame00Block5862_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5863=true
              exact rawFrame00Block5863_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5864=true
              exact rawFrame00Block5864_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5865=true
              exact rawFrame00Block5865_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5866=true
              exact rawFrame00Block5866_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5867=true
              exact rawFrame00Block5867_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5868=true
              exact rawFrame00Block5868_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5869=true
              exact rawFrame00Block5869_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5870=true
              exact rawFrame00Block5870_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5871=true
              exact rawFrame00Block5871_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5872=true
              exact rawFrame00Block5872_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5873=true
              exact rawFrame00Block5873_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5874=true
              exact rawFrame00Block5874_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5875=true
              exact rawFrame00Block5875_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5876=true
              exact rawFrame00Block5876_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5877=true
              exact rawFrame00Block5877_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5878=true
              exact rawFrame00Block5878_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5879=true
              exact rawFrame00Block5879_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5880=true
              exact rawFrame00Block5880_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5881=true
              exact rawFrame00Block5881_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5882=true
              exact rawFrame00Block5882_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5883=true
              exact rawFrame00Block5883_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5884=true
              exact rawFrame00Block5884_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5885=true
              exact rawFrame00Block5885_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5886=true
              exact rawFrame00Block5886_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5887=true
              exact rawFrame00Block5887_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00183Lookup b)=true
    rw [show rawPart00183Lookup b=#[] by simp only [rawPart00183Lookup,if_neg hc]]
    rfl

theorem RawPart00183_size (b : Nat) (hb : b<32) : (rawPart00183Lookup b).size=min 256 (1562275-256*(5856+b)) := by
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
              change rawFrame00Block5856.size=min 256 (1562275-256*(5856+0))
              have he : min 256 (1562275-256*(5856+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5856_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5857.size=min 256 (1562275-256*(5856+1))
              have he : min 256 (1562275-256*(5856+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5857_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5858.size=min 256 (1562275-256*(5856+2))
              have he : min 256 (1562275-256*(5856+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5858_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5859.size=min 256 (1562275-256*(5856+3))
              have he : min 256 (1562275-256*(5856+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5859_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5860.size=min 256 (1562275-256*(5856+4))
              have he : min 256 (1562275-256*(5856+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5860_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5861.size=min 256 (1562275-256*(5856+5))
              have he : min 256 (1562275-256*(5856+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5861_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5862.size=min 256 (1562275-256*(5856+6))
              have he : min 256 (1562275-256*(5856+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5862_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5863.size=min 256 (1562275-256*(5856+7))
              have he : min 256 (1562275-256*(5856+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5863_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5864.size=min 256 (1562275-256*(5856+8))
              have he : min 256 (1562275-256*(5856+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5864_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5865.size=min 256 (1562275-256*(5856+9))
              have he : min 256 (1562275-256*(5856+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5865_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5866.size=min 256 (1562275-256*(5856+10))
              have he : min 256 (1562275-256*(5856+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5866_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5867.size=min 256 (1562275-256*(5856+11))
              have he : min 256 (1562275-256*(5856+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5867_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5868.size=min 256 (1562275-256*(5856+12))
              have he : min 256 (1562275-256*(5856+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5868_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5869.size=min 256 (1562275-256*(5856+13))
              have he : min 256 (1562275-256*(5856+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5869_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5870.size=min 256 (1562275-256*(5856+14))
              have he : min 256 (1562275-256*(5856+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5870_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5871.size=min 256 (1562275-256*(5856+15))
              have he : min 256 (1562275-256*(5856+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5871_size_checked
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
              change rawFrame00Block5872.size=min 256 (1562275-256*(5856+16))
              have he : min 256 (1562275-256*(5856+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5872_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5873.size=min 256 (1562275-256*(5856+17))
              have he : min 256 (1562275-256*(5856+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5873_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5874.size=min 256 (1562275-256*(5856+18))
              have he : min 256 (1562275-256*(5856+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5874_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5875.size=min 256 (1562275-256*(5856+19))
              have he : min 256 (1562275-256*(5856+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5875_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5876.size=min 256 (1562275-256*(5856+20))
              have he : min 256 (1562275-256*(5856+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5876_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5877.size=min 256 (1562275-256*(5856+21))
              have he : min 256 (1562275-256*(5856+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5877_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5878.size=min 256 (1562275-256*(5856+22))
              have he : min 256 (1562275-256*(5856+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5878_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5879.size=min 256 (1562275-256*(5856+23))
              have he : min 256 (1562275-256*(5856+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5879_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5880.size=min 256 (1562275-256*(5856+24))
              have he : min 256 (1562275-256*(5856+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5880_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5881.size=min 256 (1562275-256*(5856+25))
              have he : min 256 (1562275-256*(5856+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5881_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5882.size=min 256 (1562275-256*(5856+26))
              have he : min 256 (1562275-256*(5856+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5882_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5883.size=min 256 (1562275-256*(5856+27))
              have he : min 256 (1562275-256*(5856+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5883_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5884.size=min 256 (1562275-256*(5856+28))
              have he : min 256 (1562275-256*(5856+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5884_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5885.size=min 256 (1562275-256*(5856+29))
              have he : min 256 (1562275-256*(5856+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5885_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5886.size=min 256 (1562275-256*(5856+30))
              have he : min 256 (1562275-256*(5856+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5886_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5887.size=min 256 (1562275-256*(5856+31))
              have he : min 256 (1562275-256*(5856+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5887_size_checked
  ·
    have he : 1562275≤256*(5856+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00183Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00183_boundary (b : Nat) (hb : b<32) (hpos : 0<5856+b) (hactive : 256*(5856+b)<1562275) :
    ((if b=0 then rawPart00183Previous else rawPart00183Lookup (b-1))[255]!).singletonWord <
      ((rawPart00183Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5855[255]!).singletonWord<(rawFrame00Block5856[0]!).singletonWord
            have hs : rawFrame00Block5855.size=256 := beq_iff_eq.mp rawFrame00Block5855_size_checked
            have hh := of_decide_eq_true rawFrame00Block5856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5856[255]!).singletonWord<(rawFrame00Block5857[0]!).singletonWord
            have hs : rawFrame00Block5856.size=256 := beq_iff_eq.mp rawFrame00Block5856_size_checked
            have hh := of_decide_eq_true rawFrame00Block5857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5857[255]!).singletonWord<(rawFrame00Block5858[0]!).singletonWord
            have hs : rawFrame00Block5857.size=256 := beq_iff_eq.mp rawFrame00Block5857_size_checked
            have hh := of_decide_eq_true rawFrame00Block5858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5858[255]!).singletonWord<(rawFrame00Block5859[0]!).singletonWord
            have hs : rawFrame00Block5858.size=256 := beq_iff_eq.mp rawFrame00Block5858_size_checked
            have hh := of_decide_eq_true rawFrame00Block5859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5859[255]!).singletonWord<(rawFrame00Block5860[0]!).singletonWord
            have hs : rawFrame00Block5859.size=256 := beq_iff_eq.mp rawFrame00Block5859_size_checked
            have hh := of_decide_eq_true rawFrame00Block5860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5860[255]!).singletonWord<(rawFrame00Block5861[0]!).singletonWord
            have hs : rawFrame00Block5860.size=256 := beq_iff_eq.mp rawFrame00Block5860_size_checked
            have hh := of_decide_eq_true rawFrame00Block5861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5861[255]!).singletonWord<(rawFrame00Block5862[0]!).singletonWord
            have hs : rawFrame00Block5861.size=256 := beq_iff_eq.mp rawFrame00Block5861_size_checked
            have hh := of_decide_eq_true rawFrame00Block5862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5862[255]!).singletonWord<(rawFrame00Block5863[0]!).singletonWord
            have hs : rawFrame00Block5862.size=256 := beq_iff_eq.mp rawFrame00Block5862_size_checked
            have hh := of_decide_eq_true rawFrame00Block5863_boundary_checked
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
            change (rawFrame00Block5863[255]!).singletonWord<(rawFrame00Block5864[0]!).singletonWord
            have hs : rawFrame00Block5863.size=256 := beq_iff_eq.mp rawFrame00Block5863_size_checked
            have hh := of_decide_eq_true rawFrame00Block5864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5864[255]!).singletonWord<(rawFrame00Block5865[0]!).singletonWord
            have hs : rawFrame00Block5864.size=256 := beq_iff_eq.mp rawFrame00Block5864_size_checked
            have hh := of_decide_eq_true rawFrame00Block5865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5865[255]!).singletonWord<(rawFrame00Block5866[0]!).singletonWord
            have hs : rawFrame00Block5865.size=256 := beq_iff_eq.mp rawFrame00Block5865_size_checked
            have hh := of_decide_eq_true rawFrame00Block5866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5866[255]!).singletonWord<(rawFrame00Block5867[0]!).singletonWord
            have hs : rawFrame00Block5866.size=256 := beq_iff_eq.mp rawFrame00Block5866_size_checked
            have hh := of_decide_eq_true rawFrame00Block5867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5867[255]!).singletonWord<(rawFrame00Block5868[0]!).singletonWord
            have hs : rawFrame00Block5867.size=256 := beq_iff_eq.mp rawFrame00Block5867_size_checked
            have hh := of_decide_eq_true rawFrame00Block5868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5868[255]!).singletonWord<(rawFrame00Block5869[0]!).singletonWord
            have hs : rawFrame00Block5868.size=256 := beq_iff_eq.mp rawFrame00Block5868_size_checked
            have hh := of_decide_eq_true rawFrame00Block5869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5869[255]!).singletonWord<(rawFrame00Block5870[0]!).singletonWord
            have hs : rawFrame00Block5869.size=256 := beq_iff_eq.mp rawFrame00Block5869_size_checked
            have hh := of_decide_eq_true rawFrame00Block5870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5870[255]!).singletonWord<(rawFrame00Block5871[0]!).singletonWord
            have hs : rawFrame00Block5870.size=256 := beq_iff_eq.mp rawFrame00Block5870_size_checked
            have hh := of_decide_eq_true rawFrame00Block5871_boundary_checked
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
            change (rawFrame00Block5871[255]!).singletonWord<(rawFrame00Block5872[0]!).singletonWord
            have hs : rawFrame00Block5871.size=256 := beq_iff_eq.mp rawFrame00Block5871_size_checked
            have hh := of_decide_eq_true rawFrame00Block5872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5872[255]!).singletonWord<(rawFrame00Block5873[0]!).singletonWord
            have hs : rawFrame00Block5872.size=256 := beq_iff_eq.mp rawFrame00Block5872_size_checked
            have hh := of_decide_eq_true rawFrame00Block5873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5873[255]!).singletonWord<(rawFrame00Block5874[0]!).singletonWord
            have hs : rawFrame00Block5873.size=256 := beq_iff_eq.mp rawFrame00Block5873_size_checked
            have hh := of_decide_eq_true rawFrame00Block5874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5874[255]!).singletonWord<(rawFrame00Block5875[0]!).singletonWord
            have hs : rawFrame00Block5874.size=256 := beq_iff_eq.mp rawFrame00Block5874_size_checked
            have hh := of_decide_eq_true rawFrame00Block5875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5875[255]!).singletonWord<(rawFrame00Block5876[0]!).singletonWord
            have hs : rawFrame00Block5875.size=256 := beq_iff_eq.mp rawFrame00Block5875_size_checked
            have hh := of_decide_eq_true rawFrame00Block5876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5876[255]!).singletonWord<(rawFrame00Block5877[0]!).singletonWord
            have hs : rawFrame00Block5876.size=256 := beq_iff_eq.mp rawFrame00Block5876_size_checked
            have hh := of_decide_eq_true rawFrame00Block5877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5877[255]!).singletonWord<(rawFrame00Block5878[0]!).singletonWord
            have hs : rawFrame00Block5877.size=256 := beq_iff_eq.mp rawFrame00Block5877_size_checked
            have hh := of_decide_eq_true rawFrame00Block5878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5878[255]!).singletonWord<(rawFrame00Block5879[0]!).singletonWord
            have hs : rawFrame00Block5878.size=256 := beq_iff_eq.mp rawFrame00Block5878_size_checked
            have hh := of_decide_eq_true rawFrame00Block5879_boundary_checked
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
            change (rawFrame00Block5879[255]!).singletonWord<(rawFrame00Block5880[0]!).singletonWord
            have hs : rawFrame00Block5879.size=256 := beq_iff_eq.mp rawFrame00Block5879_size_checked
            have hh := of_decide_eq_true rawFrame00Block5880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5880[255]!).singletonWord<(rawFrame00Block5881[0]!).singletonWord
            have hs : rawFrame00Block5880.size=256 := beq_iff_eq.mp rawFrame00Block5880_size_checked
            have hh := of_decide_eq_true rawFrame00Block5881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5881[255]!).singletonWord<(rawFrame00Block5882[0]!).singletonWord
            have hs : rawFrame00Block5881.size=256 := beq_iff_eq.mp rawFrame00Block5881_size_checked
            have hh := of_decide_eq_true rawFrame00Block5882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5882[255]!).singletonWord<(rawFrame00Block5883[0]!).singletonWord
            have hs : rawFrame00Block5882.size=256 := beq_iff_eq.mp rawFrame00Block5882_size_checked
            have hh := of_decide_eq_true rawFrame00Block5883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5883[255]!).singletonWord<(rawFrame00Block5884[0]!).singletonWord
            have hs : rawFrame00Block5883.size=256 := beq_iff_eq.mp rawFrame00Block5883_size_checked
            have hh := of_decide_eq_true rawFrame00Block5884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5884[255]!).singletonWord<(rawFrame00Block5885[0]!).singletonWord
            have hs : rawFrame00Block5884.size=256 := beq_iff_eq.mp rawFrame00Block5884_size_checked
            have hh := of_decide_eq_true rawFrame00Block5885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5885[255]!).singletonWord<(rawFrame00Block5886[0]!).singletonWord
            have hs : rawFrame00Block5885.size=256 := beq_iff_eq.mp rawFrame00Block5885_size_checked
            have hh := of_decide_eq_true rawFrame00Block5886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5886[255]!).singletonWord<(rawFrame00Block5887[0]!).singletonWord
            have hs : rawFrame00Block5886.size=256 := beq_iff_eq.mp rawFrame00Block5886_size_checked
            have hh := of_decide_eq_true rawFrame00Block5887_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00183_checked
#print axioms RawPart00183_size
#print axioms RawPart00183_boundary

end TanukiP62.RawSyndromeCover.CertificateData

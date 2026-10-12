import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00165Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part165Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00165_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00165Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5280=true
              exact rawFrame00Block5280_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5281=true
              exact rawFrame00Block5281_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5282=true
              exact rawFrame00Block5282_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5283=true
              exact rawFrame00Block5283_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5284=true
              exact rawFrame00Block5284_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5285=true
              exact rawFrame00Block5285_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5286=true
              exact rawFrame00Block5286_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5287=true
              exact rawFrame00Block5287_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5288=true
              exact rawFrame00Block5288_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5289=true
              exact rawFrame00Block5289_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5290=true
              exact rawFrame00Block5290_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5291=true
              exact rawFrame00Block5291_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5292=true
              exact rawFrame00Block5292_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5293=true
              exact rawFrame00Block5293_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5294=true
              exact rawFrame00Block5294_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5295=true
              exact rawFrame00Block5295_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5296=true
              exact rawFrame00Block5296_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5297=true
              exact rawFrame00Block5297_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5298=true
              exact rawFrame00Block5298_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5299=true
              exact rawFrame00Block5299_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5300=true
              exact rawFrame00Block5300_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5301=true
              exact rawFrame00Block5301_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5302=true
              exact rawFrame00Block5302_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5303=true
              exact rawFrame00Block5303_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5304=true
              exact rawFrame00Block5304_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5305=true
              exact rawFrame00Block5305_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5306=true
              exact rawFrame00Block5306_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5307=true
              exact rawFrame00Block5307_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5308=true
              exact rawFrame00Block5308_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5309=true
              exact rawFrame00Block5309_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5310=true
              exact rawFrame00Block5310_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5311=true
              exact rawFrame00Block5311_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00165Lookup b)=true
    rw [show rawPart00165Lookup b=#[] by simp only [rawPart00165Lookup,if_neg hc]]
    rfl

theorem RawPart00165_size (b : Nat) (hb : b<32) : (rawPart00165Lookup b).size=min 256 (1562275-256*(5280+b)) := by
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
              change rawFrame00Block5280.size=min 256 (1562275-256*(5280+0))
              have he : min 256 (1562275-256*(5280+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5280_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5281.size=min 256 (1562275-256*(5280+1))
              have he : min 256 (1562275-256*(5280+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5281_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5282.size=min 256 (1562275-256*(5280+2))
              have he : min 256 (1562275-256*(5280+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5282_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5283.size=min 256 (1562275-256*(5280+3))
              have he : min 256 (1562275-256*(5280+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5283_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5284.size=min 256 (1562275-256*(5280+4))
              have he : min 256 (1562275-256*(5280+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5284_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5285.size=min 256 (1562275-256*(5280+5))
              have he : min 256 (1562275-256*(5280+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5285_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5286.size=min 256 (1562275-256*(5280+6))
              have he : min 256 (1562275-256*(5280+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5286_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5287.size=min 256 (1562275-256*(5280+7))
              have he : min 256 (1562275-256*(5280+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5287_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5288.size=min 256 (1562275-256*(5280+8))
              have he : min 256 (1562275-256*(5280+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5288_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5289.size=min 256 (1562275-256*(5280+9))
              have he : min 256 (1562275-256*(5280+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5289_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5290.size=min 256 (1562275-256*(5280+10))
              have he : min 256 (1562275-256*(5280+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5290_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5291.size=min 256 (1562275-256*(5280+11))
              have he : min 256 (1562275-256*(5280+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5291_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5292.size=min 256 (1562275-256*(5280+12))
              have he : min 256 (1562275-256*(5280+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5292_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5293.size=min 256 (1562275-256*(5280+13))
              have he : min 256 (1562275-256*(5280+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5293_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5294.size=min 256 (1562275-256*(5280+14))
              have he : min 256 (1562275-256*(5280+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5294_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5295.size=min 256 (1562275-256*(5280+15))
              have he : min 256 (1562275-256*(5280+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5295_size_checked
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
              change rawFrame00Block5296.size=min 256 (1562275-256*(5280+16))
              have he : min 256 (1562275-256*(5280+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5296_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5297.size=min 256 (1562275-256*(5280+17))
              have he : min 256 (1562275-256*(5280+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5297_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5298.size=min 256 (1562275-256*(5280+18))
              have he : min 256 (1562275-256*(5280+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5298_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5299.size=min 256 (1562275-256*(5280+19))
              have he : min 256 (1562275-256*(5280+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5299_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5300.size=min 256 (1562275-256*(5280+20))
              have he : min 256 (1562275-256*(5280+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5300_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5301.size=min 256 (1562275-256*(5280+21))
              have he : min 256 (1562275-256*(5280+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5301_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5302.size=min 256 (1562275-256*(5280+22))
              have he : min 256 (1562275-256*(5280+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5302_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5303.size=min 256 (1562275-256*(5280+23))
              have he : min 256 (1562275-256*(5280+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5303_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5304.size=min 256 (1562275-256*(5280+24))
              have he : min 256 (1562275-256*(5280+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5304_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5305.size=min 256 (1562275-256*(5280+25))
              have he : min 256 (1562275-256*(5280+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5305_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5306.size=min 256 (1562275-256*(5280+26))
              have he : min 256 (1562275-256*(5280+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5306_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5307.size=min 256 (1562275-256*(5280+27))
              have he : min 256 (1562275-256*(5280+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5307_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5308.size=min 256 (1562275-256*(5280+28))
              have he : min 256 (1562275-256*(5280+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5308_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5309.size=min 256 (1562275-256*(5280+29))
              have he : min 256 (1562275-256*(5280+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5309_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5310.size=min 256 (1562275-256*(5280+30))
              have he : min 256 (1562275-256*(5280+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5310_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5311.size=min 256 (1562275-256*(5280+31))
              have he : min 256 (1562275-256*(5280+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5311_size_checked
  ·
    have he : 1562275≤256*(5280+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00165Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00165_boundary (b : Nat) (hb : b<32) (hpos : 0<5280+b) (hactive : 256*(5280+b)<1562275) :
    ((if b=0 then rawPart00165Previous else rawPart00165Lookup (b-1))[255]!).singletonWord <
      ((rawPart00165Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5279[255]!).singletonWord<(rawFrame00Block5280[0]!).singletonWord
            have hs : rawFrame00Block5279.size=256 := beq_iff_eq.mp rawFrame00Block5279_size_checked
            have hh := of_decide_eq_true rawFrame00Block5280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5280[255]!).singletonWord<(rawFrame00Block5281[0]!).singletonWord
            have hs : rawFrame00Block5280.size=256 := beq_iff_eq.mp rawFrame00Block5280_size_checked
            have hh := of_decide_eq_true rawFrame00Block5281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5281[255]!).singletonWord<(rawFrame00Block5282[0]!).singletonWord
            have hs : rawFrame00Block5281.size=256 := beq_iff_eq.mp rawFrame00Block5281_size_checked
            have hh := of_decide_eq_true rawFrame00Block5282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5282[255]!).singletonWord<(rawFrame00Block5283[0]!).singletonWord
            have hs : rawFrame00Block5282.size=256 := beq_iff_eq.mp rawFrame00Block5282_size_checked
            have hh := of_decide_eq_true rawFrame00Block5283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5283[255]!).singletonWord<(rawFrame00Block5284[0]!).singletonWord
            have hs : rawFrame00Block5283.size=256 := beq_iff_eq.mp rawFrame00Block5283_size_checked
            have hh := of_decide_eq_true rawFrame00Block5284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5284[255]!).singletonWord<(rawFrame00Block5285[0]!).singletonWord
            have hs : rawFrame00Block5284.size=256 := beq_iff_eq.mp rawFrame00Block5284_size_checked
            have hh := of_decide_eq_true rawFrame00Block5285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5285[255]!).singletonWord<(rawFrame00Block5286[0]!).singletonWord
            have hs : rawFrame00Block5285.size=256 := beq_iff_eq.mp rawFrame00Block5285_size_checked
            have hh := of_decide_eq_true rawFrame00Block5286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5286[255]!).singletonWord<(rawFrame00Block5287[0]!).singletonWord
            have hs : rawFrame00Block5286.size=256 := beq_iff_eq.mp rawFrame00Block5286_size_checked
            have hh := of_decide_eq_true rawFrame00Block5287_boundary_checked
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
            change (rawFrame00Block5287[255]!).singletonWord<(rawFrame00Block5288[0]!).singletonWord
            have hs : rawFrame00Block5287.size=256 := beq_iff_eq.mp rawFrame00Block5287_size_checked
            have hh := of_decide_eq_true rawFrame00Block5288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5288[255]!).singletonWord<(rawFrame00Block5289[0]!).singletonWord
            have hs : rawFrame00Block5288.size=256 := beq_iff_eq.mp rawFrame00Block5288_size_checked
            have hh := of_decide_eq_true rawFrame00Block5289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5289[255]!).singletonWord<(rawFrame00Block5290[0]!).singletonWord
            have hs : rawFrame00Block5289.size=256 := beq_iff_eq.mp rawFrame00Block5289_size_checked
            have hh := of_decide_eq_true rawFrame00Block5290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5290[255]!).singletonWord<(rawFrame00Block5291[0]!).singletonWord
            have hs : rawFrame00Block5290.size=256 := beq_iff_eq.mp rawFrame00Block5290_size_checked
            have hh := of_decide_eq_true rawFrame00Block5291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5291[255]!).singletonWord<(rawFrame00Block5292[0]!).singletonWord
            have hs : rawFrame00Block5291.size=256 := beq_iff_eq.mp rawFrame00Block5291_size_checked
            have hh := of_decide_eq_true rawFrame00Block5292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5292[255]!).singletonWord<(rawFrame00Block5293[0]!).singletonWord
            have hs : rawFrame00Block5292.size=256 := beq_iff_eq.mp rawFrame00Block5292_size_checked
            have hh := of_decide_eq_true rawFrame00Block5293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5293[255]!).singletonWord<(rawFrame00Block5294[0]!).singletonWord
            have hs : rawFrame00Block5293.size=256 := beq_iff_eq.mp rawFrame00Block5293_size_checked
            have hh := of_decide_eq_true rawFrame00Block5294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5294[255]!).singletonWord<(rawFrame00Block5295[0]!).singletonWord
            have hs : rawFrame00Block5294.size=256 := beq_iff_eq.mp rawFrame00Block5294_size_checked
            have hh := of_decide_eq_true rawFrame00Block5295_boundary_checked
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
            change (rawFrame00Block5295[255]!).singletonWord<(rawFrame00Block5296[0]!).singletonWord
            have hs : rawFrame00Block5295.size=256 := beq_iff_eq.mp rawFrame00Block5295_size_checked
            have hh := of_decide_eq_true rawFrame00Block5296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5296[255]!).singletonWord<(rawFrame00Block5297[0]!).singletonWord
            have hs : rawFrame00Block5296.size=256 := beq_iff_eq.mp rawFrame00Block5296_size_checked
            have hh := of_decide_eq_true rawFrame00Block5297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5297[255]!).singletonWord<(rawFrame00Block5298[0]!).singletonWord
            have hs : rawFrame00Block5297.size=256 := beq_iff_eq.mp rawFrame00Block5297_size_checked
            have hh := of_decide_eq_true rawFrame00Block5298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5298[255]!).singletonWord<(rawFrame00Block5299[0]!).singletonWord
            have hs : rawFrame00Block5298.size=256 := beq_iff_eq.mp rawFrame00Block5298_size_checked
            have hh := of_decide_eq_true rawFrame00Block5299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5299[255]!).singletonWord<(rawFrame00Block5300[0]!).singletonWord
            have hs : rawFrame00Block5299.size=256 := beq_iff_eq.mp rawFrame00Block5299_size_checked
            have hh := of_decide_eq_true rawFrame00Block5300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5300[255]!).singletonWord<(rawFrame00Block5301[0]!).singletonWord
            have hs : rawFrame00Block5300.size=256 := beq_iff_eq.mp rawFrame00Block5300_size_checked
            have hh := of_decide_eq_true rawFrame00Block5301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5301[255]!).singletonWord<(rawFrame00Block5302[0]!).singletonWord
            have hs : rawFrame00Block5301.size=256 := beq_iff_eq.mp rawFrame00Block5301_size_checked
            have hh := of_decide_eq_true rawFrame00Block5302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5302[255]!).singletonWord<(rawFrame00Block5303[0]!).singletonWord
            have hs : rawFrame00Block5302.size=256 := beq_iff_eq.mp rawFrame00Block5302_size_checked
            have hh := of_decide_eq_true rawFrame00Block5303_boundary_checked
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
            change (rawFrame00Block5303[255]!).singletonWord<(rawFrame00Block5304[0]!).singletonWord
            have hs : rawFrame00Block5303.size=256 := beq_iff_eq.mp rawFrame00Block5303_size_checked
            have hh := of_decide_eq_true rawFrame00Block5304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5304[255]!).singletonWord<(rawFrame00Block5305[0]!).singletonWord
            have hs : rawFrame00Block5304.size=256 := beq_iff_eq.mp rawFrame00Block5304_size_checked
            have hh := of_decide_eq_true rawFrame00Block5305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5305[255]!).singletonWord<(rawFrame00Block5306[0]!).singletonWord
            have hs : rawFrame00Block5305.size=256 := beq_iff_eq.mp rawFrame00Block5305_size_checked
            have hh := of_decide_eq_true rawFrame00Block5306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5306[255]!).singletonWord<(rawFrame00Block5307[0]!).singletonWord
            have hs : rawFrame00Block5306.size=256 := beq_iff_eq.mp rawFrame00Block5306_size_checked
            have hh := of_decide_eq_true rawFrame00Block5307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5307[255]!).singletonWord<(rawFrame00Block5308[0]!).singletonWord
            have hs : rawFrame00Block5307.size=256 := beq_iff_eq.mp rawFrame00Block5307_size_checked
            have hh := of_decide_eq_true rawFrame00Block5308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5308[255]!).singletonWord<(rawFrame00Block5309[0]!).singletonWord
            have hs : rawFrame00Block5308.size=256 := beq_iff_eq.mp rawFrame00Block5308_size_checked
            have hh := of_decide_eq_true rawFrame00Block5309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5309[255]!).singletonWord<(rawFrame00Block5310[0]!).singletonWord
            have hs : rawFrame00Block5309.size=256 := beq_iff_eq.mp rawFrame00Block5309_size_checked
            have hh := of_decide_eq_true rawFrame00Block5310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5310[255]!).singletonWord<(rawFrame00Block5311[0]!).singletonWord
            have hs : rawFrame00Block5310.size=256 := beq_iff_eq.mp rawFrame00Block5310_size_checked
            have hh := of_decide_eq_true rawFrame00Block5311_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00165_checked
#print axioms RawPart00165_size
#print axioms RawPart00165_boundary

end TanukiP62.RawSyndromeCover.CertificateData

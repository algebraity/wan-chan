import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00103Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part103Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part102Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00103_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00103Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3296=true
              exact rawFrame00Block3296_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3297=true
              exact rawFrame00Block3297_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3298=true
              exact rawFrame00Block3298_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3299=true
              exact rawFrame00Block3299_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3300=true
              exact rawFrame00Block3300_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3301=true
              exact rawFrame00Block3301_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3302=true
              exact rawFrame00Block3302_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3303=true
              exact rawFrame00Block3303_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3304=true
              exact rawFrame00Block3304_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3305=true
              exact rawFrame00Block3305_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3306=true
              exact rawFrame00Block3306_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3307=true
              exact rawFrame00Block3307_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3308=true
              exact rawFrame00Block3308_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3309=true
              exact rawFrame00Block3309_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3310=true
              exact rawFrame00Block3310_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3311=true
              exact rawFrame00Block3311_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3312=true
              exact rawFrame00Block3312_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3313=true
              exact rawFrame00Block3313_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3314=true
              exact rawFrame00Block3314_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3315=true
              exact rawFrame00Block3315_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3316=true
              exact rawFrame00Block3316_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3317=true
              exact rawFrame00Block3317_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3318=true
              exact rawFrame00Block3318_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3319=true
              exact rawFrame00Block3319_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3320=true
              exact rawFrame00Block3320_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3321=true
              exact rawFrame00Block3321_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3322=true
              exact rawFrame00Block3322_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3323=true
              exact rawFrame00Block3323_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3324=true
              exact rawFrame00Block3324_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3325=true
              exact rawFrame00Block3325_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3326=true
              exact rawFrame00Block3326_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3327=true
              exact rawFrame00Block3327_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00103Lookup b)=true
    rw [show rawPart00103Lookup b=#[] by simp only [rawPart00103Lookup,if_neg hc]]
    rfl

theorem RawPart00103_size (b : Nat) (hb : b<32) : (rawPart00103Lookup b).size=min 256 (1562275-256*(3296+b)) := by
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
              change rawFrame00Block3296.size=min 256 (1562275-256*(3296+0))
              have he : min 256 (1562275-256*(3296+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3296_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3297.size=min 256 (1562275-256*(3296+1))
              have he : min 256 (1562275-256*(3296+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3297_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3298.size=min 256 (1562275-256*(3296+2))
              have he : min 256 (1562275-256*(3296+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3298_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3299.size=min 256 (1562275-256*(3296+3))
              have he : min 256 (1562275-256*(3296+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3299_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3300.size=min 256 (1562275-256*(3296+4))
              have he : min 256 (1562275-256*(3296+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3300_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3301.size=min 256 (1562275-256*(3296+5))
              have he : min 256 (1562275-256*(3296+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3301_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3302.size=min 256 (1562275-256*(3296+6))
              have he : min 256 (1562275-256*(3296+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3302_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3303.size=min 256 (1562275-256*(3296+7))
              have he : min 256 (1562275-256*(3296+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3303_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3304.size=min 256 (1562275-256*(3296+8))
              have he : min 256 (1562275-256*(3296+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3304_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3305.size=min 256 (1562275-256*(3296+9))
              have he : min 256 (1562275-256*(3296+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3305_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3306.size=min 256 (1562275-256*(3296+10))
              have he : min 256 (1562275-256*(3296+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3306_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3307.size=min 256 (1562275-256*(3296+11))
              have he : min 256 (1562275-256*(3296+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3307_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3308.size=min 256 (1562275-256*(3296+12))
              have he : min 256 (1562275-256*(3296+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3308_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3309.size=min 256 (1562275-256*(3296+13))
              have he : min 256 (1562275-256*(3296+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3309_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3310.size=min 256 (1562275-256*(3296+14))
              have he : min 256 (1562275-256*(3296+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3310_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3311.size=min 256 (1562275-256*(3296+15))
              have he : min 256 (1562275-256*(3296+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3311_size_checked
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
              change rawFrame00Block3312.size=min 256 (1562275-256*(3296+16))
              have he : min 256 (1562275-256*(3296+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3312_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3313.size=min 256 (1562275-256*(3296+17))
              have he : min 256 (1562275-256*(3296+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3313_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3314.size=min 256 (1562275-256*(3296+18))
              have he : min 256 (1562275-256*(3296+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3314_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3315.size=min 256 (1562275-256*(3296+19))
              have he : min 256 (1562275-256*(3296+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3315_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3316.size=min 256 (1562275-256*(3296+20))
              have he : min 256 (1562275-256*(3296+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3316_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3317.size=min 256 (1562275-256*(3296+21))
              have he : min 256 (1562275-256*(3296+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3317_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3318.size=min 256 (1562275-256*(3296+22))
              have he : min 256 (1562275-256*(3296+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3318_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3319.size=min 256 (1562275-256*(3296+23))
              have he : min 256 (1562275-256*(3296+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3319_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3320.size=min 256 (1562275-256*(3296+24))
              have he : min 256 (1562275-256*(3296+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3320_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3321.size=min 256 (1562275-256*(3296+25))
              have he : min 256 (1562275-256*(3296+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3321_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3322.size=min 256 (1562275-256*(3296+26))
              have he : min 256 (1562275-256*(3296+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3322_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3323.size=min 256 (1562275-256*(3296+27))
              have he : min 256 (1562275-256*(3296+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3323_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3324.size=min 256 (1562275-256*(3296+28))
              have he : min 256 (1562275-256*(3296+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3324_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3325.size=min 256 (1562275-256*(3296+29))
              have he : min 256 (1562275-256*(3296+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3325_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3326.size=min 256 (1562275-256*(3296+30))
              have he : min 256 (1562275-256*(3296+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3326_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3327.size=min 256 (1562275-256*(3296+31))
              have he : min 256 (1562275-256*(3296+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3327_size_checked
  ·
    have he : 1562275≤256*(3296+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00103Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00103_boundary (b : Nat) (hb : b<32) (hpos : 0<3296+b) (hactive : 256*(3296+b)<1562275) :
    ((if b=0 then rawPart00103Previous else rawPart00103Lookup (b-1))[255]!).singletonWord <
      ((rawPart00103Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3295[255]!).singletonWord<(rawFrame00Block3296[0]!).singletonWord
            have hs : rawFrame00Block3295.size=256 := beq_iff_eq.mp rawFrame00Block3295_size_checked
            have hh := of_decide_eq_true rawFrame00Block3296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3296[255]!).singletonWord<(rawFrame00Block3297[0]!).singletonWord
            have hs : rawFrame00Block3296.size=256 := beq_iff_eq.mp rawFrame00Block3296_size_checked
            have hh := of_decide_eq_true rawFrame00Block3297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3297[255]!).singletonWord<(rawFrame00Block3298[0]!).singletonWord
            have hs : rawFrame00Block3297.size=256 := beq_iff_eq.mp rawFrame00Block3297_size_checked
            have hh := of_decide_eq_true rawFrame00Block3298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3298[255]!).singletonWord<(rawFrame00Block3299[0]!).singletonWord
            have hs : rawFrame00Block3298.size=256 := beq_iff_eq.mp rawFrame00Block3298_size_checked
            have hh := of_decide_eq_true rawFrame00Block3299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3299[255]!).singletonWord<(rawFrame00Block3300[0]!).singletonWord
            have hs : rawFrame00Block3299.size=256 := beq_iff_eq.mp rawFrame00Block3299_size_checked
            have hh := of_decide_eq_true rawFrame00Block3300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3300[255]!).singletonWord<(rawFrame00Block3301[0]!).singletonWord
            have hs : rawFrame00Block3300.size=256 := beq_iff_eq.mp rawFrame00Block3300_size_checked
            have hh := of_decide_eq_true rawFrame00Block3301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3301[255]!).singletonWord<(rawFrame00Block3302[0]!).singletonWord
            have hs : rawFrame00Block3301.size=256 := beq_iff_eq.mp rawFrame00Block3301_size_checked
            have hh := of_decide_eq_true rawFrame00Block3302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3302[255]!).singletonWord<(rawFrame00Block3303[0]!).singletonWord
            have hs : rawFrame00Block3302.size=256 := beq_iff_eq.mp rawFrame00Block3302_size_checked
            have hh := of_decide_eq_true rawFrame00Block3303_boundary_checked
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
            change (rawFrame00Block3303[255]!).singletonWord<(rawFrame00Block3304[0]!).singletonWord
            have hs : rawFrame00Block3303.size=256 := beq_iff_eq.mp rawFrame00Block3303_size_checked
            have hh := of_decide_eq_true rawFrame00Block3304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3304[255]!).singletonWord<(rawFrame00Block3305[0]!).singletonWord
            have hs : rawFrame00Block3304.size=256 := beq_iff_eq.mp rawFrame00Block3304_size_checked
            have hh := of_decide_eq_true rawFrame00Block3305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3305[255]!).singletonWord<(rawFrame00Block3306[0]!).singletonWord
            have hs : rawFrame00Block3305.size=256 := beq_iff_eq.mp rawFrame00Block3305_size_checked
            have hh := of_decide_eq_true rawFrame00Block3306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3306[255]!).singletonWord<(rawFrame00Block3307[0]!).singletonWord
            have hs : rawFrame00Block3306.size=256 := beq_iff_eq.mp rawFrame00Block3306_size_checked
            have hh := of_decide_eq_true rawFrame00Block3307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3307[255]!).singletonWord<(rawFrame00Block3308[0]!).singletonWord
            have hs : rawFrame00Block3307.size=256 := beq_iff_eq.mp rawFrame00Block3307_size_checked
            have hh := of_decide_eq_true rawFrame00Block3308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3308[255]!).singletonWord<(rawFrame00Block3309[0]!).singletonWord
            have hs : rawFrame00Block3308.size=256 := beq_iff_eq.mp rawFrame00Block3308_size_checked
            have hh := of_decide_eq_true rawFrame00Block3309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3309[255]!).singletonWord<(rawFrame00Block3310[0]!).singletonWord
            have hs : rawFrame00Block3309.size=256 := beq_iff_eq.mp rawFrame00Block3309_size_checked
            have hh := of_decide_eq_true rawFrame00Block3310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3310[255]!).singletonWord<(rawFrame00Block3311[0]!).singletonWord
            have hs : rawFrame00Block3310.size=256 := beq_iff_eq.mp rawFrame00Block3310_size_checked
            have hh := of_decide_eq_true rawFrame00Block3311_boundary_checked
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
            change (rawFrame00Block3311[255]!).singletonWord<(rawFrame00Block3312[0]!).singletonWord
            have hs : rawFrame00Block3311.size=256 := beq_iff_eq.mp rawFrame00Block3311_size_checked
            have hh := of_decide_eq_true rawFrame00Block3312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3312[255]!).singletonWord<(rawFrame00Block3313[0]!).singletonWord
            have hs : rawFrame00Block3312.size=256 := beq_iff_eq.mp rawFrame00Block3312_size_checked
            have hh := of_decide_eq_true rawFrame00Block3313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3313[255]!).singletonWord<(rawFrame00Block3314[0]!).singletonWord
            have hs : rawFrame00Block3313.size=256 := beq_iff_eq.mp rawFrame00Block3313_size_checked
            have hh := of_decide_eq_true rawFrame00Block3314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3314[255]!).singletonWord<(rawFrame00Block3315[0]!).singletonWord
            have hs : rawFrame00Block3314.size=256 := beq_iff_eq.mp rawFrame00Block3314_size_checked
            have hh := of_decide_eq_true rawFrame00Block3315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3315[255]!).singletonWord<(rawFrame00Block3316[0]!).singletonWord
            have hs : rawFrame00Block3315.size=256 := beq_iff_eq.mp rawFrame00Block3315_size_checked
            have hh := of_decide_eq_true rawFrame00Block3316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3316[255]!).singletonWord<(rawFrame00Block3317[0]!).singletonWord
            have hs : rawFrame00Block3316.size=256 := beq_iff_eq.mp rawFrame00Block3316_size_checked
            have hh := of_decide_eq_true rawFrame00Block3317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3317[255]!).singletonWord<(rawFrame00Block3318[0]!).singletonWord
            have hs : rawFrame00Block3317.size=256 := beq_iff_eq.mp rawFrame00Block3317_size_checked
            have hh := of_decide_eq_true rawFrame00Block3318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3318[255]!).singletonWord<(rawFrame00Block3319[0]!).singletonWord
            have hs : rawFrame00Block3318.size=256 := beq_iff_eq.mp rawFrame00Block3318_size_checked
            have hh := of_decide_eq_true rawFrame00Block3319_boundary_checked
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
            change (rawFrame00Block3319[255]!).singletonWord<(rawFrame00Block3320[0]!).singletonWord
            have hs : rawFrame00Block3319.size=256 := beq_iff_eq.mp rawFrame00Block3319_size_checked
            have hh := of_decide_eq_true rawFrame00Block3320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3320[255]!).singletonWord<(rawFrame00Block3321[0]!).singletonWord
            have hs : rawFrame00Block3320.size=256 := beq_iff_eq.mp rawFrame00Block3320_size_checked
            have hh := of_decide_eq_true rawFrame00Block3321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3321[255]!).singletonWord<(rawFrame00Block3322[0]!).singletonWord
            have hs : rawFrame00Block3321.size=256 := beq_iff_eq.mp rawFrame00Block3321_size_checked
            have hh := of_decide_eq_true rawFrame00Block3322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3322[255]!).singletonWord<(rawFrame00Block3323[0]!).singletonWord
            have hs : rawFrame00Block3322.size=256 := beq_iff_eq.mp rawFrame00Block3322_size_checked
            have hh := of_decide_eq_true rawFrame00Block3323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3323[255]!).singletonWord<(rawFrame00Block3324[0]!).singletonWord
            have hs : rawFrame00Block3323.size=256 := beq_iff_eq.mp rawFrame00Block3323_size_checked
            have hh := of_decide_eq_true rawFrame00Block3324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3324[255]!).singletonWord<(rawFrame00Block3325[0]!).singletonWord
            have hs : rawFrame00Block3324.size=256 := beq_iff_eq.mp rawFrame00Block3324_size_checked
            have hh := of_decide_eq_true rawFrame00Block3325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3325[255]!).singletonWord<(rawFrame00Block3326[0]!).singletonWord
            have hs : rawFrame00Block3325.size=256 := beq_iff_eq.mp rawFrame00Block3325_size_checked
            have hh := of_decide_eq_true rawFrame00Block3326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3326[255]!).singletonWord<(rawFrame00Block3327[0]!).singletonWord
            have hs : rawFrame00Block3326.size=256 := beq_iff_eq.mp rawFrame00Block3326_size_checked
            have hh := of_decide_eq_true rawFrame00Block3327_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00103_checked
#print axioms RawPart00103_size
#print axioms RawPart00103_boundary

end TanukiP62.RawSyndromeCover.CertificateData

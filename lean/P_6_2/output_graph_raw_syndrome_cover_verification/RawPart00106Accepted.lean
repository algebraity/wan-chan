import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00106Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00106_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00106Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3392=true
              exact rawFrame00Block3392_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3393=true
              exact rawFrame00Block3393_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3394=true
              exact rawFrame00Block3394_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3395=true
              exact rawFrame00Block3395_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3396=true
              exact rawFrame00Block3396_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3397=true
              exact rawFrame00Block3397_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3398=true
              exact rawFrame00Block3398_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3399=true
              exact rawFrame00Block3399_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3400=true
              exact rawFrame00Block3400_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3401=true
              exact rawFrame00Block3401_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3402=true
              exact rawFrame00Block3402_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3403=true
              exact rawFrame00Block3403_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3404=true
              exact rawFrame00Block3404_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3405=true
              exact rawFrame00Block3405_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3406=true
              exact rawFrame00Block3406_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3407=true
              exact rawFrame00Block3407_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3408=true
              exact rawFrame00Block3408_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3409=true
              exact rawFrame00Block3409_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3410=true
              exact rawFrame00Block3410_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3411=true
              exact rawFrame00Block3411_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3412=true
              exact rawFrame00Block3412_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3413=true
              exact rawFrame00Block3413_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3414=true
              exact rawFrame00Block3414_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3415=true
              exact rawFrame00Block3415_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3416=true
              exact rawFrame00Block3416_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3417=true
              exact rawFrame00Block3417_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3418=true
              exact rawFrame00Block3418_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3419=true
              exact rawFrame00Block3419_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3420=true
              exact rawFrame00Block3420_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3421=true
              exact rawFrame00Block3421_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3422=true
              exact rawFrame00Block3422_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3423=true
              exact rawFrame00Block3423_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00106Lookup b)=true
    rw [show rawPart00106Lookup b=#[] by simp only [rawPart00106Lookup,if_neg hc]]
    rfl

theorem RawPart00106_size (b : Nat) (hb : b<32) : (rawPart00106Lookup b).size=min 256 (1562275-256*(3392+b)) := by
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
              change rawFrame00Block3392.size=min 256 (1562275-256*(3392+0))
              have he : min 256 (1562275-256*(3392+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3392_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3393.size=min 256 (1562275-256*(3392+1))
              have he : min 256 (1562275-256*(3392+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3393_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3394.size=min 256 (1562275-256*(3392+2))
              have he : min 256 (1562275-256*(3392+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3394_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3395.size=min 256 (1562275-256*(3392+3))
              have he : min 256 (1562275-256*(3392+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3395_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3396.size=min 256 (1562275-256*(3392+4))
              have he : min 256 (1562275-256*(3392+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3396_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3397.size=min 256 (1562275-256*(3392+5))
              have he : min 256 (1562275-256*(3392+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3397_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3398.size=min 256 (1562275-256*(3392+6))
              have he : min 256 (1562275-256*(3392+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3398_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3399.size=min 256 (1562275-256*(3392+7))
              have he : min 256 (1562275-256*(3392+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3399_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3400.size=min 256 (1562275-256*(3392+8))
              have he : min 256 (1562275-256*(3392+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3400_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3401.size=min 256 (1562275-256*(3392+9))
              have he : min 256 (1562275-256*(3392+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3401_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3402.size=min 256 (1562275-256*(3392+10))
              have he : min 256 (1562275-256*(3392+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3402_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3403.size=min 256 (1562275-256*(3392+11))
              have he : min 256 (1562275-256*(3392+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3403_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3404.size=min 256 (1562275-256*(3392+12))
              have he : min 256 (1562275-256*(3392+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3404_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3405.size=min 256 (1562275-256*(3392+13))
              have he : min 256 (1562275-256*(3392+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3405_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3406.size=min 256 (1562275-256*(3392+14))
              have he : min 256 (1562275-256*(3392+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3406_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3407.size=min 256 (1562275-256*(3392+15))
              have he : min 256 (1562275-256*(3392+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3407_size_checked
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
              change rawFrame00Block3408.size=min 256 (1562275-256*(3392+16))
              have he : min 256 (1562275-256*(3392+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3408_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3409.size=min 256 (1562275-256*(3392+17))
              have he : min 256 (1562275-256*(3392+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3409_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3410.size=min 256 (1562275-256*(3392+18))
              have he : min 256 (1562275-256*(3392+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3410_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3411.size=min 256 (1562275-256*(3392+19))
              have he : min 256 (1562275-256*(3392+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3411_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3412.size=min 256 (1562275-256*(3392+20))
              have he : min 256 (1562275-256*(3392+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3412_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3413.size=min 256 (1562275-256*(3392+21))
              have he : min 256 (1562275-256*(3392+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3413_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3414.size=min 256 (1562275-256*(3392+22))
              have he : min 256 (1562275-256*(3392+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3414_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3415.size=min 256 (1562275-256*(3392+23))
              have he : min 256 (1562275-256*(3392+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3415_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3416.size=min 256 (1562275-256*(3392+24))
              have he : min 256 (1562275-256*(3392+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3416_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3417.size=min 256 (1562275-256*(3392+25))
              have he : min 256 (1562275-256*(3392+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3417_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3418.size=min 256 (1562275-256*(3392+26))
              have he : min 256 (1562275-256*(3392+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3418_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3419.size=min 256 (1562275-256*(3392+27))
              have he : min 256 (1562275-256*(3392+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3419_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3420.size=min 256 (1562275-256*(3392+28))
              have he : min 256 (1562275-256*(3392+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3420_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3421.size=min 256 (1562275-256*(3392+29))
              have he : min 256 (1562275-256*(3392+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3421_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3422.size=min 256 (1562275-256*(3392+30))
              have he : min 256 (1562275-256*(3392+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3422_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3423.size=min 256 (1562275-256*(3392+31))
              have he : min 256 (1562275-256*(3392+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3423_size_checked
  ·
    have he : 1562275≤256*(3392+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00106Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00106_boundary (b : Nat) (hb : b<32) (hpos : 0<3392+b) (hactive : 256*(3392+b)<1562275) :
    ((if b=0 then rawPart00106Previous else rawPart00106Lookup (b-1))[255]!).singletonWord <
      ((rawPart00106Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3391[255]!).singletonWord<(rawFrame00Block3392[0]!).singletonWord
            have hs : rawFrame00Block3391.size=256 := beq_iff_eq.mp rawFrame00Block3391_size_checked
            have hh := of_decide_eq_true rawFrame00Block3392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3392[255]!).singletonWord<(rawFrame00Block3393[0]!).singletonWord
            have hs : rawFrame00Block3392.size=256 := beq_iff_eq.mp rawFrame00Block3392_size_checked
            have hh := of_decide_eq_true rawFrame00Block3393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3393[255]!).singletonWord<(rawFrame00Block3394[0]!).singletonWord
            have hs : rawFrame00Block3393.size=256 := beq_iff_eq.mp rawFrame00Block3393_size_checked
            have hh := of_decide_eq_true rawFrame00Block3394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3394[255]!).singletonWord<(rawFrame00Block3395[0]!).singletonWord
            have hs : rawFrame00Block3394.size=256 := beq_iff_eq.mp rawFrame00Block3394_size_checked
            have hh := of_decide_eq_true rawFrame00Block3395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3395[255]!).singletonWord<(rawFrame00Block3396[0]!).singletonWord
            have hs : rawFrame00Block3395.size=256 := beq_iff_eq.mp rawFrame00Block3395_size_checked
            have hh := of_decide_eq_true rawFrame00Block3396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3396[255]!).singletonWord<(rawFrame00Block3397[0]!).singletonWord
            have hs : rawFrame00Block3396.size=256 := beq_iff_eq.mp rawFrame00Block3396_size_checked
            have hh := of_decide_eq_true rawFrame00Block3397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3397[255]!).singletonWord<(rawFrame00Block3398[0]!).singletonWord
            have hs : rawFrame00Block3397.size=256 := beq_iff_eq.mp rawFrame00Block3397_size_checked
            have hh := of_decide_eq_true rawFrame00Block3398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3398[255]!).singletonWord<(rawFrame00Block3399[0]!).singletonWord
            have hs : rawFrame00Block3398.size=256 := beq_iff_eq.mp rawFrame00Block3398_size_checked
            have hh := of_decide_eq_true rawFrame00Block3399_boundary_checked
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
            change (rawFrame00Block3399[255]!).singletonWord<(rawFrame00Block3400[0]!).singletonWord
            have hs : rawFrame00Block3399.size=256 := beq_iff_eq.mp rawFrame00Block3399_size_checked
            have hh := of_decide_eq_true rawFrame00Block3400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3400[255]!).singletonWord<(rawFrame00Block3401[0]!).singletonWord
            have hs : rawFrame00Block3400.size=256 := beq_iff_eq.mp rawFrame00Block3400_size_checked
            have hh := of_decide_eq_true rawFrame00Block3401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3401[255]!).singletonWord<(rawFrame00Block3402[0]!).singletonWord
            have hs : rawFrame00Block3401.size=256 := beq_iff_eq.mp rawFrame00Block3401_size_checked
            have hh := of_decide_eq_true rawFrame00Block3402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3402[255]!).singletonWord<(rawFrame00Block3403[0]!).singletonWord
            have hs : rawFrame00Block3402.size=256 := beq_iff_eq.mp rawFrame00Block3402_size_checked
            have hh := of_decide_eq_true rawFrame00Block3403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3403[255]!).singletonWord<(rawFrame00Block3404[0]!).singletonWord
            have hs : rawFrame00Block3403.size=256 := beq_iff_eq.mp rawFrame00Block3403_size_checked
            have hh := of_decide_eq_true rawFrame00Block3404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3404[255]!).singletonWord<(rawFrame00Block3405[0]!).singletonWord
            have hs : rawFrame00Block3404.size=256 := beq_iff_eq.mp rawFrame00Block3404_size_checked
            have hh := of_decide_eq_true rawFrame00Block3405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3405[255]!).singletonWord<(rawFrame00Block3406[0]!).singletonWord
            have hs : rawFrame00Block3405.size=256 := beq_iff_eq.mp rawFrame00Block3405_size_checked
            have hh := of_decide_eq_true rawFrame00Block3406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3406[255]!).singletonWord<(rawFrame00Block3407[0]!).singletonWord
            have hs : rawFrame00Block3406.size=256 := beq_iff_eq.mp rawFrame00Block3406_size_checked
            have hh := of_decide_eq_true rawFrame00Block3407_boundary_checked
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
            change (rawFrame00Block3407[255]!).singletonWord<(rawFrame00Block3408[0]!).singletonWord
            have hs : rawFrame00Block3407.size=256 := beq_iff_eq.mp rawFrame00Block3407_size_checked
            have hh := of_decide_eq_true rawFrame00Block3408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3408[255]!).singletonWord<(rawFrame00Block3409[0]!).singletonWord
            have hs : rawFrame00Block3408.size=256 := beq_iff_eq.mp rawFrame00Block3408_size_checked
            have hh := of_decide_eq_true rawFrame00Block3409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3409[255]!).singletonWord<(rawFrame00Block3410[0]!).singletonWord
            have hs : rawFrame00Block3409.size=256 := beq_iff_eq.mp rawFrame00Block3409_size_checked
            have hh := of_decide_eq_true rawFrame00Block3410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3410[255]!).singletonWord<(rawFrame00Block3411[0]!).singletonWord
            have hs : rawFrame00Block3410.size=256 := beq_iff_eq.mp rawFrame00Block3410_size_checked
            have hh := of_decide_eq_true rawFrame00Block3411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3411[255]!).singletonWord<(rawFrame00Block3412[0]!).singletonWord
            have hs : rawFrame00Block3411.size=256 := beq_iff_eq.mp rawFrame00Block3411_size_checked
            have hh := of_decide_eq_true rawFrame00Block3412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3412[255]!).singletonWord<(rawFrame00Block3413[0]!).singletonWord
            have hs : rawFrame00Block3412.size=256 := beq_iff_eq.mp rawFrame00Block3412_size_checked
            have hh := of_decide_eq_true rawFrame00Block3413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3413[255]!).singletonWord<(rawFrame00Block3414[0]!).singletonWord
            have hs : rawFrame00Block3413.size=256 := beq_iff_eq.mp rawFrame00Block3413_size_checked
            have hh := of_decide_eq_true rawFrame00Block3414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3414[255]!).singletonWord<(rawFrame00Block3415[0]!).singletonWord
            have hs : rawFrame00Block3414.size=256 := beq_iff_eq.mp rawFrame00Block3414_size_checked
            have hh := of_decide_eq_true rawFrame00Block3415_boundary_checked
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
            change (rawFrame00Block3415[255]!).singletonWord<(rawFrame00Block3416[0]!).singletonWord
            have hs : rawFrame00Block3415.size=256 := beq_iff_eq.mp rawFrame00Block3415_size_checked
            have hh := of_decide_eq_true rawFrame00Block3416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3416[255]!).singletonWord<(rawFrame00Block3417[0]!).singletonWord
            have hs : rawFrame00Block3416.size=256 := beq_iff_eq.mp rawFrame00Block3416_size_checked
            have hh := of_decide_eq_true rawFrame00Block3417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3417[255]!).singletonWord<(rawFrame00Block3418[0]!).singletonWord
            have hs : rawFrame00Block3417.size=256 := beq_iff_eq.mp rawFrame00Block3417_size_checked
            have hh := of_decide_eq_true rawFrame00Block3418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3418[255]!).singletonWord<(rawFrame00Block3419[0]!).singletonWord
            have hs : rawFrame00Block3418.size=256 := beq_iff_eq.mp rawFrame00Block3418_size_checked
            have hh := of_decide_eq_true rawFrame00Block3419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3419[255]!).singletonWord<(rawFrame00Block3420[0]!).singletonWord
            have hs : rawFrame00Block3419.size=256 := beq_iff_eq.mp rawFrame00Block3419_size_checked
            have hh := of_decide_eq_true rawFrame00Block3420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3420[255]!).singletonWord<(rawFrame00Block3421[0]!).singletonWord
            have hs : rawFrame00Block3420.size=256 := beq_iff_eq.mp rawFrame00Block3420_size_checked
            have hh := of_decide_eq_true rawFrame00Block3421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3421[255]!).singletonWord<(rawFrame00Block3422[0]!).singletonWord
            have hs : rawFrame00Block3421.size=256 := beq_iff_eq.mp rawFrame00Block3421_size_checked
            have hh := of_decide_eq_true rawFrame00Block3422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3422[255]!).singletonWord<(rawFrame00Block3423[0]!).singletonWord
            have hs : rawFrame00Block3422.size=256 := beq_iff_eq.mp rawFrame00Block3422_size_checked
            have hh := of_decide_eq_true rawFrame00Block3423_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00106_checked
#print axioms RawPart00106_size
#print axioms RawPart00106_boundary

end TanukiP62.RawSyndromeCover.CertificateData

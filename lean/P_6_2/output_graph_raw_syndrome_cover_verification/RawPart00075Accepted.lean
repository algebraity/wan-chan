import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00075Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part075Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part074Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00075_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00075Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2400=true
              exact rawFrame00Block2400_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2401=true
              exact rawFrame00Block2401_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2402=true
              exact rawFrame00Block2402_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2403=true
              exact rawFrame00Block2403_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2404=true
              exact rawFrame00Block2404_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2405=true
              exact rawFrame00Block2405_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2406=true
              exact rawFrame00Block2406_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2407=true
              exact rawFrame00Block2407_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2408=true
              exact rawFrame00Block2408_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2409=true
              exact rawFrame00Block2409_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2410=true
              exact rawFrame00Block2410_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2411=true
              exact rawFrame00Block2411_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2412=true
              exact rawFrame00Block2412_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2413=true
              exact rawFrame00Block2413_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2414=true
              exact rawFrame00Block2414_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2415=true
              exact rawFrame00Block2415_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2416=true
              exact rawFrame00Block2416_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2417=true
              exact rawFrame00Block2417_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2418=true
              exact rawFrame00Block2418_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2419=true
              exact rawFrame00Block2419_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2420=true
              exact rawFrame00Block2420_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2421=true
              exact rawFrame00Block2421_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2422=true
              exact rawFrame00Block2422_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2423=true
              exact rawFrame00Block2423_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2424=true
              exact rawFrame00Block2424_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2425=true
              exact rawFrame00Block2425_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2426=true
              exact rawFrame00Block2426_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2427=true
              exact rawFrame00Block2427_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2428=true
              exact rawFrame00Block2428_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2429=true
              exact rawFrame00Block2429_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2430=true
              exact rawFrame00Block2430_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2431=true
              exact rawFrame00Block2431_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00075Lookup b)=true
    rw [show rawPart00075Lookup b=#[] by simp only [rawPart00075Lookup,if_neg hc]]
    rfl

theorem RawPart00075_size (b : Nat) (hb : b<32) : (rawPart00075Lookup b).size=min 256 (1562275-256*(2400+b)) := by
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
              change rawFrame00Block2400.size=min 256 (1562275-256*(2400+0))
              have he : min 256 (1562275-256*(2400+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2400_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2401.size=min 256 (1562275-256*(2400+1))
              have he : min 256 (1562275-256*(2400+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2401_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2402.size=min 256 (1562275-256*(2400+2))
              have he : min 256 (1562275-256*(2400+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2402_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2403.size=min 256 (1562275-256*(2400+3))
              have he : min 256 (1562275-256*(2400+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2403_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2404.size=min 256 (1562275-256*(2400+4))
              have he : min 256 (1562275-256*(2400+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2404_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2405.size=min 256 (1562275-256*(2400+5))
              have he : min 256 (1562275-256*(2400+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2405_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2406.size=min 256 (1562275-256*(2400+6))
              have he : min 256 (1562275-256*(2400+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2406_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2407.size=min 256 (1562275-256*(2400+7))
              have he : min 256 (1562275-256*(2400+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2407_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2408.size=min 256 (1562275-256*(2400+8))
              have he : min 256 (1562275-256*(2400+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2408_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2409.size=min 256 (1562275-256*(2400+9))
              have he : min 256 (1562275-256*(2400+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2409_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2410.size=min 256 (1562275-256*(2400+10))
              have he : min 256 (1562275-256*(2400+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2410_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2411.size=min 256 (1562275-256*(2400+11))
              have he : min 256 (1562275-256*(2400+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2411_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2412.size=min 256 (1562275-256*(2400+12))
              have he : min 256 (1562275-256*(2400+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2412_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2413.size=min 256 (1562275-256*(2400+13))
              have he : min 256 (1562275-256*(2400+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2413_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2414.size=min 256 (1562275-256*(2400+14))
              have he : min 256 (1562275-256*(2400+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2414_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2415.size=min 256 (1562275-256*(2400+15))
              have he : min 256 (1562275-256*(2400+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2415_size_checked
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
              change rawFrame00Block2416.size=min 256 (1562275-256*(2400+16))
              have he : min 256 (1562275-256*(2400+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2416_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2417.size=min 256 (1562275-256*(2400+17))
              have he : min 256 (1562275-256*(2400+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2417_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2418.size=min 256 (1562275-256*(2400+18))
              have he : min 256 (1562275-256*(2400+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2418_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2419.size=min 256 (1562275-256*(2400+19))
              have he : min 256 (1562275-256*(2400+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2419_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2420.size=min 256 (1562275-256*(2400+20))
              have he : min 256 (1562275-256*(2400+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2420_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2421.size=min 256 (1562275-256*(2400+21))
              have he : min 256 (1562275-256*(2400+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2421_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2422.size=min 256 (1562275-256*(2400+22))
              have he : min 256 (1562275-256*(2400+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2422_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2423.size=min 256 (1562275-256*(2400+23))
              have he : min 256 (1562275-256*(2400+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2423_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2424.size=min 256 (1562275-256*(2400+24))
              have he : min 256 (1562275-256*(2400+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2424_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2425.size=min 256 (1562275-256*(2400+25))
              have he : min 256 (1562275-256*(2400+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2425_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2426.size=min 256 (1562275-256*(2400+26))
              have he : min 256 (1562275-256*(2400+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2426_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2427.size=min 256 (1562275-256*(2400+27))
              have he : min 256 (1562275-256*(2400+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2427_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2428.size=min 256 (1562275-256*(2400+28))
              have he : min 256 (1562275-256*(2400+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2428_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2429.size=min 256 (1562275-256*(2400+29))
              have he : min 256 (1562275-256*(2400+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2429_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2430.size=min 256 (1562275-256*(2400+30))
              have he : min 256 (1562275-256*(2400+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2430_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2431.size=min 256 (1562275-256*(2400+31))
              have he : min 256 (1562275-256*(2400+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2431_size_checked
  ·
    have he : 1562275≤256*(2400+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00075Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00075_boundary (b : Nat) (hb : b<32) (hpos : 0<2400+b) (hactive : 256*(2400+b)<1562275) :
    ((if b=0 then rawPart00075Previous else rawPart00075Lookup (b-1))[255]!).singletonWord <
      ((rawPart00075Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2399[255]!).singletonWord<(rawFrame00Block2400[0]!).singletonWord
            have hs : rawFrame00Block2399.size=256 := beq_iff_eq.mp rawFrame00Block2399_size_checked
            have hh := of_decide_eq_true rawFrame00Block2400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2400[255]!).singletonWord<(rawFrame00Block2401[0]!).singletonWord
            have hs : rawFrame00Block2400.size=256 := beq_iff_eq.mp rawFrame00Block2400_size_checked
            have hh := of_decide_eq_true rawFrame00Block2401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2401[255]!).singletonWord<(rawFrame00Block2402[0]!).singletonWord
            have hs : rawFrame00Block2401.size=256 := beq_iff_eq.mp rawFrame00Block2401_size_checked
            have hh := of_decide_eq_true rawFrame00Block2402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2402[255]!).singletonWord<(rawFrame00Block2403[0]!).singletonWord
            have hs : rawFrame00Block2402.size=256 := beq_iff_eq.mp rawFrame00Block2402_size_checked
            have hh := of_decide_eq_true rawFrame00Block2403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2403[255]!).singletonWord<(rawFrame00Block2404[0]!).singletonWord
            have hs : rawFrame00Block2403.size=256 := beq_iff_eq.mp rawFrame00Block2403_size_checked
            have hh := of_decide_eq_true rawFrame00Block2404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2404[255]!).singletonWord<(rawFrame00Block2405[0]!).singletonWord
            have hs : rawFrame00Block2404.size=256 := beq_iff_eq.mp rawFrame00Block2404_size_checked
            have hh := of_decide_eq_true rawFrame00Block2405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2405[255]!).singletonWord<(rawFrame00Block2406[0]!).singletonWord
            have hs : rawFrame00Block2405.size=256 := beq_iff_eq.mp rawFrame00Block2405_size_checked
            have hh := of_decide_eq_true rawFrame00Block2406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2406[255]!).singletonWord<(rawFrame00Block2407[0]!).singletonWord
            have hs : rawFrame00Block2406.size=256 := beq_iff_eq.mp rawFrame00Block2406_size_checked
            have hh := of_decide_eq_true rawFrame00Block2407_boundary_checked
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
            change (rawFrame00Block2407[255]!).singletonWord<(rawFrame00Block2408[0]!).singletonWord
            have hs : rawFrame00Block2407.size=256 := beq_iff_eq.mp rawFrame00Block2407_size_checked
            have hh := of_decide_eq_true rawFrame00Block2408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2408[255]!).singletonWord<(rawFrame00Block2409[0]!).singletonWord
            have hs : rawFrame00Block2408.size=256 := beq_iff_eq.mp rawFrame00Block2408_size_checked
            have hh := of_decide_eq_true rawFrame00Block2409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2409[255]!).singletonWord<(rawFrame00Block2410[0]!).singletonWord
            have hs : rawFrame00Block2409.size=256 := beq_iff_eq.mp rawFrame00Block2409_size_checked
            have hh := of_decide_eq_true rawFrame00Block2410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2410[255]!).singletonWord<(rawFrame00Block2411[0]!).singletonWord
            have hs : rawFrame00Block2410.size=256 := beq_iff_eq.mp rawFrame00Block2410_size_checked
            have hh := of_decide_eq_true rawFrame00Block2411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2411[255]!).singletonWord<(rawFrame00Block2412[0]!).singletonWord
            have hs : rawFrame00Block2411.size=256 := beq_iff_eq.mp rawFrame00Block2411_size_checked
            have hh := of_decide_eq_true rawFrame00Block2412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2412[255]!).singletonWord<(rawFrame00Block2413[0]!).singletonWord
            have hs : rawFrame00Block2412.size=256 := beq_iff_eq.mp rawFrame00Block2412_size_checked
            have hh := of_decide_eq_true rawFrame00Block2413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2413[255]!).singletonWord<(rawFrame00Block2414[0]!).singletonWord
            have hs : rawFrame00Block2413.size=256 := beq_iff_eq.mp rawFrame00Block2413_size_checked
            have hh := of_decide_eq_true rawFrame00Block2414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2414[255]!).singletonWord<(rawFrame00Block2415[0]!).singletonWord
            have hs : rawFrame00Block2414.size=256 := beq_iff_eq.mp rawFrame00Block2414_size_checked
            have hh := of_decide_eq_true rawFrame00Block2415_boundary_checked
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
            change (rawFrame00Block2415[255]!).singletonWord<(rawFrame00Block2416[0]!).singletonWord
            have hs : rawFrame00Block2415.size=256 := beq_iff_eq.mp rawFrame00Block2415_size_checked
            have hh := of_decide_eq_true rawFrame00Block2416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2416[255]!).singletonWord<(rawFrame00Block2417[0]!).singletonWord
            have hs : rawFrame00Block2416.size=256 := beq_iff_eq.mp rawFrame00Block2416_size_checked
            have hh := of_decide_eq_true rawFrame00Block2417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2417[255]!).singletonWord<(rawFrame00Block2418[0]!).singletonWord
            have hs : rawFrame00Block2417.size=256 := beq_iff_eq.mp rawFrame00Block2417_size_checked
            have hh := of_decide_eq_true rawFrame00Block2418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2418[255]!).singletonWord<(rawFrame00Block2419[0]!).singletonWord
            have hs : rawFrame00Block2418.size=256 := beq_iff_eq.mp rawFrame00Block2418_size_checked
            have hh := of_decide_eq_true rawFrame00Block2419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2419[255]!).singletonWord<(rawFrame00Block2420[0]!).singletonWord
            have hs : rawFrame00Block2419.size=256 := beq_iff_eq.mp rawFrame00Block2419_size_checked
            have hh := of_decide_eq_true rawFrame00Block2420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2420[255]!).singletonWord<(rawFrame00Block2421[0]!).singletonWord
            have hs : rawFrame00Block2420.size=256 := beq_iff_eq.mp rawFrame00Block2420_size_checked
            have hh := of_decide_eq_true rawFrame00Block2421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2421[255]!).singletonWord<(rawFrame00Block2422[0]!).singletonWord
            have hs : rawFrame00Block2421.size=256 := beq_iff_eq.mp rawFrame00Block2421_size_checked
            have hh := of_decide_eq_true rawFrame00Block2422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2422[255]!).singletonWord<(rawFrame00Block2423[0]!).singletonWord
            have hs : rawFrame00Block2422.size=256 := beq_iff_eq.mp rawFrame00Block2422_size_checked
            have hh := of_decide_eq_true rawFrame00Block2423_boundary_checked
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
            change (rawFrame00Block2423[255]!).singletonWord<(rawFrame00Block2424[0]!).singletonWord
            have hs : rawFrame00Block2423.size=256 := beq_iff_eq.mp rawFrame00Block2423_size_checked
            have hh := of_decide_eq_true rawFrame00Block2424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2424[255]!).singletonWord<(rawFrame00Block2425[0]!).singletonWord
            have hs : rawFrame00Block2424.size=256 := beq_iff_eq.mp rawFrame00Block2424_size_checked
            have hh := of_decide_eq_true rawFrame00Block2425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2425[255]!).singletonWord<(rawFrame00Block2426[0]!).singletonWord
            have hs : rawFrame00Block2425.size=256 := beq_iff_eq.mp rawFrame00Block2425_size_checked
            have hh := of_decide_eq_true rawFrame00Block2426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2426[255]!).singletonWord<(rawFrame00Block2427[0]!).singletonWord
            have hs : rawFrame00Block2426.size=256 := beq_iff_eq.mp rawFrame00Block2426_size_checked
            have hh := of_decide_eq_true rawFrame00Block2427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2427[255]!).singletonWord<(rawFrame00Block2428[0]!).singletonWord
            have hs : rawFrame00Block2427.size=256 := beq_iff_eq.mp rawFrame00Block2427_size_checked
            have hh := of_decide_eq_true rawFrame00Block2428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2428[255]!).singletonWord<(rawFrame00Block2429[0]!).singletonWord
            have hs : rawFrame00Block2428.size=256 := beq_iff_eq.mp rawFrame00Block2428_size_checked
            have hh := of_decide_eq_true rawFrame00Block2429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2429[255]!).singletonWord<(rawFrame00Block2430[0]!).singletonWord
            have hs : rawFrame00Block2429.size=256 := beq_iff_eq.mp rawFrame00Block2429_size_checked
            have hh := of_decide_eq_true rawFrame00Block2430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2430[255]!).singletonWord<(rawFrame00Block2431[0]!).singletonWord
            have hs : rawFrame00Block2430.size=256 := beq_iff_eq.mp rawFrame00Block2430_size_checked
            have hh := of_decide_eq_true rawFrame00Block2431_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00075_checked
#print axioms RawPart00075_size
#print axioms RawPart00075_boundary

end TanukiP62.RawSyndromeCover.CertificateData

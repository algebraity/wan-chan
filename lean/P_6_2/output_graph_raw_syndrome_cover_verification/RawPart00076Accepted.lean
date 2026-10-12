import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00076Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part075Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00076_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00076Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2432=true
              exact rawFrame00Block2432_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2433=true
              exact rawFrame00Block2433_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2434=true
              exact rawFrame00Block2434_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2435=true
              exact rawFrame00Block2435_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2436=true
              exact rawFrame00Block2436_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2437=true
              exact rawFrame00Block2437_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2438=true
              exact rawFrame00Block2438_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2439=true
              exact rawFrame00Block2439_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2440=true
              exact rawFrame00Block2440_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2441=true
              exact rawFrame00Block2441_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2442=true
              exact rawFrame00Block2442_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2443=true
              exact rawFrame00Block2443_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2444=true
              exact rawFrame00Block2444_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2445=true
              exact rawFrame00Block2445_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2446=true
              exact rawFrame00Block2446_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2447=true
              exact rawFrame00Block2447_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2448=true
              exact rawFrame00Block2448_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2449=true
              exact rawFrame00Block2449_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2450=true
              exact rawFrame00Block2450_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2451=true
              exact rawFrame00Block2451_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2452=true
              exact rawFrame00Block2452_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2453=true
              exact rawFrame00Block2453_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2454=true
              exact rawFrame00Block2454_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2455=true
              exact rawFrame00Block2455_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2456=true
              exact rawFrame00Block2456_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2457=true
              exact rawFrame00Block2457_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2458=true
              exact rawFrame00Block2458_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2459=true
              exact rawFrame00Block2459_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2460=true
              exact rawFrame00Block2460_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2461=true
              exact rawFrame00Block2461_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2462=true
              exact rawFrame00Block2462_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2463=true
              exact rawFrame00Block2463_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00076Lookup b)=true
    rw [show rawPart00076Lookup b=#[] by simp only [rawPart00076Lookup,if_neg hc]]
    rfl

theorem RawPart00076_size (b : Nat) (hb : b<32) : (rawPart00076Lookup b).size=min 256 (1562275-256*(2432+b)) := by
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
              change rawFrame00Block2432.size=min 256 (1562275-256*(2432+0))
              have he : min 256 (1562275-256*(2432+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2432_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2433.size=min 256 (1562275-256*(2432+1))
              have he : min 256 (1562275-256*(2432+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2433_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2434.size=min 256 (1562275-256*(2432+2))
              have he : min 256 (1562275-256*(2432+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2434_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2435.size=min 256 (1562275-256*(2432+3))
              have he : min 256 (1562275-256*(2432+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2435_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2436.size=min 256 (1562275-256*(2432+4))
              have he : min 256 (1562275-256*(2432+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2436_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2437.size=min 256 (1562275-256*(2432+5))
              have he : min 256 (1562275-256*(2432+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2437_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2438.size=min 256 (1562275-256*(2432+6))
              have he : min 256 (1562275-256*(2432+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2438_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2439.size=min 256 (1562275-256*(2432+7))
              have he : min 256 (1562275-256*(2432+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2439_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2440.size=min 256 (1562275-256*(2432+8))
              have he : min 256 (1562275-256*(2432+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2440_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2441.size=min 256 (1562275-256*(2432+9))
              have he : min 256 (1562275-256*(2432+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2441_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2442.size=min 256 (1562275-256*(2432+10))
              have he : min 256 (1562275-256*(2432+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2442_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2443.size=min 256 (1562275-256*(2432+11))
              have he : min 256 (1562275-256*(2432+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2443_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2444.size=min 256 (1562275-256*(2432+12))
              have he : min 256 (1562275-256*(2432+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2444_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2445.size=min 256 (1562275-256*(2432+13))
              have he : min 256 (1562275-256*(2432+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2445_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2446.size=min 256 (1562275-256*(2432+14))
              have he : min 256 (1562275-256*(2432+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2446_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2447.size=min 256 (1562275-256*(2432+15))
              have he : min 256 (1562275-256*(2432+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2447_size_checked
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
              change rawFrame00Block2448.size=min 256 (1562275-256*(2432+16))
              have he : min 256 (1562275-256*(2432+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2448_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2449.size=min 256 (1562275-256*(2432+17))
              have he : min 256 (1562275-256*(2432+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2449_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2450.size=min 256 (1562275-256*(2432+18))
              have he : min 256 (1562275-256*(2432+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2450_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2451.size=min 256 (1562275-256*(2432+19))
              have he : min 256 (1562275-256*(2432+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2451_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2452.size=min 256 (1562275-256*(2432+20))
              have he : min 256 (1562275-256*(2432+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2452_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2453.size=min 256 (1562275-256*(2432+21))
              have he : min 256 (1562275-256*(2432+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2453_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2454.size=min 256 (1562275-256*(2432+22))
              have he : min 256 (1562275-256*(2432+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2454_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2455.size=min 256 (1562275-256*(2432+23))
              have he : min 256 (1562275-256*(2432+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2455_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2456.size=min 256 (1562275-256*(2432+24))
              have he : min 256 (1562275-256*(2432+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2456_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2457.size=min 256 (1562275-256*(2432+25))
              have he : min 256 (1562275-256*(2432+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2457_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2458.size=min 256 (1562275-256*(2432+26))
              have he : min 256 (1562275-256*(2432+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2458_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2459.size=min 256 (1562275-256*(2432+27))
              have he : min 256 (1562275-256*(2432+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2459_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2460.size=min 256 (1562275-256*(2432+28))
              have he : min 256 (1562275-256*(2432+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2460_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2461.size=min 256 (1562275-256*(2432+29))
              have he : min 256 (1562275-256*(2432+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2461_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2462.size=min 256 (1562275-256*(2432+30))
              have he : min 256 (1562275-256*(2432+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2462_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2463.size=min 256 (1562275-256*(2432+31))
              have he : min 256 (1562275-256*(2432+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2463_size_checked
  ·
    have he : 1562275≤256*(2432+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00076Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00076_boundary (b : Nat) (hb : b<32) (hpos : 0<2432+b) (hactive : 256*(2432+b)<1562275) :
    ((if b=0 then rawPart00076Previous else rawPart00076Lookup (b-1))[255]!).singletonWord <
      ((rawPart00076Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2431[255]!).singletonWord<(rawFrame00Block2432[0]!).singletonWord
            have hs : rawFrame00Block2431.size=256 := beq_iff_eq.mp rawFrame00Block2431_size_checked
            have hh := of_decide_eq_true rawFrame00Block2432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2432[255]!).singletonWord<(rawFrame00Block2433[0]!).singletonWord
            have hs : rawFrame00Block2432.size=256 := beq_iff_eq.mp rawFrame00Block2432_size_checked
            have hh := of_decide_eq_true rawFrame00Block2433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2433[255]!).singletonWord<(rawFrame00Block2434[0]!).singletonWord
            have hs : rawFrame00Block2433.size=256 := beq_iff_eq.mp rawFrame00Block2433_size_checked
            have hh := of_decide_eq_true rawFrame00Block2434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2434[255]!).singletonWord<(rawFrame00Block2435[0]!).singletonWord
            have hs : rawFrame00Block2434.size=256 := beq_iff_eq.mp rawFrame00Block2434_size_checked
            have hh := of_decide_eq_true rawFrame00Block2435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2435[255]!).singletonWord<(rawFrame00Block2436[0]!).singletonWord
            have hs : rawFrame00Block2435.size=256 := beq_iff_eq.mp rawFrame00Block2435_size_checked
            have hh := of_decide_eq_true rawFrame00Block2436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2436[255]!).singletonWord<(rawFrame00Block2437[0]!).singletonWord
            have hs : rawFrame00Block2436.size=256 := beq_iff_eq.mp rawFrame00Block2436_size_checked
            have hh := of_decide_eq_true rawFrame00Block2437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2437[255]!).singletonWord<(rawFrame00Block2438[0]!).singletonWord
            have hs : rawFrame00Block2437.size=256 := beq_iff_eq.mp rawFrame00Block2437_size_checked
            have hh := of_decide_eq_true rawFrame00Block2438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2438[255]!).singletonWord<(rawFrame00Block2439[0]!).singletonWord
            have hs : rawFrame00Block2438.size=256 := beq_iff_eq.mp rawFrame00Block2438_size_checked
            have hh := of_decide_eq_true rawFrame00Block2439_boundary_checked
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
            change (rawFrame00Block2439[255]!).singletonWord<(rawFrame00Block2440[0]!).singletonWord
            have hs : rawFrame00Block2439.size=256 := beq_iff_eq.mp rawFrame00Block2439_size_checked
            have hh := of_decide_eq_true rawFrame00Block2440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2440[255]!).singletonWord<(rawFrame00Block2441[0]!).singletonWord
            have hs : rawFrame00Block2440.size=256 := beq_iff_eq.mp rawFrame00Block2440_size_checked
            have hh := of_decide_eq_true rawFrame00Block2441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2441[255]!).singletonWord<(rawFrame00Block2442[0]!).singletonWord
            have hs : rawFrame00Block2441.size=256 := beq_iff_eq.mp rawFrame00Block2441_size_checked
            have hh := of_decide_eq_true rawFrame00Block2442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2442[255]!).singletonWord<(rawFrame00Block2443[0]!).singletonWord
            have hs : rawFrame00Block2442.size=256 := beq_iff_eq.mp rawFrame00Block2442_size_checked
            have hh := of_decide_eq_true rawFrame00Block2443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2443[255]!).singletonWord<(rawFrame00Block2444[0]!).singletonWord
            have hs : rawFrame00Block2443.size=256 := beq_iff_eq.mp rawFrame00Block2443_size_checked
            have hh := of_decide_eq_true rawFrame00Block2444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2444[255]!).singletonWord<(rawFrame00Block2445[0]!).singletonWord
            have hs : rawFrame00Block2444.size=256 := beq_iff_eq.mp rawFrame00Block2444_size_checked
            have hh := of_decide_eq_true rawFrame00Block2445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2445[255]!).singletonWord<(rawFrame00Block2446[0]!).singletonWord
            have hs : rawFrame00Block2445.size=256 := beq_iff_eq.mp rawFrame00Block2445_size_checked
            have hh := of_decide_eq_true rawFrame00Block2446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2446[255]!).singletonWord<(rawFrame00Block2447[0]!).singletonWord
            have hs : rawFrame00Block2446.size=256 := beq_iff_eq.mp rawFrame00Block2446_size_checked
            have hh := of_decide_eq_true rawFrame00Block2447_boundary_checked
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
            change (rawFrame00Block2447[255]!).singletonWord<(rawFrame00Block2448[0]!).singletonWord
            have hs : rawFrame00Block2447.size=256 := beq_iff_eq.mp rawFrame00Block2447_size_checked
            have hh := of_decide_eq_true rawFrame00Block2448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2448[255]!).singletonWord<(rawFrame00Block2449[0]!).singletonWord
            have hs : rawFrame00Block2448.size=256 := beq_iff_eq.mp rawFrame00Block2448_size_checked
            have hh := of_decide_eq_true rawFrame00Block2449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2449[255]!).singletonWord<(rawFrame00Block2450[0]!).singletonWord
            have hs : rawFrame00Block2449.size=256 := beq_iff_eq.mp rawFrame00Block2449_size_checked
            have hh := of_decide_eq_true rawFrame00Block2450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2450[255]!).singletonWord<(rawFrame00Block2451[0]!).singletonWord
            have hs : rawFrame00Block2450.size=256 := beq_iff_eq.mp rawFrame00Block2450_size_checked
            have hh := of_decide_eq_true rawFrame00Block2451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2451[255]!).singletonWord<(rawFrame00Block2452[0]!).singletonWord
            have hs : rawFrame00Block2451.size=256 := beq_iff_eq.mp rawFrame00Block2451_size_checked
            have hh := of_decide_eq_true rawFrame00Block2452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2452[255]!).singletonWord<(rawFrame00Block2453[0]!).singletonWord
            have hs : rawFrame00Block2452.size=256 := beq_iff_eq.mp rawFrame00Block2452_size_checked
            have hh := of_decide_eq_true rawFrame00Block2453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2453[255]!).singletonWord<(rawFrame00Block2454[0]!).singletonWord
            have hs : rawFrame00Block2453.size=256 := beq_iff_eq.mp rawFrame00Block2453_size_checked
            have hh := of_decide_eq_true rawFrame00Block2454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2454[255]!).singletonWord<(rawFrame00Block2455[0]!).singletonWord
            have hs : rawFrame00Block2454.size=256 := beq_iff_eq.mp rawFrame00Block2454_size_checked
            have hh := of_decide_eq_true rawFrame00Block2455_boundary_checked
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
            change (rawFrame00Block2455[255]!).singletonWord<(rawFrame00Block2456[0]!).singletonWord
            have hs : rawFrame00Block2455.size=256 := beq_iff_eq.mp rawFrame00Block2455_size_checked
            have hh := of_decide_eq_true rawFrame00Block2456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2456[255]!).singletonWord<(rawFrame00Block2457[0]!).singletonWord
            have hs : rawFrame00Block2456.size=256 := beq_iff_eq.mp rawFrame00Block2456_size_checked
            have hh := of_decide_eq_true rawFrame00Block2457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2457[255]!).singletonWord<(rawFrame00Block2458[0]!).singletonWord
            have hs : rawFrame00Block2457.size=256 := beq_iff_eq.mp rawFrame00Block2457_size_checked
            have hh := of_decide_eq_true rawFrame00Block2458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2458[255]!).singletonWord<(rawFrame00Block2459[0]!).singletonWord
            have hs : rawFrame00Block2458.size=256 := beq_iff_eq.mp rawFrame00Block2458_size_checked
            have hh := of_decide_eq_true rawFrame00Block2459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2459[255]!).singletonWord<(rawFrame00Block2460[0]!).singletonWord
            have hs : rawFrame00Block2459.size=256 := beq_iff_eq.mp rawFrame00Block2459_size_checked
            have hh := of_decide_eq_true rawFrame00Block2460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2460[255]!).singletonWord<(rawFrame00Block2461[0]!).singletonWord
            have hs : rawFrame00Block2460.size=256 := beq_iff_eq.mp rawFrame00Block2460_size_checked
            have hh := of_decide_eq_true rawFrame00Block2461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2461[255]!).singletonWord<(rawFrame00Block2462[0]!).singletonWord
            have hs : rawFrame00Block2461.size=256 := beq_iff_eq.mp rawFrame00Block2461_size_checked
            have hh := of_decide_eq_true rawFrame00Block2462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2462[255]!).singletonWord<(rawFrame00Block2463[0]!).singletonWord
            have hs : rawFrame00Block2462.size=256 := beq_iff_eq.mp rawFrame00Block2462_size_checked
            have hh := of_decide_eq_true rawFrame00Block2463_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00076_checked
#print axioms RawPart00076_size
#print axioms RawPart00076_boundary

end TanukiP62.RawSyndromeCover.CertificateData

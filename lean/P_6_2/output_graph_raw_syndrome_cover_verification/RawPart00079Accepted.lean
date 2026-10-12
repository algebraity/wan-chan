import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00079Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part078Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00079_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00079Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2528=true
              exact rawFrame00Block2528_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2529=true
              exact rawFrame00Block2529_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2530=true
              exact rawFrame00Block2530_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2531=true
              exact rawFrame00Block2531_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2532=true
              exact rawFrame00Block2532_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2533=true
              exact rawFrame00Block2533_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2534=true
              exact rawFrame00Block2534_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2535=true
              exact rawFrame00Block2535_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2536=true
              exact rawFrame00Block2536_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2537=true
              exact rawFrame00Block2537_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2538=true
              exact rawFrame00Block2538_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2539=true
              exact rawFrame00Block2539_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2540=true
              exact rawFrame00Block2540_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2541=true
              exact rawFrame00Block2541_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2542=true
              exact rawFrame00Block2542_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2543=true
              exact rawFrame00Block2543_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2544=true
              exact rawFrame00Block2544_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2545=true
              exact rawFrame00Block2545_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2546=true
              exact rawFrame00Block2546_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2547=true
              exact rawFrame00Block2547_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2548=true
              exact rawFrame00Block2548_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2549=true
              exact rawFrame00Block2549_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2550=true
              exact rawFrame00Block2550_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2551=true
              exact rawFrame00Block2551_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2552=true
              exact rawFrame00Block2552_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2553=true
              exact rawFrame00Block2553_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2554=true
              exact rawFrame00Block2554_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2555=true
              exact rawFrame00Block2555_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2556=true
              exact rawFrame00Block2556_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2557=true
              exact rawFrame00Block2557_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2558=true
              exact rawFrame00Block2558_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2559=true
              exact rawFrame00Block2559_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00079Lookup b)=true
    rw [show rawPart00079Lookup b=#[] by simp only [rawPart00079Lookup,if_neg hc]]
    rfl

theorem RawPart00079_size (b : Nat) (hb : b<32) : (rawPart00079Lookup b).size=min 256 (1562275-256*(2528+b)) := by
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
              change rawFrame00Block2528.size=min 256 (1562275-256*(2528+0))
              have he : min 256 (1562275-256*(2528+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2528_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2529.size=min 256 (1562275-256*(2528+1))
              have he : min 256 (1562275-256*(2528+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2529_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2530.size=min 256 (1562275-256*(2528+2))
              have he : min 256 (1562275-256*(2528+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2530_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2531.size=min 256 (1562275-256*(2528+3))
              have he : min 256 (1562275-256*(2528+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2531_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2532.size=min 256 (1562275-256*(2528+4))
              have he : min 256 (1562275-256*(2528+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2532_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2533.size=min 256 (1562275-256*(2528+5))
              have he : min 256 (1562275-256*(2528+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2533_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2534.size=min 256 (1562275-256*(2528+6))
              have he : min 256 (1562275-256*(2528+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2534_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2535.size=min 256 (1562275-256*(2528+7))
              have he : min 256 (1562275-256*(2528+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2535_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2536.size=min 256 (1562275-256*(2528+8))
              have he : min 256 (1562275-256*(2528+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2536_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2537.size=min 256 (1562275-256*(2528+9))
              have he : min 256 (1562275-256*(2528+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2537_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2538.size=min 256 (1562275-256*(2528+10))
              have he : min 256 (1562275-256*(2528+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2538_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2539.size=min 256 (1562275-256*(2528+11))
              have he : min 256 (1562275-256*(2528+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2539_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2540.size=min 256 (1562275-256*(2528+12))
              have he : min 256 (1562275-256*(2528+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2540_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2541.size=min 256 (1562275-256*(2528+13))
              have he : min 256 (1562275-256*(2528+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2541_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2542.size=min 256 (1562275-256*(2528+14))
              have he : min 256 (1562275-256*(2528+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2542_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2543.size=min 256 (1562275-256*(2528+15))
              have he : min 256 (1562275-256*(2528+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2543_size_checked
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
              change rawFrame00Block2544.size=min 256 (1562275-256*(2528+16))
              have he : min 256 (1562275-256*(2528+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2544_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2545.size=min 256 (1562275-256*(2528+17))
              have he : min 256 (1562275-256*(2528+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2545_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2546.size=min 256 (1562275-256*(2528+18))
              have he : min 256 (1562275-256*(2528+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2546_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2547.size=min 256 (1562275-256*(2528+19))
              have he : min 256 (1562275-256*(2528+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2547_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2548.size=min 256 (1562275-256*(2528+20))
              have he : min 256 (1562275-256*(2528+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2548_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2549.size=min 256 (1562275-256*(2528+21))
              have he : min 256 (1562275-256*(2528+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2549_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2550.size=min 256 (1562275-256*(2528+22))
              have he : min 256 (1562275-256*(2528+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2550_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2551.size=min 256 (1562275-256*(2528+23))
              have he : min 256 (1562275-256*(2528+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2551_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2552.size=min 256 (1562275-256*(2528+24))
              have he : min 256 (1562275-256*(2528+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2552_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2553.size=min 256 (1562275-256*(2528+25))
              have he : min 256 (1562275-256*(2528+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2553_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2554.size=min 256 (1562275-256*(2528+26))
              have he : min 256 (1562275-256*(2528+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2554_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2555.size=min 256 (1562275-256*(2528+27))
              have he : min 256 (1562275-256*(2528+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2555_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2556.size=min 256 (1562275-256*(2528+28))
              have he : min 256 (1562275-256*(2528+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2556_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2557.size=min 256 (1562275-256*(2528+29))
              have he : min 256 (1562275-256*(2528+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2557_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2558.size=min 256 (1562275-256*(2528+30))
              have he : min 256 (1562275-256*(2528+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2558_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2559.size=min 256 (1562275-256*(2528+31))
              have he : min 256 (1562275-256*(2528+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2559_size_checked
  ·
    have he : 1562275≤256*(2528+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00079Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00079_boundary (b : Nat) (hb : b<32) (hpos : 0<2528+b) (hactive : 256*(2528+b)<1562275) :
    ((if b=0 then rawPart00079Previous else rawPart00079Lookup (b-1))[255]!).singletonWord <
      ((rawPart00079Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2527[255]!).singletonWord<(rawFrame00Block2528[0]!).singletonWord
            have hs : rawFrame00Block2527.size=256 := beq_iff_eq.mp rawFrame00Block2527_size_checked
            have hh := of_decide_eq_true rawFrame00Block2528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2528[255]!).singletonWord<(rawFrame00Block2529[0]!).singletonWord
            have hs : rawFrame00Block2528.size=256 := beq_iff_eq.mp rawFrame00Block2528_size_checked
            have hh := of_decide_eq_true rawFrame00Block2529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2529[255]!).singletonWord<(rawFrame00Block2530[0]!).singletonWord
            have hs : rawFrame00Block2529.size=256 := beq_iff_eq.mp rawFrame00Block2529_size_checked
            have hh := of_decide_eq_true rawFrame00Block2530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2530[255]!).singletonWord<(rawFrame00Block2531[0]!).singletonWord
            have hs : rawFrame00Block2530.size=256 := beq_iff_eq.mp rawFrame00Block2530_size_checked
            have hh := of_decide_eq_true rawFrame00Block2531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2531[255]!).singletonWord<(rawFrame00Block2532[0]!).singletonWord
            have hs : rawFrame00Block2531.size=256 := beq_iff_eq.mp rawFrame00Block2531_size_checked
            have hh := of_decide_eq_true rawFrame00Block2532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2532[255]!).singletonWord<(rawFrame00Block2533[0]!).singletonWord
            have hs : rawFrame00Block2532.size=256 := beq_iff_eq.mp rawFrame00Block2532_size_checked
            have hh := of_decide_eq_true rawFrame00Block2533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2533[255]!).singletonWord<(rawFrame00Block2534[0]!).singletonWord
            have hs : rawFrame00Block2533.size=256 := beq_iff_eq.mp rawFrame00Block2533_size_checked
            have hh := of_decide_eq_true rawFrame00Block2534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2534[255]!).singletonWord<(rawFrame00Block2535[0]!).singletonWord
            have hs : rawFrame00Block2534.size=256 := beq_iff_eq.mp rawFrame00Block2534_size_checked
            have hh := of_decide_eq_true rawFrame00Block2535_boundary_checked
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
            change (rawFrame00Block2535[255]!).singletonWord<(rawFrame00Block2536[0]!).singletonWord
            have hs : rawFrame00Block2535.size=256 := beq_iff_eq.mp rawFrame00Block2535_size_checked
            have hh := of_decide_eq_true rawFrame00Block2536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2536[255]!).singletonWord<(rawFrame00Block2537[0]!).singletonWord
            have hs : rawFrame00Block2536.size=256 := beq_iff_eq.mp rawFrame00Block2536_size_checked
            have hh := of_decide_eq_true rawFrame00Block2537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2537[255]!).singletonWord<(rawFrame00Block2538[0]!).singletonWord
            have hs : rawFrame00Block2537.size=256 := beq_iff_eq.mp rawFrame00Block2537_size_checked
            have hh := of_decide_eq_true rawFrame00Block2538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2538[255]!).singletonWord<(rawFrame00Block2539[0]!).singletonWord
            have hs : rawFrame00Block2538.size=256 := beq_iff_eq.mp rawFrame00Block2538_size_checked
            have hh := of_decide_eq_true rawFrame00Block2539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2539[255]!).singletonWord<(rawFrame00Block2540[0]!).singletonWord
            have hs : rawFrame00Block2539.size=256 := beq_iff_eq.mp rawFrame00Block2539_size_checked
            have hh := of_decide_eq_true rawFrame00Block2540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2540[255]!).singletonWord<(rawFrame00Block2541[0]!).singletonWord
            have hs : rawFrame00Block2540.size=256 := beq_iff_eq.mp rawFrame00Block2540_size_checked
            have hh := of_decide_eq_true rawFrame00Block2541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2541[255]!).singletonWord<(rawFrame00Block2542[0]!).singletonWord
            have hs : rawFrame00Block2541.size=256 := beq_iff_eq.mp rawFrame00Block2541_size_checked
            have hh := of_decide_eq_true rawFrame00Block2542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2542[255]!).singletonWord<(rawFrame00Block2543[0]!).singletonWord
            have hs : rawFrame00Block2542.size=256 := beq_iff_eq.mp rawFrame00Block2542_size_checked
            have hh := of_decide_eq_true rawFrame00Block2543_boundary_checked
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
            change (rawFrame00Block2543[255]!).singletonWord<(rawFrame00Block2544[0]!).singletonWord
            have hs : rawFrame00Block2543.size=256 := beq_iff_eq.mp rawFrame00Block2543_size_checked
            have hh := of_decide_eq_true rawFrame00Block2544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2544[255]!).singletonWord<(rawFrame00Block2545[0]!).singletonWord
            have hs : rawFrame00Block2544.size=256 := beq_iff_eq.mp rawFrame00Block2544_size_checked
            have hh := of_decide_eq_true rawFrame00Block2545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2545[255]!).singletonWord<(rawFrame00Block2546[0]!).singletonWord
            have hs : rawFrame00Block2545.size=256 := beq_iff_eq.mp rawFrame00Block2545_size_checked
            have hh := of_decide_eq_true rawFrame00Block2546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2546[255]!).singletonWord<(rawFrame00Block2547[0]!).singletonWord
            have hs : rawFrame00Block2546.size=256 := beq_iff_eq.mp rawFrame00Block2546_size_checked
            have hh := of_decide_eq_true rawFrame00Block2547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2547[255]!).singletonWord<(rawFrame00Block2548[0]!).singletonWord
            have hs : rawFrame00Block2547.size=256 := beq_iff_eq.mp rawFrame00Block2547_size_checked
            have hh := of_decide_eq_true rawFrame00Block2548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2548[255]!).singletonWord<(rawFrame00Block2549[0]!).singletonWord
            have hs : rawFrame00Block2548.size=256 := beq_iff_eq.mp rawFrame00Block2548_size_checked
            have hh := of_decide_eq_true rawFrame00Block2549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2549[255]!).singletonWord<(rawFrame00Block2550[0]!).singletonWord
            have hs : rawFrame00Block2549.size=256 := beq_iff_eq.mp rawFrame00Block2549_size_checked
            have hh := of_decide_eq_true rawFrame00Block2550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2550[255]!).singletonWord<(rawFrame00Block2551[0]!).singletonWord
            have hs : rawFrame00Block2550.size=256 := beq_iff_eq.mp rawFrame00Block2550_size_checked
            have hh := of_decide_eq_true rawFrame00Block2551_boundary_checked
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
            change (rawFrame00Block2551[255]!).singletonWord<(rawFrame00Block2552[0]!).singletonWord
            have hs : rawFrame00Block2551.size=256 := beq_iff_eq.mp rawFrame00Block2551_size_checked
            have hh := of_decide_eq_true rawFrame00Block2552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2552[255]!).singletonWord<(rawFrame00Block2553[0]!).singletonWord
            have hs : rawFrame00Block2552.size=256 := beq_iff_eq.mp rawFrame00Block2552_size_checked
            have hh := of_decide_eq_true rawFrame00Block2553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2553[255]!).singletonWord<(rawFrame00Block2554[0]!).singletonWord
            have hs : rawFrame00Block2553.size=256 := beq_iff_eq.mp rawFrame00Block2553_size_checked
            have hh := of_decide_eq_true rawFrame00Block2554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2554[255]!).singletonWord<(rawFrame00Block2555[0]!).singletonWord
            have hs : rawFrame00Block2554.size=256 := beq_iff_eq.mp rawFrame00Block2554_size_checked
            have hh := of_decide_eq_true rawFrame00Block2555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2555[255]!).singletonWord<(rawFrame00Block2556[0]!).singletonWord
            have hs : rawFrame00Block2555.size=256 := beq_iff_eq.mp rawFrame00Block2555_size_checked
            have hh := of_decide_eq_true rawFrame00Block2556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2556[255]!).singletonWord<(rawFrame00Block2557[0]!).singletonWord
            have hs : rawFrame00Block2556.size=256 := beq_iff_eq.mp rawFrame00Block2556_size_checked
            have hh := of_decide_eq_true rawFrame00Block2557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2557[255]!).singletonWord<(rawFrame00Block2558[0]!).singletonWord
            have hs : rawFrame00Block2557.size=256 := beq_iff_eq.mp rawFrame00Block2557_size_checked
            have hh := of_decide_eq_true rawFrame00Block2558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2558[255]!).singletonWord<(rawFrame00Block2559[0]!).singletonWord
            have hs : rawFrame00Block2558.size=256 := beq_iff_eq.mp rawFrame00Block2558_size_checked
            have hh := of_decide_eq_true rawFrame00Block2559_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00079_checked
#print axioms RawPart00079_size
#print axioms RawPart00079_boundary

end TanukiP62.RawSyndromeCover.CertificateData

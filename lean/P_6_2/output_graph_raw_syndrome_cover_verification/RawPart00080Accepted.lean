import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00080Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part079Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00080_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00080Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2560=true
              exact rawFrame00Block2560_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2561=true
              exact rawFrame00Block2561_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2562=true
              exact rawFrame00Block2562_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2563=true
              exact rawFrame00Block2563_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2564=true
              exact rawFrame00Block2564_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2565=true
              exact rawFrame00Block2565_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2566=true
              exact rawFrame00Block2566_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2567=true
              exact rawFrame00Block2567_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2568=true
              exact rawFrame00Block2568_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2569=true
              exact rawFrame00Block2569_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2570=true
              exact rawFrame00Block2570_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2571=true
              exact rawFrame00Block2571_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2572=true
              exact rawFrame00Block2572_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2573=true
              exact rawFrame00Block2573_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2574=true
              exact rawFrame00Block2574_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2575=true
              exact rawFrame00Block2575_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2576=true
              exact rawFrame00Block2576_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2577=true
              exact rawFrame00Block2577_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2578=true
              exact rawFrame00Block2578_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2579=true
              exact rawFrame00Block2579_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2580=true
              exact rawFrame00Block2580_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2581=true
              exact rawFrame00Block2581_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2582=true
              exact rawFrame00Block2582_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2583=true
              exact rawFrame00Block2583_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2584=true
              exact rawFrame00Block2584_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2585=true
              exact rawFrame00Block2585_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2586=true
              exact rawFrame00Block2586_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2587=true
              exact rawFrame00Block2587_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2588=true
              exact rawFrame00Block2588_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2589=true
              exact rawFrame00Block2589_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2590=true
              exact rawFrame00Block2590_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2591=true
              exact rawFrame00Block2591_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00080Lookup b)=true
    rw [show rawPart00080Lookup b=#[] by simp only [rawPart00080Lookup,if_neg hc]]
    rfl

theorem RawPart00080_size (b : Nat) (hb : b<32) : (rawPart00080Lookup b).size=min 256 (1562275-256*(2560+b)) := by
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
              change rawFrame00Block2560.size=min 256 (1562275-256*(2560+0))
              have he : min 256 (1562275-256*(2560+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2560_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2561.size=min 256 (1562275-256*(2560+1))
              have he : min 256 (1562275-256*(2560+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2561_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2562.size=min 256 (1562275-256*(2560+2))
              have he : min 256 (1562275-256*(2560+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2562_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2563.size=min 256 (1562275-256*(2560+3))
              have he : min 256 (1562275-256*(2560+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2563_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2564.size=min 256 (1562275-256*(2560+4))
              have he : min 256 (1562275-256*(2560+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2564_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2565.size=min 256 (1562275-256*(2560+5))
              have he : min 256 (1562275-256*(2560+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2565_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2566.size=min 256 (1562275-256*(2560+6))
              have he : min 256 (1562275-256*(2560+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2566_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2567.size=min 256 (1562275-256*(2560+7))
              have he : min 256 (1562275-256*(2560+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2567_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2568.size=min 256 (1562275-256*(2560+8))
              have he : min 256 (1562275-256*(2560+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2568_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2569.size=min 256 (1562275-256*(2560+9))
              have he : min 256 (1562275-256*(2560+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2569_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2570.size=min 256 (1562275-256*(2560+10))
              have he : min 256 (1562275-256*(2560+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2570_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2571.size=min 256 (1562275-256*(2560+11))
              have he : min 256 (1562275-256*(2560+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2571_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2572.size=min 256 (1562275-256*(2560+12))
              have he : min 256 (1562275-256*(2560+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2572_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2573.size=min 256 (1562275-256*(2560+13))
              have he : min 256 (1562275-256*(2560+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2573_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2574.size=min 256 (1562275-256*(2560+14))
              have he : min 256 (1562275-256*(2560+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2574_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2575.size=min 256 (1562275-256*(2560+15))
              have he : min 256 (1562275-256*(2560+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2575_size_checked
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
              change rawFrame00Block2576.size=min 256 (1562275-256*(2560+16))
              have he : min 256 (1562275-256*(2560+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2576_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2577.size=min 256 (1562275-256*(2560+17))
              have he : min 256 (1562275-256*(2560+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2577_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2578.size=min 256 (1562275-256*(2560+18))
              have he : min 256 (1562275-256*(2560+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2578_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2579.size=min 256 (1562275-256*(2560+19))
              have he : min 256 (1562275-256*(2560+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2579_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2580.size=min 256 (1562275-256*(2560+20))
              have he : min 256 (1562275-256*(2560+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2580_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2581.size=min 256 (1562275-256*(2560+21))
              have he : min 256 (1562275-256*(2560+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2581_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2582.size=min 256 (1562275-256*(2560+22))
              have he : min 256 (1562275-256*(2560+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2582_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2583.size=min 256 (1562275-256*(2560+23))
              have he : min 256 (1562275-256*(2560+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2583_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2584.size=min 256 (1562275-256*(2560+24))
              have he : min 256 (1562275-256*(2560+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2584_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2585.size=min 256 (1562275-256*(2560+25))
              have he : min 256 (1562275-256*(2560+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2585_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2586.size=min 256 (1562275-256*(2560+26))
              have he : min 256 (1562275-256*(2560+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2586_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2587.size=min 256 (1562275-256*(2560+27))
              have he : min 256 (1562275-256*(2560+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2587_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2588.size=min 256 (1562275-256*(2560+28))
              have he : min 256 (1562275-256*(2560+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2588_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2589.size=min 256 (1562275-256*(2560+29))
              have he : min 256 (1562275-256*(2560+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2589_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2590.size=min 256 (1562275-256*(2560+30))
              have he : min 256 (1562275-256*(2560+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2590_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2591.size=min 256 (1562275-256*(2560+31))
              have he : min 256 (1562275-256*(2560+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2591_size_checked
  ·
    have he : 1562275≤256*(2560+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00080Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00080_boundary (b : Nat) (hb : b<32) (hpos : 0<2560+b) (hactive : 256*(2560+b)<1562275) :
    ((if b=0 then rawPart00080Previous else rawPart00080Lookup (b-1))[255]!).singletonWord <
      ((rawPart00080Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2559[255]!).singletonWord<(rawFrame00Block2560[0]!).singletonWord
            have hs : rawFrame00Block2559.size=256 := beq_iff_eq.mp rawFrame00Block2559_size_checked
            have hh := of_decide_eq_true rawFrame00Block2560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2560[255]!).singletonWord<(rawFrame00Block2561[0]!).singletonWord
            have hs : rawFrame00Block2560.size=256 := beq_iff_eq.mp rawFrame00Block2560_size_checked
            have hh := of_decide_eq_true rawFrame00Block2561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2561[255]!).singletonWord<(rawFrame00Block2562[0]!).singletonWord
            have hs : rawFrame00Block2561.size=256 := beq_iff_eq.mp rawFrame00Block2561_size_checked
            have hh := of_decide_eq_true rawFrame00Block2562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2562[255]!).singletonWord<(rawFrame00Block2563[0]!).singletonWord
            have hs : rawFrame00Block2562.size=256 := beq_iff_eq.mp rawFrame00Block2562_size_checked
            have hh := of_decide_eq_true rawFrame00Block2563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2563[255]!).singletonWord<(rawFrame00Block2564[0]!).singletonWord
            have hs : rawFrame00Block2563.size=256 := beq_iff_eq.mp rawFrame00Block2563_size_checked
            have hh := of_decide_eq_true rawFrame00Block2564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2564[255]!).singletonWord<(rawFrame00Block2565[0]!).singletonWord
            have hs : rawFrame00Block2564.size=256 := beq_iff_eq.mp rawFrame00Block2564_size_checked
            have hh := of_decide_eq_true rawFrame00Block2565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2565[255]!).singletonWord<(rawFrame00Block2566[0]!).singletonWord
            have hs : rawFrame00Block2565.size=256 := beq_iff_eq.mp rawFrame00Block2565_size_checked
            have hh := of_decide_eq_true rawFrame00Block2566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2566[255]!).singletonWord<(rawFrame00Block2567[0]!).singletonWord
            have hs : rawFrame00Block2566.size=256 := beq_iff_eq.mp rawFrame00Block2566_size_checked
            have hh := of_decide_eq_true rawFrame00Block2567_boundary_checked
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
            change (rawFrame00Block2567[255]!).singletonWord<(rawFrame00Block2568[0]!).singletonWord
            have hs : rawFrame00Block2567.size=256 := beq_iff_eq.mp rawFrame00Block2567_size_checked
            have hh := of_decide_eq_true rawFrame00Block2568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2568[255]!).singletonWord<(rawFrame00Block2569[0]!).singletonWord
            have hs : rawFrame00Block2568.size=256 := beq_iff_eq.mp rawFrame00Block2568_size_checked
            have hh := of_decide_eq_true rawFrame00Block2569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2569[255]!).singletonWord<(rawFrame00Block2570[0]!).singletonWord
            have hs : rawFrame00Block2569.size=256 := beq_iff_eq.mp rawFrame00Block2569_size_checked
            have hh := of_decide_eq_true rawFrame00Block2570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2570[255]!).singletonWord<(rawFrame00Block2571[0]!).singletonWord
            have hs : rawFrame00Block2570.size=256 := beq_iff_eq.mp rawFrame00Block2570_size_checked
            have hh := of_decide_eq_true rawFrame00Block2571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2571[255]!).singletonWord<(rawFrame00Block2572[0]!).singletonWord
            have hs : rawFrame00Block2571.size=256 := beq_iff_eq.mp rawFrame00Block2571_size_checked
            have hh := of_decide_eq_true rawFrame00Block2572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2572[255]!).singletonWord<(rawFrame00Block2573[0]!).singletonWord
            have hs : rawFrame00Block2572.size=256 := beq_iff_eq.mp rawFrame00Block2572_size_checked
            have hh := of_decide_eq_true rawFrame00Block2573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2573[255]!).singletonWord<(rawFrame00Block2574[0]!).singletonWord
            have hs : rawFrame00Block2573.size=256 := beq_iff_eq.mp rawFrame00Block2573_size_checked
            have hh := of_decide_eq_true rawFrame00Block2574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2574[255]!).singletonWord<(rawFrame00Block2575[0]!).singletonWord
            have hs : rawFrame00Block2574.size=256 := beq_iff_eq.mp rawFrame00Block2574_size_checked
            have hh := of_decide_eq_true rawFrame00Block2575_boundary_checked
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
            change (rawFrame00Block2575[255]!).singletonWord<(rawFrame00Block2576[0]!).singletonWord
            have hs : rawFrame00Block2575.size=256 := beq_iff_eq.mp rawFrame00Block2575_size_checked
            have hh := of_decide_eq_true rawFrame00Block2576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2576[255]!).singletonWord<(rawFrame00Block2577[0]!).singletonWord
            have hs : rawFrame00Block2576.size=256 := beq_iff_eq.mp rawFrame00Block2576_size_checked
            have hh := of_decide_eq_true rawFrame00Block2577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2577[255]!).singletonWord<(rawFrame00Block2578[0]!).singletonWord
            have hs : rawFrame00Block2577.size=256 := beq_iff_eq.mp rawFrame00Block2577_size_checked
            have hh := of_decide_eq_true rawFrame00Block2578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2578[255]!).singletonWord<(rawFrame00Block2579[0]!).singletonWord
            have hs : rawFrame00Block2578.size=256 := beq_iff_eq.mp rawFrame00Block2578_size_checked
            have hh := of_decide_eq_true rawFrame00Block2579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2579[255]!).singletonWord<(rawFrame00Block2580[0]!).singletonWord
            have hs : rawFrame00Block2579.size=256 := beq_iff_eq.mp rawFrame00Block2579_size_checked
            have hh := of_decide_eq_true rawFrame00Block2580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2580[255]!).singletonWord<(rawFrame00Block2581[0]!).singletonWord
            have hs : rawFrame00Block2580.size=256 := beq_iff_eq.mp rawFrame00Block2580_size_checked
            have hh := of_decide_eq_true rawFrame00Block2581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2581[255]!).singletonWord<(rawFrame00Block2582[0]!).singletonWord
            have hs : rawFrame00Block2581.size=256 := beq_iff_eq.mp rawFrame00Block2581_size_checked
            have hh := of_decide_eq_true rawFrame00Block2582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2582[255]!).singletonWord<(rawFrame00Block2583[0]!).singletonWord
            have hs : rawFrame00Block2582.size=256 := beq_iff_eq.mp rawFrame00Block2582_size_checked
            have hh := of_decide_eq_true rawFrame00Block2583_boundary_checked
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
            change (rawFrame00Block2583[255]!).singletonWord<(rawFrame00Block2584[0]!).singletonWord
            have hs : rawFrame00Block2583.size=256 := beq_iff_eq.mp rawFrame00Block2583_size_checked
            have hh := of_decide_eq_true rawFrame00Block2584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2584[255]!).singletonWord<(rawFrame00Block2585[0]!).singletonWord
            have hs : rawFrame00Block2584.size=256 := beq_iff_eq.mp rawFrame00Block2584_size_checked
            have hh := of_decide_eq_true rawFrame00Block2585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2585[255]!).singletonWord<(rawFrame00Block2586[0]!).singletonWord
            have hs : rawFrame00Block2585.size=256 := beq_iff_eq.mp rawFrame00Block2585_size_checked
            have hh := of_decide_eq_true rawFrame00Block2586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2586[255]!).singletonWord<(rawFrame00Block2587[0]!).singletonWord
            have hs : rawFrame00Block2586.size=256 := beq_iff_eq.mp rawFrame00Block2586_size_checked
            have hh := of_decide_eq_true rawFrame00Block2587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2587[255]!).singletonWord<(rawFrame00Block2588[0]!).singletonWord
            have hs : rawFrame00Block2587.size=256 := beq_iff_eq.mp rawFrame00Block2587_size_checked
            have hh := of_decide_eq_true rawFrame00Block2588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2588[255]!).singletonWord<(rawFrame00Block2589[0]!).singletonWord
            have hs : rawFrame00Block2588.size=256 := beq_iff_eq.mp rawFrame00Block2588_size_checked
            have hh := of_decide_eq_true rawFrame00Block2589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2589[255]!).singletonWord<(rawFrame00Block2590[0]!).singletonWord
            have hs : rawFrame00Block2589.size=256 := beq_iff_eq.mp rawFrame00Block2589_size_checked
            have hh := of_decide_eq_true rawFrame00Block2590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2590[255]!).singletonWord<(rawFrame00Block2591[0]!).singletonWord
            have hs : rawFrame00Block2590.size=256 := beq_iff_eq.mp rawFrame00Block2590_size_checked
            have hh := of_decide_eq_true rawFrame00Block2591_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00080_checked
#print axioms RawPart00080_size
#print axioms RawPart00080_boundary

end TanukiP62.RawSyndromeCover.CertificateData

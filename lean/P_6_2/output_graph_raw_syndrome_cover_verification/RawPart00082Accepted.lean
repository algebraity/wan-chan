import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00082Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00082_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00082Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2624=true
              exact rawFrame00Block2624_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2625=true
              exact rawFrame00Block2625_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2626=true
              exact rawFrame00Block2626_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2627=true
              exact rawFrame00Block2627_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2628=true
              exact rawFrame00Block2628_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2629=true
              exact rawFrame00Block2629_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2630=true
              exact rawFrame00Block2630_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2631=true
              exact rawFrame00Block2631_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2632=true
              exact rawFrame00Block2632_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2633=true
              exact rawFrame00Block2633_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2634=true
              exact rawFrame00Block2634_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2635=true
              exact rawFrame00Block2635_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2636=true
              exact rawFrame00Block2636_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2637=true
              exact rawFrame00Block2637_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2638=true
              exact rawFrame00Block2638_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2639=true
              exact rawFrame00Block2639_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2640=true
              exact rawFrame00Block2640_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2641=true
              exact rawFrame00Block2641_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2642=true
              exact rawFrame00Block2642_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2643=true
              exact rawFrame00Block2643_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2644=true
              exact rawFrame00Block2644_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2645=true
              exact rawFrame00Block2645_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2646=true
              exact rawFrame00Block2646_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2647=true
              exact rawFrame00Block2647_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2648=true
              exact rawFrame00Block2648_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2649=true
              exact rawFrame00Block2649_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2650=true
              exact rawFrame00Block2650_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2651=true
              exact rawFrame00Block2651_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2652=true
              exact rawFrame00Block2652_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2653=true
              exact rawFrame00Block2653_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2654=true
              exact rawFrame00Block2654_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2655=true
              exact rawFrame00Block2655_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00082Lookup b)=true
    rw [show rawPart00082Lookup b=#[] by simp only [rawPart00082Lookup,if_neg hc]]
    rfl

theorem RawPart00082_size (b : Nat) (hb : b<32) : (rawPart00082Lookup b).size=min 256 (1562275-256*(2624+b)) := by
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
              change rawFrame00Block2624.size=min 256 (1562275-256*(2624+0))
              have he : min 256 (1562275-256*(2624+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2624_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2625.size=min 256 (1562275-256*(2624+1))
              have he : min 256 (1562275-256*(2624+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2625_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2626.size=min 256 (1562275-256*(2624+2))
              have he : min 256 (1562275-256*(2624+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2626_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2627.size=min 256 (1562275-256*(2624+3))
              have he : min 256 (1562275-256*(2624+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2627_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2628.size=min 256 (1562275-256*(2624+4))
              have he : min 256 (1562275-256*(2624+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2628_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2629.size=min 256 (1562275-256*(2624+5))
              have he : min 256 (1562275-256*(2624+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2629_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2630.size=min 256 (1562275-256*(2624+6))
              have he : min 256 (1562275-256*(2624+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2630_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2631.size=min 256 (1562275-256*(2624+7))
              have he : min 256 (1562275-256*(2624+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2631_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2632.size=min 256 (1562275-256*(2624+8))
              have he : min 256 (1562275-256*(2624+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2632_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2633.size=min 256 (1562275-256*(2624+9))
              have he : min 256 (1562275-256*(2624+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2633_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2634.size=min 256 (1562275-256*(2624+10))
              have he : min 256 (1562275-256*(2624+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2634_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2635.size=min 256 (1562275-256*(2624+11))
              have he : min 256 (1562275-256*(2624+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2635_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2636.size=min 256 (1562275-256*(2624+12))
              have he : min 256 (1562275-256*(2624+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2636_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2637.size=min 256 (1562275-256*(2624+13))
              have he : min 256 (1562275-256*(2624+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2637_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2638.size=min 256 (1562275-256*(2624+14))
              have he : min 256 (1562275-256*(2624+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2638_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2639.size=min 256 (1562275-256*(2624+15))
              have he : min 256 (1562275-256*(2624+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2639_size_checked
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
              change rawFrame00Block2640.size=min 256 (1562275-256*(2624+16))
              have he : min 256 (1562275-256*(2624+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2640_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2641.size=min 256 (1562275-256*(2624+17))
              have he : min 256 (1562275-256*(2624+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2641_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2642.size=min 256 (1562275-256*(2624+18))
              have he : min 256 (1562275-256*(2624+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2642_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2643.size=min 256 (1562275-256*(2624+19))
              have he : min 256 (1562275-256*(2624+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2643_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2644.size=min 256 (1562275-256*(2624+20))
              have he : min 256 (1562275-256*(2624+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2644_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2645.size=min 256 (1562275-256*(2624+21))
              have he : min 256 (1562275-256*(2624+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2645_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2646.size=min 256 (1562275-256*(2624+22))
              have he : min 256 (1562275-256*(2624+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2646_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2647.size=min 256 (1562275-256*(2624+23))
              have he : min 256 (1562275-256*(2624+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2647_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2648.size=min 256 (1562275-256*(2624+24))
              have he : min 256 (1562275-256*(2624+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2648_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2649.size=min 256 (1562275-256*(2624+25))
              have he : min 256 (1562275-256*(2624+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2649_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2650.size=min 256 (1562275-256*(2624+26))
              have he : min 256 (1562275-256*(2624+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2650_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2651.size=min 256 (1562275-256*(2624+27))
              have he : min 256 (1562275-256*(2624+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2651_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2652.size=min 256 (1562275-256*(2624+28))
              have he : min 256 (1562275-256*(2624+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2652_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2653.size=min 256 (1562275-256*(2624+29))
              have he : min 256 (1562275-256*(2624+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2653_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2654.size=min 256 (1562275-256*(2624+30))
              have he : min 256 (1562275-256*(2624+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2654_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2655.size=min 256 (1562275-256*(2624+31))
              have he : min 256 (1562275-256*(2624+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2655_size_checked
  ·
    have he : 1562275≤256*(2624+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00082Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00082_boundary (b : Nat) (hb : b<32) (hpos : 0<2624+b) (hactive : 256*(2624+b)<1562275) :
    ((if b=0 then rawPart00082Previous else rawPart00082Lookup (b-1))[255]!).singletonWord <
      ((rawPart00082Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2623[255]!).singletonWord<(rawFrame00Block2624[0]!).singletonWord
            have hs : rawFrame00Block2623.size=256 := beq_iff_eq.mp rawFrame00Block2623_size_checked
            have hh := of_decide_eq_true rawFrame00Block2624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2624[255]!).singletonWord<(rawFrame00Block2625[0]!).singletonWord
            have hs : rawFrame00Block2624.size=256 := beq_iff_eq.mp rawFrame00Block2624_size_checked
            have hh := of_decide_eq_true rawFrame00Block2625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2625[255]!).singletonWord<(rawFrame00Block2626[0]!).singletonWord
            have hs : rawFrame00Block2625.size=256 := beq_iff_eq.mp rawFrame00Block2625_size_checked
            have hh := of_decide_eq_true rawFrame00Block2626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2626[255]!).singletonWord<(rawFrame00Block2627[0]!).singletonWord
            have hs : rawFrame00Block2626.size=256 := beq_iff_eq.mp rawFrame00Block2626_size_checked
            have hh := of_decide_eq_true rawFrame00Block2627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2627[255]!).singletonWord<(rawFrame00Block2628[0]!).singletonWord
            have hs : rawFrame00Block2627.size=256 := beq_iff_eq.mp rawFrame00Block2627_size_checked
            have hh := of_decide_eq_true rawFrame00Block2628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2628[255]!).singletonWord<(rawFrame00Block2629[0]!).singletonWord
            have hs : rawFrame00Block2628.size=256 := beq_iff_eq.mp rawFrame00Block2628_size_checked
            have hh := of_decide_eq_true rawFrame00Block2629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2629[255]!).singletonWord<(rawFrame00Block2630[0]!).singletonWord
            have hs : rawFrame00Block2629.size=256 := beq_iff_eq.mp rawFrame00Block2629_size_checked
            have hh := of_decide_eq_true rawFrame00Block2630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2630[255]!).singletonWord<(rawFrame00Block2631[0]!).singletonWord
            have hs : rawFrame00Block2630.size=256 := beq_iff_eq.mp rawFrame00Block2630_size_checked
            have hh := of_decide_eq_true rawFrame00Block2631_boundary_checked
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
            change (rawFrame00Block2631[255]!).singletonWord<(rawFrame00Block2632[0]!).singletonWord
            have hs : rawFrame00Block2631.size=256 := beq_iff_eq.mp rawFrame00Block2631_size_checked
            have hh := of_decide_eq_true rawFrame00Block2632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2632[255]!).singletonWord<(rawFrame00Block2633[0]!).singletonWord
            have hs : rawFrame00Block2632.size=256 := beq_iff_eq.mp rawFrame00Block2632_size_checked
            have hh := of_decide_eq_true rawFrame00Block2633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2633[255]!).singletonWord<(rawFrame00Block2634[0]!).singletonWord
            have hs : rawFrame00Block2633.size=256 := beq_iff_eq.mp rawFrame00Block2633_size_checked
            have hh := of_decide_eq_true rawFrame00Block2634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2634[255]!).singletonWord<(rawFrame00Block2635[0]!).singletonWord
            have hs : rawFrame00Block2634.size=256 := beq_iff_eq.mp rawFrame00Block2634_size_checked
            have hh := of_decide_eq_true rawFrame00Block2635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2635[255]!).singletonWord<(rawFrame00Block2636[0]!).singletonWord
            have hs : rawFrame00Block2635.size=256 := beq_iff_eq.mp rawFrame00Block2635_size_checked
            have hh := of_decide_eq_true rawFrame00Block2636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2636[255]!).singletonWord<(rawFrame00Block2637[0]!).singletonWord
            have hs : rawFrame00Block2636.size=256 := beq_iff_eq.mp rawFrame00Block2636_size_checked
            have hh := of_decide_eq_true rawFrame00Block2637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2637[255]!).singletonWord<(rawFrame00Block2638[0]!).singletonWord
            have hs : rawFrame00Block2637.size=256 := beq_iff_eq.mp rawFrame00Block2637_size_checked
            have hh := of_decide_eq_true rawFrame00Block2638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2638[255]!).singletonWord<(rawFrame00Block2639[0]!).singletonWord
            have hs : rawFrame00Block2638.size=256 := beq_iff_eq.mp rawFrame00Block2638_size_checked
            have hh := of_decide_eq_true rawFrame00Block2639_boundary_checked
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
            change (rawFrame00Block2639[255]!).singletonWord<(rawFrame00Block2640[0]!).singletonWord
            have hs : rawFrame00Block2639.size=256 := beq_iff_eq.mp rawFrame00Block2639_size_checked
            have hh := of_decide_eq_true rawFrame00Block2640_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2640[255]!).singletonWord<(rawFrame00Block2641[0]!).singletonWord
            have hs : rawFrame00Block2640.size=256 := beq_iff_eq.mp rawFrame00Block2640_size_checked
            have hh := of_decide_eq_true rawFrame00Block2641_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2641[255]!).singletonWord<(rawFrame00Block2642[0]!).singletonWord
            have hs : rawFrame00Block2641.size=256 := beq_iff_eq.mp rawFrame00Block2641_size_checked
            have hh := of_decide_eq_true rawFrame00Block2642_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2642[255]!).singletonWord<(rawFrame00Block2643[0]!).singletonWord
            have hs : rawFrame00Block2642.size=256 := beq_iff_eq.mp rawFrame00Block2642_size_checked
            have hh := of_decide_eq_true rawFrame00Block2643_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2643[255]!).singletonWord<(rawFrame00Block2644[0]!).singletonWord
            have hs : rawFrame00Block2643.size=256 := beq_iff_eq.mp rawFrame00Block2643_size_checked
            have hh := of_decide_eq_true rawFrame00Block2644_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2644[255]!).singletonWord<(rawFrame00Block2645[0]!).singletonWord
            have hs : rawFrame00Block2644.size=256 := beq_iff_eq.mp rawFrame00Block2644_size_checked
            have hh := of_decide_eq_true rawFrame00Block2645_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2645[255]!).singletonWord<(rawFrame00Block2646[0]!).singletonWord
            have hs : rawFrame00Block2645.size=256 := beq_iff_eq.mp rawFrame00Block2645_size_checked
            have hh := of_decide_eq_true rawFrame00Block2646_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2646[255]!).singletonWord<(rawFrame00Block2647[0]!).singletonWord
            have hs : rawFrame00Block2646.size=256 := beq_iff_eq.mp rawFrame00Block2646_size_checked
            have hh := of_decide_eq_true rawFrame00Block2647_boundary_checked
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
            change (rawFrame00Block2647[255]!).singletonWord<(rawFrame00Block2648[0]!).singletonWord
            have hs : rawFrame00Block2647.size=256 := beq_iff_eq.mp rawFrame00Block2647_size_checked
            have hh := of_decide_eq_true rawFrame00Block2648_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2648[255]!).singletonWord<(rawFrame00Block2649[0]!).singletonWord
            have hs : rawFrame00Block2648.size=256 := beq_iff_eq.mp rawFrame00Block2648_size_checked
            have hh := of_decide_eq_true rawFrame00Block2649_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2649[255]!).singletonWord<(rawFrame00Block2650[0]!).singletonWord
            have hs : rawFrame00Block2649.size=256 := beq_iff_eq.mp rawFrame00Block2649_size_checked
            have hh := of_decide_eq_true rawFrame00Block2650_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2650[255]!).singletonWord<(rawFrame00Block2651[0]!).singletonWord
            have hs : rawFrame00Block2650.size=256 := beq_iff_eq.mp rawFrame00Block2650_size_checked
            have hh := of_decide_eq_true rawFrame00Block2651_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2651[255]!).singletonWord<(rawFrame00Block2652[0]!).singletonWord
            have hs : rawFrame00Block2651.size=256 := beq_iff_eq.mp rawFrame00Block2651_size_checked
            have hh := of_decide_eq_true rawFrame00Block2652_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2652[255]!).singletonWord<(rawFrame00Block2653[0]!).singletonWord
            have hs : rawFrame00Block2652.size=256 := beq_iff_eq.mp rawFrame00Block2652_size_checked
            have hh := of_decide_eq_true rawFrame00Block2653_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2653[255]!).singletonWord<(rawFrame00Block2654[0]!).singletonWord
            have hs : rawFrame00Block2653.size=256 := beq_iff_eq.mp rawFrame00Block2653_size_checked
            have hh := of_decide_eq_true rawFrame00Block2654_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2654[255]!).singletonWord<(rawFrame00Block2655[0]!).singletonWord
            have hs : rawFrame00Block2654.size=256 := beq_iff_eq.mp rawFrame00Block2654_size_checked
            have hh := of_decide_eq_true rawFrame00Block2655_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00082_checked
#print axioms RawPart00082_size
#print axioms RawPart00082_boundary

end TanukiP62.RawSyndromeCover.CertificateData

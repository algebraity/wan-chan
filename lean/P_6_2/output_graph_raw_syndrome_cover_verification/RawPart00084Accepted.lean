import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00084Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part084Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00084_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00084Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2688=true
              exact rawFrame00Block2688_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2689=true
              exact rawFrame00Block2689_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2690=true
              exact rawFrame00Block2690_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2691=true
              exact rawFrame00Block2691_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2692=true
              exact rawFrame00Block2692_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2693=true
              exact rawFrame00Block2693_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2694=true
              exact rawFrame00Block2694_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2695=true
              exact rawFrame00Block2695_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2696=true
              exact rawFrame00Block2696_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2697=true
              exact rawFrame00Block2697_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2698=true
              exact rawFrame00Block2698_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2699=true
              exact rawFrame00Block2699_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2700=true
              exact rawFrame00Block2700_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2701=true
              exact rawFrame00Block2701_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2702=true
              exact rawFrame00Block2702_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2703=true
              exact rawFrame00Block2703_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2704=true
              exact rawFrame00Block2704_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2705=true
              exact rawFrame00Block2705_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2706=true
              exact rawFrame00Block2706_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2707=true
              exact rawFrame00Block2707_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2708=true
              exact rawFrame00Block2708_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2709=true
              exact rawFrame00Block2709_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2710=true
              exact rawFrame00Block2710_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2711=true
              exact rawFrame00Block2711_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2712=true
              exact rawFrame00Block2712_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2713=true
              exact rawFrame00Block2713_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2714=true
              exact rawFrame00Block2714_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2715=true
              exact rawFrame00Block2715_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2716=true
              exact rawFrame00Block2716_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2717=true
              exact rawFrame00Block2717_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2718=true
              exact rawFrame00Block2718_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2719=true
              exact rawFrame00Block2719_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00084Lookup b)=true
    rw [show rawPart00084Lookup b=#[] by simp only [rawPart00084Lookup,if_neg hc]]
    rfl

theorem RawPart00084_size (b : Nat) (hb : b<32) : (rawPart00084Lookup b).size=min 256 (1562275-256*(2688+b)) := by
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
              change rawFrame00Block2688.size=min 256 (1562275-256*(2688+0))
              have he : min 256 (1562275-256*(2688+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2688_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2689.size=min 256 (1562275-256*(2688+1))
              have he : min 256 (1562275-256*(2688+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2689_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2690.size=min 256 (1562275-256*(2688+2))
              have he : min 256 (1562275-256*(2688+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2690_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2691.size=min 256 (1562275-256*(2688+3))
              have he : min 256 (1562275-256*(2688+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2691_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2692.size=min 256 (1562275-256*(2688+4))
              have he : min 256 (1562275-256*(2688+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2692_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2693.size=min 256 (1562275-256*(2688+5))
              have he : min 256 (1562275-256*(2688+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2693_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2694.size=min 256 (1562275-256*(2688+6))
              have he : min 256 (1562275-256*(2688+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2694_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2695.size=min 256 (1562275-256*(2688+7))
              have he : min 256 (1562275-256*(2688+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2695_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2696.size=min 256 (1562275-256*(2688+8))
              have he : min 256 (1562275-256*(2688+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2696_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2697.size=min 256 (1562275-256*(2688+9))
              have he : min 256 (1562275-256*(2688+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2697_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2698.size=min 256 (1562275-256*(2688+10))
              have he : min 256 (1562275-256*(2688+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2698_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2699.size=min 256 (1562275-256*(2688+11))
              have he : min 256 (1562275-256*(2688+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2699_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2700.size=min 256 (1562275-256*(2688+12))
              have he : min 256 (1562275-256*(2688+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2700_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2701.size=min 256 (1562275-256*(2688+13))
              have he : min 256 (1562275-256*(2688+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2701_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2702.size=min 256 (1562275-256*(2688+14))
              have he : min 256 (1562275-256*(2688+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2702_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2703.size=min 256 (1562275-256*(2688+15))
              have he : min 256 (1562275-256*(2688+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2703_size_checked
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
              change rawFrame00Block2704.size=min 256 (1562275-256*(2688+16))
              have he : min 256 (1562275-256*(2688+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2704_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2705.size=min 256 (1562275-256*(2688+17))
              have he : min 256 (1562275-256*(2688+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2705_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2706.size=min 256 (1562275-256*(2688+18))
              have he : min 256 (1562275-256*(2688+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2706_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2707.size=min 256 (1562275-256*(2688+19))
              have he : min 256 (1562275-256*(2688+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2707_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2708.size=min 256 (1562275-256*(2688+20))
              have he : min 256 (1562275-256*(2688+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2708_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2709.size=min 256 (1562275-256*(2688+21))
              have he : min 256 (1562275-256*(2688+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2709_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2710.size=min 256 (1562275-256*(2688+22))
              have he : min 256 (1562275-256*(2688+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2710_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2711.size=min 256 (1562275-256*(2688+23))
              have he : min 256 (1562275-256*(2688+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2711_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2712.size=min 256 (1562275-256*(2688+24))
              have he : min 256 (1562275-256*(2688+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2712_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2713.size=min 256 (1562275-256*(2688+25))
              have he : min 256 (1562275-256*(2688+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2713_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2714.size=min 256 (1562275-256*(2688+26))
              have he : min 256 (1562275-256*(2688+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2714_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2715.size=min 256 (1562275-256*(2688+27))
              have he : min 256 (1562275-256*(2688+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2715_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2716.size=min 256 (1562275-256*(2688+28))
              have he : min 256 (1562275-256*(2688+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2716_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2717.size=min 256 (1562275-256*(2688+29))
              have he : min 256 (1562275-256*(2688+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2717_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2718.size=min 256 (1562275-256*(2688+30))
              have he : min 256 (1562275-256*(2688+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2718_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2719.size=min 256 (1562275-256*(2688+31))
              have he : min 256 (1562275-256*(2688+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2719_size_checked
  ·
    have he : 1562275≤256*(2688+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00084Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00084_boundary (b : Nat) (hb : b<32) (hpos : 0<2688+b) (hactive : 256*(2688+b)<1562275) :
    ((if b=0 then rawPart00084Previous else rawPart00084Lookup (b-1))[255]!).singletonWord <
      ((rawPart00084Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2687[255]!).singletonWord<(rawFrame00Block2688[0]!).singletonWord
            have hs : rawFrame00Block2687.size=256 := beq_iff_eq.mp rawFrame00Block2687_size_checked
            have hh := of_decide_eq_true rawFrame00Block2688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2688[255]!).singletonWord<(rawFrame00Block2689[0]!).singletonWord
            have hs : rawFrame00Block2688.size=256 := beq_iff_eq.mp rawFrame00Block2688_size_checked
            have hh := of_decide_eq_true rawFrame00Block2689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2689[255]!).singletonWord<(rawFrame00Block2690[0]!).singletonWord
            have hs : rawFrame00Block2689.size=256 := beq_iff_eq.mp rawFrame00Block2689_size_checked
            have hh := of_decide_eq_true rawFrame00Block2690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2690[255]!).singletonWord<(rawFrame00Block2691[0]!).singletonWord
            have hs : rawFrame00Block2690.size=256 := beq_iff_eq.mp rawFrame00Block2690_size_checked
            have hh := of_decide_eq_true rawFrame00Block2691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2691[255]!).singletonWord<(rawFrame00Block2692[0]!).singletonWord
            have hs : rawFrame00Block2691.size=256 := beq_iff_eq.mp rawFrame00Block2691_size_checked
            have hh := of_decide_eq_true rawFrame00Block2692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2692[255]!).singletonWord<(rawFrame00Block2693[0]!).singletonWord
            have hs : rawFrame00Block2692.size=256 := beq_iff_eq.mp rawFrame00Block2692_size_checked
            have hh := of_decide_eq_true rawFrame00Block2693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2693[255]!).singletonWord<(rawFrame00Block2694[0]!).singletonWord
            have hs : rawFrame00Block2693.size=256 := beq_iff_eq.mp rawFrame00Block2693_size_checked
            have hh := of_decide_eq_true rawFrame00Block2694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2694[255]!).singletonWord<(rawFrame00Block2695[0]!).singletonWord
            have hs : rawFrame00Block2694.size=256 := beq_iff_eq.mp rawFrame00Block2694_size_checked
            have hh := of_decide_eq_true rawFrame00Block2695_boundary_checked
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
            change (rawFrame00Block2695[255]!).singletonWord<(rawFrame00Block2696[0]!).singletonWord
            have hs : rawFrame00Block2695.size=256 := beq_iff_eq.mp rawFrame00Block2695_size_checked
            have hh := of_decide_eq_true rawFrame00Block2696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2696[255]!).singletonWord<(rawFrame00Block2697[0]!).singletonWord
            have hs : rawFrame00Block2696.size=256 := beq_iff_eq.mp rawFrame00Block2696_size_checked
            have hh := of_decide_eq_true rawFrame00Block2697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2697[255]!).singletonWord<(rawFrame00Block2698[0]!).singletonWord
            have hs : rawFrame00Block2697.size=256 := beq_iff_eq.mp rawFrame00Block2697_size_checked
            have hh := of_decide_eq_true rawFrame00Block2698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2698[255]!).singletonWord<(rawFrame00Block2699[0]!).singletonWord
            have hs : rawFrame00Block2698.size=256 := beq_iff_eq.mp rawFrame00Block2698_size_checked
            have hh := of_decide_eq_true rawFrame00Block2699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2699[255]!).singletonWord<(rawFrame00Block2700[0]!).singletonWord
            have hs : rawFrame00Block2699.size=256 := beq_iff_eq.mp rawFrame00Block2699_size_checked
            have hh := of_decide_eq_true rawFrame00Block2700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2700[255]!).singletonWord<(rawFrame00Block2701[0]!).singletonWord
            have hs : rawFrame00Block2700.size=256 := beq_iff_eq.mp rawFrame00Block2700_size_checked
            have hh := of_decide_eq_true rawFrame00Block2701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2701[255]!).singletonWord<(rawFrame00Block2702[0]!).singletonWord
            have hs : rawFrame00Block2701.size=256 := beq_iff_eq.mp rawFrame00Block2701_size_checked
            have hh := of_decide_eq_true rawFrame00Block2702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2702[255]!).singletonWord<(rawFrame00Block2703[0]!).singletonWord
            have hs : rawFrame00Block2702.size=256 := beq_iff_eq.mp rawFrame00Block2702_size_checked
            have hh := of_decide_eq_true rawFrame00Block2703_boundary_checked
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
            change (rawFrame00Block2703[255]!).singletonWord<(rawFrame00Block2704[0]!).singletonWord
            have hs : rawFrame00Block2703.size=256 := beq_iff_eq.mp rawFrame00Block2703_size_checked
            have hh := of_decide_eq_true rawFrame00Block2704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2704[255]!).singletonWord<(rawFrame00Block2705[0]!).singletonWord
            have hs : rawFrame00Block2704.size=256 := beq_iff_eq.mp rawFrame00Block2704_size_checked
            have hh := of_decide_eq_true rawFrame00Block2705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2705[255]!).singletonWord<(rawFrame00Block2706[0]!).singletonWord
            have hs : rawFrame00Block2705.size=256 := beq_iff_eq.mp rawFrame00Block2705_size_checked
            have hh := of_decide_eq_true rawFrame00Block2706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2706[255]!).singletonWord<(rawFrame00Block2707[0]!).singletonWord
            have hs : rawFrame00Block2706.size=256 := beq_iff_eq.mp rawFrame00Block2706_size_checked
            have hh := of_decide_eq_true rawFrame00Block2707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2707[255]!).singletonWord<(rawFrame00Block2708[0]!).singletonWord
            have hs : rawFrame00Block2707.size=256 := beq_iff_eq.mp rawFrame00Block2707_size_checked
            have hh := of_decide_eq_true rawFrame00Block2708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2708[255]!).singletonWord<(rawFrame00Block2709[0]!).singletonWord
            have hs : rawFrame00Block2708.size=256 := beq_iff_eq.mp rawFrame00Block2708_size_checked
            have hh := of_decide_eq_true rawFrame00Block2709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2709[255]!).singletonWord<(rawFrame00Block2710[0]!).singletonWord
            have hs : rawFrame00Block2709.size=256 := beq_iff_eq.mp rawFrame00Block2709_size_checked
            have hh := of_decide_eq_true rawFrame00Block2710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2710[255]!).singletonWord<(rawFrame00Block2711[0]!).singletonWord
            have hs : rawFrame00Block2710.size=256 := beq_iff_eq.mp rawFrame00Block2710_size_checked
            have hh := of_decide_eq_true rawFrame00Block2711_boundary_checked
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
            change (rawFrame00Block2711[255]!).singletonWord<(rawFrame00Block2712[0]!).singletonWord
            have hs : rawFrame00Block2711.size=256 := beq_iff_eq.mp rawFrame00Block2711_size_checked
            have hh := of_decide_eq_true rawFrame00Block2712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2712[255]!).singletonWord<(rawFrame00Block2713[0]!).singletonWord
            have hs : rawFrame00Block2712.size=256 := beq_iff_eq.mp rawFrame00Block2712_size_checked
            have hh := of_decide_eq_true rawFrame00Block2713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2713[255]!).singletonWord<(rawFrame00Block2714[0]!).singletonWord
            have hs : rawFrame00Block2713.size=256 := beq_iff_eq.mp rawFrame00Block2713_size_checked
            have hh := of_decide_eq_true rawFrame00Block2714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2714[255]!).singletonWord<(rawFrame00Block2715[0]!).singletonWord
            have hs : rawFrame00Block2714.size=256 := beq_iff_eq.mp rawFrame00Block2714_size_checked
            have hh := of_decide_eq_true rawFrame00Block2715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2715[255]!).singletonWord<(rawFrame00Block2716[0]!).singletonWord
            have hs : rawFrame00Block2715.size=256 := beq_iff_eq.mp rawFrame00Block2715_size_checked
            have hh := of_decide_eq_true rawFrame00Block2716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2716[255]!).singletonWord<(rawFrame00Block2717[0]!).singletonWord
            have hs : rawFrame00Block2716.size=256 := beq_iff_eq.mp rawFrame00Block2716_size_checked
            have hh := of_decide_eq_true rawFrame00Block2717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2717[255]!).singletonWord<(rawFrame00Block2718[0]!).singletonWord
            have hs : rawFrame00Block2717.size=256 := beq_iff_eq.mp rawFrame00Block2717_size_checked
            have hh := of_decide_eq_true rawFrame00Block2718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2718[255]!).singletonWord<(rawFrame00Block2719[0]!).singletonWord
            have hs : rawFrame00Block2718.size=256 := beq_iff_eq.mp rawFrame00Block2718_size_checked
            have hh := of_decide_eq_true rawFrame00Block2719_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00084_checked
#print axioms RawPart00084_size
#print axioms RawPart00084_boundary

end TanukiP62.RawSyndromeCover.CertificateData

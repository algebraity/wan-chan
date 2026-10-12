import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00081Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part081Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part080Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00081_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00081Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2592=true
              exact rawFrame00Block2592_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2593=true
              exact rawFrame00Block2593_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2594=true
              exact rawFrame00Block2594_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2595=true
              exact rawFrame00Block2595_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2596=true
              exact rawFrame00Block2596_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2597=true
              exact rawFrame00Block2597_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2598=true
              exact rawFrame00Block2598_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2599=true
              exact rawFrame00Block2599_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2600=true
              exact rawFrame00Block2600_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2601=true
              exact rawFrame00Block2601_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2602=true
              exact rawFrame00Block2602_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2603=true
              exact rawFrame00Block2603_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2604=true
              exact rawFrame00Block2604_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2605=true
              exact rawFrame00Block2605_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2606=true
              exact rawFrame00Block2606_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2607=true
              exact rawFrame00Block2607_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2608=true
              exact rawFrame00Block2608_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2609=true
              exact rawFrame00Block2609_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2610=true
              exact rawFrame00Block2610_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2611=true
              exact rawFrame00Block2611_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2612=true
              exact rawFrame00Block2612_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2613=true
              exact rawFrame00Block2613_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2614=true
              exact rawFrame00Block2614_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2615=true
              exact rawFrame00Block2615_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2616=true
              exact rawFrame00Block2616_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2617=true
              exact rawFrame00Block2617_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2618=true
              exact rawFrame00Block2618_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2619=true
              exact rawFrame00Block2619_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2620=true
              exact rawFrame00Block2620_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2621=true
              exact rawFrame00Block2621_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2622=true
              exact rawFrame00Block2622_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2623=true
              exact rawFrame00Block2623_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00081Lookup b)=true
    rw [show rawPart00081Lookup b=#[] by simp only [rawPart00081Lookup,if_neg hc]]
    rfl

theorem RawPart00081_size (b : Nat) (hb : b<32) : (rawPart00081Lookup b).size=min 256 (1562275-256*(2592+b)) := by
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
              change rawFrame00Block2592.size=min 256 (1562275-256*(2592+0))
              have he : min 256 (1562275-256*(2592+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2592_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2593.size=min 256 (1562275-256*(2592+1))
              have he : min 256 (1562275-256*(2592+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2593_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2594.size=min 256 (1562275-256*(2592+2))
              have he : min 256 (1562275-256*(2592+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2594_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2595.size=min 256 (1562275-256*(2592+3))
              have he : min 256 (1562275-256*(2592+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2595_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2596.size=min 256 (1562275-256*(2592+4))
              have he : min 256 (1562275-256*(2592+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2596_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2597.size=min 256 (1562275-256*(2592+5))
              have he : min 256 (1562275-256*(2592+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2597_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2598.size=min 256 (1562275-256*(2592+6))
              have he : min 256 (1562275-256*(2592+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2598_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2599.size=min 256 (1562275-256*(2592+7))
              have he : min 256 (1562275-256*(2592+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2599_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2600.size=min 256 (1562275-256*(2592+8))
              have he : min 256 (1562275-256*(2592+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2600_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2601.size=min 256 (1562275-256*(2592+9))
              have he : min 256 (1562275-256*(2592+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2601_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2602.size=min 256 (1562275-256*(2592+10))
              have he : min 256 (1562275-256*(2592+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2602_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2603.size=min 256 (1562275-256*(2592+11))
              have he : min 256 (1562275-256*(2592+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2603_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2604.size=min 256 (1562275-256*(2592+12))
              have he : min 256 (1562275-256*(2592+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2604_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2605.size=min 256 (1562275-256*(2592+13))
              have he : min 256 (1562275-256*(2592+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2605_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2606.size=min 256 (1562275-256*(2592+14))
              have he : min 256 (1562275-256*(2592+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2606_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2607.size=min 256 (1562275-256*(2592+15))
              have he : min 256 (1562275-256*(2592+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2607_size_checked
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
              change rawFrame00Block2608.size=min 256 (1562275-256*(2592+16))
              have he : min 256 (1562275-256*(2592+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2608_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2609.size=min 256 (1562275-256*(2592+17))
              have he : min 256 (1562275-256*(2592+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2609_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2610.size=min 256 (1562275-256*(2592+18))
              have he : min 256 (1562275-256*(2592+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2610_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2611.size=min 256 (1562275-256*(2592+19))
              have he : min 256 (1562275-256*(2592+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2611_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2612.size=min 256 (1562275-256*(2592+20))
              have he : min 256 (1562275-256*(2592+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2612_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2613.size=min 256 (1562275-256*(2592+21))
              have he : min 256 (1562275-256*(2592+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2613_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2614.size=min 256 (1562275-256*(2592+22))
              have he : min 256 (1562275-256*(2592+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2614_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2615.size=min 256 (1562275-256*(2592+23))
              have he : min 256 (1562275-256*(2592+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2615_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2616.size=min 256 (1562275-256*(2592+24))
              have he : min 256 (1562275-256*(2592+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2616_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2617.size=min 256 (1562275-256*(2592+25))
              have he : min 256 (1562275-256*(2592+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2617_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2618.size=min 256 (1562275-256*(2592+26))
              have he : min 256 (1562275-256*(2592+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2618_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2619.size=min 256 (1562275-256*(2592+27))
              have he : min 256 (1562275-256*(2592+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2619_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2620.size=min 256 (1562275-256*(2592+28))
              have he : min 256 (1562275-256*(2592+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2620_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2621.size=min 256 (1562275-256*(2592+29))
              have he : min 256 (1562275-256*(2592+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2621_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2622.size=min 256 (1562275-256*(2592+30))
              have he : min 256 (1562275-256*(2592+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2622_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2623.size=min 256 (1562275-256*(2592+31))
              have he : min 256 (1562275-256*(2592+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2623_size_checked
  ·
    have he : 1562275≤256*(2592+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00081Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00081_boundary (b : Nat) (hb : b<32) (hpos : 0<2592+b) (hactive : 256*(2592+b)<1562275) :
    ((if b=0 then rawPart00081Previous else rawPart00081Lookup (b-1))[255]!).singletonWord <
      ((rawPart00081Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2591[255]!).singletonWord<(rawFrame00Block2592[0]!).singletonWord
            have hs : rawFrame00Block2591.size=256 := beq_iff_eq.mp rawFrame00Block2591_size_checked
            have hh := of_decide_eq_true rawFrame00Block2592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2592[255]!).singletonWord<(rawFrame00Block2593[0]!).singletonWord
            have hs : rawFrame00Block2592.size=256 := beq_iff_eq.mp rawFrame00Block2592_size_checked
            have hh := of_decide_eq_true rawFrame00Block2593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2593[255]!).singletonWord<(rawFrame00Block2594[0]!).singletonWord
            have hs : rawFrame00Block2593.size=256 := beq_iff_eq.mp rawFrame00Block2593_size_checked
            have hh := of_decide_eq_true rawFrame00Block2594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2594[255]!).singletonWord<(rawFrame00Block2595[0]!).singletonWord
            have hs : rawFrame00Block2594.size=256 := beq_iff_eq.mp rawFrame00Block2594_size_checked
            have hh := of_decide_eq_true rawFrame00Block2595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2595[255]!).singletonWord<(rawFrame00Block2596[0]!).singletonWord
            have hs : rawFrame00Block2595.size=256 := beq_iff_eq.mp rawFrame00Block2595_size_checked
            have hh := of_decide_eq_true rawFrame00Block2596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2596[255]!).singletonWord<(rawFrame00Block2597[0]!).singletonWord
            have hs : rawFrame00Block2596.size=256 := beq_iff_eq.mp rawFrame00Block2596_size_checked
            have hh := of_decide_eq_true rawFrame00Block2597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2597[255]!).singletonWord<(rawFrame00Block2598[0]!).singletonWord
            have hs : rawFrame00Block2597.size=256 := beq_iff_eq.mp rawFrame00Block2597_size_checked
            have hh := of_decide_eq_true rawFrame00Block2598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2598[255]!).singletonWord<(rawFrame00Block2599[0]!).singletonWord
            have hs : rawFrame00Block2598.size=256 := beq_iff_eq.mp rawFrame00Block2598_size_checked
            have hh := of_decide_eq_true rawFrame00Block2599_boundary_checked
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
            change (rawFrame00Block2599[255]!).singletonWord<(rawFrame00Block2600[0]!).singletonWord
            have hs : rawFrame00Block2599.size=256 := beq_iff_eq.mp rawFrame00Block2599_size_checked
            have hh := of_decide_eq_true rawFrame00Block2600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2600[255]!).singletonWord<(rawFrame00Block2601[0]!).singletonWord
            have hs : rawFrame00Block2600.size=256 := beq_iff_eq.mp rawFrame00Block2600_size_checked
            have hh := of_decide_eq_true rawFrame00Block2601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2601[255]!).singletonWord<(rawFrame00Block2602[0]!).singletonWord
            have hs : rawFrame00Block2601.size=256 := beq_iff_eq.mp rawFrame00Block2601_size_checked
            have hh := of_decide_eq_true rawFrame00Block2602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2602[255]!).singletonWord<(rawFrame00Block2603[0]!).singletonWord
            have hs : rawFrame00Block2602.size=256 := beq_iff_eq.mp rawFrame00Block2602_size_checked
            have hh := of_decide_eq_true rawFrame00Block2603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2603[255]!).singletonWord<(rawFrame00Block2604[0]!).singletonWord
            have hs : rawFrame00Block2603.size=256 := beq_iff_eq.mp rawFrame00Block2603_size_checked
            have hh := of_decide_eq_true rawFrame00Block2604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2604[255]!).singletonWord<(rawFrame00Block2605[0]!).singletonWord
            have hs : rawFrame00Block2604.size=256 := beq_iff_eq.mp rawFrame00Block2604_size_checked
            have hh := of_decide_eq_true rawFrame00Block2605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2605[255]!).singletonWord<(rawFrame00Block2606[0]!).singletonWord
            have hs : rawFrame00Block2605.size=256 := beq_iff_eq.mp rawFrame00Block2605_size_checked
            have hh := of_decide_eq_true rawFrame00Block2606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2606[255]!).singletonWord<(rawFrame00Block2607[0]!).singletonWord
            have hs : rawFrame00Block2606.size=256 := beq_iff_eq.mp rawFrame00Block2606_size_checked
            have hh := of_decide_eq_true rawFrame00Block2607_boundary_checked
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
            change (rawFrame00Block2607[255]!).singletonWord<(rawFrame00Block2608[0]!).singletonWord
            have hs : rawFrame00Block2607.size=256 := beq_iff_eq.mp rawFrame00Block2607_size_checked
            have hh := of_decide_eq_true rawFrame00Block2608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2608[255]!).singletonWord<(rawFrame00Block2609[0]!).singletonWord
            have hs : rawFrame00Block2608.size=256 := beq_iff_eq.mp rawFrame00Block2608_size_checked
            have hh := of_decide_eq_true rawFrame00Block2609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2609[255]!).singletonWord<(rawFrame00Block2610[0]!).singletonWord
            have hs : rawFrame00Block2609.size=256 := beq_iff_eq.mp rawFrame00Block2609_size_checked
            have hh := of_decide_eq_true rawFrame00Block2610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2610[255]!).singletonWord<(rawFrame00Block2611[0]!).singletonWord
            have hs : rawFrame00Block2610.size=256 := beq_iff_eq.mp rawFrame00Block2610_size_checked
            have hh := of_decide_eq_true rawFrame00Block2611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2611[255]!).singletonWord<(rawFrame00Block2612[0]!).singletonWord
            have hs : rawFrame00Block2611.size=256 := beq_iff_eq.mp rawFrame00Block2611_size_checked
            have hh := of_decide_eq_true rawFrame00Block2612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2612[255]!).singletonWord<(rawFrame00Block2613[0]!).singletonWord
            have hs : rawFrame00Block2612.size=256 := beq_iff_eq.mp rawFrame00Block2612_size_checked
            have hh := of_decide_eq_true rawFrame00Block2613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2613[255]!).singletonWord<(rawFrame00Block2614[0]!).singletonWord
            have hs : rawFrame00Block2613.size=256 := beq_iff_eq.mp rawFrame00Block2613_size_checked
            have hh := of_decide_eq_true rawFrame00Block2614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2614[255]!).singletonWord<(rawFrame00Block2615[0]!).singletonWord
            have hs : rawFrame00Block2614.size=256 := beq_iff_eq.mp rawFrame00Block2614_size_checked
            have hh := of_decide_eq_true rawFrame00Block2615_boundary_checked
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
            change (rawFrame00Block2615[255]!).singletonWord<(rawFrame00Block2616[0]!).singletonWord
            have hs : rawFrame00Block2615.size=256 := beq_iff_eq.mp rawFrame00Block2615_size_checked
            have hh := of_decide_eq_true rawFrame00Block2616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2616[255]!).singletonWord<(rawFrame00Block2617[0]!).singletonWord
            have hs : rawFrame00Block2616.size=256 := beq_iff_eq.mp rawFrame00Block2616_size_checked
            have hh := of_decide_eq_true rawFrame00Block2617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2617[255]!).singletonWord<(rawFrame00Block2618[0]!).singletonWord
            have hs : rawFrame00Block2617.size=256 := beq_iff_eq.mp rawFrame00Block2617_size_checked
            have hh := of_decide_eq_true rawFrame00Block2618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2618[255]!).singletonWord<(rawFrame00Block2619[0]!).singletonWord
            have hs : rawFrame00Block2618.size=256 := beq_iff_eq.mp rawFrame00Block2618_size_checked
            have hh := of_decide_eq_true rawFrame00Block2619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2619[255]!).singletonWord<(rawFrame00Block2620[0]!).singletonWord
            have hs : rawFrame00Block2619.size=256 := beq_iff_eq.mp rawFrame00Block2619_size_checked
            have hh := of_decide_eq_true rawFrame00Block2620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2620[255]!).singletonWord<(rawFrame00Block2621[0]!).singletonWord
            have hs : rawFrame00Block2620.size=256 := beq_iff_eq.mp rawFrame00Block2620_size_checked
            have hh := of_decide_eq_true rawFrame00Block2621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2621[255]!).singletonWord<(rawFrame00Block2622[0]!).singletonWord
            have hs : rawFrame00Block2621.size=256 := beq_iff_eq.mp rawFrame00Block2621_size_checked
            have hh := of_decide_eq_true rawFrame00Block2622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2622[255]!).singletonWord<(rawFrame00Block2623[0]!).singletonWord
            have hs : rawFrame00Block2622.size=256 := beq_iff_eq.mp rawFrame00Block2622_size_checked
            have hh := of_decide_eq_true rawFrame00Block2623_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00081_checked
#print axioms RawPart00081_size
#print axioms RawPart00081_boundary

end TanukiP62.RawSyndromeCover.CertificateData

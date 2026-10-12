import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00174Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part173Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00174_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00174Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5568=true
              exact rawFrame00Block5568_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5569=true
              exact rawFrame00Block5569_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5570=true
              exact rawFrame00Block5570_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5571=true
              exact rawFrame00Block5571_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5572=true
              exact rawFrame00Block5572_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5573=true
              exact rawFrame00Block5573_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5574=true
              exact rawFrame00Block5574_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5575=true
              exact rawFrame00Block5575_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5576=true
              exact rawFrame00Block5576_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5577=true
              exact rawFrame00Block5577_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5578=true
              exact rawFrame00Block5578_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5579=true
              exact rawFrame00Block5579_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5580=true
              exact rawFrame00Block5580_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5581=true
              exact rawFrame00Block5581_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5582=true
              exact rawFrame00Block5582_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5583=true
              exact rawFrame00Block5583_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5584=true
              exact rawFrame00Block5584_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5585=true
              exact rawFrame00Block5585_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5586=true
              exact rawFrame00Block5586_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5587=true
              exact rawFrame00Block5587_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5588=true
              exact rawFrame00Block5588_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5589=true
              exact rawFrame00Block5589_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5590=true
              exact rawFrame00Block5590_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5591=true
              exact rawFrame00Block5591_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5592=true
              exact rawFrame00Block5592_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5593=true
              exact rawFrame00Block5593_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5594=true
              exact rawFrame00Block5594_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5595=true
              exact rawFrame00Block5595_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5596=true
              exact rawFrame00Block5596_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5597=true
              exact rawFrame00Block5597_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5598=true
              exact rawFrame00Block5598_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5599=true
              exact rawFrame00Block5599_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00174Lookup b)=true
    rw [show rawPart00174Lookup b=#[] by simp only [rawPart00174Lookup,if_neg hc]]
    rfl

theorem RawPart00174_size (b : Nat) (hb : b<32) : (rawPart00174Lookup b).size=min 256 (1562275-256*(5568+b)) := by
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
              change rawFrame00Block5568.size=min 256 (1562275-256*(5568+0))
              have he : min 256 (1562275-256*(5568+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5568_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5569.size=min 256 (1562275-256*(5568+1))
              have he : min 256 (1562275-256*(5568+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5569_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5570.size=min 256 (1562275-256*(5568+2))
              have he : min 256 (1562275-256*(5568+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5570_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5571.size=min 256 (1562275-256*(5568+3))
              have he : min 256 (1562275-256*(5568+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5571_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5572.size=min 256 (1562275-256*(5568+4))
              have he : min 256 (1562275-256*(5568+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5572_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5573.size=min 256 (1562275-256*(5568+5))
              have he : min 256 (1562275-256*(5568+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5573_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5574.size=min 256 (1562275-256*(5568+6))
              have he : min 256 (1562275-256*(5568+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5574_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5575.size=min 256 (1562275-256*(5568+7))
              have he : min 256 (1562275-256*(5568+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5575_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5576.size=min 256 (1562275-256*(5568+8))
              have he : min 256 (1562275-256*(5568+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5576_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5577.size=min 256 (1562275-256*(5568+9))
              have he : min 256 (1562275-256*(5568+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5577_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5578.size=min 256 (1562275-256*(5568+10))
              have he : min 256 (1562275-256*(5568+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5578_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5579.size=min 256 (1562275-256*(5568+11))
              have he : min 256 (1562275-256*(5568+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5579_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5580.size=min 256 (1562275-256*(5568+12))
              have he : min 256 (1562275-256*(5568+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5580_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5581.size=min 256 (1562275-256*(5568+13))
              have he : min 256 (1562275-256*(5568+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5581_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5582.size=min 256 (1562275-256*(5568+14))
              have he : min 256 (1562275-256*(5568+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5582_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5583.size=min 256 (1562275-256*(5568+15))
              have he : min 256 (1562275-256*(5568+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5583_size_checked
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
              change rawFrame00Block5584.size=min 256 (1562275-256*(5568+16))
              have he : min 256 (1562275-256*(5568+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5584_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5585.size=min 256 (1562275-256*(5568+17))
              have he : min 256 (1562275-256*(5568+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5585_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5586.size=min 256 (1562275-256*(5568+18))
              have he : min 256 (1562275-256*(5568+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5586_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5587.size=min 256 (1562275-256*(5568+19))
              have he : min 256 (1562275-256*(5568+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5587_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5588.size=min 256 (1562275-256*(5568+20))
              have he : min 256 (1562275-256*(5568+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5588_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5589.size=min 256 (1562275-256*(5568+21))
              have he : min 256 (1562275-256*(5568+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5589_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5590.size=min 256 (1562275-256*(5568+22))
              have he : min 256 (1562275-256*(5568+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5590_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5591.size=min 256 (1562275-256*(5568+23))
              have he : min 256 (1562275-256*(5568+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5591_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5592.size=min 256 (1562275-256*(5568+24))
              have he : min 256 (1562275-256*(5568+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5592_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5593.size=min 256 (1562275-256*(5568+25))
              have he : min 256 (1562275-256*(5568+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5593_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5594.size=min 256 (1562275-256*(5568+26))
              have he : min 256 (1562275-256*(5568+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5594_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5595.size=min 256 (1562275-256*(5568+27))
              have he : min 256 (1562275-256*(5568+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5595_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5596.size=min 256 (1562275-256*(5568+28))
              have he : min 256 (1562275-256*(5568+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5596_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5597.size=min 256 (1562275-256*(5568+29))
              have he : min 256 (1562275-256*(5568+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5597_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5598.size=min 256 (1562275-256*(5568+30))
              have he : min 256 (1562275-256*(5568+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5598_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5599.size=min 256 (1562275-256*(5568+31))
              have he : min 256 (1562275-256*(5568+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5599_size_checked
  ·
    have he : 1562275≤256*(5568+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00174Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00174_boundary (b : Nat) (hb : b<32) (hpos : 0<5568+b) (hactive : 256*(5568+b)<1562275) :
    ((if b=0 then rawPart00174Previous else rawPart00174Lookup (b-1))[255]!).singletonWord <
      ((rawPart00174Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5567[255]!).singletonWord<(rawFrame00Block5568[0]!).singletonWord
            have hs : rawFrame00Block5567.size=256 := beq_iff_eq.mp rawFrame00Block5567_size_checked
            have hh := of_decide_eq_true rawFrame00Block5568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5568[255]!).singletonWord<(rawFrame00Block5569[0]!).singletonWord
            have hs : rawFrame00Block5568.size=256 := beq_iff_eq.mp rawFrame00Block5568_size_checked
            have hh := of_decide_eq_true rawFrame00Block5569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5569[255]!).singletonWord<(rawFrame00Block5570[0]!).singletonWord
            have hs : rawFrame00Block5569.size=256 := beq_iff_eq.mp rawFrame00Block5569_size_checked
            have hh := of_decide_eq_true rawFrame00Block5570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5570[255]!).singletonWord<(rawFrame00Block5571[0]!).singletonWord
            have hs : rawFrame00Block5570.size=256 := beq_iff_eq.mp rawFrame00Block5570_size_checked
            have hh := of_decide_eq_true rawFrame00Block5571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5571[255]!).singletonWord<(rawFrame00Block5572[0]!).singletonWord
            have hs : rawFrame00Block5571.size=256 := beq_iff_eq.mp rawFrame00Block5571_size_checked
            have hh := of_decide_eq_true rawFrame00Block5572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5572[255]!).singletonWord<(rawFrame00Block5573[0]!).singletonWord
            have hs : rawFrame00Block5572.size=256 := beq_iff_eq.mp rawFrame00Block5572_size_checked
            have hh := of_decide_eq_true rawFrame00Block5573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5573[255]!).singletonWord<(rawFrame00Block5574[0]!).singletonWord
            have hs : rawFrame00Block5573.size=256 := beq_iff_eq.mp rawFrame00Block5573_size_checked
            have hh := of_decide_eq_true rawFrame00Block5574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5574[255]!).singletonWord<(rawFrame00Block5575[0]!).singletonWord
            have hs : rawFrame00Block5574.size=256 := beq_iff_eq.mp rawFrame00Block5574_size_checked
            have hh := of_decide_eq_true rawFrame00Block5575_boundary_checked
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
            change (rawFrame00Block5575[255]!).singletonWord<(rawFrame00Block5576[0]!).singletonWord
            have hs : rawFrame00Block5575.size=256 := beq_iff_eq.mp rawFrame00Block5575_size_checked
            have hh := of_decide_eq_true rawFrame00Block5576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5576[255]!).singletonWord<(rawFrame00Block5577[0]!).singletonWord
            have hs : rawFrame00Block5576.size=256 := beq_iff_eq.mp rawFrame00Block5576_size_checked
            have hh := of_decide_eq_true rawFrame00Block5577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5577[255]!).singletonWord<(rawFrame00Block5578[0]!).singletonWord
            have hs : rawFrame00Block5577.size=256 := beq_iff_eq.mp rawFrame00Block5577_size_checked
            have hh := of_decide_eq_true rawFrame00Block5578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5578[255]!).singletonWord<(rawFrame00Block5579[0]!).singletonWord
            have hs : rawFrame00Block5578.size=256 := beq_iff_eq.mp rawFrame00Block5578_size_checked
            have hh := of_decide_eq_true rawFrame00Block5579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5579[255]!).singletonWord<(rawFrame00Block5580[0]!).singletonWord
            have hs : rawFrame00Block5579.size=256 := beq_iff_eq.mp rawFrame00Block5579_size_checked
            have hh := of_decide_eq_true rawFrame00Block5580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5580[255]!).singletonWord<(rawFrame00Block5581[0]!).singletonWord
            have hs : rawFrame00Block5580.size=256 := beq_iff_eq.mp rawFrame00Block5580_size_checked
            have hh := of_decide_eq_true rawFrame00Block5581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5581[255]!).singletonWord<(rawFrame00Block5582[0]!).singletonWord
            have hs : rawFrame00Block5581.size=256 := beq_iff_eq.mp rawFrame00Block5581_size_checked
            have hh := of_decide_eq_true rawFrame00Block5582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5582[255]!).singletonWord<(rawFrame00Block5583[0]!).singletonWord
            have hs : rawFrame00Block5582.size=256 := beq_iff_eq.mp rawFrame00Block5582_size_checked
            have hh := of_decide_eq_true rawFrame00Block5583_boundary_checked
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
            change (rawFrame00Block5583[255]!).singletonWord<(rawFrame00Block5584[0]!).singletonWord
            have hs : rawFrame00Block5583.size=256 := beq_iff_eq.mp rawFrame00Block5583_size_checked
            have hh := of_decide_eq_true rawFrame00Block5584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5584[255]!).singletonWord<(rawFrame00Block5585[0]!).singletonWord
            have hs : rawFrame00Block5584.size=256 := beq_iff_eq.mp rawFrame00Block5584_size_checked
            have hh := of_decide_eq_true rawFrame00Block5585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5585[255]!).singletonWord<(rawFrame00Block5586[0]!).singletonWord
            have hs : rawFrame00Block5585.size=256 := beq_iff_eq.mp rawFrame00Block5585_size_checked
            have hh := of_decide_eq_true rawFrame00Block5586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5586[255]!).singletonWord<(rawFrame00Block5587[0]!).singletonWord
            have hs : rawFrame00Block5586.size=256 := beq_iff_eq.mp rawFrame00Block5586_size_checked
            have hh := of_decide_eq_true rawFrame00Block5587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5587[255]!).singletonWord<(rawFrame00Block5588[0]!).singletonWord
            have hs : rawFrame00Block5587.size=256 := beq_iff_eq.mp rawFrame00Block5587_size_checked
            have hh := of_decide_eq_true rawFrame00Block5588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5588[255]!).singletonWord<(rawFrame00Block5589[0]!).singletonWord
            have hs : rawFrame00Block5588.size=256 := beq_iff_eq.mp rawFrame00Block5588_size_checked
            have hh := of_decide_eq_true rawFrame00Block5589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5589[255]!).singletonWord<(rawFrame00Block5590[0]!).singletonWord
            have hs : rawFrame00Block5589.size=256 := beq_iff_eq.mp rawFrame00Block5589_size_checked
            have hh := of_decide_eq_true rawFrame00Block5590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5590[255]!).singletonWord<(rawFrame00Block5591[0]!).singletonWord
            have hs : rawFrame00Block5590.size=256 := beq_iff_eq.mp rawFrame00Block5590_size_checked
            have hh := of_decide_eq_true rawFrame00Block5591_boundary_checked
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
            change (rawFrame00Block5591[255]!).singletonWord<(rawFrame00Block5592[0]!).singletonWord
            have hs : rawFrame00Block5591.size=256 := beq_iff_eq.mp rawFrame00Block5591_size_checked
            have hh := of_decide_eq_true rawFrame00Block5592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5592[255]!).singletonWord<(rawFrame00Block5593[0]!).singletonWord
            have hs : rawFrame00Block5592.size=256 := beq_iff_eq.mp rawFrame00Block5592_size_checked
            have hh := of_decide_eq_true rawFrame00Block5593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5593[255]!).singletonWord<(rawFrame00Block5594[0]!).singletonWord
            have hs : rawFrame00Block5593.size=256 := beq_iff_eq.mp rawFrame00Block5593_size_checked
            have hh := of_decide_eq_true rawFrame00Block5594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5594[255]!).singletonWord<(rawFrame00Block5595[0]!).singletonWord
            have hs : rawFrame00Block5594.size=256 := beq_iff_eq.mp rawFrame00Block5594_size_checked
            have hh := of_decide_eq_true rawFrame00Block5595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5595[255]!).singletonWord<(rawFrame00Block5596[0]!).singletonWord
            have hs : rawFrame00Block5595.size=256 := beq_iff_eq.mp rawFrame00Block5595_size_checked
            have hh := of_decide_eq_true rawFrame00Block5596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5596[255]!).singletonWord<(rawFrame00Block5597[0]!).singletonWord
            have hs : rawFrame00Block5596.size=256 := beq_iff_eq.mp rawFrame00Block5596_size_checked
            have hh := of_decide_eq_true rawFrame00Block5597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5597[255]!).singletonWord<(rawFrame00Block5598[0]!).singletonWord
            have hs : rawFrame00Block5597.size=256 := beq_iff_eq.mp rawFrame00Block5597_size_checked
            have hh := of_decide_eq_true rawFrame00Block5598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5598[255]!).singletonWord<(rawFrame00Block5599[0]!).singletonWord
            have hs : rawFrame00Block5598.size=256 := beq_iff_eq.mp rawFrame00Block5598_size_checked
            have hh := of_decide_eq_true rawFrame00Block5599_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00174_checked
#print axioms RawPart00174_size
#print axioms RawPart00174_boundary

end TanukiP62.RawSyndromeCover.CertificateData

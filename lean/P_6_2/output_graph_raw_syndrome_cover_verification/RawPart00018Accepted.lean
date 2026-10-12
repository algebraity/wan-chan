import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00018Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part018Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part017Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00018_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00018Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0576=true
              exact rawFrame00Block0576_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0577=true
              exact rawFrame00Block0577_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0578=true
              exact rawFrame00Block0578_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0579=true
              exact rawFrame00Block0579_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0580=true
              exact rawFrame00Block0580_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0581=true
              exact rawFrame00Block0581_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0582=true
              exact rawFrame00Block0582_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0583=true
              exact rawFrame00Block0583_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0584=true
              exact rawFrame00Block0584_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0585=true
              exact rawFrame00Block0585_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0586=true
              exact rawFrame00Block0586_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0587=true
              exact rawFrame00Block0587_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0588=true
              exact rawFrame00Block0588_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0589=true
              exact rawFrame00Block0589_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0590=true
              exact rawFrame00Block0590_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0591=true
              exact rawFrame00Block0591_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0592=true
              exact rawFrame00Block0592_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0593=true
              exact rawFrame00Block0593_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0594=true
              exact rawFrame00Block0594_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0595=true
              exact rawFrame00Block0595_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0596=true
              exact rawFrame00Block0596_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0597=true
              exact rawFrame00Block0597_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0598=true
              exact rawFrame00Block0598_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0599=true
              exact rawFrame00Block0599_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0600=true
              exact rawFrame00Block0600_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0601=true
              exact rawFrame00Block0601_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0602=true
              exact rawFrame00Block0602_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0603=true
              exact rawFrame00Block0603_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0604=true
              exact rawFrame00Block0604_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0605=true
              exact rawFrame00Block0605_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0606=true
              exact rawFrame00Block0606_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0607=true
              exact rawFrame00Block0607_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00018Lookup b)=true
    rw [show rawPart00018Lookup b=#[] by simp only [rawPart00018Lookup,if_neg hc]]
    rfl

theorem RawPart00018_size (b : Nat) (hb : b<32) : (rawPart00018Lookup b).size=min 256 (1562275-256*(576+b)) := by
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
              change rawFrame00Block0576.size=min 256 (1562275-256*(576+0))
              have he : min 256 (1562275-256*(576+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0576_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0577.size=min 256 (1562275-256*(576+1))
              have he : min 256 (1562275-256*(576+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0577_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0578.size=min 256 (1562275-256*(576+2))
              have he : min 256 (1562275-256*(576+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0578_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0579.size=min 256 (1562275-256*(576+3))
              have he : min 256 (1562275-256*(576+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0579_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0580.size=min 256 (1562275-256*(576+4))
              have he : min 256 (1562275-256*(576+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0580_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0581.size=min 256 (1562275-256*(576+5))
              have he : min 256 (1562275-256*(576+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0581_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0582.size=min 256 (1562275-256*(576+6))
              have he : min 256 (1562275-256*(576+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0582_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0583.size=min 256 (1562275-256*(576+7))
              have he : min 256 (1562275-256*(576+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0583_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0584.size=min 256 (1562275-256*(576+8))
              have he : min 256 (1562275-256*(576+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0584_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0585.size=min 256 (1562275-256*(576+9))
              have he : min 256 (1562275-256*(576+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0585_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0586.size=min 256 (1562275-256*(576+10))
              have he : min 256 (1562275-256*(576+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0586_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0587.size=min 256 (1562275-256*(576+11))
              have he : min 256 (1562275-256*(576+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0587_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0588.size=min 256 (1562275-256*(576+12))
              have he : min 256 (1562275-256*(576+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0588_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0589.size=min 256 (1562275-256*(576+13))
              have he : min 256 (1562275-256*(576+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0589_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0590.size=min 256 (1562275-256*(576+14))
              have he : min 256 (1562275-256*(576+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0590_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0591.size=min 256 (1562275-256*(576+15))
              have he : min 256 (1562275-256*(576+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0591_size_checked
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
              change rawFrame00Block0592.size=min 256 (1562275-256*(576+16))
              have he : min 256 (1562275-256*(576+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0592_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0593.size=min 256 (1562275-256*(576+17))
              have he : min 256 (1562275-256*(576+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0593_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0594.size=min 256 (1562275-256*(576+18))
              have he : min 256 (1562275-256*(576+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0594_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0595.size=min 256 (1562275-256*(576+19))
              have he : min 256 (1562275-256*(576+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0595_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0596.size=min 256 (1562275-256*(576+20))
              have he : min 256 (1562275-256*(576+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0596_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0597.size=min 256 (1562275-256*(576+21))
              have he : min 256 (1562275-256*(576+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0597_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0598.size=min 256 (1562275-256*(576+22))
              have he : min 256 (1562275-256*(576+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0598_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0599.size=min 256 (1562275-256*(576+23))
              have he : min 256 (1562275-256*(576+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0599_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0600.size=min 256 (1562275-256*(576+24))
              have he : min 256 (1562275-256*(576+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0600_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0601.size=min 256 (1562275-256*(576+25))
              have he : min 256 (1562275-256*(576+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0601_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0602.size=min 256 (1562275-256*(576+26))
              have he : min 256 (1562275-256*(576+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0602_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0603.size=min 256 (1562275-256*(576+27))
              have he : min 256 (1562275-256*(576+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0603_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0604.size=min 256 (1562275-256*(576+28))
              have he : min 256 (1562275-256*(576+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0604_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0605.size=min 256 (1562275-256*(576+29))
              have he : min 256 (1562275-256*(576+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0605_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0606.size=min 256 (1562275-256*(576+30))
              have he : min 256 (1562275-256*(576+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0606_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0607.size=min 256 (1562275-256*(576+31))
              have he : min 256 (1562275-256*(576+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0607_size_checked
  ·
    have he : 1562275≤256*(576+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00018Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00018_boundary (b : Nat) (hb : b<32) (hpos : 0<576+b) (hactive : 256*(576+b)<1562275) :
    ((if b=0 then rawPart00018Previous else rawPart00018Lookup (b-1))[255]!).singletonWord <
      ((rawPart00018Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0575[255]!).singletonWord<(rawFrame00Block0576[0]!).singletonWord
            have hs : rawFrame00Block0575.size=256 := beq_iff_eq.mp rawFrame00Block0575_size_checked
            have hh := of_decide_eq_true rawFrame00Block0576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0576[255]!).singletonWord<(rawFrame00Block0577[0]!).singletonWord
            have hs : rawFrame00Block0576.size=256 := beq_iff_eq.mp rawFrame00Block0576_size_checked
            have hh := of_decide_eq_true rawFrame00Block0577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0577[255]!).singletonWord<(rawFrame00Block0578[0]!).singletonWord
            have hs : rawFrame00Block0577.size=256 := beq_iff_eq.mp rawFrame00Block0577_size_checked
            have hh := of_decide_eq_true rawFrame00Block0578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0578[255]!).singletonWord<(rawFrame00Block0579[0]!).singletonWord
            have hs : rawFrame00Block0578.size=256 := beq_iff_eq.mp rawFrame00Block0578_size_checked
            have hh := of_decide_eq_true rawFrame00Block0579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0579[255]!).singletonWord<(rawFrame00Block0580[0]!).singletonWord
            have hs : rawFrame00Block0579.size=256 := beq_iff_eq.mp rawFrame00Block0579_size_checked
            have hh := of_decide_eq_true rawFrame00Block0580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0580[255]!).singletonWord<(rawFrame00Block0581[0]!).singletonWord
            have hs : rawFrame00Block0580.size=256 := beq_iff_eq.mp rawFrame00Block0580_size_checked
            have hh := of_decide_eq_true rawFrame00Block0581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0581[255]!).singletonWord<(rawFrame00Block0582[0]!).singletonWord
            have hs : rawFrame00Block0581.size=256 := beq_iff_eq.mp rawFrame00Block0581_size_checked
            have hh := of_decide_eq_true rawFrame00Block0582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0582[255]!).singletonWord<(rawFrame00Block0583[0]!).singletonWord
            have hs : rawFrame00Block0582.size=256 := beq_iff_eq.mp rawFrame00Block0582_size_checked
            have hh := of_decide_eq_true rawFrame00Block0583_boundary_checked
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
            change (rawFrame00Block0583[255]!).singletonWord<(rawFrame00Block0584[0]!).singletonWord
            have hs : rawFrame00Block0583.size=256 := beq_iff_eq.mp rawFrame00Block0583_size_checked
            have hh := of_decide_eq_true rawFrame00Block0584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0584[255]!).singletonWord<(rawFrame00Block0585[0]!).singletonWord
            have hs : rawFrame00Block0584.size=256 := beq_iff_eq.mp rawFrame00Block0584_size_checked
            have hh := of_decide_eq_true rawFrame00Block0585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0585[255]!).singletonWord<(rawFrame00Block0586[0]!).singletonWord
            have hs : rawFrame00Block0585.size=256 := beq_iff_eq.mp rawFrame00Block0585_size_checked
            have hh := of_decide_eq_true rawFrame00Block0586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0586[255]!).singletonWord<(rawFrame00Block0587[0]!).singletonWord
            have hs : rawFrame00Block0586.size=256 := beq_iff_eq.mp rawFrame00Block0586_size_checked
            have hh := of_decide_eq_true rawFrame00Block0587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0587[255]!).singletonWord<(rawFrame00Block0588[0]!).singletonWord
            have hs : rawFrame00Block0587.size=256 := beq_iff_eq.mp rawFrame00Block0587_size_checked
            have hh := of_decide_eq_true rawFrame00Block0588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0588[255]!).singletonWord<(rawFrame00Block0589[0]!).singletonWord
            have hs : rawFrame00Block0588.size=256 := beq_iff_eq.mp rawFrame00Block0588_size_checked
            have hh := of_decide_eq_true rawFrame00Block0589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0589[255]!).singletonWord<(rawFrame00Block0590[0]!).singletonWord
            have hs : rawFrame00Block0589.size=256 := beq_iff_eq.mp rawFrame00Block0589_size_checked
            have hh := of_decide_eq_true rawFrame00Block0590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0590[255]!).singletonWord<(rawFrame00Block0591[0]!).singletonWord
            have hs : rawFrame00Block0590.size=256 := beq_iff_eq.mp rawFrame00Block0590_size_checked
            have hh := of_decide_eq_true rawFrame00Block0591_boundary_checked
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
            change (rawFrame00Block0591[255]!).singletonWord<(rawFrame00Block0592[0]!).singletonWord
            have hs : rawFrame00Block0591.size=256 := beq_iff_eq.mp rawFrame00Block0591_size_checked
            have hh := of_decide_eq_true rawFrame00Block0592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0592[255]!).singletonWord<(rawFrame00Block0593[0]!).singletonWord
            have hs : rawFrame00Block0592.size=256 := beq_iff_eq.mp rawFrame00Block0592_size_checked
            have hh := of_decide_eq_true rawFrame00Block0593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0593[255]!).singletonWord<(rawFrame00Block0594[0]!).singletonWord
            have hs : rawFrame00Block0593.size=256 := beq_iff_eq.mp rawFrame00Block0593_size_checked
            have hh := of_decide_eq_true rawFrame00Block0594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0594[255]!).singletonWord<(rawFrame00Block0595[0]!).singletonWord
            have hs : rawFrame00Block0594.size=256 := beq_iff_eq.mp rawFrame00Block0594_size_checked
            have hh := of_decide_eq_true rawFrame00Block0595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0595[255]!).singletonWord<(rawFrame00Block0596[0]!).singletonWord
            have hs : rawFrame00Block0595.size=256 := beq_iff_eq.mp rawFrame00Block0595_size_checked
            have hh := of_decide_eq_true rawFrame00Block0596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0596[255]!).singletonWord<(rawFrame00Block0597[0]!).singletonWord
            have hs : rawFrame00Block0596.size=256 := beq_iff_eq.mp rawFrame00Block0596_size_checked
            have hh := of_decide_eq_true rawFrame00Block0597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0597[255]!).singletonWord<(rawFrame00Block0598[0]!).singletonWord
            have hs : rawFrame00Block0597.size=256 := beq_iff_eq.mp rawFrame00Block0597_size_checked
            have hh := of_decide_eq_true rawFrame00Block0598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0598[255]!).singletonWord<(rawFrame00Block0599[0]!).singletonWord
            have hs : rawFrame00Block0598.size=256 := beq_iff_eq.mp rawFrame00Block0598_size_checked
            have hh := of_decide_eq_true rawFrame00Block0599_boundary_checked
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
            change (rawFrame00Block0599[255]!).singletonWord<(rawFrame00Block0600[0]!).singletonWord
            have hs : rawFrame00Block0599.size=256 := beq_iff_eq.mp rawFrame00Block0599_size_checked
            have hh := of_decide_eq_true rawFrame00Block0600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0600[255]!).singletonWord<(rawFrame00Block0601[0]!).singletonWord
            have hs : rawFrame00Block0600.size=256 := beq_iff_eq.mp rawFrame00Block0600_size_checked
            have hh := of_decide_eq_true rawFrame00Block0601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0601[255]!).singletonWord<(rawFrame00Block0602[0]!).singletonWord
            have hs : rawFrame00Block0601.size=256 := beq_iff_eq.mp rawFrame00Block0601_size_checked
            have hh := of_decide_eq_true rawFrame00Block0602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0602[255]!).singletonWord<(rawFrame00Block0603[0]!).singletonWord
            have hs : rawFrame00Block0602.size=256 := beq_iff_eq.mp rawFrame00Block0602_size_checked
            have hh := of_decide_eq_true rawFrame00Block0603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0603[255]!).singletonWord<(rawFrame00Block0604[0]!).singletonWord
            have hs : rawFrame00Block0603.size=256 := beq_iff_eq.mp rawFrame00Block0603_size_checked
            have hh := of_decide_eq_true rawFrame00Block0604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0604[255]!).singletonWord<(rawFrame00Block0605[0]!).singletonWord
            have hs : rawFrame00Block0604.size=256 := beq_iff_eq.mp rawFrame00Block0604_size_checked
            have hh := of_decide_eq_true rawFrame00Block0605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0605[255]!).singletonWord<(rawFrame00Block0606[0]!).singletonWord
            have hs : rawFrame00Block0605.size=256 := beq_iff_eq.mp rawFrame00Block0605_size_checked
            have hh := of_decide_eq_true rawFrame00Block0606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0606[255]!).singletonWord<(rawFrame00Block0607[0]!).singletonWord
            have hs : rawFrame00Block0606.size=256 := beq_iff_eq.mp rawFrame00Block0606_size_checked
            have hh := of_decide_eq_true rawFrame00Block0607_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00018_checked
#print axioms RawPart00018_size
#print axioms RawPart00018_boundary

end TanukiP62.RawSyndromeCover.CertificateData

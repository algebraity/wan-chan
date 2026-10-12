import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00143Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00143_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00143Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4576=true
              exact rawFrame00Block4576_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4577=true
              exact rawFrame00Block4577_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4578=true
              exact rawFrame00Block4578_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4579=true
              exact rawFrame00Block4579_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4580=true
              exact rawFrame00Block4580_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4581=true
              exact rawFrame00Block4581_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4582=true
              exact rawFrame00Block4582_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4583=true
              exact rawFrame00Block4583_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4584=true
              exact rawFrame00Block4584_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4585=true
              exact rawFrame00Block4585_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4586=true
              exact rawFrame00Block4586_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4587=true
              exact rawFrame00Block4587_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4588=true
              exact rawFrame00Block4588_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4589=true
              exact rawFrame00Block4589_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4590=true
              exact rawFrame00Block4590_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4591=true
              exact rawFrame00Block4591_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4592=true
              exact rawFrame00Block4592_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4593=true
              exact rawFrame00Block4593_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4594=true
              exact rawFrame00Block4594_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4595=true
              exact rawFrame00Block4595_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4596=true
              exact rawFrame00Block4596_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4597=true
              exact rawFrame00Block4597_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4598=true
              exact rawFrame00Block4598_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4599=true
              exact rawFrame00Block4599_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4600=true
              exact rawFrame00Block4600_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4601=true
              exact rawFrame00Block4601_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4602=true
              exact rawFrame00Block4602_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4603=true
              exact rawFrame00Block4603_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4604=true
              exact rawFrame00Block4604_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4605=true
              exact rawFrame00Block4605_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4606=true
              exact rawFrame00Block4606_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4607=true
              exact rawFrame00Block4607_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00143Lookup b)=true
    rw [show rawPart00143Lookup b=#[] by simp only [rawPart00143Lookup,if_neg hc]]
    rfl

theorem RawPart00143_size (b : Nat) (hb : b<32) : (rawPart00143Lookup b).size=min 256 (1562275-256*(4576+b)) := by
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
              change rawFrame00Block4576.size=min 256 (1562275-256*(4576+0))
              have he : min 256 (1562275-256*(4576+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4576_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4577.size=min 256 (1562275-256*(4576+1))
              have he : min 256 (1562275-256*(4576+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4577_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4578.size=min 256 (1562275-256*(4576+2))
              have he : min 256 (1562275-256*(4576+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4578_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4579.size=min 256 (1562275-256*(4576+3))
              have he : min 256 (1562275-256*(4576+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4579_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4580.size=min 256 (1562275-256*(4576+4))
              have he : min 256 (1562275-256*(4576+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4580_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4581.size=min 256 (1562275-256*(4576+5))
              have he : min 256 (1562275-256*(4576+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4581_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4582.size=min 256 (1562275-256*(4576+6))
              have he : min 256 (1562275-256*(4576+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4582_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4583.size=min 256 (1562275-256*(4576+7))
              have he : min 256 (1562275-256*(4576+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4583_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4584.size=min 256 (1562275-256*(4576+8))
              have he : min 256 (1562275-256*(4576+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4584_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4585.size=min 256 (1562275-256*(4576+9))
              have he : min 256 (1562275-256*(4576+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4585_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4586.size=min 256 (1562275-256*(4576+10))
              have he : min 256 (1562275-256*(4576+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4586_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4587.size=min 256 (1562275-256*(4576+11))
              have he : min 256 (1562275-256*(4576+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4587_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4588.size=min 256 (1562275-256*(4576+12))
              have he : min 256 (1562275-256*(4576+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4588_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4589.size=min 256 (1562275-256*(4576+13))
              have he : min 256 (1562275-256*(4576+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4589_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4590.size=min 256 (1562275-256*(4576+14))
              have he : min 256 (1562275-256*(4576+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4590_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4591.size=min 256 (1562275-256*(4576+15))
              have he : min 256 (1562275-256*(4576+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4591_size_checked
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
              change rawFrame00Block4592.size=min 256 (1562275-256*(4576+16))
              have he : min 256 (1562275-256*(4576+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4592_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4593.size=min 256 (1562275-256*(4576+17))
              have he : min 256 (1562275-256*(4576+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4593_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4594.size=min 256 (1562275-256*(4576+18))
              have he : min 256 (1562275-256*(4576+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4594_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4595.size=min 256 (1562275-256*(4576+19))
              have he : min 256 (1562275-256*(4576+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4595_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4596.size=min 256 (1562275-256*(4576+20))
              have he : min 256 (1562275-256*(4576+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4596_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4597.size=min 256 (1562275-256*(4576+21))
              have he : min 256 (1562275-256*(4576+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4597_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4598.size=min 256 (1562275-256*(4576+22))
              have he : min 256 (1562275-256*(4576+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4598_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4599.size=min 256 (1562275-256*(4576+23))
              have he : min 256 (1562275-256*(4576+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4599_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4600.size=min 256 (1562275-256*(4576+24))
              have he : min 256 (1562275-256*(4576+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4600_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4601.size=min 256 (1562275-256*(4576+25))
              have he : min 256 (1562275-256*(4576+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4601_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4602.size=min 256 (1562275-256*(4576+26))
              have he : min 256 (1562275-256*(4576+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4602_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4603.size=min 256 (1562275-256*(4576+27))
              have he : min 256 (1562275-256*(4576+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4603_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4604.size=min 256 (1562275-256*(4576+28))
              have he : min 256 (1562275-256*(4576+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4604_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4605.size=min 256 (1562275-256*(4576+29))
              have he : min 256 (1562275-256*(4576+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4605_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4606.size=min 256 (1562275-256*(4576+30))
              have he : min 256 (1562275-256*(4576+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4606_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4607.size=min 256 (1562275-256*(4576+31))
              have he : min 256 (1562275-256*(4576+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4607_size_checked
  ·
    have he : 1562275≤256*(4576+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00143Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00143_boundary (b : Nat) (hb : b<32) (hpos : 0<4576+b) (hactive : 256*(4576+b)<1562275) :
    ((if b=0 then rawPart00143Previous else rawPart00143Lookup (b-1))[255]!).singletonWord <
      ((rawPart00143Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4575[255]!).singletonWord<(rawFrame00Block4576[0]!).singletonWord
            have hs : rawFrame00Block4575.size=256 := beq_iff_eq.mp rawFrame00Block4575_size_checked
            have hh := of_decide_eq_true rawFrame00Block4576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4576[255]!).singletonWord<(rawFrame00Block4577[0]!).singletonWord
            have hs : rawFrame00Block4576.size=256 := beq_iff_eq.mp rawFrame00Block4576_size_checked
            have hh := of_decide_eq_true rawFrame00Block4577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4577[255]!).singletonWord<(rawFrame00Block4578[0]!).singletonWord
            have hs : rawFrame00Block4577.size=256 := beq_iff_eq.mp rawFrame00Block4577_size_checked
            have hh := of_decide_eq_true rawFrame00Block4578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4578[255]!).singletonWord<(rawFrame00Block4579[0]!).singletonWord
            have hs : rawFrame00Block4578.size=256 := beq_iff_eq.mp rawFrame00Block4578_size_checked
            have hh := of_decide_eq_true rawFrame00Block4579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4579[255]!).singletonWord<(rawFrame00Block4580[0]!).singletonWord
            have hs : rawFrame00Block4579.size=256 := beq_iff_eq.mp rawFrame00Block4579_size_checked
            have hh := of_decide_eq_true rawFrame00Block4580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4580[255]!).singletonWord<(rawFrame00Block4581[0]!).singletonWord
            have hs : rawFrame00Block4580.size=256 := beq_iff_eq.mp rawFrame00Block4580_size_checked
            have hh := of_decide_eq_true rawFrame00Block4581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4581[255]!).singletonWord<(rawFrame00Block4582[0]!).singletonWord
            have hs : rawFrame00Block4581.size=256 := beq_iff_eq.mp rawFrame00Block4581_size_checked
            have hh := of_decide_eq_true rawFrame00Block4582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4582[255]!).singletonWord<(rawFrame00Block4583[0]!).singletonWord
            have hs : rawFrame00Block4582.size=256 := beq_iff_eq.mp rawFrame00Block4582_size_checked
            have hh := of_decide_eq_true rawFrame00Block4583_boundary_checked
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
            change (rawFrame00Block4583[255]!).singletonWord<(rawFrame00Block4584[0]!).singletonWord
            have hs : rawFrame00Block4583.size=256 := beq_iff_eq.mp rawFrame00Block4583_size_checked
            have hh := of_decide_eq_true rawFrame00Block4584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4584[255]!).singletonWord<(rawFrame00Block4585[0]!).singletonWord
            have hs : rawFrame00Block4584.size=256 := beq_iff_eq.mp rawFrame00Block4584_size_checked
            have hh := of_decide_eq_true rawFrame00Block4585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4585[255]!).singletonWord<(rawFrame00Block4586[0]!).singletonWord
            have hs : rawFrame00Block4585.size=256 := beq_iff_eq.mp rawFrame00Block4585_size_checked
            have hh := of_decide_eq_true rawFrame00Block4586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4586[255]!).singletonWord<(rawFrame00Block4587[0]!).singletonWord
            have hs : rawFrame00Block4586.size=256 := beq_iff_eq.mp rawFrame00Block4586_size_checked
            have hh := of_decide_eq_true rawFrame00Block4587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4587[255]!).singletonWord<(rawFrame00Block4588[0]!).singletonWord
            have hs : rawFrame00Block4587.size=256 := beq_iff_eq.mp rawFrame00Block4587_size_checked
            have hh := of_decide_eq_true rawFrame00Block4588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4588[255]!).singletonWord<(rawFrame00Block4589[0]!).singletonWord
            have hs : rawFrame00Block4588.size=256 := beq_iff_eq.mp rawFrame00Block4588_size_checked
            have hh := of_decide_eq_true rawFrame00Block4589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4589[255]!).singletonWord<(rawFrame00Block4590[0]!).singletonWord
            have hs : rawFrame00Block4589.size=256 := beq_iff_eq.mp rawFrame00Block4589_size_checked
            have hh := of_decide_eq_true rawFrame00Block4590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4590[255]!).singletonWord<(rawFrame00Block4591[0]!).singletonWord
            have hs : rawFrame00Block4590.size=256 := beq_iff_eq.mp rawFrame00Block4590_size_checked
            have hh := of_decide_eq_true rawFrame00Block4591_boundary_checked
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
            change (rawFrame00Block4591[255]!).singletonWord<(rawFrame00Block4592[0]!).singletonWord
            have hs : rawFrame00Block4591.size=256 := beq_iff_eq.mp rawFrame00Block4591_size_checked
            have hh := of_decide_eq_true rawFrame00Block4592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4592[255]!).singletonWord<(rawFrame00Block4593[0]!).singletonWord
            have hs : rawFrame00Block4592.size=256 := beq_iff_eq.mp rawFrame00Block4592_size_checked
            have hh := of_decide_eq_true rawFrame00Block4593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4593[255]!).singletonWord<(rawFrame00Block4594[0]!).singletonWord
            have hs : rawFrame00Block4593.size=256 := beq_iff_eq.mp rawFrame00Block4593_size_checked
            have hh := of_decide_eq_true rawFrame00Block4594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4594[255]!).singletonWord<(rawFrame00Block4595[0]!).singletonWord
            have hs : rawFrame00Block4594.size=256 := beq_iff_eq.mp rawFrame00Block4594_size_checked
            have hh := of_decide_eq_true rawFrame00Block4595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4595[255]!).singletonWord<(rawFrame00Block4596[0]!).singletonWord
            have hs : rawFrame00Block4595.size=256 := beq_iff_eq.mp rawFrame00Block4595_size_checked
            have hh := of_decide_eq_true rawFrame00Block4596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4596[255]!).singletonWord<(rawFrame00Block4597[0]!).singletonWord
            have hs : rawFrame00Block4596.size=256 := beq_iff_eq.mp rawFrame00Block4596_size_checked
            have hh := of_decide_eq_true rawFrame00Block4597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4597[255]!).singletonWord<(rawFrame00Block4598[0]!).singletonWord
            have hs : rawFrame00Block4597.size=256 := beq_iff_eq.mp rawFrame00Block4597_size_checked
            have hh := of_decide_eq_true rawFrame00Block4598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4598[255]!).singletonWord<(rawFrame00Block4599[0]!).singletonWord
            have hs : rawFrame00Block4598.size=256 := beq_iff_eq.mp rawFrame00Block4598_size_checked
            have hh := of_decide_eq_true rawFrame00Block4599_boundary_checked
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
            change (rawFrame00Block4599[255]!).singletonWord<(rawFrame00Block4600[0]!).singletonWord
            have hs : rawFrame00Block4599.size=256 := beq_iff_eq.mp rawFrame00Block4599_size_checked
            have hh := of_decide_eq_true rawFrame00Block4600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4600[255]!).singletonWord<(rawFrame00Block4601[0]!).singletonWord
            have hs : rawFrame00Block4600.size=256 := beq_iff_eq.mp rawFrame00Block4600_size_checked
            have hh := of_decide_eq_true rawFrame00Block4601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4601[255]!).singletonWord<(rawFrame00Block4602[0]!).singletonWord
            have hs : rawFrame00Block4601.size=256 := beq_iff_eq.mp rawFrame00Block4601_size_checked
            have hh := of_decide_eq_true rawFrame00Block4602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4602[255]!).singletonWord<(rawFrame00Block4603[0]!).singletonWord
            have hs : rawFrame00Block4602.size=256 := beq_iff_eq.mp rawFrame00Block4602_size_checked
            have hh := of_decide_eq_true rawFrame00Block4603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4603[255]!).singletonWord<(rawFrame00Block4604[0]!).singletonWord
            have hs : rawFrame00Block4603.size=256 := beq_iff_eq.mp rawFrame00Block4603_size_checked
            have hh := of_decide_eq_true rawFrame00Block4604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4604[255]!).singletonWord<(rawFrame00Block4605[0]!).singletonWord
            have hs : rawFrame00Block4604.size=256 := beq_iff_eq.mp rawFrame00Block4604_size_checked
            have hh := of_decide_eq_true rawFrame00Block4605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4605[255]!).singletonWord<(rawFrame00Block4606[0]!).singletonWord
            have hs : rawFrame00Block4605.size=256 := beq_iff_eq.mp rawFrame00Block4605_size_checked
            have hh := of_decide_eq_true rawFrame00Block4606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4606[255]!).singletonWord<(rawFrame00Block4607[0]!).singletonWord
            have hs : rawFrame00Block4606.size=256 := beq_iff_eq.mp rawFrame00Block4606_size_checked
            have hh := of_decide_eq_true rawFrame00Block4607_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00143_checked
#print axioms RawPart00143_size
#print axioms RawPart00143_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00142Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part142Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00142_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00142Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4544=true
              exact rawFrame00Block4544_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4545=true
              exact rawFrame00Block4545_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4546=true
              exact rawFrame00Block4546_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4547=true
              exact rawFrame00Block4547_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4548=true
              exact rawFrame00Block4548_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4549=true
              exact rawFrame00Block4549_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4550=true
              exact rawFrame00Block4550_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4551=true
              exact rawFrame00Block4551_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4552=true
              exact rawFrame00Block4552_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4553=true
              exact rawFrame00Block4553_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4554=true
              exact rawFrame00Block4554_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4555=true
              exact rawFrame00Block4555_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4556=true
              exact rawFrame00Block4556_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4557=true
              exact rawFrame00Block4557_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4558=true
              exact rawFrame00Block4558_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4559=true
              exact rawFrame00Block4559_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4560=true
              exact rawFrame00Block4560_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4561=true
              exact rawFrame00Block4561_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4562=true
              exact rawFrame00Block4562_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4563=true
              exact rawFrame00Block4563_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4564=true
              exact rawFrame00Block4564_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4565=true
              exact rawFrame00Block4565_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4566=true
              exact rawFrame00Block4566_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4567=true
              exact rawFrame00Block4567_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4568=true
              exact rawFrame00Block4568_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4569=true
              exact rawFrame00Block4569_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4570=true
              exact rawFrame00Block4570_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4571=true
              exact rawFrame00Block4571_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4572=true
              exact rawFrame00Block4572_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4573=true
              exact rawFrame00Block4573_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4574=true
              exact rawFrame00Block4574_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4575=true
              exact rawFrame00Block4575_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00142Lookup b)=true
    rw [show rawPart00142Lookup b=#[] by simp only [rawPart00142Lookup,if_neg hc]]
    rfl

theorem RawPart00142_size (b : Nat) (hb : b<32) : (rawPart00142Lookup b).size=min 256 (1562275-256*(4544+b)) := by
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
              change rawFrame00Block4544.size=min 256 (1562275-256*(4544+0))
              have he : min 256 (1562275-256*(4544+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4544_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4545.size=min 256 (1562275-256*(4544+1))
              have he : min 256 (1562275-256*(4544+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4545_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4546.size=min 256 (1562275-256*(4544+2))
              have he : min 256 (1562275-256*(4544+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4546_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4547.size=min 256 (1562275-256*(4544+3))
              have he : min 256 (1562275-256*(4544+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4547_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4548.size=min 256 (1562275-256*(4544+4))
              have he : min 256 (1562275-256*(4544+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4548_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4549.size=min 256 (1562275-256*(4544+5))
              have he : min 256 (1562275-256*(4544+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4549_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4550.size=min 256 (1562275-256*(4544+6))
              have he : min 256 (1562275-256*(4544+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4550_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4551.size=min 256 (1562275-256*(4544+7))
              have he : min 256 (1562275-256*(4544+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4551_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4552.size=min 256 (1562275-256*(4544+8))
              have he : min 256 (1562275-256*(4544+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4552_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4553.size=min 256 (1562275-256*(4544+9))
              have he : min 256 (1562275-256*(4544+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4553_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4554.size=min 256 (1562275-256*(4544+10))
              have he : min 256 (1562275-256*(4544+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4554_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4555.size=min 256 (1562275-256*(4544+11))
              have he : min 256 (1562275-256*(4544+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4555_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4556.size=min 256 (1562275-256*(4544+12))
              have he : min 256 (1562275-256*(4544+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4556_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4557.size=min 256 (1562275-256*(4544+13))
              have he : min 256 (1562275-256*(4544+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4557_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4558.size=min 256 (1562275-256*(4544+14))
              have he : min 256 (1562275-256*(4544+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4558_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4559.size=min 256 (1562275-256*(4544+15))
              have he : min 256 (1562275-256*(4544+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4559_size_checked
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
              change rawFrame00Block4560.size=min 256 (1562275-256*(4544+16))
              have he : min 256 (1562275-256*(4544+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4560_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4561.size=min 256 (1562275-256*(4544+17))
              have he : min 256 (1562275-256*(4544+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4561_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4562.size=min 256 (1562275-256*(4544+18))
              have he : min 256 (1562275-256*(4544+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4562_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4563.size=min 256 (1562275-256*(4544+19))
              have he : min 256 (1562275-256*(4544+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4563_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4564.size=min 256 (1562275-256*(4544+20))
              have he : min 256 (1562275-256*(4544+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4564_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4565.size=min 256 (1562275-256*(4544+21))
              have he : min 256 (1562275-256*(4544+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4565_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4566.size=min 256 (1562275-256*(4544+22))
              have he : min 256 (1562275-256*(4544+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4566_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4567.size=min 256 (1562275-256*(4544+23))
              have he : min 256 (1562275-256*(4544+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4567_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4568.size=min 256 (1562275-256*(4544+24))
              have he : min 256 (1562275-256*(4544+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4568_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4569.size=min 256 (1562275-256*(4544+25))
              have he : min 256 (1562275-256*(4544+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4569_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4570.size=min 256 (1562275-256*(4544+26))
              have he : min 256 (1562275-256*(4544+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4570_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4571.size=min 256 (1562275-256*(4544+27))
              have he : min 256 (1562275-256*(4544+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4571_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4572.size=min 256 (1562275-256*(4544+28))
              have he : min 256 (1562275-256*(4544+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4572_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4573.size=min 256 (1562275-256*(4544+29))
              have he : min 256 (1562275-256*(4544+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4573_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4574.size=min 256 (1562275-256*(4544+30))
              have he : min 256 (1562275-256*(4544+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4574_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4575.size=min 256 (1562275-256*(4544+31))
              have he : min 256 (1562275-256*(4544+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4575_size_checked
  ·
    have he : 1562275≤256*(4544+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00142Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00142_boundary (b : Nat) (hb : b<32) (hpos : 0<4544+b) (hactive : 256*(4544+b)<1562275) :
    ((if b=0 then rawPart00142Previous else rawPart00142Lookup (b-1))[255]!).singletonWord <
      ((rawPart00142Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4543[255]!).singletonWord<(rawFrame00Block4544[0]!).singletonWord
            have hs : rawFrame00Block4543.size=256 := beq_iff_eq.mp rawFrame00Block4543_size_checked
            have hh := of_decide_eq_true rawFrame00Block4544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4544[255]!).singletonWord<(rawFrame00Block4545[0]!).singletonWord
            have hs : rawFrame00Block4544.size=256 := beq_iff_eq.mp rawFrame00Block4544_size_checked
            have hh := of_decide_eq_true rawFrame00Block4545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4545[255]!).singletonWord<(rawFrame00Block4546[0]!).singletonWord
            have hs : rawFrame00Block4545.size=256 := beq_iff_eq.mp rawFrame00Block4545_size_checked
            have hh := of_decide_eq_true rawFrame00Block4546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4546[255]!).singletonWord<(rawFrame00Block4547[0]!).singletonWord
            have hs : rawFrame00Block4546.size=256 := beq_iff_eq.mp rawFrame00Block4546_size_checked
            have hh := of_decide_eq_true rawFrame00Block4547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4547[255]!).singletonWord<(rawFrame00Block4548[0]!).singletonWord
            have hs : rawFrame00Block4547.size=256 := beq_iff_eq.mp rawFrame00Block4547_size_checked
            have hh := of_decide_eq_true rawFrame00Block4548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4548[255]!).singletonWord<(rawFrame00Block4549[0]!).singletonWord
            have hs : rawFrame00Block4548.size=256 := beq_iff_eq.mp rawFrame00Block4548_size_checked
            have hh := of_decide_eq_true rawFrame00Block4549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4549[255]!).singletonWord<(rawFrame00Block4550[0]!).singletonWord
            have hs : rawFrame00Block4549.size=256 := beq_iff_eq.mp rawFrame00Block4549_size_checked
            have hh := of_decide_eq_true rawFrame00Block4550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4550[255]!).singletonWord<(rawFrame00Block4551[0]!).singletonWord
            have hs : rawFrame00Block4550.size=256 := beq_iff_eq.mp rawFrame00Block4550_size_checked
            have hh := of_decide_eq_true rawFrame00Block4551_boundary_checked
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
            change (rawFrame00Block4551[255]!).singletonWord<(rawFrame00Block4552[0]!).singletonWord
            have hs : rawFrame00Block4551.size=256 := beq_iff_eq.mp rawFrame00Block4551_size_checked
            have hh := of_decide_eq_true rawFrame00Block4552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4552[255]!).singletonWord<(rawFrame00Block4553[0]!).singletonWord
            have hs : rawFrame00Block4552.size=256 := beq_iff_eq.mp rawFrame00Block4552_size_checked
            have hh := of_decide_eq_true rawFrame00Block4553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4553[255]!).singletonWord<(rawFrame00Block4554[0]!).singletonWord
            have hs : rawFrame00Block4553.size=256 := beq_iff_eq.mp rawFrame00Block4553_size_checked
            have hh := of_decide_eq_true rawFrame00Block4554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4554[255]!).singletonWord<(rawFrame00Block4555[0]!).singletonWord
            have hs : rawFrame00Block4554.size=256 := beq_iff_eq.mp rawFrame00Block4554_size_checked
            have hh := of_decide_eq_true rawFrame00Block4555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4555[255]!).singletonWord<(rawFrame00Block4556[0]!).singletonWord
            have hs : rawFrame00Block4555.size=256 := beq_iff_eq.mp rawFrame00Block4555_size_checked
            have hh := of_decide_eq_true rawFrame00Block4556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4556[255]!).singletonWord<(rawFrame00Block4557[0]!).singletonWord
            have hs : rawFrame00Block4556.size=256 := beq_iff_eq.mp rawFrame00Block4556_size_checked
            have hh := of_decide_eq_true rawFrame00Block4557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4557[255]!).singletonWord<(rawFrame00Block4558[0]!).singletonWord
            have hs : rawFrame00Block4557.size=256 := beq_iff_eq.mp rawFrame00Block4557_size_checked
            have hh := of_decide_eq_true rawFrame00Block4558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4558[255]!).singletonWord<(rawFrame00Block4559[0]!).singletonWord
            have hs : rawFrame00Block4558.size=256 := beq_iff_eq.mp rawFrame00Block4558_size_checked
            have hh := of_decide_eq_true rawFrame00Block4559_boundary_checked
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
            change (rawFrame00Block4559[255]!).singletonWord<(rawFrame00Block4560[0]!).singletonWord
            have hs : rawFrame00Block4559.size=256 := beq_iff_eq.mp rawFrame00Block4559_size_checked
            have hh := of_decide_eq_true rawFrame00Block4560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4560[255]!).singletonWord<(rawFrame00Block4561[0]!).singletonWord
            have hs : rawFrame00Block4560.size=256 := beq_iff_eq.mp rawFrame00Block4560_size_checked
            have hh := of_decide_eq_true rawFrame00Block4561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4561[255]!).singletonWord<(rawFrame00Block4562[0]!).singletonWord
            have hs : rawFrame00Block4561.size=256 := beq_iff_eq.mp rawFrame00Block4561_size_checked
            have hh := of_decide_eq_true rawFrame00Block4562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4562[255]!).singletonWord<(rawFrame00Block4563[0]!).singletonWord
            have hs : rawFrame00Block4562.size=256 := beq_iff_eq.mp rawFrame00Block4562_size_checked
            have hh := of_decide_eq_true rawFrame00Block4563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4563[255]!).singletonWord<(rawFrame00Block4564[0]!).singletonWord
            have hs : rawFrame00Block4563.size=256 := beq_iff_eq.mp rawFrame00Block4563_size_checked
            have hh := of_decide_eq_true rawFrame00Block4564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4564[255]!).singletonWord<(rawFrame00Block4565[0]!).singletonWord
            have hs : rawFrame00Block4564.size=256 := beq_iff_eq.mp rawFrame00Block4564_size_checked
            have hh := of_decide_eq_true rawFrame00Block4565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4565[255]!).singletonWord<(rawFrame00Block4566[0]!).singletonWord
            have hs : rawFrame00Block4565.size=256 := beq_iff_eq.mp rawFrame00Block4565_size_checked
            have hh := of_decide_eq_true rawFrame00Block4566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4566[255]!).singletonWord<(rawFrame00Block4567[0]!).singletonWord
            have hs : rawFrame00Block4566.size=256 := beq_iff_eq.mp rawFrame00Block4566_size_checked
            have hh := of_decide_eq_true rawFrame00Block4567_boundary_checked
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
            change (rawFrame00Block4567[255]!).singletonWord<(rawFrame00Block4568[0]!).singletonWord
            have hs : rawFrame00Block4567.size=256 := beq_iff_eq.mp rawFrame00Block4567_size_checked
            have hh := of_decide_eq_true rawFrame00Block4568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4568[255]!).singletonWord<(rawFrame00Block4569[0]!).singletonWord
            have hs : rawFrame00Block4568.size=256 := beq_iff_eq.mp rawFrame00Block4568_size_checked
            have hh := of_decide_eq_true rawFrame00Block4569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4569[255]!).singletonWord<(rawFrame00Block4570[0]!).singletonWord
            have hs : rawFrame00Block4569.size=256 := beq_iff_eq.mp rawFrame00Block4569_size_checked
            have hh := of_decide_eq_true rawFrame00Block4570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4570[255]!).singletonWord<(rawFrame00Block4571[0]!).singletonWord
            have hs : rawFrame00Block4570.size=256 := beq_iff_eq.mp rawFrame00Block4570_size_checked
            have hh := of_decide_eq_true rawFrame00Block4571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4571[255]!).singletonWord<(rawFrame00Block4572[0]!).singletonWord
            have hs : rawFrame00Block4571.size=256 := beq_iff_eq.mp rawFrame00Block4571_size_checked
            have hh := of_decide_eq_true rawFrame00Block4572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4572[255]!).singletonWord<(rawFrame00Block4573[0]!).singletonWord
            have hs : rawFrame00Block4572.size=256 := beq_iff_eq.mp rawFrame00Block4572_size_checked
            have hh := of_decide_eq_true rawFrame00Block4573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4573[255]!).singletonWord<(rawFrame00Block4574[0]!).singletonWord
            have hs : rawFrame00Block4573.size=256 := beq_iff_eq.mp rawFrame00Block4573_size_checked
            have hh := of_decide_eq_true rawFrame00Block4574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4574[255]!).singletonWord<(rawFrame00Block4575[0]!).singletonWord
            have hs : rawFrame00Block4574.size=256 := beq_iff_eq.mp rawFrame00Block4574_size_checked
            have hh := of_decide_eq_true rawFrame00Block4575_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00142_checked
#print axioms RawPart00142_size
#print axioms RawPart00142_boundary

end TanukiP62.RawSyndromeCover.CertificateData

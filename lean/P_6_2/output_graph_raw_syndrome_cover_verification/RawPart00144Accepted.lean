import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00144Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part144Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part143Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00144_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00144Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4608=true
              exact rawFrame00Block4608_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4609=true
              exact rawFrame00Block4609_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4610=true
              exact rawFrame00Block4610_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4611=true
              exact rawFrame00Block4611_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4612=true
              exact rawFrame00Block4612_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4613=true
              exact rawFrame00Block4613_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4614=true
              exact rawFrame00Block4614_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4615=true
              exact rawFrame00Block4615_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4616=true
              exact rawFrame00Block4616_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4617=true
              exact rawFrame00Block4617_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4618=true
              exact rawFrame00Block4618_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4619=true
              exact rawFrame00Block4619_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4620=true
              exact rawFrame00Block4620_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4621=true
              exact rawFrame00Block4621_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4622=true
              exact rawFrame00Block4622_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4623=true
              exact rawFrame00Block4623_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4624=true
              exact rawFrame00Block4624_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4625=true
              exact rawFrame00Block4625_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4626=true
              exact rawFrame00Block4626_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4627=true
              exact rawFrame00Block4627_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4628=true
              exact rawFrame00Block4628_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4629=true
              exact rawFrame00Block4629_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4630=true
              exact rawFrame00Block4630_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4631=true
              exact rawFrame00Block4631_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4632=true
              exact rawFrame00Block4632_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4633=true
              exact rawFrame00Block4633_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4634=true
              exact rawFrame00Block4634_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4635=true
              exact rawFrame00Block4635_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4636=true
              exact rawFrame00Block4636_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4637=true
              exact rawFrame00Block4637_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4638=true
              exact rawFrame00Block4638_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4639=true
              exact rawFrame00Block4639_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00144Lookup b)=true
    rw [show rawPart00144Lookup b=#[] by simp only [rawPart00144Lookup,if_neg hc]]
    rfl

theorem RawPart00144_size (b : Nat) (hb : b<32) : (rawPart00144Lookup b).size=min 256 (1562275-256*(4608+b)) := by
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
              change rawFrame00Block4608.size=min 256 (1562275-256*(4608+0))
              have he : min 256 (1562275-256*(4608+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4608_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4609.size=min 256 (1562275-256*(4608+1))
              have he : min 256 (1562275-256*(4608+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4609_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4610.size=min 256 (1562275-256*(4608+2))
              have he : min 256 (1562275-256*(4608+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4610_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4611.size=min 256 (1562275-256*(4608+3))
              have he : min 256 (1562275-256*(4608+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4611_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4612.size=min 256 (1562275-256*(4608+4))
              have he : min 256 (1562275-256*(4608+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4612_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4613.size=min 256 (1562275-256*(4608+5))
              have he : min 256 (1562275-256*(4608+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4613_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4614.size=min 256 (1562275-256*(4608+6))
              have he : min 256 (1562275-256*(4608+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4614_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4615.size=min 256 (1562275-256*(4608+7))
              have he : min 256 (1562275-256*(4608+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4615_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4616.size=min 256 (1562275-256*(4608+8))
              have he : min 256 (1562275-256*(4608+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4616_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4617.size=min 256 (1562275-256*(4608+9))
              have he : min 256 (1562275-256*(4608+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4617_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4618.size=min 256 (1562275-256*(4608+10))
              have he : min 256 (1562275-256*(4608+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4618_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4619.size=min 256 (1562275-256*(4608+11))
              have he : min 256 (1562275-256*(4608+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4619_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4620.size=min 256 (1562275-256*(4608+12))
              have he : min 256 (1562275-256*(4608+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4620_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4621.size=min 256 (1562275-256*(4608+13))
              have he : min 256 (1562275-256*(4608+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4621_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4622.size=min 256 (1562275-256*(4608+14))
              have he : min 256 (1562275-256*(4608+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4622_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4623.size=min 256 (1562275-256*(4608+15))
              have he : min 256 (1562275-256*(4608+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4623_size_checked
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
              change rawFrame00Block4624.size=min 256 (1562275-256*(4608+16))
              have he : min 256 (1562275-256*(4608+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4624_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4625.size=min 256 (1562275-256*(4608+17))
              have he : min 256 (1562275-256*(4608+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4625_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4626.size=min 256 (1562275-256*(4608+18))
              have he : min 256 (1562275-256*(4608+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4626_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4627.size=min 256 (1562275-256*(4608+19))
              have he : min 256 (1562275-256*(4608+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4627_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4628.size=min 256 (1562275-256*(4608+20))
              have he : min 256 (1562275-256*(4608+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4628_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4629.size=min 256 (1562275-256*(4608+21))
              have he : min 256 (1562275-256*(4608+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4629_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4630.size=min 256 (1562275-256*(4608+22))
              have he : min 256 (1562275-256*(4608+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4630_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4631.size=min 256 (1562275-256*(4608+23))
              have he : min 256 (1562275-256*(4608+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4631_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4632.size=min 256 (1562275-256*(4608+24))
              have he : min 256 (1562275-256*(4608+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4632_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4633.size=min 256 (1562275-256*(4608+25))
              have he : min 256 (1562275-256*(4608+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4633_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4634.size=min 256 (1562275-256*(4608+26))
              have he : min 256 (1562275-256*(4608+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4634_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4635.size=min 256 (1562275-256*(4608+27))
              have he : min 256 (1562275-256*(4608+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4635_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4636.size=min 256 (1562275-256*(4608+28))
              have he : min 256 (1562275-256*(4608+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4636_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4637.size=min 256 (1562275-256*(4608+29))
              have he : min 256 (1562275-256*(4608+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4637_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4638.size=min 256 (1562275-256*(4608+30))
              have he : min 256 (1562275-256*(4608+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4638_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4639.size=min 256 (1562275-256*(4608+31))
              have he : min 256 (1562275-256*(4608+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4639_size_checked
  ·
    have he : 1562275≤256*(4608+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00144Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00144_boundary (b : Nat) (hb : b<32) (hpos : 0<4608+b) (hactive : 256*(4608+b)<1562275) :
    ((if b=0 then rawPart00144Previous else rawPart00144Lookup (b-1))[255]!).singletonWord <
      ((rawPart00144Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4607[255]!).singletonWord<(rawFrame00Block4608[0]!).singletonWord
            have hs : rawFrame00Block4607.size=256 := beq_iff_eq.mp rawFrame00Block4607_size_checked
            have hh := of_decide_eq_true rawFrame00Block4608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4608[255]!).singletonWord<(rawFrame00Block4609[0]!).singletonWord
            have hs : rawFrame00Block4608.size=256 := beq_iff_eq.mp rawFrame00Block4608_size_checked
            have hh := of_decide_eq_true rawFrame00Block4609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4609[255]!).singletonWord<(rawFrame00Block4610[0]!).singletonWord
            have hs : rawFrame00Block4609.size=256 := beq_iff_eq.mp rawFrame00Block4609_size_checked
            have hh := of_decide_eq_true rawFrame00Block4610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4610[255]!).singletonWord<(rawFrame00Block4611[0]!).singletonWord
            have hs : rawFrame00Block4610.size=256 := beq_iff_eq.mp rawFrame00Block4610_size_checked
            have hh := of_decide_eq_true rawFrame00Block4611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4611[255]!).singletonWord<(rawFrame00Block4612[0]!).singletonWord
            have hs : rawFrame00Block4611.size=256 := beq_iff_eq.mp rawFrame00Block4611_size_checked
            have hh := of_decide_eq_true rawFrame00Block4612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4612[255]!).singletonWord<(rawFrame00Block4613[0]!).singletonWord
            have hs : rawFrame00Block4612.size=256 := beq_iff_eq.mp rawFrame00Block4612_size_checked
            have hh := of_decide_eq_true rawFrame00Block4613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4613[255]!).singletonWord<(rawFrame00Block4614[0]!).singletonWord
            have hs : rawFrame00Block4613.size=256 := beq_iff_eq.mp rawFrame00Block4613_size_checked
            have hh := of_decide_eq_true rawFrame00Block4614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4614[255]!).singletonWord<(rawFrame00Block4615[0]!).singletonWord
            have hs : rawFrame00Block4614.size=256 := beq_iff_eq.mp rawFrame00Block4614_size_checked
            have hh := of_decide_eq_true rawFrame00Block4615_boundary_checked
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
            change (rawFrame00Block4615[255]!).singletonWord<(rawFrame00Block4616[0]!).singletonWord
            have hs : rawFrame00Block4615.size=256 := beq_iff_eq.mp rawFrame00Block4615_size_checked
            have hh := of_decide_eq_true rawFrame00Block4616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4616[255]!).singletonWord<(rawFrame00Block4617[0]!).singletonWord
            have hs : rawFrame00Block4616.size=256 := beq_iff_eq.mp rawFrame00Block4616_size_checked
            have hh := of_decide_eq_true rawFrame00Block4617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4617[255]!).singletonWord<(rawFrame00Block4618[0]!).singletonWord
            have hs : rawFrame00Block4617.size=256 := beq_iff_eq.mp rawFrame00Block4617_size_checked
            have hh := of_decide_eq_true rawFrame00Block4618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4618[255]!).singletonWord<(rawFrame00Block4619[0]!).singletonWord
            have hs : rawFrame00Block4618.size=256 := beq_iff_eq.mp rawFrame00Block4618_size_checked
            have hh := of_decide_eq_true rawFrame00Block4619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4619[255]!).singletonWord<(rawFrame00Block4620[0]!).singletonWord
            have hs : rawFrame00Block4619.size=256 := beq_iff_eq.mp rawFrame00Block4619_size_checked
            have hh := of_decide_eq_true rawFrame00Block4620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4620[255]!).singletonWord<(rawFrame00Block4621[0]!).singletonWord
            have hs : rawFrame00Block4620.size=256 := beq_iff_eq.mp rawFrame00Block4620_size_checked
            have hh := of_decide_eq_true rawFrame00Block4621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4621[255]!).singletonWord<(rawFrame00Block4622[0]!).singletonWord
            have hs : rawFrame00Block4621.size=256 := beq_iff_eq.mp rawFrame00Block4621_size_checked
            have hh := of_decide_eq_true rawFrame00Block4622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4622[255]!).singletonWord<(rawFrame00Block4623[0]!).singletonWord
            have hs : rawFrame00Block4622.size=256 := beq_iff_eq.mp rawFrame00Block4622_size_checked
            have hh := of_decide_eq_true rawFrame00Block4623_boundary_checked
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
            change (rawFrame00Block4623[255]!).singletonWord<(rawFrame00Block4624[0]!).singletonWord
            have hs : rawFrame00Block4623.size=256 := beq_iff_eq.mp rawFrame00Block4623_size_checked
            have hh := of_decide_eq_true rawFrame00Block4624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4624[255]!).singletonWord<(rawFrame00Block4625[0]!).singletonWord
            have hs : rawFrame00Block4624.size=256 := beq_iff_eq.mp rawFrame00Block4624_size_checked
            have hh := of_decide_eq_true rawFrame00Block4625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4625[255]!).singletonWord<(rawFrame00Block4626[0]!).singletonWord
            have hs : rawFrame00Block4625.size=256 := beq_iff_eq.mp rawFrame00Block4625_size_checked
            have hh := of_decide_eq_true rawFrame00Block4626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4626[255]!).singletonWord<(rawFrame00Block4627[0]!).singletonWord
            have hs : rawFrame00Block4626.size=256 := beq_iff_eq.mp rawFrame00Block4626_size_checked
            have hh := of_decide_eq_true rawFrame00Block4627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4627[255]!).singletonWord<(rawFrame00Block4628[0]!).singletonWord
            have hs : rawFrame00Block4627.size=256 := beq_iff_eq.mp rawFrame00Block4627_size_checked
            have hh := of_decide_eq_true rawFrame00Block4628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4628[255]!).singletonWord<(rawFrame00Block4629[0]!).singletonWord
            have hs : rawFrame00Block4628.size=256 := beq_iff_eq.mp rawFrame00Block4628_size_checked
            have hh := of_decide_eq_true rawFrame00Block4629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4629[255]!).singletonWord<(rawFrame00Block4630[0]!).singletonWord
            have hs : rawFrame00Block4629.size=256 := beq_iff_eq.mp rawFrame00Block4629_size_checked
            have hh := of_decide_eq_true rawFrame00Block4630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4630[255]!).singletonWord<(rawFrame00Block4631[0]!).singletonWord
            have hs : rawFrame00Block4630.size=256 := beq_iff_eq.mp rawFrame00Block4630_size_checked
            have hh := of_decide_eq_true rawFrame00Block4631_boundary_checked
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
            change (rawFrame00Block4631[255]!).singletonWord<(rawFrame00Block4632[0]!).singletonWord
            have hs : rawFrame00Block4631.size=256 := beq_iff_eq.mp rawFrame00Block4631_size_checked
            have hh := of_decide_eq_true rawFrame00Block4632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4632[255]!).singletonWord<(rawFrame00Block4633[0]!).singletonWord
            have hs : rawFrame00Block4632.size=256 := beq_iff_eq.mp rawFrame00Block4632_size_checked
            have hh := of_decide_eq_true rawFrame00Block4633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4633[255]!).singletonWord<(rawFrame00Block4634[0]!).singletonWord
            have hs : rawFrame00Block4633.size=256 := beq_iff_eq.mp rawFrame00Block4633_size_checked
            have hh := of_decide_eq_true rawFrame00Block4634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4634[255]!).singletonWord<(rawFrame00Block4635[0]!).singletonWord
            have hs : rawFrame00Block4634.size=256 := beq_iff_eq.mp rawFrame00Block4634_size_checked
            have hh := of_decide_eq_true rawFrame00Block4635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4635[255]!).singletonWord<(rawFrame00Block4636[0]!).singletonWord
            have hs : rawFrame00Block4635.size=256 := beq_iff_eq.mp rawFrame00Block4635_size_checked
            have hh := of_decide_eq_true rawFrame00Block4636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4636[255]!).singletonWord<(rawFrame00Block4637[0]!).singletonWord
            have hs : rawFrame00Block4636.size=256 := beq_iff_eq.mp rawFrame00Block4636_size_checked
            have hh := of_decide_eq_true rawFrame00Block4637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4637[255]!).singletonWord<(rawFrame00Block4638[0]!).singletonWord
            have hs : rawFrame00Block4637.size=256 := beq_iff_eq.mp rawFrame00Block4637_size_checked
            have hh := of_decide_eq_true rawFrame00Block4638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4638[255]!).singletonWord<(rawFrame00Block4639[0]!).singletonWord
            have hs : rawFrame00Block4638.size=256 := beq_iff_eq.mp rawFrame00Block4638_size_checked
            have hh := of_decide_eq_true rawFrame00Block4639_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00144_checked
#print axioms RawPart00144_size
#print axioms RawPart00144_boundary

end TanukiP62.RawSyndromeCover.CertificateData

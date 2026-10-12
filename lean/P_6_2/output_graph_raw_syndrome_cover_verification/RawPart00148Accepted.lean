import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00148Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part148Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part147Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00148_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00148Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4736=true
              exact rawFrame00Block4736_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4737=true
              exact rawFrame00Block4737_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4738=true
              exact rawFrame00Block4738_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4739=true
              exact rawFrame00Block4739_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4740=true
              exact rawFrame00Block4740_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4741=true
              exact rawFrame00Block4741_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4742=true
              exact rawFrame00Block4742_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4743=true
              exact rawFrame00Block4743_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4744=true
              exact rawFrame00Block4744_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4745=true
              exact rawFrame00Block4745_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4746=true
              exact rawFrame00Block4746_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4747=true
              exact rawFrame00Block4747_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4748=true
              exact rawFrame00Block4748_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4749=true
              exact rawFrame00Block4749_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4750=true
              exact rawFrame00Block4750_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4751=true
              exact rawFrame00Block4751_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4752=true
              exact rawFrame00Block4752_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4753=true
              exact rawFrame00Block4753_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4754=true
              exact rawFrame00Block4754_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4755=true
              exact rawFrame00Block4755_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4756=true
              exact rawFrame00Block4756_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4757=true
              exact rawFrame00Block4757_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4758=true
              exact rawFrame00Block4758_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4759=true
              exact rawFrame00Block4759_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4760=true
              exact rawFrame00Block4760_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4761=true
              exact rawFrame00Block4761_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4762=true
              exact rawFrame00Block4762_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4763=true
              exact rawFrame00Block4763_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4764=true
              exact rawFrame00Block4764_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4765=true
              exact rawFrame00Block4765_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4766=true
              exact rawFrame00Block4766_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4767=true
              exact rawFrame00Block4767_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00148Lookup b)=true
    rw [show rawPart00148Lookup b=#[] by simp only [rawPart00148Lookup,if_neg hc]]
    rfl

theorem RawPart00148_size (b : Nat) (hb : b<32) : (rawPart00148Lookup b).size=min 256 (1562275-256*(4736+b)) := by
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
              change rawFrame00Block4736.size=min 256 (1562275-256*(4736+0))
              have he : min 256 (1562275-256*(4736+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4736_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4737.size=min 256 (1562275-256*(4736+1))
              have he : min 256 (1562275-256*(4736+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4737_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4738.size=min 256 (1562275-256*(4736+2))
              have he : min 256 (1562275-256*(4736+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4738_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4739.size=min 256 (1562275-256*(4736+3))
              have he : min 256 (1562275-256*(4736+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4739_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4740.size=min 256 (1562275-256*(4736+4))
              have he : min 256 (1562275-256*(4736+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4740_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4741.size=min 256 (1562275-256*(4736+5))
              have he : min 256 (1562275-256*(4736+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4741_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4742.size=min 256 (1562275-256*(4736+6))
              have he : min 256 (1562275-256*(4736+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4742_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4743.size=min 256 (1562275-256*(4736+7))
              have he : min 256 (1562275-256*(4736+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4743_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4744.size=min 256 (1562275-256*(4736+8))
              have he : min 256 (1562275-256*(4736+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4744_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4745.size=min 256 (1562275-256*(4736+9))
              have he : min 256 (1562275-256*(4736+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4745_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4746.size=min 256 (1562275-256*(4736+10))
              have he : min 256 (1562275-256*(4736+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4746_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4747.size=min 256 (1562275-256*(4736+11))
              have he : min 256 (1562275-256*(4736+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4747_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4748.size=min 256 (1562275-256*(4736+12))
              have he : min 256 (1562275-256*(4736+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4748_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4749.size=min 256 (1562275-256*(4736+13))
              have he : min 256 (1562275-256*(4736+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4749_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4750.size=min 256 (1562275-256*(4736+14))
              have he : min 256 (1562275-256*(4736+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4750_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4751.size=min 256 (1562275-256*(4736+15))
              have he : min 256 (1562275-256*(4736+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4751_size_checked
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
              change rawFrame00Block4752.size=min 256 (1562275-256*(4736+16))
              have he : min 256 (1562275-256*(4736+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4752_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4753.size=min 256 (1562275-256*(4736+17))
              have he : min 256 (1562275-256*(4736+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4753_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4754.size=min 256 (1562275-256*(4736+18))
              have he : min 256 (1562275-256*(4736+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4754_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4755.size=min 256 (1562275-256*(4736+19))
              have he : min 256 (1562275-256*(4736+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4755_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4756.size=min 256 (1562275-256*(4736+20))
              have he : min 256 (1562275-256*(4736+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4756_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4757.size=min 256 (1562275-256*(4736+21))
              have he : min 256 (1562275-256*(4736+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4757_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4758.size=min 256 (1562275-256*(4736+22))
              have he : min 256 (1562275-256*(4736+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4758_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4759.size=min 256 (1562275-256*(4736+23))
              have he : min 256 (1562275-256*(4736+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4759_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4760.size=min 256 (1562275-256*(4736+24))
              have he : min 256 (1562275-256*(4736+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4760_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4761.size=min 256 (1562275-256*(4736+25))
              have he : min 256 (1562275-256*(4736+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4761_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4762.size=min 256 (1562275-256*(4736+26))
              have he : min 256 (1562275-256*(4736+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4762_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4763.size=min 256 (1562275-256*(4736+27))
              have he : min 256 (1562275-256*(4736+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4763_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4764.size=min 256 (1562275-256*(4736+28))
              have he : min 256 (1562275-256*(4736+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4764_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4765.size=min 256 (1562275-256*(4736+29))
              have he : min 256 (1562275-256*(4736+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4765_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4766.size=min 256 (1562275-256*(4736+30))
              have he : min 256 (1562275-256*(4736+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4766_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4767.size=min 256 (1562275-256*(4736+31))
              have he : min 256 (1562275-256*(4736+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4767_size_checked
  ·
    have he : 1562275≤256*(4736+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00148Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00148_boundary (b : Nat) (hb : b<32) (hpos : 0<4736+b) (hactive : 256*(4736+b)<1562275) :
    ((if b=0 then rawPart00148Previous else rawPart00148Lookup (b-1))[255]!).singletonWord <
      ((rawPart00148Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4735[255]!).singletonWord<(rawFrame00Block4736[0]!).singletonWord
            have hs : rawFrame00Block4735.size=256 := beq_iff_eq.mp rawFrame00Block4735_size_checked
            have hh := of_decide_eq_true rawFrame00Block4736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4736[255]!).singletonWord<(rawFrame00Block4737[0]!).singletonWord
            have hs : rawFrame00Block4736.size=256 := beq_iff_eq.mp rawFrame00Block4736_size_checked
            have hh := of_decide_eq_true rawFrame00Block4737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4737[255]!).singletonWord<(rawFrame00Block4738[0]!).singletonWord
            have hs : rawFrame00Block4737.size=256 := beq_iff_eq.mp rawFrame00Block4737_size_checked
            have hh := of_decide_eq_true rawFrame00Block4738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4738[255]!).singletonWord<(rawFrame00Block4739[0]!).singletonWord
            have hs : rawFrame00Block4738.size=256 := beq_iff_eq.mp rawFrame00Block4738_size_checked
            have hh := of_decide_eq_true rawFrame00Block4739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4739[255]!).singletonWord<(rawFrame00Block4740[0]!).singletonWord
            have hs : rawFrame00Block4739.size=256 := beq_iff_eq.mp rawFrame00Block4739_size_checked
            have hh := of_decide_eq_true rawFrame00Block4740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4740[255]!).singletonWord<(rawFrame00Block4741[0]!).singletonWord
            have hs : rawFrame00Block4740.size=256 := beq_iff_eq.mp rawFrame00Block4740_size_checked
            have hh := of_decide_eq_true rawFrame00Block4741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4741[255]!).singletonWord<(rawFrame00Block4742[0]!).singletonWord
            have hs : rawFrame00Block4741.size=256 := beq_iff_eq.mp rawFrame00Block4741_size_checked
            have hh := of_decide_eq_true rawFrame00Block4742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4742[255]!).singletonWord<(rawFrame00Block4743[0]!).singletonWord
            have hs : rawFrame00Block4742.size=256 := beq_iff_eq.mp rawFrame00Block4742_size_checked
            have hh := of_decide_eq_true rawFrame00Block4743_boundary_checked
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
            change (rawFrame00Block4743[255]!).singletonWord<(rawFrame00Block4744[0]!).singletonWord
            have hs : rawFrame00Block4743.size=256 := beq_iff_eq.mp rawFrame00Block4743_size_checked
            have hh := of_decide_eq_true rawFrame00Block4744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4744[255]!).singletonWord<(rawFrame00Block4745[0]!).singletonWord
            have hs : rawFrame00Block4744.size=256 := beq_iff_eq.mp rawFrame00Block4744_size_checked
            have hh := of_decide_eq_true rawFrame00Block4745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4745[255]!).singletonWord<(rawFrame00Block4746[0]!).singletonWord
            have hs : rawFrame00Block4745.size=256 := beq_iff_eq.mp rawFrame00Block4745_size_checked
            have hh := of_decide_eq_true rawFrame00Block4746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4746[255]!).singletonWord<(rawFrame00Block4747[0]!).singletonWord
            have hs : rawFrame00Block4746.size=256 := beq_iff_eq.mp rawFrame00Block4746_size_checked
            have hh := of_decide_eq_true rawFrame00Block4747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4747[255]!).singletonWord<(rawFrame00Block4748[0]!).singletonWord
            have hs : rawFrame00Block4747.size=256 := beq_iff_eq.mp rawFrame00Block4747_size_checked
            have hh := of_decide_eq_true rawFrame00Block4748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4748[255]!).singletonWord<(rawFrame00Block4749[0]!).singletonWord
            have hs : rawFrame00Block4748.size=256 := beq_iff_eq.mp rawFrame00Block4748_size_checked
            have hh := of_decide_eq_true rawFrame00Block4749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4749[255]!).singletonWord<(rawFrame00Block4750[0]!).singletonWord
            have hs : rawFrame00Block4749.size=256 := beq_iff_eq.mp rawFrame00Block4749_size_checked
            have hh := of_decide_eq_true rawFrame00Block4750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4750[255]!).singletonWord<(rawFrame00Block4751[0]!).singletonWord
            have hs : rawFrame00Block4750.size=256 := beq_iff_eq.mp rawFrame00Block4750_size_checked
            have hh := of_decide_eq_true rawFrame00Block4751_boundary_checked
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
            change (rawFrame00Block4751[255]!).singletonWord<(rawFrame00Block4752[0]!).singletonWord
            have hs : rawFrame00Block4751.size=256 := beq_iff_eq.mp rawFrame00Block4751_size_checked
            have hh := of_decide_eq_true rawFrame00Block4752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4752[255]!).singletonWord<(rawFrame00Block4753[0]!).singletonWord
            have hs : rawFrame00Block4752.size=256 := beq_iff_eq.mp rawFrame00Block4752_size_checked
            have hh := of_decide_eq_true rawFrame00Block4753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4753[255]!).singletonWord<(rawFrame00Block4754[0]!).singletonWord
            have hs : rawFrame00Block4753.size=256 := beq_iff_eq.mp rawFrame00Block4753_size_checked
            have hh := of_decide_eq_true rawFrame00Block4754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4754[255]!).singletonWord<(rawFrame00Block4755[0]!).singletonWord
            have hs : rawFrame00Block4754.size=256 := beq_iff_eq.mp rawFrame00Block4754_size_checked
            have hh := of_decide_eq_true rawFrame00Block4755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4755[255]!).singletonWord<(rawFrame00Block4756[0]!).singletonWord
            have hs : rawFrame00Block4755.size=256 := beq_iff_eq.mp rawFrame00Block4755_size_checked
            have hh := of_decide_eq_true rawFrame00Block4756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4756[255]!).singletonWord<(rawFrame00Block4757[0]!).singletonWord
            have hs : rawFrame00Block4756.size=256 := beq_iff_eq.mp rawFrame00Block4756_size_checked
            have hh := of_decide_eq_true rawFrame00Block4757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4757[255]!).singletonWord<(rawFrame00Block4758[0]!).singletonWord
            have hs : rawFrame00Block4757.size=256 := beq_iff_eq.mp rawFrame00Block4757_size_checked
            have hh := of_decide_eq_true rawFrame00Block4758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4758[255]!).singletonWord<(rawFrame00Block4759[0]!).singletonWord
            have hs : rawFrame00Block4758.size=256 := beq_iff_eq.mp rawFrame00Block4758_size_checked
            have hh := of_decide_eq_true rawFrame00Block4759_boundary_checked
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
            change (rawFrame00Block4759[255]!).singletonWord<(rawFrame00Block4760[0]!).singletonWord
            have hs : rawFrame00Block4759.size=256 := beq_iff_eq.mp rawFrame00Block4759_size_checked
            have hh := of_decide_eq_true rawFrame00Block4760_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4760[255]!).singletonWord<(rawFrame00Block4761[0]!).singletonWord
            have hs : rawFrame00Block4760.size=256 := beq_iff_eq.mp rawFrame00Block4760_size_checked
            have hh := of_decide_eq_true rawFrame00Block4761_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4761[255]!).singletonWord<(rawFrame00Block4762[0]!).singletonWord
            have hs : rawFrame00Block4761.size=256 := beq_iff_eq.mp rawFrame00Block4761_size_checked
            have hh := of_decide_eq_true rawFrame00Block4762_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4762[255]!).singletonWord<(rawFrame00Block4763[0]!).singletonWord
            have hs : rawFrame00Block4762.size=256 := beq_iff_eq.mp rawFrame00Block4762_size_checked
            have hh := of_decide_eq_true rawFrame00Block4763_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4763[255]!).singletonWord<(rawFrame00Block4764[0]!).singletonWord
            have hs : rawFrame00Block4763.size=256 := beq_iff_eq.mp rawFrame00Block4763_size_checked
            have hh := of_decide_eq_true rawFrame00Block4764_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4764[255]!).singletonWord<(rawFrame00Block4765[0]!).singletonWord
            have hs : rawFrame00Block4764.size=256 := beq_iff_eq.mp rawFrame00Block4764_size_checked
            have hh := of_decide_eq_true rawFrame00Block4765_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4765[255]!).singletonWord<(rawFrame00Block4766[0]!).singletonWord
            have hs : rawFrame00Block4765.size=256 := beq_iff_eq.mp rawFrame00Block4765_size_checked
            have hh := of_decide_eq_true rawFrame00Block4766_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4766[255]!).singletonWord<(rawFrame00Block4767[0]!).singletonWord
            have hs : rawFrame00Block4766.size=256 := beq_iff_eq.mp rawFrame00Block4766_size_checked
            have hh := of_decide_eq_true rawFrame00Block4767_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00148_checked
#print axioms RawPart00148_size
#print axioms RawPart00148_boundary

end TanukiP62.RawSyndromeCover.CertificateData

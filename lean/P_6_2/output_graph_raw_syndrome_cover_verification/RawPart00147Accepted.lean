import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00147Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part147Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part146Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00147_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00147Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4704=true
              exact rawFrame00Block4704_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4705=true
              exact rawFrame00Block4705_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4706=true
              exact rawFrame00Block4706_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4707=true
              exact rawFrame00Block4707_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4708=true
              exact rawFrame00Block4708_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4709=true
              exact rawFrame00Block4709_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4710=true
              exact rawFrame00Block4710_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4711=true
              exact rawFrame00Block4711_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4712=true
              exact rawFrame00Block4712_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4713=true
              exact rawFrame00Block4713_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4714=true
              exact rawFrame00Block4714_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4715=true
              exact rawFrame00Block4715_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4716=true
              exact rawFrame00Block4716_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4717=true
              exact rawFrame00Block4717_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4718=true
              exact rawFrame00Block4718_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4719=true
              exact rawFrame00Block4719_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4720=true
              exact rawFrame00Block4720_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4721=true
              exact rawFrame00Block4721_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4722=true
              exact rawFrame00Block4722_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4723=true
              exact rawFrame00Block4723_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4724=true
              exact rawFrame00Block4724_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4725=true
              exact rawFrame00Block4725_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4726=true
              exact rawFrame00Block4726_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4727=true
              exact rawFrame00Block4727_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4728=true
              exact rawFrame00Block4728_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4729=true
              exact rawFrame00Block4729_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4730=true
              exact rawFrame00Block4730_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4731=true
              exact rawFrame00Block4731_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4732=true
              exact rawFrame00Block4732_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4733=true
              exact rawFrame00Block4733_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4734=true
              exact rawFrame00Block4734_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4735=true
              exact rawFrame00Block4735_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00147Lookup b)=true
    rw [show rawPart00147Lookup b=#[] by simp only [rawPart00147Lookup,if_neg hc]]
    rfl

theorem RawPart00147_size (b : Nat) (hb : b<32) : (rawPart00147Lookup b).size=min 256 (1562275-256*(4704+b)) := by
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
              change rawFrame00Block4704.size=min 256 (1562275-256*(4704+0))
              have he : min 256 (1562275-256*(4704+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4704_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4705.size=min 256 (1562275-256*(4704+1))
              have he : min 256 (1562275-256*(4704+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4705_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4706.size=min 256 (1562275-256*(4704+2))
              have he : min 256 (1562275-256*(4704+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4706_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4707.size=min 256 (1562275-256*(4704+3))
              have he : min 256 (1562275-256*(4704+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4707_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4708.size=min 256 (1562275-256*(4704+4))
              have he : min 256 (1562275-256*(4704+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4708_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4709.size=min 256 (1562275-256*(4704+5))
              have he : min 256 (1562275-256*(4704+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4709_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4710.size=min 256 (1562275-256*(4704+6))
              have he : min 256 (1562275-256*(4704+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4710_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4711.size=min 256 (1562275-256*(4704+7))
              have he : min 256 (1562275-256*(4704+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4711_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4712.size=min 256 (1562275-256*(4704+8))
              have he : min 256 (1562275-256*(4704+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4712_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4713.size=min 256 (1562275-256*(4704+9))
              have he : min 256 (1562275-256*(4704+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4713_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4714.size=min 256 (1562275-256*(4704+10))
              have he : min 256 (1562275-256*(4704+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4714_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4715.size=min 256 (1562275-256*(4704+11))
              have he : min 256 (1562275-256*(4704+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4715_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4716.size=min 256 (1562275-256*(4704+12))
              have he : min 256 (1562275-256*(4704+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4716_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4717.size=min 256 (1562275-256*(4704+13))
              have he : min 256 (1562275-256*(4704+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4717_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4718.size=min 256 (1562275-256*(4704+14))
              have he : min 256 (1562275-256*(4704+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4718_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4719.size=min 256 (1562275-256*(4704+15))
              have he : min 256 (1562275-256*(4704+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4719_size_checked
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
              change rawFrame00Block4720.size=min 256 (1562275-256*(4704+16))
              have he : min 256 (1562275-256*(4704+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4720_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4721.size=min 256 (1562275-256*(4704+17))
              have he : min 256 (1562275-256*(4704+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4721_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4722.size=min 256 (1562275-256*(4704+18))
              have he : min 256 (1562275-256*(4704+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4722_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4723.size=min 256 (1562275-256*(4704+19))
              have he : min 256 (1562275-256*(4704+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4723_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4724.size=min 256 (1562275-256*(4704+20))
              have he : min 256 (1562275-256*(4704+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4724_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4725.size=min 256 (1562275-256*(4704+21))
              have he : min 256 (1562275-256*(4704+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4725_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4726.size=min 256 (1562275-256*(4704+22))
              have he : min 256 (1562275-256*(4704+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4726_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4727.size=min 256 (1562275-256*(4704+23))
              have he : min 256 (1562275-256*(4704+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4727_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4728.size=min 256 (1562275-256*(4704+24))
              have he : min 256 (1562275-256*(4704+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4728_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4729.size=min 256 (1562275-256*(4704+25))
              have he : min 256 (1562275-256*(4704+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4729_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4730.size=min 256 (1562275-256*(4704+26))
              have he : min 256 (1562275-256*(4704+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4730_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4731.size=min 256 (1562275-256*(4704+27))
              have he : min 256 (1562275-256*(4704+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4731_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4732.size=min 256 (1562275-256*(4704+28))
              have he : min 256 (1562275-256*(4704+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4732_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4733.size=min 256 (1562275-256*(4704+29))
              have he : min 256 (1562275-256*(4704+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4733_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4734.size=min 256 (1562275-256*(4704+30))
              have he : min 256 (1562275-256*(4704+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4734_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4735.size=min 256 (1562275-256*(4704+31))
              have he : min 256 (1562275-256*(4704+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4735_size_checked
  ·
    have he : 1562275≤256*(4704+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00147Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00147_boundary (b : Nat) (hb : b<32) (hpos : 0<4704+b) (hactive : 256*(4704+b)<1562275) :
    ((if b=0 then rawPart00147Previous else rawPart00147Lookup (b-1))[255]!).singletonWord <
      ((rawPart00147Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4703[255]!).singletonWord<(rawFrame00Block4704[0]!).singletonWord
            have hs : rawFrame00Block4703.size=256 := beq_iff_eq.mp rawFrame00Block4703_size_checked
            have hh := of_decide_eq_true rawFrame00Block4704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4704[255]!).singletonWord<(rawFrame00Block4705[0]!).singletonWord
            have hs : rawFrame00Block4704.size=256 := beq_iff_eq.mp rawFrame00Block4704_size_checked
            have hh := of_decide_eq_true rawFrame00Block4705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4705[255]!).singletonWord<(rawFrame00Block4706[0]!).singletonWord
            have hs : rawFrame00Block4705.size=256 := beq_iff_eq.mp rawFrame00Block4705_size_checked
            have hh := of_decide_eq_true rawFrame00Block4706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4706[255]!).singletonWord<(rawFrame00Block4707[0]!).singletonWord
            have hs : rawFrame00Block4706.size=256 := beq_iff_eq.mp rawFrame00Block4706_size_checked
            have hh := of_decide_eq_true rawFrame00Block4707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4707[255]!).singletonWord<(rawFrame00Block4708[0]!).singletonWord
            have hs : rawFrame00Block4707.size=256 := beq_iff_eq.mp rawFrame00Block4707_size_checked
            have hh := of_decide_eq_true rawFrame00Block4708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4708[255]!).singletonWord<(rawFrame00Block4709[0]!).singletonWord
            have hs : rawFrame00Block4708.size=256 := beq_iff_eq.mp rawFrame00Block4708_size_checked
            have hh := of_decide_eq_true rawFrame00Block4709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4709[255]!).singletonWord<(rawFrame00Block4710[0]!).singletonWord
            have hs : rawFrame00Block4709.size=256 := beq_iff_eq.mp rawFrame00Block4709_size_checked
            have hh := of_decide_eq_true rawFrame00Block4710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4710[255]!).singletonWord<(rawFrame00Block4711[0]!).singletonWord
            have hs : rawFrame00Block4710.size=256 := beq_iff_eq.mp rawFrame00Block4710_size_checked
            have hh := of_decide_eq_true rawFrame00Block4711_boundary_checked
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
            change (rawFrame00Block4711[255]!).singletonWord<(rawFrame00Block4712[0]!).singletonWord
            have hs : rawFrame00Block4711.size=256 := beq_iff_eq.mp rawFrame00Block4711_size_checked
            have hh := of_decide_eq_true rawFrame00Block4712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4712[255]!).singletonWord<(rawFrame00Block4713[0]!).singletonWord
            have hs : rawFrame00Block4712.size=256 := beq_iff_eq.mp rawFrame00Block4712_size_checked
            have hh := of_decide_eq_true rawFrame00Block4713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4713[255]!).singletonWord<(rawFrame00Block4714[0]!).singletonWord
            have hs : rawFrame00Block4713.size=256 := beq_iff_eq.mp rawFrame00Block4713_size_checked
            have hh := of_decide_eq_true rawFrame00Block4714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4714[255]!).singletonWord<(rawFrame00Block4715[0]!).singletonWord
            have hs : rawFrame00Block4714.size=256 := beq_iff_eq.mp rawFrame00Block4714_size_checked
            have hh := of_decide_eq_true rawFrame00Block4715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4715[255]!).singletonWord<(rawFrame00Block4716[0]!).singletonWord
            have hs : rawFrame00Block4715.size=256 := beq_iff_eq.mp rawFrame00Block4715_size_checked
            have hh := of_decide_eq_true rawFrame00Block4716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4716[255]!).singletonWord<(rawFrame00Block4717[0]!).singletonWord
            have hs : rawFrame00Block4716.size=256 := beq_iff_eq.mp rawFrame00Block4716_size_checked
            have hh := of_decide_eq_true rawFrame00Block4717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4717[255]!).singletonWord<(rawFrame00Block4718[0]!).singletonWord
            have hs : rawFrame00Block4717.size=256 := beq_iff_eq.mp rawFrame00Block4717_size_checked
            have hh := of_decide_eq_true rawFrame00Block4718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4718[255]!).singletonWord<(rawFrame00Block4719[0]!).singletonWord
            have hs : rawFrame00Block4718.size=256 := beq_iff_eq.mp rawFrame00Block4718_size_checked
            have hh := of_decide_eq_true rawFrame00Block4719_boundary_checked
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
            change (rawFrame00Block4719[255]!).singletonWord<(rawFrame00Block4720[0]!).singletonWord
            have hs : rawFrame00Block4719.size=256 := beq_iff_eq.mp rawFrame00Block4719_size_checked
            have hh := of_decide_eq_true rawFrame00Block4720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4720[255]!).singletonWord<(rawFrame00Block4721[0]!).singletonWord
            have hs : rawFrame00Block4720.size=256 := beq_iff_eq.mp rawFrame00Block4720_size_checked
            have hh := of_decide_eq_true rawFrame00Block4721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4721[255]!).singletonWord<(rawFrame00Block4722[0]!).singletonWord
            have hs : rawFrame00Block4721.size=256 := beq_iff_eq.mp rawFrame00Block4721_size_checked
            have hh := of_decide_eq_true rawFrame00Block4722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4722[255]!).singletonWord<(rawFrame00Block4723[0]!).singletonWord
            have hs : rawFrame00Block4722.size=256 := beq_iff_eq.mp rawFrame00Block4722_size_checked
            have hh := of_decide_eq_true rawFrame00Block4723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4723[255]!).singletonWord<(rawFrame00Block4724[0]!).singletonWord
            have hs : rawFrame00Block4723.size=256 := beq_iff_eq.mp rawFrame00Block4723_size_checked
            have hh := of_decide_eq_true rawFrame00Block4724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4724[255]!).singletonWord<(rawFrame00Block4725[0]!).singletonWord
            have hs : rawFrame00Block4724.size=256 := beq_iff_eq.mp rawFrame00Block4724_size_checked
            have hh := of_decide_eq_true rawFrame00Block4725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4725[255]!).singletonWord<(rawFrame00Block4726[0]!).singletonWord
            have hs : rawFrame00Block4725.size=256 := beq_iff_eq.mp rawFrame00Block4725_size_checked
            have hh := of_decide_eq_true rawFrame00Block4726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4726[255]!).singletonWord<(rawFrame00Block4727[0]!).singletonWord
            have hs : rawFrame00Block4726.size=256 := beq_iff_eq.mp rawFrame00Block4726_size_checked
            have hh := of_decide_eq_true rawFrame00Block4727_boundary_checked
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
            change (rawFrame00Block4727[255]!).singletonWord<(rawFrame00Block4728[0]!).singletonWord
            have hs : rawFrame00Block4727.size=256 := beq_iff_eq.mp rawFrame00Block4727_size_checked
            have hh := of_decide_eq_true rawFrame00Block4728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4728[255]!).singletonWord<(rawFrame00Block4729[0]!).singletonWord
            have hs : rawFrame00Block4728.size=256 := beq_iff_eq.mp rawFrame00Block4728_size_checked
            have hh := of_decide_eq_true rawFrame00Block4729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4729[255]!).singletonWord<(rawFrame00Block4730[0]!).singletonWord
            have hs : rawFrame00Block4729.size=256 := beq_iff_eq.mp rawFrame00Block4729_size_checked
            have hh := of_decide_eq_true rawFrame00Block4730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4730[255]!).singletonWord<(rawFrame00Block4731[0]!).singletonWord
            have hs : rawFrame00Block4730.size=256 := beq_iff_eq.mp rawFrame00Block4730_size_checked
            have hh := of_decide_eq_true rawFrame00Block4731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4731[255]!).singletonWord<(rawFrame00Block4732[0]!).singletonWord
            have hs : rawFrame00Block4731.size=256 := beq_iff_eq.mp rawFrame00Block4731_size_checked
            have hh := of_decide_eq_true rawFrame00Block4732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4732[255]!).singletonWord<(rawFrame00Block4733[0]!).singletonWord
            have hs : rawFrame00Block4732.size=256 := beq_iff_eq.mp rawFrame00Block4732_size_checked
            have hh := of_decide_eq_true rawFrame00Block4733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4733[255]!).singletonWord<(rawFrame00Block4734[0]!).singletonWord
            have hs : rawFrame00Block4733.size=256 := beq_iff_eq.mp rawFrame00Block4733_size_checked
            have hh := of_decide_eq_true rawFrame00Block4734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4734[255]!).singletonWord<(rawFrame00Block4735[0]!).singletonWord
            have hs : rawFrame00Block4734.size=256 := beq_iff_eq.mp rawFrame00Block4734_size_checked
            have hh := of_decide_eq_true rawFrame00Block4735_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00147_checked
#print axioms RawPart00147_size
#print axioms RawPart00147_boundary

end TanukiP62.RawSyndromeCover.CertificateData

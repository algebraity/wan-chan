import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00150Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part150Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00150_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00150Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4800=true
              exact rawFrame00Block4800_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4801=true
              exact rawFrame00Block4801_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4802=true
              exact rawFrame00Block4802_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4803=true
              exact rawFrame00Block4803_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4804=true
              exact rawFrame00Block4804_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4805=true
              exact rawFrame00Block4805_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4806=true
              exact rawFrame00Block4806_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4807=true
              exact rawFrame00Block4807_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4808=true
              exact rawFrame00Block4808_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4809=true
              exact rawFrame00Block4809_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4810=true
              exact rawFrame00Block4810_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4811=true
              exact rawFrame00Block4811_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4812=true
              exact rawFrame00Block4812_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4813=true
              exact rawFrame00Block4813_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4814=true
              exact rawFrame00Block4814_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4815=true
              exact rawFrame00Block4815_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4816=true
              exact rawFrame00Block4816_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4817=true
              exact rawFrame00Block4817_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4818=true
              exact rawFrame00Block4818_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4819=true
              exact rawFrame00Block4819_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4820=true
              exact rawFrame00Block4820_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4821=true
              exact rawFrame00Block4821_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4822=true
              exact rawFrame00Block4822_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4823=true
              exact rawFrame00Block4823_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4824=true
              exact rawFrame00Block4824_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4825=true
              exact rawFrame00Block4825_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4826=true
              exact rawFrame00Block4826_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4827=true
              exact rawFrame00Block4827_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4828=true
              exact rawFrame00Block4828_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4829=true
              exact rawFrame00Block4829_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4830=true
              exact rawFrame00Block4830_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4831=true
              exact rawFrame00Block4831_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00150Lookup b)=true
    rw [show rawPart00150Lookup b=#[] by simp only [rawPart00150Lookup,if_neg hc]]
    rfl

theorem RawPart00150_size (b : Nat) (hb : b<32) : (rawPart00150Lookup b).size=min 256 (1562275-256*(4800+b)) := by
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
              change rawFrame00Block4800.size=min 256 (1562275-256*(4800+0))
              have he : min 256 (1562275-256*(4800+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4800_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4801.size=min 256 (1562275-256*(4800+1))
              have he : min 256 (1562275-256*(4800+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4801_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4802.size=min 256 (1562275-256*(4800+2))
              have he : min 256 (1562275-256*(4800+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4802_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4803.size=min 256 (1562275-256*(4800+3))
              have he : min 256 (1562275-256*(4800+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4803_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4804.size=min 256 (1562275-256*(4800+4))
              have he : min 256 (1562275-256*(4800+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4804_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4805.size=min 256 (1562275-256*(4800+5))
              have he : min 256 (1562275-256*(4800+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4805_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4806.size=min 256 (1562275-256*(4800+6))
              have he : min 256 (1562275-256*(4800+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4806_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4807.size=min 256 (1562275-256*(4800+7))
              have he : min 256 (1562275-256*(4800+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4807_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4808.size=min 256 (1562275-256*(4800+8))
              have he : min 256 (1562275-256*(4800+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4808_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4809.size=min 256 (1562275-256*(4800+9))
              have he : min 256 (1562275-256*(4800+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4809_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4810.size=min 256 (1562275-256*(4800+10))
              have he : min 256 (1562275-256*(4800+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4810_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4811.size=min 256 (1562275-256*(4800+11))
              have he : min 256 (1562275-256*(4800+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4811_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4812.size=min 256 (1562275-256*(4800+12))
              have he : min 256 (1562275-256*(4800+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4812_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4813.size=min 256 (1562275-256*(4800+13))
              have he : min 256 (1562275-256*(4800+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4813_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4814.size=min 256 (1562275-256*(4800+14))
              have he : min 256 (1562275-256*(4800+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4814_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4815.size=min 256 (1562275-256*(4800+15))
              have he : min 256 (1562275-256*(4800+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4815_size_checked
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
              change rawFrame00Block4816.size=min 256 (1562275-256*(4800+16))
              have he : min 256 (1562275-256*(4800+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4816_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4817.size=min 256 (1562275-256*(4800+17))
              have he : min 256 (1562275-256*(4800+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4817_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4818.size=min 256 (1562275-256*(4800+18))
              have he : min 256 (1562275-256*(4800+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4818_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4819.size=min 256 (1562275-256*(4800+19))
              have he : min 256 (1562275-256*(4800+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4819_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4820.size=min 256 (1562275-256*(4800+20))
              have he : min 256 (1562275-256*(4800+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4820_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4821.size=min 256 (1562275-256*(4800+21))
              have he : min 256 (1562275-256*(4800+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4821_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4822.size=min 256 (1562275-256*(4800+22))
              have he : min 256 (1562275-256*(4800+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4822_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4823.size=min 256 (1562275-256*(4800+23))
              have he : min 256 (1562275-256*(4800+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4823_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4824.size=min 256 (1562275-256*(4800+24))
              have he : min 256 (1562275-256*(4800+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4824_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4825.size=min 256 (1562275-256*(4800+25))
              have he : min 256 (1562275-256*(4800+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4825_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4826.size=min 256 (1562275-256*(4800+26))
              have he : min 256 (1562275-256*(4800+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4826_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4827.size=min 256 (1562275-256*(4800+27))
              have he : min 256 (1562275-256*(4800+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4827_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4828.size=min 256 (1562275-256*(4800+28))
              have he : min 256 (1562275-256*(4800+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4828_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4829.size=min 256 (1562275-256*(4800+29))
              have he : min 256 (1562275-256*(4800+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4829_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4830.size=min 256 (1562275-256*(4800+30))
              have he : min 256 (1562275-256*(4800+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4830_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4831.size=min 256 (1562275-256*(4800+31))
              have he : min 256 (1562275-256*(4800+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4831_size_checked
  ·
    have he : 1562275≤256*(4800+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00150Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00150_boundary (b : Nat) (hb : b<32) (hpos : 0<4800+b) (hactive : 256*(4800+b)<1562275) :
    ((if b=0 then rawPart00150Previous else rawPart00150Lookup (b-1))[255]!).singletonWord <
      ((rawPart00150Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4799[255]!).singletonWord<(rawFrame00Block4800[0]!).singletonWord
            have hs : rawFrame00Block4799.size=256 := beq_iff_eq.mp rawFrame00Block4799_size_checked
            have hh := of_decide_eq_true rawFrame00Block4800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4800[255]!).singletonWord<(rawFrame00Block4801[0]!).singletonWord
            have hs : rawFrame00Block4800.size=256 := beq_iff_eq.mp rawFrame00Block4800_size_checked
            have hh := of_decide_eq_true rawFrame00Block4801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4801[255]!).singletonWord<(rawFrame00Block4802[0]!).singletonWord
            have hs : rawFrame00Block4801.size=256 := beq_iff_eq.mp rawFrame00Block4801_size_checked
            have hh := of_decide_eq_true rawFrame00Block4802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4802[255]!).singletonWord<(rawFrame00Block4803[0]!).singletonWord
            have hs : rawFrame00Block4802.size=256 := beq_iff_eq.mp rawFrame00Block4802_size_checked
            have hh := of_decide_eq_true rawFrame00Block4803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4803[255]!).singletonWord<(rawFrame00Block4804[0]!).singletonWord
            have hs : rawFrame00Block4803.size=256 := beq_iff_eq.mp rawFrame00Block4803_size_checked
            have hh := of_decide_eq_true rawFrame00Block4804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4804[255]!).singletonWord<(rawFrame00Block4805[0]!).singletonWord
            have hs : rawFrame00Block4804.size=256 := beq_iff_eq.mp rawFrame00Block4804_size_checked
            have hh := of_decide_eq_true rawFrame00Block4805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4805[255]!).singletonWord<(rawFrame00Block4806[0]!).singletonWord
            have hs : rawFrame00Block4805.size=256 := beq_iff_eq.mp rawFrame00Block4805_size_checked
            have hh := of_decide_eq_true rawFrame00Block4806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4806[255]!).singletonWord<(rawFrame00Block4807[0]!).singletonWord
            have hs : rawFrame00Block4806.size=256 := beq_iff_eq.mp rawFrame00Block4806_size_checked
            have hh := of_decide_eq_true rawFrame00Block4807_boundary_checked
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
            change (rawFrame00Block4807[255]!).singletonWord<(rawFrame00Block4808[0]!).singletonWord
            have hs : rawFrame00Block4807.size=256 := beq_iff_eq.mp rawFrame00Block4807_size_checked
            have hh := of_decide_eq_true rawFrame00Block4808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4808[255]!).singletonWord<(rawFrame00Block4809[0]!).singletonWord
            have hs : rawFrame00Block4808.size=256 := beq_iff_eq.mp rawFrame00Block4808_size_checked
            have hh := of_decide_eq_true rawFrame00Block4809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4809[255]!).singletonWord<(rawFrame00Block4810[0]!).singletonWord
            have hs : rawFrame00Block4809.size=256 := beq_iff_eq.mp rawFrame00Block4809_size_checked
            have hh := of_decide_eq_true rawFrame00Block4810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4810[255]!).singletonWord<(rawFrame00Block4811[0]!).singletonWord
            have hs : rawFrame00Block4810.size=256 := beq_iff_eq.mp rawFrame00Block4810_size_checked
            have hh := of_decide_eq_true rawFrame00Block4811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4811[255]!).singletonWord<(rawFrame00Block4812[0]!).singletonWord
            have hs : rawFrame00Block4811.size=256 := beq_iff_eq.mp rawFrame00Block4811_size_checked
            have hh := of_decide_eq_true rawFrame00Block4812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4812[255]!).singletonWord<(rawFrame00Block4813[0]!).singletonWord
            have hs : rawFrame00Block4812.size=256 := beq_iff_eq.mp rawFrame00Block4812_size_checked
            have hh := of_decide_eq_true rawFrame00Block4813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4813[255]!).singletonWord<(rawFrame00Block4814[0]!).singletonWord
            have hs : rawFrame00Block4813.size=256 := beq_iff_eq.mp rawFrame00Block4813_size_checked
            have hh := of_decide_eq_true rawFrame00Block4814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4814[255]!).singletonWord<(rawFrame00Block4815[0]!).singletonWord
            have hs : rawFrame00Block4814.size=256 := beq_iff_eq.mp rawFrame00Block4814_size_checked
            have hh := of_decide_eq_true rawFrame00Block4815_boundary_checked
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
            change (rawFrame00Block4815[255]!).singletonWord<(rawFrame00Block4816[0]!).singletonWord
            have hs : rawFrame00Block4815.size=256 := beq_iff_eq.mp rawFrame00Block4815_size_checked
            have hh := of_decide_eq_true rawFrame00Block4816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4816[255]!).singletonWord<(rawFrame00Block4817[0]!).singletonWord
            have hs : rawFrame00Block4816.size=256 := beq_iff_eq.mp rawFrame00Block4816_size_checked
            have hh := of_decide_eq_true rawFrame00Block4817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4817[255]!).singletonWord<(rawFrame00Block4818[0]!).singletonWord
            have hs : rawFrame00Block4817.size=256 := beq_iff_eq.mp rawFrame00Block4817_size_checked
            have hh := of_decide_eq_true rawFrame00Block4818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4818[255]!).singletonWord<(rawFrame00Block4819[0]!).singletonWord
            have hs : rawFrame00Block4818.size=256 := beq_iff_eq.mp rawFrame00Block4818_size_checked
            have hh := of_decide_eq_true rawFrame00Block4819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4819[255]!).singletonWord<(rawFrame00Block4820[0]!).singletonWord
            have hs : rawFrame00Block4819.size=256 := beq_iff_eq.mp rawFrame00Block4819_size_checked
            have hh := of_decide_eq_true rawFrame00Block4820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4820[255]!).singletonWord<(rawFrame00Block4821[0]!).singletonWord
            have hs : rawFrame00Block4820.size=256 := beq_iff_eq.mp rawFrame00Block4820_size_checked
            have hh := of_decide_eq_true rawFrame00Block4821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4821[255]!).singletonWord<(rawFrame00Block4822[0]!).singletonWord
            have hs : rawFrame00Block4821.size=256 := beq_iff_eq.mp rawFrame00Block4821_size_checked
            have hh := of_decide_eq_true rawFrame00Block4822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4822[255]!).singletonWord<(rawFrame00Block4823[0]!).singletonWord
            have hs : rawFrame00Block4822.size=256 := beq_iff_eq.mp rawFrame00Block4822_size_checked
            have hh := of_decide_eq_true rawFrame00Block4823_boundary_checked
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
            change (rawFrame00Block4823[255]!).singletonWord<(rawFrame00Block4824[0]!).singletonWord
            have hs : rawFrame00Block4823.size=256 := beq_iff_eq.mp rawFrame00Block4823_size_checked
            have hh := of_decide_eq_true rawFrame00Block4824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4824[255]!).singletonWord<(rawFrame00Block4825[0]!).singletonWord
            have hs : rawFrame00Block4824.size=256 := beq_iff_eq.mp rawFrame00Block4824_size_checked
            have hh := of_decide_eq_true rawFrame00Block4825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4825[255]!).singletonWord<(rawFrame00Block4826[0]!).singletonWord
            have hs : rawFrame00Block4825.size=256 := beq_iff_eq.mp rawFrame00Block4825_size_checked
            have hh := of_decide_eq_true rawFrame00Block4826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4826[255]!).singletonWord<(rawFrame00Block4827[0]!).singletonWord
            have hs : rawFrame00Block4826.size=256 := beq_iff_eq.mp rawFrame00Block4826_size_checked
            have hh := of_decide_eq_true rawFrame00Block4827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4827[255]!).singletonWord<(rawFrame00Block4828[0]!).singletonWord
            have hs : rawFrame00Block4827.size=256 := beq_iff_eq.mp rawFrame00Block4827_size_checked
            have hh := of_decide_eq_true rawFrame00Block4828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4828[255]!).singletonWord<(rawFrame00Block4829[0]!).singletonWord
            have hs : rawFrame00Block4828.size=256 := beq_iff_eq.mp rawFrame00Block4828_size_checked
            have hh := of_decide_eq_true rawFrame00Block4829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4829[255]!).singletonWord<(rawFrame00Block4830[0]!).singletonWord
            have hs : rawFrame00Block4829.size=256 := beq_iff_eq.mp rawFrame00Block4829_size_checked
            have hh := of_decide_eq_true rawFrame00Block4830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4830[255]!).singletonWord<(rawFrame00Block4831[0]!).singletonWord
            have hs : rawFrame00Block4830.size=256 := beq_iff_eq.mp rawFrame00Block4830_size_checked
            have hh := of_decide_eq_true rawFrame00Block4831_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00150_checked
#print axioms RawPart00150_size
#print axioms RawPart00150_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01025Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part025Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part024Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01025_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01025Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0800=true
              exact rawFrame01Block0800_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0801=true
              exact rawFrame01Block0801_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0802=true
              exact rawFrame01Block0802_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0803=true
              exact rawFrame01Block0803_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0804=true
              exact rawFrame01Block0804_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0805=true
              exact rawFrame01Block0805_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0806=true
              exact rawFrame01Block0806_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0807=true
              exact rawFrame01Block0807_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0808=true
              exact rawFrame01Block0808_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0809=true
              exact rawFrame01Block0809_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0810=true
              exact rawFrame01Block0810_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0811=true
              exact rawFrame01Block0811_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0812=true
              exact rawFrame01Block0812_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0813=true
              exact rawFrame01Block0813_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0814=true
              exact rawFrame01Block0814_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0815=true
              exact rawFrame01Block0815_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0816=true
              exact rawFrame01Block0816_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0817=true
              exact rawFrame01Block0817_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0818=true
              exact rawFrame01Block0818_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0819=true
              exact rawFrame01Block0819_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0820=true
              exact rawFrame01Block0820_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0821=true
              exact rawFrame01Block0821_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0822=true
              exact rawFrame01Block0822_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0823=true
              exact rawFrame01Block0823_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0824=true
              exact rawFrame01Block0824_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0825=true
              exact rawFrame01Block0825_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0826=true
              exact rawFrame01Block0826_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0827=true
              exact rawFrame01Block0827_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0828=true
              exact rawFrame01Block0828_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0829=true
              exact rawFrame01Block0829_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0830=true
              exact rawFrame01Block0830_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block0831=true
              exact rawFrame01Block0831_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01025Lookup b)=true
    rw [show rawPart01025Lookup b=#[] by simp only [rawPart01025Lookup,if_neg hc]]
    rfl

theorem RawPart01025_size (b : Nat) (hb : b<32) : (rawPart01025Lookup b).size=min 256 (657800-256*(800+b)) := by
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
              change rawFrame01Block0800.size=min 256 (657800-256*(800+0))
              have he : min 256 (657800-256*(800+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0800_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block0801.size=min 256 (657800-256*(800+1))
              have he : min 256 (657800-256*(800+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0801_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block0802.size=min 256 (657800-256*(800+2))
              have he : min 256 (657800-256*(800+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0802_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block0803.size=min 256 (657800-256*(800+3))
              have he : min 256 (657800-256*(800+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0803_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block0804.size=min 256 (657800-256*(800+4))
              have he : min 256 (657800-256*(800+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0804_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block0805.size=min 256 (657800-256*(800+5))
              have he : min 256 (657800-256*(800+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0805_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block0806.size=min 256 (657800-256*(800+6))
              have he : min 256 (657800-256*(800+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0806_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block0807.size=min 256 (657800-256*(800+7))
              have he : min 256 (657800-256*(800+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0807_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block0808.size=min 256 (657800-256*(800+8))
              have he : min 256 (657800-256*(800+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0808_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block0809.size=min 256 (657800-256*(800+9))
              have he : min 256 (657800-256*(800+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0809_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block0810.size=min 256 (657800-256*(800+10))
              have he : min 256 (657800-256*(800+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0810_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block0811.size=min 256 (657800-256*(800+11))
              have he : min 256 (657800-256*(800+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0811_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block0812.size=min 256 (657800-256*(800+12))
              have he : min 256 (657800-256*(800+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0812_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block0813.size=min 256 (657800-256*(800+13))
              have he : min 256 (657800-256*(800+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0813_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block0814.size=min 256 (657800-256*(800+14))
              have he : min 256 (657800-256*(800+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0814_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block0815.size=min 256 (657800-256*(800+15))
              have he : min 256 (657800-256*(800+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0815_size_checked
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
              change rawFrame01Block0816.size=min 256 (657800-256*(800+16))
              have he : min 256 (657800-256*(800+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0816_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block0817.size=min 256 (657800-256*(800+17))
              have he : min 256 (657800-256*(800+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0817_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block0818.size=min 256 (657800-256*(800+18))
              have he : min 256 (657800-256*(800+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0818_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block0819.size=min 256 (657800-256*(800+19))
              have he : min 256 (657800-256*(800+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0819_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block0820.size=min 256 (657800-256*(800+20))
              have he : min 256 (657800-256*(800+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0820_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block0821.size=min 256 (657800-256*(800+21))
              have he : min 256 (657800-256*(800+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0821_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block0822.size=min 256 (657800-256*(800+22))
              have he : min 256 (657800-256*(800+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0822_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block0823.size=min 256 (657800-256*(800+23))
              have he : min 256 (657800-256*(800+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0823_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block0824.size=min 256 (657800-256*(800+24))
              have he : min 256 (657800-256*(800+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0824_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block0825.size=min 256 (657800-256*(800+25))
              have he : min 256 (657800-256*(800+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0825_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block0826.size=min 256 (657800-256*(800+26))
              have he : min 256 (657800-256*(800+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0826_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block0827.size=min 256 (657800-256*(800+27))
              have he : min 256 (657800-256*(800+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0827_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block0828.size=min 256 (657800-256*(800+28))
              have he : min 256 (657800-256*(800+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0828_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block0829.size=min 256 (657800-256*(800+29))
              have he : min 256 (657800-256*(800+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0829_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block0830.size=min 256 (657800-256*(800+30))
              have he : min 256 (657800-256*(800+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0830_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block0831.size=min 256 (657800-256*(800+31))
              have he : min 256 (657800-256*(800+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block0831_size_checked
  ·
    have he : 657800≤256*(800+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01025Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01025_boundary (b : Nat) (hb : b<32) (hpos : 0<800+b) (hactive : 256*(800+b)<657800) :
    ((if b=0 then rawPart01025Previous else rawPart01025Lookup (b-1))[255]!).singletonWord <
      ((rawPart01025Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block0799[255]!).singletonWord<(rawFrame01Block0800[0]!).singletonWord
            have hs : rawFrame01Block0799.size=256 := beq_iff_eq.mp rawFrame01Block0799_size_checked
            have hh := of_decide_eq_true rawFrame01Block0800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block0800[255]!).singletonWord<(rawFrame01Block0801[0]!).singletonWord
            have hs : rawFrame01Block0800.size=256 := beq_iff_eq.mp rawFrame01Block0800_size_checked
            have hh := of_decide_eq_true rawFrame01Block0801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block0801[255]!).singletonWord<(rawFrame01Block0802[0]!).singletonWord
            have hs : rawFrame01Block0801.size=256 := beq_iff_eq.mp rawFrame01Block0801_size_checked
            have hh := of_decide_eq_true rawFrame01Block0802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block0802[255]!).singletonWord<(rawFrame01Block0803[0]!).singletonWord
            have hs : rawFrame01Block0802.size=256 := beq_iff_eq.mp rawFrame01Block0802_size_checked
            have hh := of_decide_eq_true rawFrame01Block0803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block0803[255]!).singletonWord<(rawFrame01Block0804[0]!).singletonWord
            have hs : rawFrame01Block0803.size=256 := beq_iff_eq.mp rawFrame01Block0803_size_checked
            have hh := of_decide_eq_true rawFrame01Block0804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block0804[255]!).singletonWord<(rawFrame01Block0805[0]!).singletonWord
            have hs : rawFrame01Block0804.size=256 := beq_iff_eq.mp rawFrame01Block0804_size_checked
            have hh := of_decide_eq_true rawFrame01Block0805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block0805[255]!).singletonWord<(rawFrame01Block0806[0]!).singletonWord
            have hs : rawFrame01Block0805.size=256 := beq_iff_eq.mp rawFrame01Block0805_size_checked
            have hh := of_decide_eq_true rawFrame01Block0806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block0806[255]!).singletonWord<(rawFrame01Block0807[0]!).singletonWord
            have hs : rawFrame01Block0806.size=256 := beq_iff_eq.mp rawFrame01Block0806_size_checked
            have hh := of_decide_eq_true rawFrame01Block0807_boundary_checked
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
            change (rawFrame01Block0807[255]!).singletonWord<(rawFrame01Block0808[0]!).singletonWord
            have hs : rawFrame01Block0807.size=256 := beq_iff_eq.mp rawFrame01Block0807_size_checked
            have hh := of_decide_eq_true rawFrame01Block0808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block0808[255]!).singletonWord<(rawFrame01Block0809[0]!).singletonWord
            have hs : rawFrame01Block0808.size=256 := beq_iff_eq.mp rawFrame01Block0808_size_checked
            have hh := of_decide_eq_true rawFrame01Block0809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block0809[255]!).singletonWord<(rawFrame01Block0810[0]!).singletonWord
            have hs : rawFrame01Block0809.size=256 := beq_iff_eq.mp rawFrame01Block0809_size_checked
            have hh := of_decide_eq_true rawFrame01Block0810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block0810[255]!).singletonWord<(rawFrame01Block0811[0]!).singletonWord
            have hs : rawFrame01Block0810.size=256 := beq_iff_eq.mp rawFrame01Block0810_size_checked
            have hh := of_decide_eq_true rawFrame01Block0811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block0811[255]!).singletonWord<(rawFrame01Block0812[0]!).singletonWord
            have hs : rawFrame01Block0811.size=256 := beq_iff_eq.mp rawFrame01Block0811_size_checked
            have hh := of_decide_eq_true rawFrame01Block0812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block0812[255]!).singletonWord<(rawFrame01Block0813[0]!).singletonWord
            have hs : rawFrame01Block0812.size=256 := beq_iff_eq.mp rawFrame01Block0812_size_checked
            have hh := of_decide_eq_true rawFrame01Block0813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block0813[255]!).singletonWord<(rawFrame01Block0814[0]!).singletonWord
            have hs : rawFrame01Block0813.size=256 := beq_iff_eq.mp rawFrame01Block0813_size_checked
            have hh := of_decide_eq_true rawFrame01Block0814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block0814[255]!).singletonWord<(rawFrame01Block0815[0]!).singletonWord
            have hs : rawFrame01Block0814.size=256 := beq_iff_eq.mp rawFrame01Block0814_size_checked
            have hh := of_decide_eq_true rawFrame01Block0815_boundary_checked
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
            change (rawFrame01Block0815[255]!).singletonWord<(rawFrame01Block0816[0]!).singletonWord
            have hs : rawFrame01Block0815.size=256 := beq_iff_eq.mp rawFrame01Block0815_size_checked
            have hh := of_decide_eq_true rawFrame01Block0816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block0816[255]!).singletonWord<(rawFrame01Block0817[0]!).singletonWord
            have hs : rawFrame01Block0816.size=256 := beq_iff_eq.mp rawFrame01Block0816_size_checked
            have hh := of_decide_eq_true rawFrame01Block0817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block0817[255]!).singletonWord<(rawFrame01Block0818[0]!).singletonWord
            have hs : rawFrame01Block0817.size=256 := beq_iff_eq.mp rawFrame01Block0817_size_checked
            have hh := of_decide_eq_true rawFrame01Block0818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block0818[255]!).singletonWord<(rawFrame01Block0819[0]!).singletonWord
            have hs : rawFrame01Block0818.size=256 := beq_iff_eq.mp rawFrame01Block0818_size_checked
            have hh := of_decide_eq_true rawFrame01Block0819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block0819[255]!).singletonWord<(rawFrame01Block0820[0]!).singletonWord
            have hs : rawFrame01Block0819.size=256 := beq_iff_eq.mp rawFrame01Block0819_size_checked
            have hh := of_decide_eq_true rawFrame01Block0820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block0820[255]!).singletonWord<(rawFrame01Block0821[0]!).singletonWord
            have hs : rawFrame01Block0820.size=256 := beq_iff_eq.mp rawFrame01Block0820_size_checked
            have hh := of_decide_eq_true rawFrame01Block0821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block0821[255]!).singletonWord<(rawFrame01Block0822[0]!).singletonWord
            have hs : rawFrame01Block0821.size=256 := beq_iff_eq.mp rawFrame01Block0821_size_checked
            have hh := of_decide_eq_true rawFrame01Block0822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block0822[255]!).singletonWord<(rawFrame01Block0823[0]!).singletonWord
            have hs : rawFrame01Block0822.size=256 := beq_iff_eq.mp rawFrame01Block0822_size_checked
            have hh := of_decide_eq_true rawFrame01Block0823_boundary_checked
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
            change (rawFrame01Block0823[255]!).singletonWord<(rawFrame01Block0824[0]!).singletonWord
            have hs : rawFrame01Block0823.size=256 := beq_iff_eq.mp rawFrame01Block0823_size_checked
            have hh := of_decide_eq_true rawFrame01Block0824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block0824[255]!).singletonWord<(rawFrame01Block0825[0]!).singletonWord
            have hs : rawFrame01Block0824.size=256 := beq_iff_eq.mp rawFrame01Block0824_size_checked
            have hh := of_decide_eq_true rawFrame01Block0825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block0825[255]!).singletonWord<(rawFrame01Block0826[0]!).singletonWord
            have hs : rawFrame01Block0825.size=256 := beq_iff_eq.mp rawFrame01Block0825_size_checked
            have hh := of_decide_eq_true rawFrame01Block0826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block0826[255]!).singletonWord<(rawFrame01Block0827[0]!).singletonWord
            have hs : rawFrame01Block0826.size=256 := beq_iff_eq.mp rawFrame01Block0826_size_checked
            have hh := of_decide_eq_true rawFrame01Block0827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block0827[255]!).singletonWord<(rawFrame01Block0828[0]!).singletonWord
            have hs : rawFrame01Block0827.size=256 := beq_iff_eq.mp rawFrame01Block0827_size_checked
            have hh := of_decide_eq_true rawFrame01Block0828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block0828[255]!).singletonWord<(rawFrame01Block0829[0]!).singletonWord
            have hs : rawFrame01Block0828.size=256 := beq_iff_eq.mp rawFrame01Block0828_size_checked
            have hh := of_decide_eq_true rawFrame01Block0829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block0829[255]!).singletonWord<(rawFrame01Block0830[0]!).singletonWord
            have hs : rawFrame01Block0829.size=256 := beq_iff_eq.mp rawFrame01Block0829_size_checked
            have hh := of_decide_eq_true rawFrame01Block0830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block0830[255]!).singletonWord<(rawFrame01Block0831[0]!).singletonWord
            have hs : rawFrame01Block0830.size=256 := beq_iff_eq.mp rawFrame01Block0830_size_checked
            have hh := of_decide_eq_true rawFrame01Block0831_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01025_checked
#print axioms RawPart01025_size
#print axioms RawPart01025_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00178Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part178Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part177Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00178_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00178Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5696=true
              exact rawFrame00Block5696_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5697=true
              exact rawFrame00Block5697_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5698=true
              exact rawFrame00Block5698_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5699=true
              exact rawFrame00Block5699_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5700=true
              exact rawFrame00Block5700_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5701=true
              exact rawFrame00Block5701_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5702=true
              exact rawFrame00Block5702_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5703=true
              exact rawFrame00Block5703_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5704=true
              exact rawFrame00Block5704_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5705=true
              exact rawFrame00Block5705_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5706=true
              exact rawFrame00Block5706_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5707=true
              exact rawFrame00Block5707_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5708=true
              exact rawFrame00Block5708_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5709=true
              exact rawFrame00Block5709_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5710=true
              exact rawFrame00Block5710_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5711=true
              exact rawFrame00Block5711_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5712=true
              exact rawFrame00Block5712_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5713=true
              exact rawFrame00Block5713_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5714=true
              exact rawFrame00Block5714_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5715=true
              exact rawFrame00Block5715_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5716=true
              exact rawFrame00Block5716_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5717=true
              exact rawFrame00Block5717_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5718=true
              exact rawFrame00Block5718_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5719=true
              exact rawFrame00Block5719_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5720=true
              exact rawFrame00Block5720_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5721=true
              exact rawFrame00Block5721_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5722=true
              exact rawFrame00Block5722_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5723=true
              exact rawFrame00Block5723_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5724=true
              exact rawFrame00Block5724_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5725=true
              exact rawFrame00Block5725_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5726=true
              exact rawFrame00Block5726_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5727=true
              exact rawFrame00Block5727_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00178Lookup b)=true
    rw [show rawPart00178Lookup b=#[] by simp only [rawPart00178Lookup,if_neg hc]]
    rfl

theorem RawPart00178_size (b : Nat) (hb : b<32) : (rawPart00178Lookup b).size=min 256 (1562275-256*(5696+b)) := by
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
              change rawFrame00Block5696.size=min 256 (1562275-256*(5696+0))
              have he : min 256 (1562275-256*(5696+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5696_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5697.size=min 256 (1562275-256*(5696+1))
              have he : min 256 (1562275-256*(5696+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5697_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5698.size=min 256 (1562275-256*(5696+2))
              have he : min 256 (1562275-256*(5696+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5698_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5699.size=min 256 (1562275-256*(5696+3))
              have he : min 256 (1562275-256*(5696+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5699_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5700.size=min 256 (1562275-256*(5696+4))
              have he : min 256 (1562275-256*(5696+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5700_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5701.size=min 256 (1562275-256*(5696+5))
              have he : min 256 (1562275-256*(5696+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5701_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5702.size=min 256 (1562275-256*(5696+6))
              have he : min 256 (1562275-256*(5696+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5702_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5703.size=min 256 (1562275-256*(5696+7))
              have he : min 256 (1562275-256*(5696+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5703_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5704.size=min 256 (1562275-256*(5696+8))
              have he : min 256 (1562275-256*(5696+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5704_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5705.size=min 256 (1562275-256*(5696+9))
              have he : min 256 (1562275-256*(5696+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5705_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5706.size=min 256 (1562275-256*(5696+10))
              have he : min 256 (1562275-256*(5696+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5706_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5707.size=min 256 (1562275-256*(5696+11))
              have he : min 256 (1562275-256*(5696+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5707_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5708.size=min 256 (1562275-256*(5696+12))
              have he : min 256 (1562275-256*(5696+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5708_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5709.size=min 256 (1562275-256*(5696+13))
              have he : min 256 (1562275-256*(5696+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5709_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5710.size=min 256 (1562275-256*(5696+14))
              have he : min 256 (1562275-256*(5696+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5710_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5711.size=min 256 (1562275-256*(5696+15))
              have he : min 256 (1562275-256*(5696+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5711_size_checked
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
              change rawFrame00Block5712.size=min 256 (1562275-256*(5696+16))
              have he : min 256 (1562275-256*(5696+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5712_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5713.size=min 256 (1562275-256*(5696+17))
              have he : min 256 (1562275-256*(5696+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5713_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5714.size=min 256 (1562275-256*(5696+18))
              have he : min 256 (1562275-256*(5696+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5714_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5715.size=min 256 (1562275-256*(5696+19))
              have he : min 256 (1562275-256*(5696+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5715_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5716.size=min 256 (1562275-256*(5696+20))
              have he : min 256 (1562275-256*(5696+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5716_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5717.size=min 256 (1562275-256*(5696+21))
              have he : min 256 (1562275-256*(5696+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5717_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5718.size=min 256 (1562275-256*(5696+22))
              have he : min 256 (1562275-256*(5696+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5718_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5719.size=min 256 (1562275-256*(5696+23))
              have he : min 256 (1562275-256*(5696+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5719_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5720.size=min 256 (1562275-256*(5696+24))
              have he : min 256 (1562275-256*(5696+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5720_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5721.size=min 256 (1562275-256*(5696+25))
              have he : min 256 (1562275-256*(5696+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5721_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5722.size=min 256 (1562275-256*(5696+26))
              have he : min 256 (1562275-256*(5696+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5722_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5723.size=min 256 (1562275-256*(5696+27))
              have he : min 256 (1562275-256*(5696+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5723_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5724.size=min 256 (1562275-256*(5696+28))
              have he : min 256 (1562275-256*(5696+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5724_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5725.size=min 256 (1562275-256*(5696+29))
              have he : min 256 (1562275-256*(5696+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5725_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5726.size=min 256 (1562275-256*(5696+30))
              have he : min 256 (1562275-256*(5696+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5726_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5727.size=min 256 (1562275-256*(5696+31))
              have he : min 256 (1562275-256*(5696+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5727_size_checked
  ·
    have he : 1562275≤256*(5696+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00178Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00178_boundary (b : Nat) (hb : b<32) (hpos : 0<5696+b) (hactive : 256*(5696+b)<1562275) :
    ((if b=0 then rawPart00178Previous else rawPart00178Lookup (b-1))[255]!).singletonWord <
      ((rawPart00178Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5695[255]!).singletonWord<(rawFrame00Block5696[0]!).singletonWord
            have hs : rawFrame00Block5695.size=256 := beq_iff_eq.mp rawFrame00Block5695_size_checked
            have hh := of_decide_eq_true rawFrame00Block5696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5696[255]!).singletonWord<(rawFrame00Block5697[0]!).singletonWord
            have hs : rawFrame00Block5696.size=256 := beq_iff_eq.mp rawFrame00Block5696_size_checked
            have hh := of_decide_eq_true rawFrame00Block5697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5697[255]!).singletonWord<(rawFrame00Block5698[0]!).singletonWord
            have hs : rawFrame00Block5697.size=256 := beq_iff_eq.mp rawFrame00Block5697_size_checked
            have hh := of_decide_eq_true rawFrame00Block5698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5698[255]!).singletonWord<(rawFrame00Block5699[0]!).singletonWord
            have hs : rawFrame00Block5698.size=256 := beq_iff_eq.mp rawFrame00Block5698_size_checked
            have hh := of_decide_eq_true rawFrame00Block5699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5699[255]!).singletonWord<(rawFrame00Block5700[0]!).singletonWord
            have hs : rawFrame00Block5699.size=256 := beq_iff_eq.mp rawFrame00Block5699_size_checked
            have hh := of_decide_eq_true rawFrame00Block5700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5700[255]!).singletonWord<(rawFrame00Block5701[0]!).singletonWord
            have hs : rawFrame00Block5700.size=256 := beq_iff_eq.mp rawFrame00Block5700_size_checked
            have hh := of_decide_eq_true rawFrame00Block5701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5701[255]!).singletonWord<(rawFrame00Block5702[0]!).singletonWord
            have hs : rawFrame00Block5701.size=256 := beq_iff_eq.mp rawFrame00Block5701_size_checked
            have hh := of_decide_eq_true rawFrame00Block5702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5702[255]!).singletonWord<(rawFrame00Block5703[0]!).singletonWord
            have hs : rawFrame00Block5702.size=256 := beq_iff_eq.mp rawFrame00Block5702_size_checked
            have hh := of_decide_eq_true rawFrame00Block5703_boundary_checked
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
            change (rawFrame00Block5703[255]!).singletonWord<(rawFrame00Block5704[0]!).singletonWord
            have hs : rawFrame00Block5703.size=256 := beq_iff_eq.mp rawFrame00Block5703_size_checked
            have hh := of_decide_eq_true rawFrame00Block5704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5704[255]!).singletonWord<(rawFrame00Block5705[0]!).singletonWord
            have hs : rawFrame00Block5704.size=256 := beq_iff_eq.mp rawFrame00Block5704_size_checked
            have hh := of_decide_eq_true rawFrame00Block5705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5705[255]!).singletonWord<(rawFrame00Block5706[0]!).singletonWord
            have hs : rawFrame00Block5705.size=256 := beq_iff_eq.mp rawFrame00Block5705_size_checked
            have hh := of_decide_eq_true rawFrame00Block5706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5706[255]!).singletonWord<(rawFrame00Block5707[0]!).singletonWord
            have hs : rawFrame00Block5706.size=256 := beq_iff_eq.mp rawFrame00Block5706_size_checked
            have hh := of_decide_eq_true rawFrame00Block5707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5707[255]!).singletonWord<(rawFrame00Block5708[0]!).singletonWord
            have hs : rawFrame00Block5707.size=256 := beq_iff_eq.mp rawFrame00Block5707_size_checked
            have hh := of_decide_eq_true rawFrame00Block5708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5708[255]!).singletonWord<(rawFrame00Block5709[0]!).singletonWord
            have hs : rawFrame00Block5708.size=256 := beq_iff_eq.mp rawFrame00Block5708_size_checked
            have hh := of_decide_eq_true rawFrame00Block5709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5709[255]!).singletonWord<(rawFrame00Block5710[0]!).singletonWord
            have hs : rawFrame00Block5709.size=256 := beq_iff_eq.mp rawFrame00Block5709_size_checked
            have hh := of_decide_eq_true rawFrame00Block5710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5710[255]!).singletonWord<(rawFrame00Block5711[0]!).singletonWord
            have hs : rawFrame00Block5710.size=256 := beq_iff_eq.mp rawFrame00Block5710_size_checked
            have hh := of_decide_eq_true rawFrame00Block5711_boundary_checked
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
            change (rawFrame00Block5711[255]!).singletonWord<(rawFrame00Block5712[0]!).singletonWord
            have hs : rawFrame00Block5711.size=256 := beq_iff_eq.mp rawFrame00Block5711_size_checked
            have hh := of_decide_eq_true rawFrame00Block5712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5712[255]!).singletonWord<(rawFrame00Block5713[0]!).singletonWord
            have hs : rawFrame00Block5712.size=256 := beq_iff_eq.mp rawFrame00Block5712_size_checked
            have hh := of_decide_eq_true rawFrame00Block5713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5713[255]!).singletonWord<(rawFrame00Block5714[0]!).singletonWord
            have hs : rawFrame00Block5713.size=256 := beq_iff_eq.mp rawFrame00Block5713_size_checked
            have hh := of_decide_eq_true rawFrame00Block5714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5714[255]!).singletonWord<(rawFrame00Block5715[0]!).singletonWord
            have hs : rawFrame00Block5714.size=256 := beq_iff_eq.mp rawFrame00Block5714_size_checked
            have hh := of_decide_eq_true rawFrame00Block5715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5715[255]!).singletonWord<(rawFrame00Block5716[0]!).singletonWord
            have hs : rawFrame00Block5715.size=256 := beq_iff_eq.mp rawFrame00Block5715_size_checked
            have hh := of_decide_eq_true rawFrame00Block5716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5716[255]!).singletonWord<(rawFrame00Block5717[0]!).singletonWord
            have hs : rawFrame00Block5716.size=256 := beq_iff_eq.mp rawFrame00Block5716_size_checked
            have hh := of_decide_eq_true rawFrame00Block5717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5717[255]!).singletonWord<(rawFrame00Block5718[0]!).singletonWord
            have hs : rawFrame00Block5717.size=256 := beq_iff_eq.mp rawFrame00Block5717_size_checked
            have hh := of_decide_eq_true rawFrame00Block5718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5718[255]!).singletonWord<(rawFrame00Block5719[0]!).singletonWord
            have hs : rawFrame00Block5718.size=256 := beq_iff_eq.mp rawFrame00Block5718_size_checked
            have hh := of_decide_eq_true rawFrame00Block5719_boundary_checked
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
            change (rawFrame00Block5719[255]!).singletonWord<(rawFrame00Block5720[0]!).singletonWord
            have hs : rawFrame00Block5719.size=256 := beq_iff_eq.mp rawFrame00Block5719_size_checked
            have hh := of_decide_eq_true rawFrame00Block5720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5720[255]!).singletonWord<(rawFrame00Block5721[0]!).singletonWord
            have hs : rawFrame00Block5720.size=256 := beq_iff_eq.mp rawFrame00Block5720_size_checked
            have hh := of_decide_eq_true rawFrame00Block5721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5721[255]!).singletonWord<(rawFrame00Block5722[0]!).singletonWord
            have hs : rawFrame00Block5721.size=256 := beq_iff_eq.mp rawFrame00Block5721_size_checked
            have hh := of_decide_eq_true rawFrame00Block5722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5722[255]!).singletonWord<(rawFrame00Block5723[0]!).singletonWord
            have hs : rawFrame00Block5722.size=256 := beq_iff_eq.mp rawFrame00Block5722_size_checked
            have hh := of_decide_eq_true rawFrame00Block5723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5723[255]!).singletonWord<(rawFrame00Block5724[0]!).singletonWord
            have hs : rawFrame00Block5723.size=256 := beq_iff_eq.mp rawFrame00Block5723_size_checked
            have hh := of_decide_eq_true rawFrame00Block5724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5724[255]!).singletonWord<(rawFrame00Block5725[0]!).singletonWord
            have hs : rawFrame00Block5724.size=256 := beq_iff_eq.mp rawFrame00Block5724_size_checked
            have hh := of_decide_eq_true rawFrame00Block5725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5725[255]!).singletonWord<(rawFrame00Block5726[0]!).singletonWord
            have hs : rawFrame00Block5725.size=256 := beq_iff_eq.mp rawFrame00Block5725_size_checked
            have hh := of_decide_eq_true rawFrame00Block5726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5726[255]!).singletonWord<(rawFrame00Block5727[0]!).singletonWord
            have hs : rawFrame00Block5726.size=256 := beq_iff_eq.mp rawFrame00Block5726_size_checked
            have hh := of_decide_eq_true rawFrame00Block5727_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00178_checked
#print axioms RawPart00178_size
#print axioms RawPart00178_boundary

end TanukiP62.RawSyndromeCover.CertificateData

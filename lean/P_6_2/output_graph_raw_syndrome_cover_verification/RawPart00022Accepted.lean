import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00022Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part022Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part021Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00022_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00022Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0704=true
              exact rawFrame00Block0704_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0705=true
              exact rawFrame00Block0705_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0706=true
              exact rawFrame00Block0706_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0707=true
              exact rawFrame00Block0707_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0708=true
              exact rawFrame00Block0708_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0709=true
              exact rawFrame00Block0709_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0710=true
              exact rawFrame00Block0710_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0711=true
              exact rawFrame00Block0711_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0712=true
              exact rawFrame00Block0712_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0713=true
              exact rawFrame00Block0713_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0714=true
              exact rawFrame00Block0714_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0715=true
              exact rawFrame00Block0715_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0716=true
              exact rawFrame00Block0716_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0717=true
              exact rawFrame00Block0717_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0718=true
              exact rawFrame00Block0718_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0719=true
              exact rawFrame00Block0719_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0720=true
              exact rawFrame00Block0720_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0721=true
              exact rawFrame00Block0721_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0722=true
              exact rawFrame00Block0722_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0723=true
              exact rawFrame00Block0723_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0724=true
              exact rawFrame00Block0724_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0725=true
              exact rawFrame00Block0725_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0726=true
              exact rawFrame00Block0726_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0727=true
              exact rawFrame00Block0727_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0728=true
              exact rawFrame00Block0728_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0729=true
              exact rawFrame00Block0729_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0730=true
              exact rawFrame00Block0730_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0731=true
              exact rawFrame00Block0731_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0732=true
              exact rawFrame00Block0732_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0733=true
              exact rawFrame00Block0733_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0734=true
              exact rawFrame00Block0734_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0735=true
              exact rawFrame00Block0735_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00022Lookup b)=true
    rw [show rawPart00022Lookup b=#[] by simp only [rawPart00022Lookup,if_neg hc]]
    rfl

theorem RawPart00022_size (b : Nat) (hb : b<32) : (rawPart00022Lookup b).size=min 256 (1562275-256*(704+b)) := by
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
              change rawFrame00Block0704.size=min 256 (1562275-256*(704+0))
              have he : min 256 (1562275-256*(704+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0704_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0705.size=min 256 (1562275-256*(704+1))
              have he : min 256 (1562275-256*(704+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0705_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0706.size=min 256 (1562275-256*(704+2))
              have he : min 256 (1562275-256*(704+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0706_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0707.size=min 256 (1562275-256*(704+3))
              have he : min 256 (1562275-256*(704+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0707_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0708.size=min 256 (1562275-256*(704+4))
              have he : min 256 (1562275-256*(704+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0708_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0709.size=min 256 (1562275-256*(704+5))
              have he : min 256 (1562275-256*(704+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0709_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0710.size=min 256 (1562275-256*(704+6))
              have he : min 256 (1562275-256*(704+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0710_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0711.size=min 256 (1562275-256*(704+7))
              have he : min 256 (1562275-256*(704+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0711_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0712.size=min 256 (1562275-256*(704+8))
              have he : min 256 (1562275-256*(704+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0712_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0713.size=min 256 (1562275-256*(704+9))
              have he : min 256 (1562275-256*(704+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0713_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0714.size=min 256 (1562275-256*(704+10))
              have he : min 256 (1562275-256*(704+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0714_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0715.size=min 256 (1562275-256*(704+11))
              have he : min 256 (1562275-256*(704+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0715_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0716.size=min 256 (1562275-256*(704+12))
              have he : min 256 (1562275-256*(704+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0716_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0717.size=min 256 (1562275-256*(704+13))
              have he : min 256 (1562275-256*(704+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0717_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0718.size=min 256 (1562275-256*(704+14))
              have he : min 256 (1562275-256*(704+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0718_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0719.size=min 256 (1562275-256*(704+15))
              have he : min 256 (1562275-256*(704+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0719_size_checked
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
              change rawFrame00Block0720.size=min 256 (1562275-256*(704+16))
              have he : min 256 (1562275-256*(704+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0720_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0721.size=min 256 (1562275-256*(704+17))
              have he : min 256 (1562275-256*(704+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0721_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0722.size=min 256 (1562275-256*(704+18))
              have he : min 256 (1562275-256*(704+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0722_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0723.size=min 256 (1562275-256*(704+19))
              have he : min 256 (1562275-256*(704+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0723_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0724.size=min 256 (1562275-256*(704+20))
              have he : min 256 (1562275-256*(704+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0724_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0725.size=min 256 (1562275-256*(704+21))
              have he : min 256 (1562275-256*(704+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0725_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0726.size=min 256 (1562275-256*(704+22))
              have he : min 256 (1562275-256*(704+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0726_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0727.size=min 256 (1562275-256*(704+23))
              have he : min 256 (1562275-256*(704+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0727_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0728.size=min 256 (1562275-256*(704+24))
              have he : min 256 (1562275-256*(704+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0728_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0729.size=min 256 (1562275-256*(704+25))
              have he : min 256 (1562275-256*(704+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0729_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0730.size=min 256 (1562275-256*(704+26))
              have he : min 256 (1562275-256*(704+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0730_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0731.size=min 256 (1562275-256*(704+27))
              have he : min 256 (1562275-256*(704+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0731_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0732.size=min 256 (1562275-256*(704+28))
              have he : min 256 (1562275-256*(704+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0732_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0733.size=min 256 (1562275-256*(704+29))
              have he : min 256 (1562275-256*(704+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0733_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0734.size=min 256 (1562275-256*(704+30))
              have he : min 256 (1562275-256*(704+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0734_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0735.size=min 256 (1562275-256*(704+31))
              have he : min 256 (1562275-256*(704+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0735_size_checked
  ·
    have he : 1562275≤256*(704+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00022Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00022_boundary (b : Nat) (hb : b<32) (hpos : 0<704+b) (hactive : 256*(704+b)<1562275) :
    ((if b=0 then rawPart00022Previous else rawPart00022Lookup (b-1))[255]!).singletonWord <
      ((rawPart00022Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0703[255]!).singletonWord<(rawFrame00Block0704[0]!).singletonWord
            have hs : rawFrame00Block0703.size=256 := beq_iff_eq.mp rawFrame00Block0703_size_checked
            have hh := of_decide_eq_true rawFrame00Block0704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0704[255]!).singletonWord<(rawFrame00Block0705[0]!).singletonWord
            have hs : rawFrame00Block0704.size=256 := beq_iff_eq.mp rawFrame00Block0704_size_checked
            have hh := of_decide_eq_true rawFrame00Block0705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0705[255]!).singletonWord<(rawFrame00Block0706[0]!).singletonWord
            have hs : rawFrame00Block0705.size=256 := beq_iff_eq.mp rawFrame00Block0705_size_checked
            have hh := of_decide_eq_true rawFrame00Block0706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0706[255]!).singletonWord<(rawFrame00Block0707[0]!).singletonWord
            have hs : rawFrame00Block0706.size=256 := beq_iff_eq.mp rawFrame00Block0706_size_checked
            have hh := of_decide_eq_true rawFrame00Block0707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0707[255]!).singletonWord<(rawFrame00Block0708[0]!).singletonWord
            have hs : rawFrame00Block0707.size=256 := beq_iff_eq.mp rawFrame00Block0707_size_checked
            have hh := of_decide_eq_true rawFrame00Block0708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0708[255]!).singletonWord<(rawFrame00Block0709[0]!).singletonWord
            have hs : rawFrame00Block0708.size=256 := beq_iff_eq.mp rawFrame00Block0708_size_checked
            have hh := of_decide_eq_true rawFrame00Block0709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0709[255]!).singletonWord<(rawFrame00Block0710[0]!).singletonWord
            have hs : rawFrame00Block0709.size=256 := beq_iff_eq.mp rawFrame00Block0709_size_checked
            have hh := of_decide_eq_true rawFrame00Block0710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0710[255]!).singletonWord<(rawFrame00Block0711[0]!).singletonWord
            have hs : rawFrame00Block0710.size=256 := beq_iff_eq.mp rawFrame00Block0710_size_checked
            have hh := of_decide_eq_true rawFrame00Block0711_boundary_checked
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
            change (rawFrame00Block0711[255]!).singletonWord<(rawFrame00Block0712[0]!).singletonWord
            have hs : rawFrame00Block0711.size=256 := beq_iff_eq.mp rawFrame00Block0711_size_checked
            have hh := of_decide_eq_true rawFrame00Block0712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0712[255]!).singletonWord<(rawFrame00Block0713[0]!).singletonWord
            have hs : rawFrame00Block0712.size=256 := beq_iff_eq.mp rawFrame00Block0712_size_checked
            have hh := of_decide_eq_true rawFrame00Block0713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0713[255]!).singletonWord<(rawFrame00Block0714[0]!).singletonWord
            have hs : rawFrame00Block0713.size=256 := beq_iff_eq.mp rawFrame00Block0713_size_checked
            have hh := of_decide_eq_true rawFrame00Block0714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0714[255]!).singletonWord<(rawFrame00Block0715[0]!).singletonWord
            have hs : rawFrame00Block0714.size=256 := beq_iff_eq.mp rawFrame00Block0714_size_checked
            have hh := of_decide_eq_true rawFrame00Block0715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0715[255]!).singletonWord<(rawFrame00Block0716[0]!).singletonWord
            have hs : rawFrame00Block0715.size=256 := beq_iff_eq.mp rawFrame00Block0715_size_checked
            have hh := of_decide_eq_true rawFrame00Block0716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0716[255]!).singletonWord<(rawFrame00Block0717[0]!).singletonWord
            have hs : rawFrame00Block0716.size=256 := beq_iff_eq.mp rawFrame00Block0716_size_checked
            have hh := of_decide_eq_true rawFrame00Block0717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0717[255]!).singletonWord<(rawFrame00Block0718[0]!).singletonWord
            have hs : rawFrame00Block0717.size=256 := beq_iff_eq.mp rawFrame00Block0717_size_checked
            have hh := of_decide_eq_true rawFrame00Block0718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0718[255]!).singletonWord<(rawFrame00Block0719[0]!).singletonWord
            have hs : rawFrame00Block0718.size=256 := beq_iff_eq.mp rawFrame00Block0718_size_checked
            have hh := of_decide_eq_true rawFrame00Block0719_boundary_checked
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
            change (rawFrame00Block0719[255]!).singletonWord<(rawFrame00Block0720[0]!).singletonWord
            have hs : rawFrame00Block0719.size=256 := beq_iff_eq.mp rawFrame00Block0719_size_checked
            have hh := of_decide_eq_true rawFrame00Block0720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0720[255]!).singletonWord<(rawFrame00Block0721[0]!).singletonWord
            have hs : rawFrame00Block0720.size=256 := beq_iff_eq.mp rawFrame00Block0720_size_checked
            have hh := of_decide_eq_true rawFrame00Block0721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0721[255]!).singletonWord<(rawFrame00Block0722[0]!).singletonWord
            have hs : rawFrame00Block0721.size=256 := beq_iff_eq.mp rawFrame00Block0721_size_checked
            have hh := of_decide_eq_true rawFrame00Block0722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0722[255]!).singletonWord<(rawFrame00Block0723[0]!).singletonWord
            have hs : rawFrame00Block0722.size=256 := beq_iff_eq.mp rawFrame00Block0722_size_checked
            have hh := of_decide_eq_true rawFrame00Block0723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0723[255]!).singletonWord<(rawFrame00Block0724[0]!).singletonWord
            have hs : rawFrame00Block0723.size=256 := beq_iff_eq.mp rawFrame00Block0723_size_checked
            have hh := of_decide_eq_true rawFrame00Block0724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0724[255]!).singletonWord<(rawFrame00Block0725[0]!).singletonWord
            have hs : rawFrame00Block0724.size=256 := beq_iff_eq.mp rawFrame00Block0724_size_checked
            have hh := of_decide_eq_true rawFrame00Block0725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0725[255]!).singletonWord<(rawFrame00Block0726[0]!).singletonWord
            have hs : rawFrame00Block0725.size=256 := beq_iff_eq.mp rawFrame00Block0725_size_checked
            have hh := of_decide_eq_true rawFrame00Block0726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0726[255]!).singletonWord<(rawFrame00Block0727[0]!).singletonWord
            have hs : rawFrame00Block0726.size=256 := beq_iff_eq.mp rawFrame00Block0726_size_checked
            have hh := of_decide_eq_true rawFrame00Block0727_boundary_checked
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
            change (rawFrame00Block0727[255]!).singletonWord<(rawFrame00Block0728[0]!).singletonWord
            have hs : rawFrame00Block0727.size=256 := beq_iff_eq.mp rawFrame00Block0727_size_checked
            have hh := of_decide_eq_true rawFrame00Block0728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0728[255]!).singletonWord<(rawFrame00Block0729[0]!).singletonWord
            have hs : rawFrame00Block0728.size=256 := beq_iff_eq.mp rawFrame00Block0728_size_checked
            have hh := of_decide_eq_true rawFrame00Block0729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0729[255]!).singletonWord<(rawFrame00Block0730[0]!).singletonWord
            have hs : rawFrame00Block0729.size=256 := beq_iff_eq.mp rawFrame00Block0729_size_checked
            have hh := of_decide_eq_true rawFrame00Block0730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0730[255]!).singletonWord<(rawFrame00Block0731[0]!).singletonWord
            have hs : rawFrame00Block0730.size=256 := beq_iff_eq.mp rawFrame00Block0730_size_checked
            have hh := of_decide_eq_true rawFrame00Block0731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0731[255]!).singletonWord<(rawFrame00Block0732[0]!).singletonWord
            have hs : rawFrame00Block0731.size=256 := beq_iff_eq.mp rawFrame00Block0731_size_checked
            have hh := of_decide_eq_true rawFrame00Block0732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0732[255]!).singletonWord<(rawFrame00Block0733[0]!).singletonWord
            have hs : rawFrame00Block0732.size=256 := beq_iff_eq.mp rawFrame00Block0732_size_checked
            have hh := of_decide_eq_true rawFrame00Block0733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0733[255]!).singletonWord<(rawFrame00Block0734[0]!).singletonWord
            have hs : rawFrame00Block0733.size=256 := beq_iff_eq.mp rawFrame00Block0733_size_checked
            have hh := of_decide_eq_true rawFrame00Block0734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0734[255]!).singletonWord<(rawFrame00Block0735[0]!).singletonWord
            have hs : rawFrame00Block0734.size=256 := beq_iff_eq.mp rawFrame00Block0734_size_checked
            have hh := of_decide_eq_true rawFrame00Block0735_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00022_checked
#print axioms RawPart00022_size
#print axioms RawPart00022_boundary

end TanukiP62.RawSyndromeCover.CertificateData

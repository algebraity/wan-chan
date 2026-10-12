import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00175Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part175Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part174Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00175_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00175Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5600=true
              exact rawFrame00Block5600_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5601=true
              exact rawFrame00Block5601_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5602=true
              exact rawFrame00Block5602_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5603=true
              exact rawFrame00Block5603_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5604=true
              exact rawFrame00Block5604_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5605=true
              exact rawFrame00Block5605_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5606=true
              exact rawFrame00Block5606_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5607=true
              exact rawFrame00Block5607_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5608=true
              exact rawFrame00Block5608_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5609=true
              exact rawFrame00Block5609_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5610=true
              exact rawFrame00Block5610_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5611=true
              exact rawFrame00Block5611_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5612=true
              exact rawFrame00Block5612_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5613=true
              exact rawFrame00Block5613_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5614=true
              exact rawFrame00Block5614_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5615=true
              exact rawFrame00Block5615_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5616=true
              exact rawFrame00Block5616_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5617=true
              exact rawFrame00Block5617_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5618=true
              exact rawFrame00Block5618_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5619=true
              exact rawFrame00Block5619_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5620=true
              exact rawFrame00Block5620_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5621=true
              exact rawFrame00Block5621_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5622=true
              exact rawFrame00Block5622_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5623=true
              exact rawFrame00Block5623_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5624=true
              exact rawFrame00Block5624_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5625=true
              exact rawFrame00Block5625_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5626=true
              exact rawFrame00Block5626_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5627=true
              exact rawFrame00Block5627_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5628=true
              exact rawFrame00Block5628_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5629=true
              exact rawFrame00Block5629_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5630=true
              exact rawFrame00Block5630_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5631=true
              exact rawFrame00Block5631_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00175Lookup b)=true
    rw [show rawPart00175Lookup b=#[] by simp only [rawPart00175Lookup,if_neg hc]]
    rfl

theorem RawPart00175_size (b : Nat) (hb : b<32) : (rawPart00175Lookup b).size=min 256 (1562275-256*(5600+b)) := by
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
              change rawFrame00Block5600.size=min 256 (1562275-256*(5600+0))
              have he : min 256 (1562275-256*(5600+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5600_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5601.size=min 256 (1562275-256*(5600+1))
              have he : min 256 (1562275-256*(5600+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5601_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5602.size=min 256 (1562275-256*(5600+2))
              have he : min 256 (1562275-256*(5600+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5602_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5603.size=min 256 (1562275-256*(5600+3))
              have he : min 256 (1562275-256*(5600+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5603_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5604.size=min 256 (1562275-256*(5600+4))
              have he : min 256 (1562275-256*(5600+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5604_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5605.size=min 256 (1562275-256*(5600+5))
              have he : min 256 (1562275-256*(5600+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5605_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5606.size=min 256 (1562275-256*(5600+6))
              have he : min 256 (1562275-256*(5600+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5606_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5607.size=min 256 (1562275-256*(5600+7))
              have he : min 256 (1562275-256*(5600+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5607_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5608.size=min 256 (1562275-256*(5600+8))
              have he : min 256 (1562275-256*(5600+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5608_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5609.size=min 256 (1562275-256*(5600+9))
              have he : min 256 (1562275-256*(5600+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5609_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5610.size=min 256 (1562275-256*(5600+10))
              have he : min 256 (1562275-256*(5600+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5610_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5611.size=min 256 (1562275-256*(5600+11))
              have he : min 256 (1562275-256*(5600+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5611_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5612.size=min 256 (1562275-256*(5600+12))
              have he : min 256 (1562275-256*(5600+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5612_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5613.size=min 256 (1562275-256*(5600+13))
              have he : min 256 (1562275-256*(5600+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5613_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5614.size=min 256 (1562275-256*(5600+14))
              have he : min 256 (1562275-256*(5600+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5614_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5615.size=min 256 (1562275-256*(5600+15))
              have he : min 256 (1562275-256*(5600+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5615_size_checked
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
              change rawFrame00Block5616.size=min 256 (1562275-256*(5600+16))
              have he : min 256 (1562275-256*(5600+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5616_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5617.size=min 256 (1562275-256*(5600+17))
              have he : min 256 (1562275-256*(5600+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5617_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5618.size=min 256 (1562275-256*(5600+18))
              have he : min 256 (1562275-256*(5600+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5618_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5619.size=min 256 (1562275-256*(5600+19))
              have he : min 256 (1562275-256*(5600+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5619_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5620.size=min 256 (1562275-256*(5600+20))
              have he : min 256 (1562275-256*(5600+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5620_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5621.size=min 256 (1562275-256*(5600+21))
              have he : min 256 (1562275-256*(5600+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5621_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5622.size=min 256 (1562275-256*(5600+22))
              have he : min 256 (1562275-256*(5600+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5622_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5623.size=min 256 (1562275-256*(5600+23))
              have he : min 256 (1562275-256*(5600+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5623_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5624.size=min 256 (1562275-256*(5600+24))
              have he : min 256 (1562275-256*(5600+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5624_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5625.size=min 256 (1562275-256*(5600+25))
              have he : min 256 (1562275-256*(5600+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5625_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5626.size=min 256 (1562275-256*(5600+26))
              have he : min 256 (1562275-256*(5600+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5626_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5627.size=min 256 (1562275-256*(5600+27))
              have he : min 256 (1562275-256*(5600+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5627_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5628.size=min 256 (1562275-256*(5600+28))
              have he : min 256 (1562275-256*(5600+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5628_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5629.size=min 256 (1562275-256*(5600+29))
              have he : min 256 (1562275-256*(5600+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5629_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5630.size=min 256 (1562275-256*(5600+30))
              have he : min 256 (1562275-256*(5600+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5630_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5631.size=min 256 (1562275-256*(5600+31))
              have he : min 256 (1562275-256*(5600+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5631_size_checked
  ·
    have he : 1562275≤256*(5600+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00175Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00175_boundary (b : Nat) (hb : b<32) (hpos : 0<5600+b) (hactive : 256*(5600+b)<1562275) :
    ((if b=0 then rawPart00175Previous else rawPart00175Lookup (b-1))[255]!).singletonWord <
      ((rawPart00175Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5599[255]!).singletonWord<(rawFrame00Block5600[0]!).singletonWord
            have hs : rawFrame00Block5599.size=256 := beq_iff_eq.mp rawFrame00Block5599_size_checked
            have hh := of_decide_eq_true rawFrame00Block5600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5600[255]!).singletonWord<(rawFrame00Block5601[0]!).singletonWord
            have hs : rawFrame00Block5600.size=256 := beq_iff_eq.mp rawFrame00Block5600_size_checked
            have hh := of_decide_eq_true rawFrame00Block5601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5601[255]!).singletonWord<(rawFrame00Block5602[0]!).singletonWord
            have hs : rawFrame00Block5601.size=256 := beq_iff_eq.mp rawFrame00Block5601_size_checked
            have hh := of_decide_eq_true rawFrame00Block5602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5602[255]!).singletonWord<(rawFrame00Block5603[0]!).singletonWord
            have hs : rawFrame00Block5602.size=256 := beq_iff_eq.mp rawFrame00Block5602_size_checked
            have hh := of_decide_eq_true rawFrame00Block5603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5603[255]!).singletonWord<(rawFrame00Block5604[0]!).singletonWord
            have hs : rawFrame00Block5603.size=256 := beq_iff_eq.mp rawFrame00Block5603_size_checked
            have hh := of_decide_eq_true rawFrame00Block5604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5604[255]!).singletonWord<(rawFrame00Block5605[0]!).singletonWord
            have hs : rawFrame00Block5604.size=256 := beq_iff_eq.mp rawFrame00Block5604_size_checked
            have hh := of_decide_eq_true rawFrame00Block5605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5605[255]!).singletonWord<(rawFrame00Block5606[0]!).singletonWord
            have hs : rawFrame00Block5605.size=256 := beq_iff_eq.mp rawFrame00Block5605_size_checked
            have hh := of_decide_eq_true rawFrame00Block5606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5606[255]!).singletonWord<(rawFrame00Block5607[0]!).singletonWord
            have hs : rawFrame00Block5606.size=256 := beq_iff_eq.mp rawFrame00Block5606_size_checked
            have hh := of_decide_eq_true rawFrame00Block5607_boundary_checked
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
            change (rawFrame00Block5607[255]!).singletonWord<(rawFrame00Block5608[0]!).singletonWord
            have hs : rawFrame00Block5607.size=256 := beq_iff_eq.mp rawFrame00Block5607_size_checked
            have hh := of_decide_eq_true rawFrame00Block5608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5608[255]!).singletonWord<(rawFrame00Block5609[0]!).singletonWord
            have hs : rawFrame00Block5608.size=256 := beq_iff_eq.mp rawFrame00Block5608_size_checked
            have hh := of_decide_eq_true rawFrame00Block5609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5609[255]!).singletonWord<(rawFrame00Block5610[0]!).singletonWord
            have hs : rawFrame00Block5609.size=256 := beq_iff_eq.mp rawFrame00Block5609_size_checked
            have hh := of_decide_eq_true rawFrame00Block5610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5610[255]!).singletonWord<(rawFrame00Block5611[0]!).singletonWord
            have hs : rawFrame00Block5610.size=256 := beq_iff_eq.mp rawFrame00Block5610_size_checked
            have hh := of_decide_eq_true rawFrame00Block5611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5611[255]!).singletonWord<(rawFrame00Block5612[0]!).singletonWord
            have hs : rawFrame00Block5611.size=256 := beq_iff_eq.mp rawFrame00Block5611_size_checked
            have hh := of_decide_eq_true rawFrame00Block5612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5612[255]!).singletonWord<(rawFrame00Block5613[0]!).singletonWord
            have hs : rawFrame00Block5612.size=256 := beq_iff_eq.mp rawFrame00Block5612_size_checked
            have hh := of_decide_eq_true rawFrame00Block5613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5613[255]!).singletonWord<(rawFrame00Block5614[0]!).singletonWord
            have hs : rawFrame00Block5613.size=256 := beq_iff_eq.mp rawFrame00Block5613_size_checked
            have hh := of_decide_eq_true rawFrame00Block5614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5614[255]!).singletonWord<(rawFrame00Block5615[0]!).singletonWord
            have hs : rawFrame00Block5614.size=256 := beq_iff_eq.mp rawFrame00Block5614_size_checked
            have hh := of_decide_eq_true rawFrame00Block5615_boundary_checked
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
            change (rawFrame00Block5615[255]!).singletonWord<(rawFrame00Block5616[0]!).singletonWord
            have hs : rawFrame00Block5615.size=256 := beq_iff_eq.mp rawFrame00Block5615_size_checked
            have hh := of_decide_eq_true rawFrame00Block5616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5616[255]!).singletonWord<(rawFrame00Block5617[0]!).singletonWord
            have hs : rawFrame00Block5616.size=256 := beq_iff_eq.mp rawFrame00Block5616_size_checked
            have hh := of_decide_eq_true rawFrame00Block5617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5617[255]!).singletonWord<(rawFrame00Block5618[0]!).singletonWord
            have hs : rawFrame00Block5617.size=256 := beq_iff_eq.mp rawFrame00Block5617_size_checked
            have hh := of_decide_eq_true rawFrame00Block5618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5618[255]!).singletonWord<(rawFrame00Block5619[0]!).singletonWord
            have hs : rawFrame00Block5618.size=256 := beq_iff_eq.mp rawFrame00Block5618_size_checked
            have hh := of_decide_eq_true rawFrame00Block5619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5619[255]!).singletonWord<(rawFrame00Block5620[0]!).singletonWord
            have hs : rawFrame00Block5619.size=256 := beq_iff_eq.mp rawFrame00Block5619_size_checked
            have hh := of_decide_eq_true rawFrame00Block5620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5620[255]!).singletonWord<(rawFrame00Block5621[0]!).singletonWord
            have hs : rawFrame00Block5620.size=256 := beq_iff_eq.mp rawFrame00Block5620_size_checked
            have hh := of_decide_eq_true rawFrame00Block5621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5621[255]!).singletonWord<(rawFrame00Block5622[0]!).singletonWord
            have hs : rawFrame00Block5621.size=256 := beq_iff_eq.mp rawFrame00Block5621_size_checked
            have hh := of_decide_eq_true rawFrame00Block5622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5622[255]!).singletonWord<(rawFrame00Block5623[0]!).singletonWord
            have hs : rawFrame00Block5622.size=256 := beq_iff_eq.mp rawFrame00Block5622_size_checked
            have hh := of_decide_eq_true rawFrame00Block5623_boundary_checked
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
            change (rawFrame00Block5623[255]!).singletonWord<(rawFrame00Block5624[0]!).singletonWord
            have hs : rawFrame00Block5623.size=256 := beq_iff_eq.mp rawFrame00Block5623_size_checked
            have hh := of_decide_eq_true rawFrame00Block5624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5624[255]!).singletonWord<(rawFrame00Block5625[0]!).singletonWord
            have hs : rawFrame00Block5624.size=256 := beq_iff_eq.mp rawFrame00Block5624_size_checked
            have hh := of_decide_eq_true rawFrame00Block5625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5625[255]!).singletonWord<(rawFrame00Block5626[0]!).singletonWord
            have hs : rawFrame00Block5625.size=256 := beq_iff_eq.mp rawFrame00Block5625_size_checked
            have hh := of_decide_eq_true rawFrame00Block5626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5626[255]!).singletonWord<(rawFrame00Block5627[0]!).singletonWord
            have hs : rawFrame00Block5626.size=256 := beq_iff_eq.mp rawFrame00Block5626_size_checked
            have hh := of_decide_eq_true rawFrame00Block5627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5627[255]!).singletonWord<(rawFrame00Block5628[0]!).singletonWord
            have hs : rawFrame00Block5627.size=256 := beq_iff_eq.mp rawFrame00Block5627_size_checked
            have hh := of_decide_eq_true rawFrame00Block5628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5628[255]!).singletonWord<(rawFrame00Block5629[0]!).singletonWord
            have hs : rawFrame00Block5628.size=256 := beq_iff_eq.mp rawFrame00Block5628_size_checked
            have hh := of_decide_eq_true rawFrame00Block5629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5629[255]!).singletonWord<(rawFrame00Block5630[0]!).singletonWord
            have hs : rawFrame00Block5629.size=256 := beq_iff_eq.mp rawFrame00Block5629_size_checked
            have hh := of_decide_eq_true rawFrame00Block5630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5630[255]!).singletonWord<(rawFrame00Block5631[0]!).singletonWord
            have hs : rawFrame00Block5630.size=256 := beq_iff_eq.mp rawFrame00Block5630_size_checked
            have hh := of_decide_eq_true rawFrame00Block5631_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00175_checked
#print axioms RawPart00175_size
#print axioms RawPart00175_boundary

end TanukiP62.RawSyndromeCover.CertificateData

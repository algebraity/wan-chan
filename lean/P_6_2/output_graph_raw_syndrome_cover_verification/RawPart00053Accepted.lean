import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00053Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part053Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part052Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00053_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00053Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1696=true
              exact rawFrame00Block1696_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1697=true
              exact rawFrame00Block1697_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1698=true
              exact rawFrame00Block1698_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1699=true
              exact rawFrame00Block1699_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1700=true
              exact rawFrame00Block1700_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1701=true
              exact rawFrame00Block1701_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1702=true
              exact rawFrame00Block1702_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1703=true
              exact rawFrame00Block1703_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1704=true
              exact rawFrame00Block1704_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1705=true
              exact rawFrame00Block1705_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1706=true
              exact rawFrame00Block1706_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1707=true
              exact rawFrame00Block1707_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1708=true
              exact rawFrame00Block1708_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1709=true
              exact rawFrame00Block1709_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1710=true
              exact rawFrame00Block1710_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1711=true
              exact rawFrame00Block1711_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1712=true
              exact rawFrame00Block1712_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1713=true
              exact rawFrame00Block1713_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1714=true
              exact rawFrame00Block1714_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1715=true
              exact rawFrame00Block1715_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1716=true
              exact rawFrame00Block1716_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1717=true
              exact rawFrame00Block1717_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1718=true
              exact rawFrame00Block1718_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1719=true
              exact rawFrame00Block1719_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1720=true
              exact rawFrame00Block1720_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1721=true
              exact rawFrame00Block1721_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1722=true
              exact rawFrame00Block1722_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1723=true
              exact rawFrame00Block1723_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1724=true
              exact rawFrame00Block1724_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1725=true
              exact rawFrame00Block1725_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1726=true
              exact rawFrame00Block1726_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1727=true
              exact rawFrame00Block1727_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00053Lookup b)=true
    rw [show rawPart00053Lookup b=#[] by simp only [rawPart00053Lookup,if_neg hc]]
    rfl

theorem RawPart00053_size (b : Nat) (hb : b<32) : (rawPart00053Lookup b).size=min 256 (1562275-256*(1696+b)) := by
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
              change rawFrame00Block1696.size=min 256 (1562275-256*(1696+0))
              have he : min 256 (1562275-256*(1696+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1696_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1697.size=min 256 (1562275-256*(1696+1))
              have he : min 256 (1562275-256*(1696+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1697_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1698.size=min 256 (1562275-256*(1696+2))
              have he : min 256 (1562275-256*(1696+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1698_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1699.size=min 256 (1562275-256*(1696+3))
              have he : min 256 (1562275-256*(1696+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1699_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1700.size=min 256 (1562275-256*(1696+4))
              have he : min 256 (1562275-256*(1696+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1700_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1701.size=min 256 (1562275-256*(1696+5))
              have he : min 256 (1562275-256*(1696+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1701_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1702.size=min 256 (1562275-256*(1696+6))
              have he : min 256 (1562275-256*(1696+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1702_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1703.size=min 256 (1562275-256*(1696+7))
              have he : min 256 (1562275-256*(1696+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1703_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1704.size=min 256 (1562275-256*(1696+8))
              have he : min 256 (1562275-256*(1696+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1704_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1705.size=min 256 (1562275-256*(1696+9))
              have he : min 256 (1562275-256*(1696+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1705_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1706.size=min 256 (1562275-256*(1696+10))
              have he : min 256 (1562275-256*(1696+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1706_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1707.size=min 256 (1562275-256*(1696+11))
              have he : min 256 (1562275-256*(1696+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1707_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1708.size=min 256 (1562275-256*(1696+12))
              have he : min 256 (1562275-256*(1696+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1708_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1709.size=min 256 (1562275-256*(1696+13))
              have he : min 256 (1562275-256*(1696+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1709_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1710.size=min 256 (1562275-256*(1696+14))
              have he : min 256 (1562275-256*(1696+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1710_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1711.size=min 256 (1562275-256*(1696+15))
              have he : min 256 (1562275-256*(1696+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1711_size_checked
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
              change rawFrame00Block1712.size=min 256 (1562275-256*(1696+16))
              have he : min 256 (1562275-256*(1696+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1712_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1713.size=min 256 (1562275-256*(1696+17))
              have he : min 256 (1562275-256*(1696+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1713_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1714.size=min 256 (1562275-256*(1696+18))
              have he : min 256 (1562275-256*(1696+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1714_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1715.size=min 256 (1562275-256*(1696+19))
              have he : min 256 (1562275-256*(1696+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1715_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1716.size=min 256 (1562275-256*(1696+20))
              have he : min 256 (1562275-256*(1696+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1716_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1717.size=min 256 (1562275-256*(1696+21))
              have he : min 256 (1562275-256*(1696+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1717_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1718.size=min 256 (1562275-256*(1696+22))
              have he : min 256 (1562275-256*(1696+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1718_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1719.size=min 256 (1562275-256*(1696+23))
              have he : min 256 (1562275-256*(1696+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1719_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1720.size=min 256 (1562275-256*(1696+24))
              have he : min 256 (1562275-256*(1696+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1720_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1721.size=min 256 (1562275-256*(1696+25))
              have he : min 256 (1562275-256*(1696+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1721_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1722.size=min 256 (1562275-256*(1696+26))
              have he : min 256 (1562275-256*(1696+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1722_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1723.size=min 256 (1562275-256*(1696+27))
              have he : min 256 (1562275-256*(1696+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1723_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1724.size=min 256 (1562275-256*(1696+28))
              have he : min 256 (1562275-256*(1696+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1724_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1725.size=min 256 (1562275-256*(1696+29))
              have he : min 256 (1562275-256*(1696+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1725_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1726.size=min 256 (1562275-256*(1696+30))
              have he : min 256 (1562275-256*(1696+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1726_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1727.size=min 256 (1562275-256*(1696+31))
              have he : min 256 (1562275-256*(1696+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1727_size_checked
  ·
    have he : 1562275≤256*(1696+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00053Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00053_boundary (b : Nat) (hb : b<32) (hpos : 0<1696+b) (hactive : 256*(1696+b)<1562275) :
    ((if b=0 then rawPart00053Previous else rawPart00053Lookup (b-1))[255]!).singletonWord <
      ((rawPart00053Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1695[255]!).singletonWord<(rawFrame00Block1696[0]!).singletonWord
            have hs : rawFrame00Block1695.size=256 := beq_iff_eq.mp rawFrame00Block1695_size_checked
            have hh := of_decide_eq_true rawFrame00Block1696_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1696[255]!).singletonWord<(rawFrame00Block1697[0]!).singletonWord
            have hs : rawFrame00Block1696.size=256 := beq_iff_eq.mp rawFrame00Block1696_size_checked
            have hh := of_decide_eq_true rawFrame00Block1697_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1697[255]!).singletonWord<(rawFrame00Block1698[0]!).singletonWord
            have hs : rawFrame00Block1697.size=256 := beq_iff_eq.mp rawFrame00Block1697_size_checked
            have hh := of_decide_eq_true rawFrame00Block1698_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1698[255]!).singletonWord<(rawFrame00Block1699[0]!).singletonWord
            have hs : rawFrame00Block1698.size=256 := beq_iff_eq.mp rawFrame00Block1698_size_checked
            have hh := of_decide_eq_true rawFrame00Block1699_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1699[255]!).singletonWord<(rawFrame00Block1700[0]!).singletonWord
            have hs : rawFrame00Block1699.size=256 := beq_iff_eq.mp rawFrame00Block1699_size_checked
            have hh := of_decide_eq_true rawFrame00Block1700_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1700[255]!).singletonWord<(rawFrame00Block1701[0]!).singletonWord
            have hs : rawFrame00Block1700.size=256 := beq_iff_eq.mp rawFrame00Block1700_size_checked
            have hh := of_decide_eq_true rawFrame00Block1701_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1701[255]!).singletonWord<(rawFrame00Block1702[0]!).singletonWord
            have hs : rawFrame00Block1701.size=256 := beq_iff_eq.mp rawFrame00Block1701_size_checked
            have hh := of_decide_eq_true rawFrame00Block1702_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1702[255]!).singletonWord<(rawFrame00Block1703[0]!).singletonWord
            have hs : rawFrame00Block1702.size=256 := beq_iff_eq.mp rawFrame00Block1702_size_checked
            have hh := of_decide_eq_true rawFrame00Block1703_boundary_checked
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
            change (rawFrame00Block1703[255]!).singletonWord<(rawFrame00Block1704[0]!).singletonWord
            have hs : rawFrame00Block1703.size=256 := beq_iff_eq.mp rawFrame00Block1703_size_checked
            have hh := of_decide_eq_true rawFrame00Block1704_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1704[255]!).singletonWord<(rawFrame00Block1705[0]!).singletonWord
            have hs : rawFrame00Block1704.size=256 := beq_iff_eq.mp rawFrame00Block1704_size_checked
            have hh := of_decide_eq_true rawFrame00Block1705_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1705[255]!).singletonWord<(rawFrame00Block1706[0]!).singletonWord
            have hs : rawFrame00Block1705.size=256 := beq_iff_eq.mp rawFrame00Block1705_size_checked
            have hh := of_decide_eq_true rawFrame00Block1706_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1706[255]!).singletonWord<(rawFrame00Block1707[0]!).singletonWord
            have hs : rawFrame00Block1706.size=256 := beq_iff_eq.mp rawFrame00Block1706_size_checked
            have hh := of_decide_eq_true rawFrame00Block1707_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1707[255]!).singletonWord<(rawFrame00Block1708[0]!).singletonWord
            have hs : rawFrame00Block1707.size=256 := beq_iff_eq.mp rawFrame00Block1707_size_checked
            have hh := of_decide_eq_true rawFrame00Block1708_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1708[255]!).singletonWord<(rawFrame00Block1709[0]!).singletonWord
            have hs : rawFrame00Block1708.size=256 := beq_iff_eq.mp rawFrame00Block1708_size_checked
            have hh := of_decide_eq_true rawFrame00Block1709_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1709[255]!).singletonWord<(rawFrame00Block1710[0]!).singletonWord
            have hs : rawFrame00Block1709.size=256 := beq_iff_eq.mp rawFrame00Block1709_size_checked
            have hh := of_decide_eq_true rawFrame00Block1710_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1710[255]!).singletonWord<(rawFrame00Block1711[0]!).singletonWord
            have hs : rawFrame00Block1710.size=256 := beq_iff_eq.mp rawFrame00Block1710_size_checked
            have hh := of_decide_eq_true rawFrame00Block1711_boundary_checked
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
            change (rawFrame00Block1711[255]!).singletonWord<(rawFrame00Block1712[0]!).singletonWord
            have hs : rawFrame00Block1711.size=256 := beq_iff_eq.mp rawFrame00Block1711_size_checked
            have hh := of_decide_eq_true rawFrame00Block1712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1712[255]!).singletonWord<(rawFrame00Block1713[0]!).singletonWord
            have hs : rawFrame00Block1712.size=256 := beq_iff_eq.mp rawFrame00Block1712_size_checked
            have hh := of_decide_eq_true rawFrame00Block1713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1713[255]!).singletonWord<(rawFrame00Block1714[0]!).singletonWord
            have hs : rawFrame00Block1713.size=256 := beq_iff_eq.mp rawFrame00Block1713_size_checked
            have hh := of_decide_eq_true rawFrame00Block1714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1714[255]!).singletonWord<(rawFrame00Block1715[0]!).singletonWord
            have hs : rawFrame00Block1714.size=256 := beq_iff_eq.mp rawFrame00Block1714_size_checked
            have hh := of_decide_eq_true rawFrame00Block1715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1715[255]!).singletonWord<(rawFrame00Block1716[0]!).singletonWord
            have hs : rawFrame00Block1715.size=256 := beq_iff_eq.mp rawFrame00Block1715_size_checked
            have hh := of_decide_eq_true rawFrame00Block1716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1716[255]!).singletonWord<(rawFrame00Block1717[0]!).singletonWord
            have hs : rawFrame00Block1716.size=256 := beq_iff_eq.mp rawFrame00Block1716_size_checked
            have hh := of_decide_eq_true rawFrame00Block1717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1717[255]!).singletonWord<(rawFrame00Block1718[0]!).singletonWord
            have hs : rawFrame00Block1717.size=256 := beq_iff_eq.mp rawFrame00Block1717_size_checked
            have hh := of_decide_eq_true rawFrame00Block1718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1718[255]!).singletonWord<(rawFrame00Block1719[0]!).singletonWord
            have hs : rawFrame00Block1718.size=256 := beq_iff_eq.mp rawFrame00Block1718_size_checked
            have hh := of_decide_eq_true rawFrame00Block1719_boundary_checked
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
            change (rawFrame00Block1719[255]!).singletonWord<(rawFrame00Block1720[0]!).singletonWord
            have hs : rawFrame00Block1719.size=256 := beq_iff_eq.mp rawFrame00Block1719_size_checked
            have hh := of_decide_eq_true rawFrame00Block1720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1720[255]!).singletonWord<(rawFrame00Block1721[0]!).singletonWord
            have hs : rawFrame00Block1720.size=256 := beq_iff_eq.mp rawFrame00Block1720_size_checked
            have hh := of_decide_eq_true rawFrame00Block1721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1721[255]!).singletonWord<(rawFrame00Block1722[0]!).singletonWord
            have hs : rawFrame00Block1721.size=256 := beq_iff_eq.mp rawFrame00Block1721_size_checked
            have hh := of_decide_eq_true rawFrame00Block1722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1722[255]!).singletonWord<(rawFrame00Block1723[0]!).singletonWord
            have hs : rawFrame00Block1722.size=256 := beq_iff_eq.mp rawFrame00Block1722_size_checked
            have hh := of_decide_eq_true rawFrame00Block1723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1723[255]!).singletonWord<(rawFrame00Block1724[0]!).singletonWord
            have hs : rawFrame00Block1723.size=256 := beq_iff_eq.mp rawFrame00Block1723_size_checked
            have hh := of_decide_eq_true rawFrame00Block1724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1724[255]!).singletonWord<(rawFrame00Block1725[0]!).singletonWord
            have hs : rawFrame00Block1724.size=256 := beq_iff_eq.mp rawFrame00Block1724_size_checked
            have hh := of_decide_eq_true rawFrame00Block1725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1725[255]!).singletonWord<(rawFrame00Block1726[0]!).singletonWord
            have hs : rawFrame00Block1725.size=256 := beq_iff_eq.mp rawFrame00Block1725_size_checked
            have hh := of_decide_eq_true rawFrame00Block1726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1726[255]!).singletonWord<(rawFrame00Block1727[0]!).singletonWord
            have hs : rawFrame00Block1726.size=256 := beq_iff_eq.mp rawFrame00Block1726_size_checked
            have hh := of_decide_eq_true rawFrame00Block1727_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00053_checked
#print axioms RawPart00053_size
#print axioms RawPart00053_boundary

end TanukiP62.RawSyndromeCover.CertificateData

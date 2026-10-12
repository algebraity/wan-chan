import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01050Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part050Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part049Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01050_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01050Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1600=true
              exact rawFrame01Block1600_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1601=true
              exact rawFrame01Block1601_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1602=true
              exact rawFrame01Block1602_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1603=true
              exact rawFrame01Block1603_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1604=true
              exact rawFrame01Block1604_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1605=true
              exact rawFrame01Block1605_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1606=true
              exact rawFrame01Block1606_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1607=true
              exact rawFrame01Block1607_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1608=true
              exact rawFrame01Block1608_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1609=true
              exact rawFrame01Block1609_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1610=true
              exact rawFrame01Block1610_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1611=true
              exact rawFrame01Block1611_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1612=true
              exact rawFrame01Block1612_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1613=true
              exact rawFrame01Block1613_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1614=true
              exact rawFrame01Block1614_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1615=true
              exact rawFrame01Block1615_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1616=true
              exact rawFrame01Block1616_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1617=true
              exact rawFrame01Block1617_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1618=true
              exact rawFrame01Block1618_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1619=true
              exact rawFrame01Block1619_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1620=true
              exact rawFrame01Block1620_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1621=true
              exact rawFrame01Block1621_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1622=true
              exact rawFrame01Block1622_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1623=true
              exact rawFrame01Block1623_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1624=true
              exact rawFrame01Block1624_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1625=true
              exact rawFrame01Block1625_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1626=true
              exact rawFrame01Block1626_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1627=true
              exact rawFrame01Block1627_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1628=true
              exact rawFrame01Block1628_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1629=true
              exact rawFrame01Block1629_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1630=true
              exact rawFrame01Block1630_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1631=true
              exact rawFrame01Block1631_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01050Lookup b)=true
    rw [show rawPart01050Lookup b=#[] by simp only [rawPart01050Lookup,if_neg hc]]
    rfl

theorem RawPart01050_size (b : Nat) (hb : b<32) : (rawPart01050Lookup b).size=min 256 (657800-256*(1600+b)) := by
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
              change rawFrame01Block1600.size=min 256 (657800-256*(1600+0))
              have he : min 256 (657800-256*(1600+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1600_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block1601.size=min 256 (657800-256*(1600+1))
              have he : min 256 (657800-256*(1600+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1601_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block1602.size=min 256 (657800-256*(1600+2))
              have he : min 256 (657800-256*(1600+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1602_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block1603.size=min 256 (657800-256*(1600+3))
              have he : min 256 (657800-256*(1600+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1603_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block1604.size=min 256 (657800-256*(1600+4))
              have he : min 256 (657800-256*(1600+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1604_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block1605.size=min 256 (657800-256*(1600+5))
              have he : min 256 (657800-256*(1600+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1605_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block1606.size=min 256 (657800-256*(1600+6))
              have he : min 256 (657800-256*(1600+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1606_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block1607.size=min 256 (657800-256*(1600+7))
              have he : min 256 (657800-256*(1600+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1607_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block1608.size=min 256 (657800-256*(1600+8))
              have he : min 256 (657800-256*(1600+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1608_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block1609.size=min 256 (657800-256*(1600+9))
              have he : min 256 (657800-256*(1600+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1609_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block1610.size=min 256 (657800-256*(1600+10))
              have he : min 256 (657800-256*(1600+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1610_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block1611.size=min 256 (657800-256*(1600+11))
              have he : min 256 (657800-256*(1600+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1611_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block1612.size=min 256 (657800-256*(1600+12))
              have he : min 256 (657800-256*(1600+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1612_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block1613.size=min 256 (657800-256*(1600+13))
              have he : min 256 (657800-256*(1600+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1613_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block1614.size=min 256 (657800-256*(1600+14))
              have he : min 256 (657800-256*(1600+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1614_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block1615.size=min 256 (657800-256*(1600+15))
              have he : min 256 (657800-256*(1600+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1615_size_checked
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
              change rawFrame01Block1616.size=min 256 (657800-256*(1600+16))
              have he : min 256 (657800-256*(1600+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1616_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block1617.size=min 256 (657800-256*(1600+17))
              have he : min 256 (657800-256*(1600+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1617_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block1618.size=min 256 (657800-256*(1600+18))
              have he : min 256 (657800-256*(1600+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1618_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block1619.size=min 256 (657800-256*(1600+19))
              have he : min 256 (657800-256*(1600+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1619_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block1620.size=min 256 (657800-256*(1600+20))
              have he : min 256 (657800-256*(1600+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1620_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block1621.size=min 256 (657800-256*(1600+21))
              have he : min 256 (657800-256*(1600+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1621_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block1622.size=min 256 (657800-256*(1600+22))
              have he : min 256 (657800-256*(1600+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1622_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block1623.size=min 256 (657800-256*(1600+23))
              have he : min 256 (657800-256*(1600+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1623_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block1624.size=min 256 (657800-256*(1600+24))
              have he : min 256 (657800-256*(1600+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1624_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block1625.size=min 256 (657800-256*(1600+25))
              have he : min 256 (657800-256*(1600+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1625_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block1626.size=min 256 (657800-256*(1600+26))
              have he : min 256 (657800-256*(1600+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1626_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block1627.size=min 256 (657800-256*(1600+27))
              have he : min 256 (657800-256*(1600+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1627_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block1628.size=min 256 (657800-256*(1600+28))
              have he : min 256 (657800-256*(1600+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1628_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block1629.size=min 256 (657800-256*(1600+29))
              have he : min 256 (657800-256*(1600+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1629_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block1630.size=min 256 (657800-256*(1600+30))
              have he : min 256 (657800-256*(1600+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1630_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block1631.size=min 256 (657800-256*(1600+31))
              have he : min 256 (657800-256*(1600+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1631_size_checked
  ·
    have he : 657800≤256*(1600+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01050Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01050_boundary (b : Nat) (hb : b<32) (hpos : 0<1600+b) (hactive : 256*(1600+b)<657800) :
    ((if b=0 then rawPart01050Previous else rawPart01050Lookup (b-1))[255]!).singletonWord <
      ((rawPart01050Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block1599[255]!).singletonWord<(rawFrame01Block1600[0]!).singletonWord
            have hs : rawFrame01Block1599.size=256 := beq_iff_eq.mp rawFrame01Block1599_size_checked
            have hh := of_decide_eq_true rawFrame01Block1600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block1600[255]!).singletonWord<(rawFrame01Block1601[0]!).singletonWord
            have hs : rawFrame01Block1600.size=256 := beq_iff_eq.mp rawFrame01Block1600_size_checked
            have hh := of_decide_eq_true rawFrame01Block1601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block1601[255]!).singletonWord<(rawFrame01Block1602[0]!).singletonWord
            have hs : rawFrame01Block1601.size=256 := beq_iff_eq.mp rawFrame01Block1601_size_checked
            have hh := of_decide_eq_true rawFrame01Block1602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block1602[255]!).singletonWord<(rawFrame01Block1603[0]!).singletonWord
            have hs : rawFrame01Block1602.size=256 := beq_iff_eq.mp rawFrame01Block1602_size_checked
            have hh := of_decide_eq_true rawFrame01Block1603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block1603[255]!).singletonWord<(rawFrame01Block1604[0]!).singletonWord
            have hs : rawFrame01Block1603.size=256 := beq_iff_eq.mp rawFrame01Block1603_size_checked
            have hh := of_decide_eq_true rawFrame01Block1604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block1604[255]!).singletonWord<(rawFrame01Block1605[0]!).singletonWord
            have hs : rawFrame01Block1604.size=256 := beq_iff_eq.mp rawFrame01Block1604_size_checked
            have hh := of_decide_eq_true rawFrame01Block1605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block1605[255]!).singletonWord<(rawFrame01Block1606[0]!).singletonWord
            have hs : rawFrame01Block1605.size=256 := beq_iff_eq.mp rawFrame01Block1605_size_checked
            have hh := of_decide_eq_true rawFrame01Block1606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block1606[255]!).singletonWord<(rawFrame01Block1607[0]!).singletonWord
            have hs : rawFrame01Block1606.size=256 := beq_iff_eq.mp rawFrame01Block1606_size_checked
            have hh := of_decide_eq_true rawFrame01Block1607_boundary_checked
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
            change (rawFrame01Block1607[255]!).singletonWord<(rawFrame01Block1608[0]!).singletonWord
            have hs : rawFrame01Block1607.size=256 := beq_iff_eq.mp rawFrame01Block1607_size_checked
            have hh := of_decide_eq_true rawFrame01Block1608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block1608[255]!).singletonWord<(rawFrame01Block1609[0]!).singletonWord
            have hs : rawFrame01Block1608.size=256 := beq_iff_eq.mp rawFrame01Block1608_size_checked
            have hh := of_decide_eq_true rawFrame01Block1609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block1609[255]!).singletonWord<(rawFrame01Block1610[0]!).singletonWord
            have hs : rawFrame01Block1609.size=256 := beq_iff_eq.mp rawFrame01Block1609_size_checked
            have hh := of_decide_eq_true rawFrame01Block1610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block1610[255]!).singletonWord<(rawFrame01Block1611[0]!).singletonWord
            have hs : rawFrame01Block1610.size=256 := beq_iff_eq.mp rawFrame01Block1610_size_checked
            have hh := of_decide_eq_true rawFrame01Block1611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block1611[255]!).singletonWord<(rawFrame01Block1612[0]!).singletonWord
            have hs : rawFrame01Block1611.size=256 := beq_iff_eq.mp rawFrame01Block1611_size_checked
            have hh := of_decide_eq_true rawFrame01Block1612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block1612[255]!).singletonWord<(rawFrame01Block1613[0]!).singletonWord
            have hs : rawFrame01Block1612.size=256 := beq_iff_eq.mp rawFrame01Block1612_size_checked
            have hh := of_decide_eq_true rawFrame01Block1613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block1613[255]!).singletonWord<(rawFrame01Block1614[0]!).singletonWord
            have hs : rawFrame01Block1613.size=256 := beq_iff_eq.mp rawFrame01Block1613_size_checked
            have hh := of_decide_eq_true rawFrame01Block1614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block1614[255]!).singletonWord<(rawFrame01Block1615[0]!).singletonWord
            have hs : rawFrame01Block1614.size=256 := beq_iff_eq.mp rawFrame01Block1614_size_checked
            have hh := of_decide_eq_true rawFrame01Block1615_boundary_checked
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
            change (rawFrame01Block1615[255]!).singletonWord<(rawFrame01Block1616[0]!).singletonWord
            have hs : rawFrame01Block1615.size=256 := beq_iff_eq.mp rawFrame01Block1615_size_checked
            have hh := of_decide_eq_true rawFrame01Block1616_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block1616[255]!).singletonWord<(rawFrame01Block1617[0]!).singletonWord
            have hs : rawFrame01Block1616.size=256 := beq_iff_eq.mp rawFrame01Block1616_size_checked
            have hh := of_decide_eq_true rawFrame01Block1617_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block1617[255]!).singletonWord<(rawFrame01Block1618[0]!).singletonWord
            have hs : rawFrame01Block1617.size=256 := beq_iff_eq.mp rawFrame01Block1617_size_checked
            have hh := of_decide_eq_true rawFrame01Block1618_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block1618[255]!).singletonWord<(rawFrame01Block1619[0]!).singletonWord
            have hs : rawFrame01Block1618.size=256 := beq_iff_eq.mp rawFrame01Block1618_size_checked
            have hh := of_decide_eq_true rawFrame01Block1619_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block1619[255]!).singletonWord<(rawFrame01Block1620[0]!).singletonWord
            have hs : rawFrame01Block1619.size=256 := beq_iff_eq.mp rawFrame01Block1619_size_checked
            have hh := of_decide_eq_true rawFrame01Block1620_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block1620[255]!).singletonWord<(rawFrame01Block1621[0]!).singletonWord
            have hs : rawFrame01Block1620.size=256 := beq_iff_eq.mp rawFrame01Block1620_size_checked
            have hh := of_decide_eq_true rawFrame01Block1621_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block1621[255]!).singletonWord<(rawFrame01Block1622[0]!).singletonWord
            have hs : rawFrame01Block1621.size=256 := beq_iff_eq.mp rawFrame01Block1621_size_checked
            have hh := of_decide_eq_true rawFrame01Block1622_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block1622[255]!).singletonWord<(rawFrame01Block1623[0]!).singletonWord
            have hs : rawFrame01Block1622.size=256 := beq_iff_eq.mp rawFrame01Block1622_size_checked
            have hh := of_decide_eq_true rawFrame01Block1623_boundary_checked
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
            change (rawFrame01Block1623[255]!).singletonWord<(rawFrame01Block1624[0]!).singletonWord
            have hs : rawFrame01Block1623.size=256 := beq_iff_eq.mp rawFrame01Block1623_size_checked
            have hh := of_decide_eq_true rawFrame01Block1624_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block1624[255]!).singletonWord<(rawFrame01Block1625[0]!).singletonWord
            have hs : rawFrame01Block1624.size=256 := beq_iff_eq.mp rawFrame01Block1624_size_checked
            have hh := of_decide_eq_true rawFrame01Block1625_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block1625[255]!).singletonWord<(rawFrame01Block1626[0]!).singletonWord
            have hs : rawFrame01Block1625.size=256 := beq_iff_eq.mp rawFrame01Block1625_size_checked
            have hh := of_decide_eq_true rawFrame01Block1626_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block1626[255]!).singletonWord<(rawFrame01Block1627[0]!).singletonWord
            have hs : rawFrame01Block1626.size=256 := beq_iff_eq.mp rawFrame01Block1626_size_checked
            have hh := of_decide_eq_true rawFrame01Block1627_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block1627[255]!).singletonWord<(rawFrame01Block1628[0]!).singletonWord
            have hs : rawFrame01Block1627.size=256 := beq_iff_eq.mp rawFrame01Block1627_size_checked
            have hh := of_decide_eq_true rawFrame01Block1628_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block1628[255]!).singletonWord<(rawFrame01Block1629[0]!).singletonWord
            have hs : rawFrame01Block1628.size=256 := beq_iff_eq.mp rawFrame01Block1628_size_checked
            have hh := of_decide_eq_true rawFrame01Block1629_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block1629[255]!).singletonWord<(rawFrame01Block1630[0]!).singletonWord
            have hs : rawFrame01Block1629.size=256 := beq_iff_eq.mp rawFrame01Block1629_size_checked
            have hh := of_decide_eq_true rawFrame01Block1630_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block1630[255]!).singletonWord<(rawFrame01Block1631[0]!).singletonWord
            have hs : rawFrame01Block1630.size=256 := beq_iff_eq.mp rawFrame01Block1630_size_checked
            have hh := of_decide_eq_true rawFrame01Block1631_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01050_checked
#print axioms RawPart01050_size
#print axioms RawPart01050_boundary

end TanukiP62.RawSyndromeCover.CertificateData

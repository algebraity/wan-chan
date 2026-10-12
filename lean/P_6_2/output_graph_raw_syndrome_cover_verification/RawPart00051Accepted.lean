import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00051Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part051Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part050Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00051_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00051Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1632=true
              exact rawFrame00Block1632_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1633=true
              exact rawFrame00Block1633_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1634=true
              exact rawFrame00Block1634_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1635=true
              exact rawFrame00Block1635_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1636=true
              exact rawFrame00Block1636_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1637=true
              exact rawFrame00Block1637_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1638=true
              exact rawFrame00Block1638_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1639=true
              exact rawFrame00Block1639_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1640=true
              exact rawFrame00Block1640_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1641=true
              exact rawFrame00Block1641_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1642=true
              exact rawFrame00Block1642_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1643=true
              exact rawFrame00Block1643_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1644=true
              exact rawFrame00Block1644_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1645=true
              exact rawFrame00Block1645_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1646=true
              exact rawFrame00Block1646_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1647=true
              exact rawFrame00Block1647_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1648=true
              exact rawFrame00Block1648_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1649=true
              exact rawFrame00Block1649_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1650=true
              exact rawFrame00Block1650_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1651=true
              exact rawFrame00Block1651_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1652=true
              exact rawFrame00Block1652_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1653=true
              exact rawFrame00Block1653_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1654=true
              exact rawFrame00Block1654_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1655=true
              exact rawFrame00Block1655_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1656=true
              exact rawFrame00Block1656_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1657=true
              exact rawFrame00Block1657_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1658=true
              exact rawFrame00Block1658_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1659=true
              exact rawFrame00Block1659_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1660=true
              exact rawFrame00Block1660_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1661=true
              exact rawFrame00Block1661_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1662=true
              exact rawFrame00Block1662_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1663=true
              exact rawFrame00Block1663_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00051Lookup b)=true
    rw [show rawPart00051Lookup b=#[] by simp only [rawPart00051Lookup,if_neg hc]]
    rfl

theorem RawPart00051_size (b : Nat) (hb : b<32) : (rawPart00051Lookup b).size=min 256 (1562275-256*(1632+b)) := by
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
              change rawFrame00Block1632.size=min 256 (1562275-256*(1632+0))
              have he : min 256 (1562275-256*(1632+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1632_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1633.size=min 256 (1562275-256*(1632+1))
              have he : min 256 (1562275-256*(1632+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1633_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1634.size=min 256 (1562275-256*(1632+2))
              have he : min 256 (1562275-256*(1632+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1634_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1635.size=min 256 (1562275-256*(1632+3))
              have he : min 256 (1562275-256*(1632+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1635_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1636.size=min 256 (1562275-256*(1632+4))
              have he : min 256 (1562275-256*(1632+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1636_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1637.size=min 256 (1562275-256*(1632+5))
              have he : min 256 (1562275-256*(1632+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1637_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1638.size=min 256 (1562275-256*(1632+6))
              have he : min 256 (1562275-256*(1632+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1638_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1639.size=min 256 (1562275-256*(1632+7))
              have he : min 256 (1562275-256*(1632+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1639_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1640.size=min 256 (1562275-256*(1632+8))
              have he : min 256 (1562275-256*(1632+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1640_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1641.size=min 256 (1562275-256*(1632+9))
              have he : min 256 (1562275-256*(1632+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1641_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1642.size=min 256 (1562275-256*(1632+10))
              have he : min 256 (1562275-256*(1632+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1642_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1643.size=min 256 (1562275-256*(1632+11))
              have he : min 256 (1562275-256*(1632+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1643_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1644.size=min 256 (1562275-256*(1632+12))
              have he : min 256 (1562275-256*(1632+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1644_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1645.size=min 256 (1562275-256*(1632+13))
              have he : min 256 (1562275-256*(1632+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1645_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1646.size=min 256 (1562275-256*(1632+14))
              have he : min 256 (1562275-256*(1632+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1646_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1647.size=min 256 (1562275-256*(1632+15))
              have he : min 256 (1562275-256*(1632+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1647_size_checked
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
              change rawFrame00Block1648.size=min 256 (1562275-256*(1632+16))
              have he : min 256 (1562275-256*(1632+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1648_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1649.size=min 256 (1562275-256*(1632+17))
              have he : min 256 (1562275-256*(1632+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1649_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1650.size=min 256 (1562275-256*(1632+18))
              have he : min 256 (1562275-256*(1632+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1650_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1651.size=min 256 (1562275-256*(1632+19))
              have he : min 256 (1562275-256*(1632+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1651_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1652.size=min 256 (1562275-256*(1632+20))
              have he : min 256 (1562275-256*(1632+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1652_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1653.size=min 256 (1562275-256*(1632+21))
              have he : min 256 (1562275-256*(1632+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1653_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1654.size=min 256 (1562275-256*(1632+22))
              have he : min 256 (1562275-256*(1632+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1654_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1655.size=min 256 (1562275-256*(1632+23))
              have he : min 256 (1562275-256*(1632+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1655_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1656.size=min 256 (1562275-256*(1632+24))
              have he : min 256 (1562275-256*(1632+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1656_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1657.size=min 256 (1562275-256*(1632+25))
              have he : min 256 (1562275-256*(1632+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1657_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1658.size=min 256 (1562275-256*(1632+26))
              have he : min 256 (1562275-256*(1632+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1658_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1659.size=min 256 (1562275-256*(1632+27))
              have he : min 256 (1562275-256*(1632+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1659_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1660.size=min 256 (1562275-256*(1632+28))
              have he : min 256 (1562275-256*(1632+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1660_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1661.size=min 256 (1562275-256*(1632+29))
              have he : min 256 (1562275-256*(1632+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1661_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1662.size=min 256 (1562275-256*(1632+30))
              have he : min 256 (1562275-256*(1632+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1662_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1663.size=min 256 (1562275-256*(1632+31))
              have he : min 256 (1562275-256*(1632+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1663_size_checked
  ·
    have he : 1562275≤256*(1632+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00051Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00051_boundary (b : Nat) (hb : b<32) (hpos : 0<1632+b) (hactive : 256*(1632+b)<1562275) :
    ((if b=0 then rawPart00051Previous else rawPart00051Lookup (b-1))[255]!).singletonWord <
      ((rawPart00051Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1631[255]!).singletonWord<(rawFrame00Block1632[0]!).singletonWord
            have hs : rawFrame00Block1631.size=256 := beq_iff_eq.mp rawFrame00Block1631_size_checked
            have hh := of_decide_eq_true rawFrame00Block1632_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1632[255]!).singletonWord<(rawFrame00Block1633[0]!).singletonWord
            have hs : rawFrame00Block1632.size=256 := beq_iff_eq.mp rawFrame00Block1632_size_checked
            have hh := of_decide_eq_true rawFrame00Block1633_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1633[255]!).singletonWord<(rawFrame00Block1634[0]!).singletonWord
            have hs : rawFrame00Block1633.size=256 := beq_iff_eq.mp rawFrame00Block1633_size_checked
            have hh := of_decide_eq_true rawFrame00Block1634_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1634[255]!).singletonWord<(rawFrame00Block1635[0]!).singletonWord
            have hs : rawFrame00Block1634.size=256 := beq_iff_eq.mp rawFrame00Block1634_size_checked
            have hh := of_decide_eq_true rawFrame00Block1635_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1635[255]!).singletonWord<(rawFrame00Block1636[0]!).singletonWord
            have hs : rawFrame00Block1635.size=256 := beq_iff_eq.mp rawFrame00Block1635_size_checked
            have hh := of_decide_eq_true rawFrame00Block1636_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1636[255]!).singletonWord<(rawFrame00Block1637[0]!).singletonWord
            have hs : rawFrame00Block1636.size=256 := beq_iff_eq.mp rawFrame00Block1636_size_checked
            have hh := of_decide_eq_true rawFrame00Block1637_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1637[255]!).singletonWord<(rawFrame00Block1638[0]!).singletonWord
            have hs : rawFrame00Block1637.size=256 := beq_iff_eq.mp rawFrame00Block1637_size_checked
            have hh := of_decide_eq_true rawFrame00Block1638_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1638[255]!).singletonWord<(rawFrame00Block1639[0]!).singletonWord
            have hs : rawFrame00Block1638.size=256 := beq_iff_eq.mp rawFrame00Block1638_size_checked
            have hh := of_decide_eq_true rawFrame00Block1639_boundary_checked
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
            change (rawFrame00Block1639[255]!).singletonWord<(rawFrame00Block1640[0]!).singletonWord
            have hs : rawFrame00Block1639.size=256 := beq_iff_eq.mp rawFrame00Block1639_size_checked
            have hh := of_decide_eq_true rawFrame00Block1640_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1640[255]!).singletonWord<(rawFrame00Block1641[0]!).singletonWord
            have hs : rawFrame00Block1640.size=256 := beq_iff_eq.mp rawFrame00Block1640_size_checked
            have hh := of_decide_eq_true rawFrame00Block1641_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1641[255]!).singletonWord<(rawFrame00Block1642[0]!).singletonWord
            have hs : rawFrame00Block1641.size=256 := beq_iff_eq.mp rawFrame00Block1641_size_checked
            have hh := of_decide_eq_true rawFrame00Block1642_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1642[255]!).singletonWord<(rawFrame00Block1643[0]!).singletonWord
            have hs : rawFrame00Block1642.size=256 := beq_iff_eq.mp rawFrame00Block1642_size_checked
            have hh := of_decide_eq_true rawFrame00Block1643_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1643[255]!).singletonWord<(rawFrame00Block1644[0]!).singletonWord
            have hs : rawFrame00Block1643.size=256 := beq_iff_eq.mp rawFrame00Block1643_size_checked
            have hh := of_decide_eq_true rawFrame00Block1644_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1644[255]!).singletonWord<(rawFrame00Block1645[0]!).singletonWord
            have hs : rawFrame00Block1644.size=256 := beq_iff_eq.mp rawFrame00Block1644_size_checked
            have hh := of_decide_eq_true rawFrame00Block1645_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1645[255]!).singletonWord<(rawFrame00Block1646[0]!).singletonWord
            have hs : rawFrame00Block1645.size=256 := beq_iff_eq.mp rawFrame00Block1645_size_checked
            have hh := of_decide_eq_true rawFrame00Block1646_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1646[255]!).singletonWord<(rawFrame00Block1647[0]!).singletonWord
            have hs : rawFrame00Block1646.size=256 := beq_iff_eq.mp rawFrame00Block1646_size_checked
            have hh := of_decide_eq_true rawFrame00Block1647_boundary_checked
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
            change (rawFrame00Block1647[255]!).singletonWord<(rawFrame00Block1648[0]!).singletonWord
            have hs : rawFrame00Block1647.size=256 := beq_iff_eq.mp rawFrame00Block1647_size_checked
            have hh := of_decide_eq_true rawFrame00Block1648_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1648[255]!).singletonWord<(rawFrame00Block1649[0]!).singletonWord
            have hs : rawFrame00Block1648.size=256 := beq_iff_eq.mp rawFrame00Block1648_size_checked
            have hh := of_decide_eq_true rawFrame00Block1649_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1649[255]!).singletonWord<(rawFrame00Block1650[0]!).singletonWord
            have hs : rawFrame00Block1649.size=256 := beq_iff_eq.mp rawFrame00Block1649_size_checked
            have hh := of_decide_eq_true rawFrame00Block1650_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1650[255]!).singletonWord<(rawFrame00Block1651[0]!).singletonWord
            have hs : rawFrame00Block1650.size=256 := beq_iff_eq.mp rawFrame00Block1650_size_checked
            have hh := of_decide_eq_true rawFrame00Block1651_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1651[255]!).singletonWord<(rawFrame00Block1652[0]!).singletonWord
            have hs : rawFrame00Block1651.size=256 := beq_iff_eq.mp rawFrame00Block1651_size_checked
            have hh := of_decide_eq_true rawFrame00Block1652_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1652[255]!).singletonWord<(rawFrame00Block1653[0]!).singletonWord
            have hs : rawFrame00Block1652.size=256 := beq_iff_eq.mp rawFrame00Block1652_size_checked
            have hh := of_decide_eq_true rawFrame00Block1653_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1653[255]!).singletonWord<(rawFrame00Block1654[0]!).singletonWord
            have hs : rawFrame00Block1653.size=256 := beq_iff_eq.mp rawFrame00Block1653_size_checked
            have hh := of_decide_eq_true rawFrame00Block1654_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1654[255]!).singletonWord<(rawFrame00Block1655[0]!).singletonWord
            have hs : rawFrame00Block1654.size=256 := beq_iff_eq.mp rawFrame00Block1654_size_checked
            have hh := of_decide_eq_true rawFrame00Block1655_boundary_checked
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
            change (rawFrame00Block1655[255]!).singletonWord<(rawFrame00Block1656[0]!).singletonWord
            have hs : rawFrame00Block1655.size=256 := beq_iff_eq.mp rawFrame00Block1655_size_checked
            have hh := of_decide_eq_true rawFrame00Block1656_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1656[255]!).singletonWord<(rawFrame00Block1657[0]!).singletonWord
            have hs : rawFrame00Block1656.size=256 := beq_iff_eq.mp rawFrame00Block1656_size_checked
            have hh := of_decide_eq_true rawFrame00Block1657_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1657[255]!).singletonWord<(rawFrame00Block1658[0]!).singletonWord
            have hs : rawFrame00Block1657.size=256 := beq_iff_eq.mp rawFrame00Block1657_size_checked
            have hh := of_decide_eq_true rawFrame00Block1658_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1658[255]!).singletonWord<(rawFrame00Block1659[0]!).singletonWord
            have hs : rawFrame00Block1658.size=256 := beq_iff_eq.mp rawFrame00Block1658_size_checked
            have hh := of_decide_eq_true rawFrame00Block1659_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1659[255]!).singletonWord<(rawFrame00Block1660[0]!).singletonWord
            have hs : rawFrame00Block1659.size=256 := beq_iff_eq.mp rawFrame00Block1659_size_checked
            have hh := of_decide_eq_true rawFrame00Block1660_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1660[255]!).singletonWord<(rawFrame00Block1661[0]!).singletonWord
            have hs : rawFrame00Block1660.size=256 := beq_iff_eq.mp rawFrame00Block1660_size_checked
            have hh := of_decide_eq_true rawFrame00Block1661_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1661[255]!).singletonWord<(rawFrame00Block1662[0]!).singletonWord
            have hs : rawFrame00Block1661.size=256 := beq_iff_eq.mp rawFrame00Block1661_size_checked
            have hh := of_decide_eq_true rawFrame00Block1662_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1662[255]!).singletonWord<(rawFrame00Block1663[0]!).singletonWord
            have hs : rawFrame00Block1662.size=256 := beq_iff_eq.mp rawFrame00Block1662_size_checked
            have hh := of_decide_eq_true rawFrame00Block1663_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00051_checked
#print axioms RawPart00051_size
#print axioms RawPart00051_boundary

end TanukiP62.RawSyndromeCover.CertificateData

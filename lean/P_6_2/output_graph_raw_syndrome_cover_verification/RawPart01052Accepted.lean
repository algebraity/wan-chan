import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01052Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part052Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part051Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01052_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01052Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1664=true
              exact rawFrame01Block1664_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1665=true
              exact rawFrame01Block1665_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1666=true
              exact rawFrame01Block1666_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1667=true
              exact rawFrame01Block1667_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1668=true
              exact rawFrame01Block1668_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1669=true
              exact rawFrame01Block1669_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1670=true
              exact rawFrame01Block1670_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1671=true
              exact rawFrame01Block1671_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1672=true
              exact rawFrame01Block1672_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1673=true
              exact rawFrame01Block1673_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1674=true
              exact rawFrame01Block1674_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1675=true
              exact rawFrame01Block1675_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1676=true
              exact rawFrame01Block1676_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1677=true
              exact rawFrame01Block1677_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1678=true
              exact rawFrame01Block1678_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1679=true
              exact rawFrame01Block1679_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1680=true
              exact rawFrame01Block1680_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1681=true
              exact rawFrame01Block1681_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1682=true
              exact rawFrame01Block1682_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1683=true
              exact rawFrame01Block1683_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1684=true
              exact rawFrame01Block1684_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1685=true
              exact rawFrame01Block1685_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1686=true
              exact rawFrame01Block1686_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1687=true
              exact rawFrame01Block1687_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1688=true
              exact rawFrame01Block1688_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1689=true
              exact rawFrame01Block1689_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1690=true
              exact rawFrame01Block1690_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1691=true
              exact rawFrame01Block1691_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1692=true
              exact rawFrame01Block1692_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1693=true
              exact rawFrame01Block1693_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1694=true
              exact rawFrame01Block1694_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1695=true
              exact rawFrame01Block1695_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01052Lookup b)=true
    rw [show rawPart01052Lookup b=#[] by simp only [rawPart01052Lookup,if_neg hc]]
    rfl

theorem RawPart01052_size (b : Nat) (hb : b<32) : (rawPart01052Lookup b).size=min 256 (657800-256*(1664+b)) := by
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
              change rawFrame01Block1664.size=min 256 (657800-256*(1664+0))
              have he : min 256 (657800-256*(1664+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1664_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block1665.size=min 256 (657800-256*(1664+1))
              have he : min 256 (657800-256*(1664+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1665_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block1666.size=min 256 (657800-256*(1664+2))
              have he : min 256 (657800-256*(1664+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1666_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block1667.size=min 256 (657800-256*(1664+3))
              have he : min 256 (657800-256*(1664+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1667_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block1668.size=min 256 (657800-256*(1664+4))
              have he : min 256 (657800-256*(1664+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1668_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block1669.size=min 256 (657800-256*(1664+5))
              have he : min 256 (657800-256*(1664+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1669_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block1670.size=min 256 (657800-256*(1664+6))
              have he : min 256 (657800-256*(1664+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1670_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block1671.size=min 256 (657800-256*(1664+7))
              have he : min 256 (657800-256*(1664+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1671_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block1672.size=min 256 (657800-256*(1664+8))
              have he : min 256 (657800-256*(1664+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1672_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block1673.size=min 256 (657800-256*(1664+9))
              have he : min 256 (657800-256*(1664+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1673_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block1674.size=min 256 (657800-256*(1664+10))
              have he : min 256 (657800-256*(1664+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1674_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block1675.size=min 256 (657800-256*(1664+11))
              have he : min 256 (657800-256*(1664+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1675_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block1676.size=min 256 (657800-256*(1664+12))
              have he : min 256 (657800-256*(1664+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1676_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block1677.size=min 256 (657800-256*(1664+13))
              have he : min 256 (657800-256*(1664+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1677_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block1678.size=min 256 (657800-256*(1664+14))
              have he : min 256 (657800-256*(1664+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1678_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block1679.size=min 256 (657800-256*(1664+15))
              have he : min 256 (657800-256*(1664+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1679_size_checked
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
              change rawFrame01Block1680.size=min 256 (657800-256*(1664+16))
              have he : min 256 (657800-256*(1664+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1680_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block1681.size=min 256 (657800-256*(1664+17))
              have he : min 256 (657800-256*(1664+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1681_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block1682.size=min 256 (657800-256*(1664+18))
              have he : min 256 (657800-256*(1664+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1682_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block1683.size=min 256 (657800-256*(1664+19))
              have he : min 256 (657800-256*(1664+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1683_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block1684.size=min 256 (657800-256*(1664+20))
              have he : min 256 (657800-256*(1664+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1684_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block1685.size=min 256 (657800-256*(1664+21))
              have he : min 256 (657800-256*(1664+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1685_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block1686.size=min 256 (657800-256*(1664+22))
              have he : min 256 (657800-256*(1664+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1686_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block1687.size=min 256 (657800-256*(1664+23))
              have he : min 256 (657800-256*(1664+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1687_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block1688.size=min 256 (657800-256*(1664+24))
              have he : min 256 (657800-256*(1664+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1688_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block1689.size=min 256 (657800-256*(1664+25))
              have he : min 256 (657800-256*(1664+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1689_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block1690.size=min 256 (657800-256*(1664+26))
              have he : min 256 (657800-256*(1664+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1690_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block1691.size=min 256 (657800-256*(1664+27))
              have he : min 256 (657800-256*(1664+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1691_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block1692.size=min 256 (657800-256*(1664+28))
              have he : min 256 (657800-256*(1664+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1692_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block1693.size=min 256 (657800-256*(1664+29))
              have he : min 256 (657800-256*(1664+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1693_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block1694.size=min 256 (657800-256*(1664+30))
              have he : min 256 (657800-256*(1664+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1694_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block1695.size=min 256 (657800-256*(1664+31))
              have he : min 256 (657800-256*(1664+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1695_size_checked
  ·
    have he : 657800≤256*(1664+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01052Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01052_boundary (b : Nat) (hb : b<32) (hpos : 0<1664+b) (hactive : 256*(1664+b)<657800) :
    ((if b=0 then rawPart01052Previous else rawPart01052Lookup (b-1))[255]!).singletonWord <
      ((rawPart01052Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block1663[255]!).singletonWord<(rawFrame01Block1664[0]!).singletonWord
            have hs : rawFrame01Block1663.size=256 := beq_iff_eq.mp rawFrame01Block1663_size_checked
            have hh := of_decide_eq_true rawFrame01Block1664_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block1664[255]!).singletonWord<(rawFrame01Block1665[0]!).singletonWord
            have hs : rawFrame01Block1664.size=256 := beq_iff_eq.mp rawFrame01Block1664_size_checked
            have hh := of_decide_eq_true rawFrame01Block1665_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block1665[255]!).singletonWord<(rawFrame01Block1666[0]!).singletonWord
            have hs : rawFrame01Block1665.size=256 := beq_iff_eq.mp rawFrame01Block1665_size_checked
            have hh := of_decide_eq_true rawFrame01Block1666_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block1666[255]!).singletonWord<(rawFrame01Block1667[0]!).singletonWord
            have hs : rawFrame01Block1666.size=256 := beq_iff_eq.mp rawFrame01Block1666_size_checked
            have hh := of_decide_eq_true rawFrame01Block1667_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block1667[255]!).singletonWord<(rawFrame01Block1668[0]!).singletonWord
            have hs : rawFrame01Block1667.size=256 := beq_iff_eq.mp rawFrame01Block1667_size_checked
            have hh := of_decide_eq_true rawFrame01Block1668_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block1668[255]!).singletonWord<(rawFrame01Block1669[0]!).singletonWord
            have hs : rawFrame01Block1668.size=256 := beq_iff_eq.mp rawFrame01Block1668_size_checked
            have hh := of_decide_eq_true rawFrame01Block1669_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block1669[255]!).singletonWord<(rawFrame01Block1670[0]!).singletonWord
            have hs : rawFrame01Block1669.size=256 := beq_iff_eq.mp rawFrame01Block1669_size_checked
            have hh := of_decide_eq_true rawFrame01Block1670_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block1670[255]!).singletonWord<(rawFrame01Block1671[0]!).singletonWord
            have hs : rawFrame01Block1670.size=256 := beq_iff_eq.mp rawFrame01Block1670_size_checked
            have hh := of_decide_eq_true rawFrame01Block1671_boundary_checked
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
            change (rawFrame01Block1671[255]!).singletonWord<(rawFrame01Block1672[0]!).singletonWord
            have hs : rawFrame01Block1671.size=256 := beq_iff_eq.mp rawFrame01Block1671_size_checked
            have hh := of_decide_eq_true rawFrame01Block1672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block1672[255]!).singletonWord<(rawFrame01Block1673[0]!).singletonWord
            have hs : rawFrame01Block1672.size=256 := beq_iff_eq.mp rawFrame01Block1672_size_checked
            have hh := of_decide_eq_true rawFrame01Block1673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block1673[255]!).singletonWord<(rawFrame01Block1674[0]!).singletonWord
            have hs : rawFrame01Block1673.size=256 := beq_iff_eq.mp rawFrame01Block1673_size_checked
            have hh := of_decide_eq_true rawFrame01Block1674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block1674[255]!).singletonWord<(rawFrame01Block1675[0]!).singletonWord
            have hs : rawFrame01Block1674.size=256 := beq_iff_eq.mp rawFrame01Block1674_size_checked
            have hh := of_decide_eq_true rawFrame01Block1675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block1675[255]!).singletonWord<(rawFrame01Block1676[0]!).singletonWord
            have hs : rawFrame01Block1675.size=256 := beq_iff_eq.mp rawFrame01Block1675_size_checked
            have hh := of_decide_eq_true rawFrame01Block1676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block1676[255]!).singletonWord<(rawFrame01Block1677[0]!).singletonWord
            have hs : rawFrame01Block1676.size=256 := beq_iff_eq.mp rawFrame01Block1676_size_checked
            have hh := of_decide_eq_true rawFrame01Block1677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block1677[255]!).singletonWord<(rawFrame01Block1678[0]!).singletonWord
            have hs : rawFrame01Block1677.size=256 := beq_iff_eq.mp rawFrame01Block1677_size_checked
            have hh := of_decide_eq_true rawFrame01Block1678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block1678[255]!).singletonWord<(rawFrame01Block1679[0]!).singletonWord
            have hs : rawFrame01Block1678.size=256 := beq_iff_eq.mp rawFrame01Block1678_size_checked
            have hh := of_decide_eq_true rawFrame01Block1679_boundary_checked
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
            change (rawFrame01Block1679[255]!).singletonWord<(rawFrame01Block1680[0]!).singletonWord
            have hs : rawFrame01Block1679.size=256 := beq_iff_eq.mp rawFrame01Block1679_size_checked
            have hh := of_decide_eq_true rawFrame01Block1680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block1680[255]!).singletonWord<(rawFrame01Block1681[0]!).singletonWord
            have hs : rawFrame01Block1680.size=256 := beq_iff_eq.mp rawFrame01Block1680_size_checked
            have hh := of_decide_eq_true rawFrame01Block1681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block1681[255]!).singletonWord<(rawFrame01Block1682[0]!).singletonWord
            have hs : rawFrame01Block1681.size=256 := beq_iff_eq.mp rawFrame01Block1681_size_checked
            have hh := of_decide_eq_true rawFrame01Block1682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block1682[255]!).singletonWord<(rawFrame01Block1683[0]!).singletonWord
            have hs : rawFrame01Block1682.size=256 := beq_iff_eq.mp rawFrame01Block1682_size_checked
            have hh := of_decide_eq_true rawFrame01Block1683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block1683[255]!).singletonWord<(rawFrame01Block1684[0]!).singletonWord
            have hs : rawFrame01Block1683.size=256 := beq_iff_eq.mp rawFrame01Block1683_size_checked
            have hh := of_decide_eq_true rawFrame01Block1684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block1684[255]!).singletonWord<(rawFrame01Block1685[0]!).singletonWord
            have hs : rawFrame01Block1684.size=256 := beq_iff_eq.mp rawFrame01Block1684_size_checked
            have hh := of_decide_eq_true rawFrame01Block1685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block1685[255]!).singletonWord<(rawFrame01Block1686[0]!).singletonWord
            have hs : rawFrame01Block1685.size=256 := beq_iff_eq.mp rawFrame01Block1685_size_checked
            have hh := of_decide_eq_true rawFrame01Block1686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block1686[255]!).singletonWord<(rawFrame01Block1687[0]!).singletonWord
            have hs : rawFrame01Block1686.size=256 := beq_iff_eq.mp rawFrame01Block1686_size_checked
            have hh := of_decide_eq_true rawFrame01Block1687_boundary_checked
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
            change (rawFrame01Block1687[255]!).singletonWord<(rawFrame01Block1688[0]!).singletonWord
            have hs : rawFrame01Block1687.size=256 := beq_iff_eq.mp rawFrame01Block1687_size_checked
            have hh := of_decide_eq_true rawFrame01Block1688_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block1688[255]!).singletonWord<(rawFrame01Block1689[0]!).singletonWord
            have hs : rawFrame01Block1688.size=256 := beq_iff_eq.mp rawFrame01Block1688_size_checked
            have hh := of_decide_eq_true rawFrame01Block1689_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block1689[255]!).singletonWord<(rawFrame01Block1690[0]!).singletonWord
            have hs : rawFrame01Block1689.size=256 := beq_iff_eq.mp rawFrame01Block1689_size_checked
            have hh := of_decide_eq_true rawFrame01Block1690_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block1690[255]!).singletonWord<(rawFrame01Block1691[0]!).singletonWord
            have hs : rawFrame01Block1690.size=256 := beq_iff_eq.mp rawFrame01Block1690_size_checked
            have hh := of_decide_eq_true rawFrame01Block1691_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block1691[255]!).singletonWord<(rawFrame01Block1692[0]!).singletonWord
            have hs : rawFrame01Block1691.size=256 := beq_iff_eq.mp rawFrame01Block1691_size_checked
            have hh := of_decide_eq_true rawFrame01Block1692_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block1692[255]!).singletonWord<(rawFrame01Block1693[0]!).singletonWord
            have hs : rawFrame01Block1692.size=256 := beq_iff_eq.mp rawFrame01Block1692_size_checked
            have hh := of_decide_eq_true rawFrame01Block1693_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block1693[255]!).singletonWord<(rawFrame01Block1694[0]!).singletonWord
            have hs : rawFrame01Block1693.size=256 := beq_iff_eq.mp rawFrame01Block1693_size_checked
            have hh := of_decide_eq_true rawFrame01Block1694_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block1694[255]!).singletonWord<(rawFrame01Block1695[0]!).singletonWord
            have hs : rawFrame01Block1694.size=256 := beq_iff_eq.mp rawFrame01Block1694_size_checked
            have hh := of_decide_eq_true rawFrame01Block1695_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01052_checked
#print axioms RawPart01052_size
#print axioms RawPart01052_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00054Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part054Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part053Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00054_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00054Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1728=true
              exact rawFrame00Block1728_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1729=true
              exact rawFrame00Block1729_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1730=true
              exact rawFrame00Block1730_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1731=true
              exact rawFrame00Block1731_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1732=true
              exact rawFrame00Block1732_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1733=true
              exact rawFrame00Block1733_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1734=true
              exact rawFrame00Block1734_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1735=true
              exact rawFrame00Block1735_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1736=true
              exact rawFrame00Block1736_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1737=true
              exact rawFrame00Block1737_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1738=true
              exact rawFrame00Block1738_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1739=true
              exact rawFrame00Block1739_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1740=true
              exact rawFrame00Block1740_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1741=true
              exact rawFrame00Block1741_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1742=true
              exact rawFrame00Block1742_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1743=true
              exact rawFrame00Block1743_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1744=true
              exact rawFrame00Block1744_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1745=true
              exact rawFrame00Block1745_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1746=true
              exact rawFrame00Block1746_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1747=true
              exact rawFrame00Block1747_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1748=true
              exact rawFrame00Block1748_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1749=true
              exact rawFrame00Block1749_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1750=true
              exact rawFrame00Block1750_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1751=true
              exact rawFrame00Block1751_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1752=true
              exact rawFrame00Block1752_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1753=true
              exact rawFrame00Block1753_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1754=true
              exact rawFrame00Block1754_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1755=true
              exact rawFrame00Block1755_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1756=true
              exact rawFrame00Block1756_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1757=true
              exact rawFrame00Block1757_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1758=true
              exact rawFrame00Block1758_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1759=true
              exact rawFrame00Block1759_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00054Lookup b)=true
    rw [show rawPart00054Lookup b=#[] by simp only [rawPart00054Lookup,if_neg hc]]
    rfl

theorem RawPart00054_size (b : Nat) (hb : b<32) : (rawPart00054Lookup b).size=min 256 (1562275-256*(1728+b)) := by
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
              change rawFrame00Block1728.size=min 256 (1562275-256*(1728+0))
              have he : min 256 (1562275-256*(1728+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1728_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1729.size=min 256 (1562275-256*(1728+1))
              have he : min 256 (1562275-256*(1728+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1729_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1730.size=min 256 (1562275-256*(1728+2))
              have he : min 256 (1562275-256*(1728+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1730_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1731.size=min 256 (1562275-256*(1728+3))
              have he : min 256 (1562275-256*(1728+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1731_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1732.size=min 256 (1562275-256*(1728+4))
              have he : min 256 (1562275-256*(1728+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1732_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1733.size=min 256 (1562275-256*(1728+5))
              have he : min 256 (1562275-256*(1728+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1733_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1734.size=min 256 (1562275-256*(1728+6))
              have he : min 256 (1562275-256*(1728+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1734_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1735.size=min 256 (1562275-256*(1728+7))
              have he : min 256 (1562275-256*(1728+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1735_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1736.size=min 256 (1562275-256*(1728+8))
              have he : min 256 (1562275-256*(1728+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1736_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1737.size=min 256 (1562275-256*(1728+9))
              have he : min 256 (1562275-256*(1728+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1737_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1738.size=min 256 (1562275-256*(1728+10))
              have he : min 256 (1562275-256*(1728+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1738_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1739.size=min 256 (1562275-256*(1728+11))
              have he : min 256 (1562275-256*(1728+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1739_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1740.size=min 256 (1562275-256*(1728+12))
              have he : min 256 (1562275-256*(1728+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1740_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1741.size=min 256 (1562275-256*(1728+13))
              have he : min 256 (1562275-256*(1728+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1741_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1742.size=min 256 (1562275-256*(1728+14))
              have he : min 256 (1562275-256*(1728+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1742_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1743.size=min 256 (1562275-256*(1728+15))
              have he : min 256 (1562275-256*(1728+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1743_size_checked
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
              change rawFrame00Block1744.size=min 256 (1562275-256*(1728+16))
              have he : min 256 (1562275-256*(1728+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1744_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1745.size=min 256 (1562275-256*(1728+17))
              have he : min 256 (1562275-256*(1728+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1745_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1746.size=min 256 (1562275-256*(1728+18))
              have he : min 256 (1562275-256*(1728+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1746_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1747.size=min 256 (1562275-256*(1728+19))
              have he : min 256 (1562275-256*(1728+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1747_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1748.size=min 256 (1562275-256*(1728+20))
              have he : min 256 (1562275-256*(1728+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1748_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1749.size=min 256 (1562275-256*(1728+21))
              have he : min 256 (1562275-256*(1728+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1749_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1750.size=min 256 (1562275-256*(1728+22))
              have he : min 256 (1562275-256*(1728+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1750_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1751.size=min 256 (1562275-256*(1728+23))
              have he : min 256 (1562275-256*(1728+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1751_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1752.size=min 256 (1562275-256*(1728+24))
              have he : min 256 (1562275-256*(1728+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1752_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1753.size=min 256 (1562275-256*(1728+25))
              have he : min 256 (1562275-256*(1728+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1753_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1754.size=min 256 (1562275-256*(1728+26))
              have he : min 256 (1562275-256*(1728+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1754_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1755.size=min 256 (1562275-256*(1728+27))
              have he : min 256 (1562275-256*(1728+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1755_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1756.size=min 256 (1562275-256*(1728+28))
              have he : min 256 (1562275-256*(1728+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1756_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1757.size=min 256 (1562275-256*(1728+29))
              have he : min 256 (1562275-256*(1728+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1757_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1758.size=min 256 (1562275-256*(1728+30))
              have he : min 256 (1562275-256*(1728+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1758_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1759.size=min 256 (1562275-256*(1728+31))
              have he : min 256 (1562275-256*(1728+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1759_size_checked
  ·
    have he : 1562275≤256*(1728+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00054Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00054_boundary (b : Nat) (hb : b<32) (hpos : 0<1728+b) (hactive : 256*(1728+b)<1562275) :
    ((if b=0 then rawPart00054Previous else rawPart00054Lookup (b-1))[255]!).singletonWord <
      ((rawPart00054Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1727[255]!).singletonWord<(rawFrame00Block1728[0]!).singletonWord
            have hs : rawFrame00Block1727.size=256 := beq_iff_eq.mp rawFrame00Block1727_size_checked
            have hh := of_decide_eq_true rawFrame00Block1728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1728[255]!).singletonWord<(rawFrame00Block1729[0]!).singletonWord
            have hs : rawFrame00Block1728.size=256 := beq_iff_eq.mp rawFrame00Block1728_size_checked
            have hh := of_decide_eq_true rawFrame00Block1729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1729[255]!).singletonWord<(rawFrame00Block1730[0]!).singletonWord
            have hs : rawFrame00Block1729.size=256 := beq_iff_eq.mp rawFrame00Block1729_size_checked
            have hh := of_decide_eq_true rawFrame00Block1730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1730[255]!).singletonWord<(rawFrame00Block1731[0]!).singletonWord
            have hs : rawFrame00Block1730.size=256 := beq_iff_eq.mp rawFrame00Block1730_size_checked
            have hh := of_decide_eq_true rawFrame00Block1731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1731[255]!).singletonWord<(rawFrame00Block1732[0]!).singletonWord
            have hs : rawFrame00Block1731.size=256 := beq_iff_eq.mp rawFrame00Block1731_size_checked
            have hh := of_decide_eq_true rawFrame00Block1732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1732[255]!).singletonWord<(rawFrame00Block1733[0]!).singletonWord
            have hs : rawFrame00Block1732.size=256 := beq_iff_eq.mp rawFrame00Block1732_size_checked
            have hh := of_decide_eq_true rawFrame00Block1733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1733[255]!).singletonWord<(rawFrame00Block1734[0]!).singletonWord
            have hs : rawFrame00Block1733.size=256 := beq_iff_eq.mp rawFrame00Block1733_size_checked
            have hh := of_decide_eq_true rawFrame00Block1734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1734[255]!).singletonWord<(rawFrame00Block1735[0]!).singletonWord
            have hs : rawFrame00Block1734.size=256 := beq_iff_eq.mp rawFrame00Block1734_size_checked
            have hh := of_decide_eq_true rawFrame00Block1735_boundary_checked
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
            change (rawFrame00Block1735[255]!).singletonWord<(rawFrame00Block1736[0]!).singletonWord
            have hs : rawFrame00Block1735.size=256 := beq_iff_eq.mp rawFrame00Block1735_size_checked
            have hh := of_decide_eq_true rawFrame00Block1736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1736[255]!).singletonWord<(rawFrame00Block1737[0]!).singletonWord
            have hs : rawFrame00Block1736.size=256 := beq_iff_eq.mp rawFrame00Block1736_size_checked
            have hh := of_decide_eq_true rawFrame00Block1737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1737[255]!).singletonWord<(rawFrame00Block1738[0]!).singletonWord
            have hs : rawFrame00Block1737.size=256 := beq_iff_eq.mp rawFrame00Block1737_size_checked
            have hh := of_decide_eq_true rawFrame00Block1738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1738[255]!).singletonWord<(rawFrame00Block1739[0]!).singletonWord
            have hs : rawFrame00Block1738.size=256 := beq_iff_eq.mp rawFrame00Block1738_size_checked
            have hh := of_decide_eq_true rawFrame00Block1739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1739[255]!).singletonWord<(rawFrame00Block1740[0]!).singletonWord
            have hs : rawFrame00Block1739.size=256 := beq_iff_eq.mp rawFrame00Block1739_size_checked
            have hh := of_decide_eq_true rawFrame00Block1740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1740[255]!).singletonWord<(rawFrame00Block1741[0]!).singletonWord
            have hs : rawFrame00Block1740.size=256 := beq_iff_eq.mp rawFrame00Block1740_size_checked
            have hh := of_decide_eq_true rawFrame00Block1741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1741[255]!).singletonWord<(rawFrame00Block1742[0]!).singletonWord
            have hs : rawFrame00Block1741.size=256 := beq_iff_eq.mp rawFrame00Block1741_size_checked
            have hh := of_decide_eq_true rawFrame00Block1742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1742[255]!).singletonWord<(rawFrame00Block1743[0]!).singletonWord
            have hs : rawFrame00Block1742.size=256 := beq_iff_eq.mp rawFrame00Block1742_size_checked
            have hh := of_decide_eq_true rawFrame00Block1743_boundary_checked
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
            change (rawFrame00Block1743[255]!).singletonWord<(rawFrame00Block1744[0]!).singletonWord
            have hs : rawFrame00Block1743.size=256 := beq_iff_eq.mp rawFrame00Block1743_size_checked
            have hh := of_decide_eq_true rawFrame00Block1744_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1744[255]!).singletonWord<(rawFrame00Block1745[0]!).singletonWord
            have hs : rawFrame00Block1744.size=256 := beq_iff_eq.mp rawFrame00Block1744_size_checked
            have hh := of_decide_eq_true rawFrame00Block1745_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1745[255]!).singletonWord<(rawFrame00Block1746[0]!).singletonWord
            have hs : rawFrame00Block1745.size=256 := beq_iff_eq.mp rawFrame00Block1745_size_checked
            have hh := of_decide_eq_true rawFrame00Block1746_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1746[255]!).singletonWord<(rawFrame00Block1747[0]!).singletonWord
            have hs : rawFrame00Block1746.size=256 := beq_iff_eq.mp rawFrame00Block1746_size_checked
            have hh := of_decide_eq_true rawFrame00Block1747_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1747[255]!).singletonWord<(rawFrame00Block1748[0]!).singletonWord
            have hs : rawFrame00Block1747.size=256 := beq_iff_eq.mp rawFrame00Block1747_size_checked
            have hh := of_decide_eq_true rawFrame00Block1748_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1748[255]!).singletonWord<(rawFrame00Block1749[0]!).singletonWord
            have hs : rawFrame00Block1748.size=256 := beq_iff_eq.mp rawFrame00Block1748_size_checked
            have hh := of_decide_eq_true rawFrame00Block1749_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1749[255]!).singletonWord<(rawFrame00Block1750[0]!).singletonWord
            have hs : rawFrame00Block1749.size=256 := beq_iff_eq.mp rawFrame00Block1749_size_checked
            have hh := of_decide_eq_true rawFrame00Block1750_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1750[255]!).singletonWord<(rawFrame00Block1751[0]!).singletonWord
            have hs : rawFrame00Block1750.size=256 := beq_iff_eq.mp rawFrame00Block1750_size_checked
            have hh := of_decide_eq_true rawFrame00Block1751_boundary_checked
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
            change (rawFrame00Block1751[255]!).singletonWord<(rawFrame00Block1752[0]!).singletonWord
            have hs : rawFrame00Block1751.size=256 := beq_iff_eq.mp rawFrame00Block1751_size_checked
            have hh := of_decide_eq_true rawFrame00Block1752_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1752[255]!).singletonWord<(rawFrame00Block1753[0]!).singletonWord
            have hs : rawFrame00Block1752.size=256 := beq_iff_eq.mp rawFrame00Block1752_size_checked
            have hh := of_decide_eq_true rawFrame00Block1753_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1753[255]!).singletonWord<(rawFrame00Block1754[0]!).singletonWord
            have hs : rawFrame00Block1753.size=256 := beq_iff_eq.mp rawFrame00Block1753_size_checked
            have hh := of_decide_eq_true rawFrame00Block1754_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1754[255]!).singletonWord<(rawFrame00Block1755[0]!).singletonWord
            have hs : rawFrame00Block1754.size=256 := beq_iff_eq.mp rawFrame00Block1754_size_checked
            have hh := of_decide_eq_true rawFrame00Block1755_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1755[255]!).singletonWord<(rawFrame00Block1756[0]!).singletonWord
            have hs : rawFrame00Block1755.size=256 := beq_iff_eq.mp rawFrame00Block1755_size_checked
            have hh := of_decide_eq_true rawFrame00Block1756_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1756[255]!).singletonWord<(rawFrame00Block1757[0]!).singletonWord
            have hs : rawFrame00Block1756.size=256 := beq_iff_eq.mp rawFrame00Block1756_size_checked
            have hh := of_decide_eq_true rawFrame00Block1757_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1757[255]!).singletonWord<(rawFrame00Block1758[0]!).singletonWord
            have hs : rawFrame00Block1757.size=256 := beq_iff_eq.mp rawFrame00Block1757_size_checked
            have hh := of_decide_eq_true rawFrame00Block1758_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1758[255]!).singletonWord<(rawFrame00Block1759[0]!).singletonWord
            have hs : rawFrame00Block1758.size=256 := beq_iff_eq.mp rawFrame00Block1758_size_checked
            have hh := of_decide_eq_true rawFrame00Block1759_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00054_checked
#print axioms RawPart00054_size
#print axioms RawPart00054_boundary

end TanukiP62.RawSyndromeCover.CertificateData

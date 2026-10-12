import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00056Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part056Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part055Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00056_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00056Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1792=true
              exact rawFrame00Block1792_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1793=true
              exact rawFrame00Block1793_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1794=true
              exact rawFrame00Block1794_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1795=true
              exact rawFrame00Block1795_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1796=true
              exact rawFrame00Block1796_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1797=true
              exact rawFrame00Block1797_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1798=true
              exact rawFrame00Block1798_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1799=true
              exact rawFrame00Block1799_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1800=true
              exact rawFrame00Block1800_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1801=true
              exact rawFrame00Block1801_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1802=true
              exact rawFrame00Block1802_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1803=true
              exact rawFrame00Block1803_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1804=true
              exact rawFrame00Block1804_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1805=true
              exact rawFrame00Block1805_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1806=true
              exact rawFrame00Block1806_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1807=true
              exact rawFrame00Block1807_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1808=true
              exact rawFrame00Block1808_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1809=true
              exact rawFrame00Block1809_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1810=true
              exact rawFrame00Block1810_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1811=true
              exact rawFrame00Block1811_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1812=true
              exact rawFrame00Block1812_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1813=true
              exact rawFrame00Block1813_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1814=true
              exact rawFrame00Block1814_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1815=true
              exact rawFrame00Block1815_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1816=true
              exact rawFrame00Block1816_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1817=true
              exact rawFrame00Block1817_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1818=true
              exact rawFrame00Block1818_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1819=true
              exact rawFrame00Block1819_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1820=true
              exact rawFrame00Block1820_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1821=true
              exact rawFrame00Block1821_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1822=true
              exact rawFrame00Block1822_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1823=true
              exact rawFrame00Block1823_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00056Lookup b)=true
    rw [show rawPart00056Lookup b=#[] by simp only [rawPart00056Lookup,if_neg hc]]
    rfl

theorem RawPart00056_size (b : Nat) (hb : b<32) : (rawPart00056Lookup b).size=min 256 (1562275-256*(1792+b)) := by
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
              change rawFrame00Block1792.size=min 256 (1562275-256*(1792+0))
              have he : min 256 (1562275-256*(1792+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1792_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1793.size=min 256 (1562275-256*(1792+1))
              have he : min 256 (1562275-256*(1792+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1793_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1794.size=min 256 (1562275-256*(1792+2))
              have he : min 256 (1562275-256*(1792+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1794_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1795.size=min 256 (1562275-256*(1792+3))
              have he : min 256 (1562275-256*(1792+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1795_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1796.size=min 256 (1562275-256*(1792+4))
              have he : min 256 (1562275-256*(1792+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1796_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1797.size=min 256 (1562275-256*(1792+5))
              have he : min 256 (1562275-256*(1792+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1797_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1798.size=min 256 (1562275-256*(1792+6))
              have he : min 256 (1562275-256*(1792+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1798_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1799.size=min 256 (1562275-256*(1792+7))
              have he : min 256 (1562275-256*(1792+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1799_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1800.size=min 256 (1562275-256*(1792+8))
              have he : min 256 (1562275-256*(1792+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1800_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1801.size=min 256 (1562275-256*(1792+9))
              have he : min 256 (1562275-256*(1792+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1801_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1802.size=min 256 (1562275-256*(1792+10))
              have he : min 256 (1562275-256*(1792+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1802_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1803.size=min 256 (1562275-256*(1792+11))
              have he : min 256 (1562275-256*(1792+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1803_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1804.size=min 256 (1562275-256*(1792+12))
              have he : min 256 (1562275-256*(1792+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1804_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1805.size=min 256 (1562275-256*(1792+13))
              have he : min 256 (1562275-256*(1792+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1805_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1806.size=min 256 (1562275-256*(1792+14))
              have he : min 256 (1562275-256*(1792+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1806_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1807.size=min 256 (1562275-256*(1792+15))
              have he : min 256 (1562275-256*(1792+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1807_size_checked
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
              change rawFrame00Block1808.size=min 256 (1562275-256*(1792+16))
              have he : min 256 (1562275-256*(1792+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1808_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1809.size=min 256 (1562275-256*(1792+17))
              have he : min 256 (1562275-256*(1792+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1809_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1810.size=min 256 (1562275-256*(1792+18))
              have he : min 256 (1562275-256*(1792+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1810_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1811.size=min 256 (1562275-256*(1792+19))
              have he : min 256 (1562275-256*(1792+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1811_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1812.size=min 256 (1562275-256*(1792+20))
              have he : min 256 (1562275-256*(1792+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1812_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1813.size=min 256 (1562275-256*(1792+21))
              have he : min 256 (1562275-256*(1792+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1813_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1814.size=min 256 (1562275-256*(1792+22))
              have he : min 256 (1562275-256*(1792+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1814_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1815.size=min 256 (1562275-256*(1792+23))
              have he : min 256 (1562275-256*(1792+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1815_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1816.size=min 256 (1562275-256*(1792+24))
              have he : min 256 (1562275-256*(1792+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1816_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1817.size=min 256 (1562275-256*(1792+25))
              have he : min 256 (1562275-256*(1792+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1817_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1818.size=min 256 (1562275-256*(1792+26))
              have he : min 256 (1562275-256*(1792+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1818_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1819.size=min 256 (1562275-256*(1792+27))
              have he : min 256 (1562275-256*(1792+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1819_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1820.size=min 256 (1562275-256*(1792+28))
              have he : min 256 (1562275-256*(1792+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1820_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1821.size=min 256 (1562275-256*(1792+29))
              have he : min 256 (1562275-256*(1792+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1821_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1822.size=min 256 (1562275-256*(1792+30))
              have he : min 256 (1562275-256*(1792+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1822_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1823.size=min 256 (1562275-256*(1792+31))
              have he : min 256 (1562275-256*(1792+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1823_size_checked
  ·
    have he : 1562275≤256*(1792+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00056Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00056_boundary (b : Nat) (hb : b<32) (hpos : 0<1792+b) (hactive : 256*(1792+b)<1562275) :
    ((if b=0 then rawPart00056Previous else rawPart00056Lookup (b-1))[255]!).singletonWord <
      ((rawPart00056Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1791[255]!).singletonWord<(rawFrame00Block1792[0]!).singletonWord
            have hs : rawFrame00Block1791.size=256 := beq_iff_eq.mp rawFrame00Block1791_size_checked
            have hh := of_decide_eq_true rawFrame00Block1792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1792[255]!).singletonWord<(rawFrame00Block1793[0]!).singletonWord
            have hs : rawFrame00Block1792.size=256 := beq_iff_eq.mp rawFrame00Block1792_size_checked
            have hh := of_decide_eq_true rawFrame00Block1793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1793[255]!).singletonWord<(rawFrame00Block1794[0]!).singletonWord
            have hs : rawFrame00Block1793.size=256 := beq_iff_eq.mp rawFrame00Block1793_size_checked
            have hh := of_decide_eq_true rawFrame00Block1794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1794[255]!).singletonWord<(rawFrame00Block1795[0]!).singletonWord
            have hs : rawFrame00Block1794.size=256 := beq_iff_eq.mp rawFrame00Block1794_size_checked
            have hh := of_decide_eq_true rawFrame00Block1795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1795[255]!).singletonWord<(rawFrame00Block1796[0]!).singletonWord
            have hs : rawFrame00Block1795.size=256 := beq_iff_eq.mp rawFrame00Block1795_size_checked
            have hh := of_decide_eq_true rawFrame00Block1796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1796[255]!).singletonWord<(rawFrame00Block1797[0]!).singletonWord
            have hs : rawFrame00Block1796.size=256 := beq_iff_eq.mp rawFrame00Block1796_size_checked
            have hh := of_decide_eq_true rawFrame00Block1797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1797[255]!).singletonWord<(rawFrame00Block1798[0]!).singletonWord
            have hs : rawFrame00Block1797.size=256 := beq_iff_eq.mp rawFrame00Block1797_size_checked
            have hh := of_decide_eq_true rawFrame00Block1798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1798[255]!).singletonWord<(rawFrame00Block1799[0]!).singletonWord
            have hs : rawFrame00Block1798.size=256 := beq_iff_eq.mp rawFrame00Block1798_size_checked
            have hh := of_decide_eq_true rawFrame00Block1799_boundary_checked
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
            change (rawFrame00Block1799[255]!).singletonWord<(rawFrame00Block1800[0]!).singletonWord
            have hs : rawFrame00Block1799.size=256 := beq_iff_eq.mp rawFrame00Block1799_size_checked
            have hh := of_decide_eq_true rawFrame00Block1800_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1800[255]!).singletonWord<(rawFrame00Block1801[0]!).singletonWord
            have hs : rawFrame00Block1800.size=256 := beq_iff_eq.mp rawFrame00Block1800_size_checked
            have hh := of_decide_eq_true rawFrame00Block1801_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1801[255]!).singletonWord<(rawFrame00Block1802[0]!).singletonWord
            have hs : rawFrame00Block1801.size=256 := beq_iff_eq.mp rawFrame00Block1801_size_checked
            have hh := of_decide_eq_true rawFrame00Block1802_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1802[255]!).singletonWord<(rawFrame00Block1803[0]!).singletonWord
            have hs : rawFrame00Block1802.size=256 := beq_iff_eq.mp rawFrame00Block1802_size_checked
            have hh := of_decide_eq_true rawFrame00Block1803_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1803[255]!).singletonWord<(rawFrame00Block1804[0]!).singletonWord
            have hs : rawFrame00Block1803.size=256 := beq_iff_eq.mp rawFrame00Block1803_size_checked
            have hh := of_decide_eq_true rawFrame00Block1804_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1804[255]!).singletonWord<(rawFrame00Block1805[0]!).singletonWord
            have hs : rawFrame00Block1804.size=256 := beq_iff_eq.mp rawFrame00Block1804_size_checked
            have hh := of_decide_eq_true rawFrame00Block1805_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1805[255]!).singletonWord<(rawFrame00Block1806[0]!).singletonWord
            have hs : rawFrame00Block1805.size=256 := beq_iff_eq.mp rawFrame00Block1805_size_checked
            have hh := of_decide_eq_true rawFrame00Block1806_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1806[255]!).singletonWord<(rawFrame00Block1807[0]!).singletonWord
            have hs : rawFrame00Block1806.size=256 := beq_iff_eq.mp rawFrame00Block1806_size_checked
            have hh := of_decide_eq_true rawFrame00Block1807_boundary_checked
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
            change (rawFrame00Block1807[255]!).singletonWord<(rawFrame00Block1808[0]!).singletonWord
            have hs : rawFrame00Block1807.size=256 := beq_iff_eq.mp rawFrame00Block1807_size_checked
            have hh := of_decide_eq_true rawFrame00Block1808_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1808[255]!).singletonWord<(rawFrame00Block1809[0]!).singletonWord
            have hs : rawFrame00Block1808.size=256 := beq_iff_eq.mp rawFrame00Block1808_size_checked
            have hh := of_decide_eq_true rawFrame00Block1809_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1809[255]!).singletonWord<(rawFrame00Block1810[0]!).singletonWord
            have hs : rawFrame00Block1809.size=256 := beq_iff_eq.mp rawFrame00Block1809_size_checked
            have hh := of_decide_eq_true rawFrame00Block1810_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1810[255]!).singletonWord<(rawFrame00Block1811[0]!).singletonWord
            have hs : rawFrame00Block1810.size=256 := beq_iff_eq.mp rawFrame00Block1810_size_checked
            have hh := of_decide_eq_true rawFrame00Block1811_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1811[255]!).singletonWord<(rawFrame00Block1812[0]!).singletonWord
            have hs : rawFrame00Block1811.size=256 := beq_iff_eq.mp rawFrame00Block1811_size_checked
            have hh := of_decide_eq_true rawFrame00Block1812_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1812[255]!).singletonWord<(rawFrame00Block1813[0]!).singletonWord
            have hs : rawFrame00Block1812.size=256 := beq_iff_eq.mp rawFrame00Block1812_size_checked
            have hh := of_decide_eq_true rawFrame00Block1813_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1813[255]!).singletonWord<(rawFrame00Block1814[0]!).singletonWord
            have hs : rawFrame00Block1813.size=256 := beq_iff_eq.mp rawFrame00Block1813_size_checked
            have hh := of_decide_eq_true rawFrame00Block1814_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1814[255]!).singletonWord<(rawFrame00Block1815[0]!).singletonWord
            have hs : rawFrame00Block1814.size=256 := beq_iff_eq.mp rawFrame00Block1814_size_checked
            have hh := of_decide_eq_true rawFrame00Block1815_boundary_checked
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
            change (rawFrame00Block1815[255]!).singletonWord<(rawFrame00Block1816[0]!).singletonWord
            have hs : rawFrame00Block1815.size=256 := beq_iff_eq.mp rawFrame00Block1815_size_checked
            have hh := of_decide_eq_true rawFrame00Block1816_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1816[255]!).singletonWord<(rawFrame00Block1817[0]!).singletonWord
            have hs : rawFrame00Block1816.size=256 := beq_iff_eq.mp rawFrame00Block1816_size_checked
            have hh := of_decide_eq_true rawFrame00Block1817_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1817[255]!).singletonWord<(rawFrame00Block1818[0]!).singletonWord
            have hs : rawFrame00Block1817.size=256 := beq_iff_eq.mp rawFrame00Block1817_size_checked
            have hh := of_decide_eq_true rawFrame00Block1818_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1818[255]!).singletonWord<(rawFrame00Block1819[0]!).singletonWord
            have hs : rawFrame00Block1818.size=256 := beq_iff_eq.mp rawFrame00Block1818_size_checked
            have hh := of_decide_eq_true rawFrame00Block1819_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1819[255]!).singletonWord<(rawFrame00Block1820[0]!).singletonWord
            have hs : rawFrame00Block1819.size=256 := beq_iff_eq.mp rawFrame00Block1819_size_checked
            have hh := of_decide_eq_true rawFrame00Block1820_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1820[255]!).singletonWord<(rawFrame00Block1821[0]!).singletonWord
            have hs : rawFrame00Block1820.size=256 := beq_iff_eq.mp rawFrame00Block1820_size_checked
            have hh := of_decide_eq_true rawFrame00Block1821_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1821[255]!).singletonWord<(rawFrame00Block1822[0]!).singletonWord
            have hs : rawFrame00Block1821.size=256 := beq_iff_eq.mp rawFrame00Block1821_size_checked
            have hh := of_decide_eq_true rawFrame00Block1822_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1822[255]!).singletonWord<(rawFrame00Block1823[0]!).singletonWord
            have hs : rawFrame00Block1822.size=256 := beq_iff_eq.mp rawFrame00Block1822_size_checked
            have hh := of_decide_eq_true rawFrame00Block1823_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00056_checked
#print axioms RawPart00056_size
#print axioms RawPart00056_boundary

end TanukiP62.RawSyndromeCover.CertificateData

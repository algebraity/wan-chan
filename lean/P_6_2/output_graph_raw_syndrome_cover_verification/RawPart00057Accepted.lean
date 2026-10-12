import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00057Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part057Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part056Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00057_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00057Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1824=true
              exact rawFrame00Block1824_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1825=true
              exact rawFrame00Block1825_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1826=true
              exact rawFrame00Block1826_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1827=true
              exact rawFrame00Block1827_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1828=true
              exact rawFrame00Block1828_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1829=true
              exact rawFrame00Block1829_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1830=true
              exact rawFrame00Block1830_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1831=true
              exact rawFrame00Block1831_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1832=true
              exact rawFrame00Block1832_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1833=true
              exact rawFrame00Block1833_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1834=true
              exact rawFrame00Block1834_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1835=true
              exact rawFrame00Block1835_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1836=true
              exact rawFrame00Block1836_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1837=true
              exact rawFrame00Block1837_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1838=true
              exact rawFrame00Block1838_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1839=true
              exact rawFrame00Block1839_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1840=true
              exact rawFrame00Block1840_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1841=true
              exact rawFrame00Block1841_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1842=true
              exact rawFrame00Block1842_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1843=true
              exact rawFrame00Block1843_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1844=true
              exact rawFrame00Block1844_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1845=true
              exact rawFrame00Block1845_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1846=true
              exact rawFrame00Block1846_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1847=true
              exact rawFrame00Block1847_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1848=true
              exact rawFrame00Block1848_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1849=true
              exact rawFrame00Block1849_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1850=true
              exact rawFrame00Block1850_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1851=true
              exact rawFrame00Block1851_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1852=true
              exact rawFrame00Block1852_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1853=true
              exact rawFrame00Block1853_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1854=true
              exact rawFrame00Block1854_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1855=true
              exact rawFrame00Block1855_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00057Lookup b)=true
    rw [show rawPart00057Lookup b=#[] by simp only [rawPart00057Lookup,if_neg hc]]
    rfl

theorem RawPart00057_size (b : Nat) (hb : b<32) : (rawPart00057Lookup b).size=min 256 (1562275-256*(1824+b)) := by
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
              change rawFrame00Block1824.size=min 256 (1562275-256*(1824+0))
              have he : min 256 (1562275-256*(1824+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1824_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1825.size=min 256 (1562275-256*(1824+1))
              have he : min 256 (1562275-256*(1824+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1825_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1826.size=min 256 (1562275-256*(1824+2))
              have he : min 256 (1562275-256*(1824+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1826_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1827.size=min 256 (1562275-256*(1824+3))
              have he : min 256 (1562275-256*(1824+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1827_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1828.size=min 256 (1562275-256*(1824+4))
              have he : min 256 (1562275-256*(1824+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1828_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1829.size=min 256 (1562275-256*(1824+5))
              have he : min 256 (1562275-256*(1824+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1829_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1830.size=min 256 (1562275-256*(1824+6))
              have he : min 256 (1562275-256*(1824+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1830_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1831.size=min 256 (1562275-256*(1824+7))
              have he : min 256 (1562275-256*(1824+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1831_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1832.size=min 256 (1562275-256*(1824+8))
              have he : min 256 (1562275-256*(1824+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1832_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1833.size=min 256 (1562275-256*(1824+9))
              have he : min 256 (1562275-256*(1824+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1833_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1834.size=min 256 (1562275-256*(1824+10))
              have he : min 256 (1562275-256*(1824+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1834_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1835.size=min 256 (1562275-256*(1824+11))
              have he : min 256 (1562275-256*(1824+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1835_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1836.size=min 256 (1562275-256*(1824+12))
              have he : min 256 (1562275-256*(1824+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1836_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1837.size=min 256 (1562275-256*(1824+13))
              have he : min 256 (1562275-256*(1824+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1837_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1838.size=min 256 (1562275-256*(1824+14))
              have he : min 256 (1562275-256*(1824+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1838_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1839.size=min 256 (1562275-256*(1824+15))
              have he : min 256 (1562275-256*(1824+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1839_size_checked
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
              change rawFrame00Block1840.size=min 256 (1562275-256*(1824+16))
              have he : min 256 (1562275-256*(1824+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1840_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1841.size=min 256 (1562275-256*(1824+17))
              have he : min 256 (1562275-256*(1824+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1841_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1842.size=min 256 (1562275-256*(1824+18))
              have he : min 256 (1562275-256*(1824+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1842_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1843.size=min 256 (1562275-256*(1824+19))
              have he : min 256 (1562275-256*(1824+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1843_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1844.size=min 256 (1562275-256*(1824+20))
              have he : min 256 (1562275-256*(1824+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1844_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1845.size=min 256 (1562275-256*(1824+21))
              have he : min 256 (1562275-256*(1824+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1845_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1846.size=min 256 (1562275-256*(1824+22))
              have he : min 256 (1562275-256*(1824+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1846_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1847.size=min 256 (1562275-256*(1824+23))
              have he : min 256 (1562275-256*(1824+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1847_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1848.size=min 256 (1562275-256*(1824+24))
              have he : min 256 (1562275-256*(1824+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1848_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1849.size=min 256 (1562275-256*(1824+25))
              have he : min 256 (1562275-256*(1824+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1849_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1850.size=min 256 (1562275-256*(1824+26))
              have he : min 256 (1562275-256*(1824+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1850_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1851.size=min 256 (1562275-256*(1824+27))
              have he : min 256 (1562275-256*(1824+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1851_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1852.size=min 256 (1562275-256*(1824+28))
              have he : min 256 (1562275-256*(1824+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1852_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1853.size=min 256 (1562275-256*(1824+29))
              have he : min 256 (1562275-256*(1824+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1853_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1854.size=min 256 (1562275-256*(1824+30))
              have he : min 256 (1562275-256*(1824+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1854_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1855.size=min 256 (1562275-256*(1824+31))
              have he : min 256 (1562275-256*(1824+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1855_size_checked
  ·
    have he : 1562275≤256*(1824+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00057Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00057_boundary (b : Nat) (hb : b<32) (hpos : 0<1824+b) (hactive : 256*(1824+b)<1562275) :
    ((if b=0 then rawPart00057Previous else rawPart00057Lookup (b-1))[255]!).singletonWord <
      ((rawPart00057Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1823[255]!).singletonWord<(rawFrame00Block1824[0]!).singletonWord
            have hs : rawFrame00Block1823.size=256 := beq_iff_eq.mp rawFrame00Block1823_size_checked
            have hh := of_decide_eq_true rawFrame00Block1824_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1824[255]!).singletonWord<(rawFrame00Block1825[0]!).singletonWord
            have hs : rawFrame00Block1824.size=256 := beq_iff_eq.mp rawFrame00Block1824_size_checked
            have hh := of_decide_eq_true rawFrame00Block1825_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1825[255]!).singletonWord<(rawFrame00Block1826[0]!).singletonWord
            have hs : rawFrame00Block1825.size=256 := beq_iff_eq.mp rawFrame00Block1825_size_checked
            have hh := of_decide_eq_true rawFrame00Block1826_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1826[255]!).singletonWord<(rawFrame00Block1827[0]!).singletonWord
            have hs : rawFrame00Block1826.size=256 := beq_iff_eq.mp rawFrame00Block1826_size_checked
            have hh := of_decide_eq_true rawFrame00Block1827_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1827[255]!).singletonWord<(rawFrame00Block1828[0]!).singletonWord
            have hs : rawFrame00Block1827.size=256 := beq_iff_eq.mp rawFrame00Block1827_size_checked
            have hh := of_decide_eq_true rawFrame00Block1828_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1828[255]!).singletonWord<(rawFrame00Block1829[0]!).singletonWord
            have hs : rawFrame00Block1828.size=256 := beq_iff_eq.mp rawFrame00Block1828_size_checked
            have hh := of_decide_eq_true rawFrame00Block1829_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1829[255]!).singletonWord<(rawFrame00Block1830[0]!).singletonWord
            have hs : rawFrame00Block1829.size=256 := beq_iff_eq.mp rawFrame00Block1829_size_checked
            have hh := of_decide_eq_true rawFrame00Block1830_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1830[255]!).singletonWord<(rawFrame00Block1831[0]!).singletonWord
            have hs : rawFrame00Block1830.size=256 := beq_iff_eq.mp rawFrame00Block1830_size_checked
            have hh := of_decide_eq_true rawFrame00Block1831_boundary_checked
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
            change (rawFrame00Block1831[255]!).singletonWord<(rawFrame00Block1832[0]!).singletonWord
            have hs : rawFrame00Block1831.size=256 := beq_iff_eq.mp rawFrame00Block1831_size_checked
            have hh := of_decide_eq_true rawFrame00Block1832_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1832[255]!).singletonWord<(rawFrame00Block1833[0]!).singletonWord
            have hs : rawFrame00Block1832.size=256 := beq_iff_eq.mp rawFrame00Block1832_size_checked
            have hh := of_decide_eq_true rawFrame00Block1833_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1833[255]!).singletonWord<(rawFrame00Block1834[0]!).singletonWord
            have hs : rawFrame00Block1833.size=256 := beq_iff_eq.mp rawFrame00Block1833_size_checked
            have hh := of_decide_eq_true rawFrame00Block1834_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1834[255]!).singletonWord<(rawFrame00Block1835[0]!).singletonWord
            have hs : rawFrame00Block1834.size=256 := beq_iff_eq.mp rawFrame00Block1834_size_checked
            have hh := of_decide_eq_true rawFrame00Block1835_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1835[255]!).singletonWord<(rawFrame00Block1836[0]!).singletonWord
            have hs : rawFrame00Block1835.size=256 := beq_iff_eq.mp rawFrame00Block1835_size_checked
            have hh := of_decide_eq_true rawFrame00Block1836_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1836[255]!).singletonWord<(rawFrame00Block1837[0]!).singletonWord
            have hs : rawFrame00Block1836.size=256 := beq_iff_eq.mp rawFrame00Block1836_size_checked
            have hh := of_decide_eq_true rawFrame00Block1837_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1837[255]!).singletonWord<(rawFrame00Block1838[0]!).singletonWord
            have hs : rawFrame00Block1837.size=256 := beq_iff_eq.mp rawFrame00Block1837_size_checked
            have hh := of_decide_eq_true rawFrame00Block1838_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1838[255]!).singletonWord<(rawFrame00Block1839[0]!).singletonWord
            have hs : rawFrame00Block1838.size=256 := beq_iff_eq.mp rawFrame00Block1838_size_checked
            have hh := of_decide_eq_true rawFrame00Block1839_boundary_checked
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
            change (rawFrame00Block1839[255]!).singletonWord<(rawFrame00Block1840[0]!).singletonWord
            have hs : rawFrame00Block1839.size=256 := beq_iff_eq.mp rawFrame00Block1839_size_checked
            have hh := of_decide_eq_true rawFrame00Block1840_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1840[255]!).singletonWord<(rawFrame00Block1841[0]!).singletonWord
            have hs : rawFrame00Block1840.size=256 := beq_iff_eq.mp rawFrame00Block1840_size_checked
            have hh := of_decide_eq_true rawFrame00Block1841_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1841[255]!).singletonWord<(rawFrame00Block1842[0]!).singletonWord
            have hs : rawFrame00Block1841.size=256 := beq_iff_eq.mp rawFrame00Block1841_size_checked
            have hh := of_decide_eq_true rawFrame00Block1842_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1842[255]!).singletonWord<(rawFrame00Block1843[0]!).singletonWord
            have hs : rawFrame00Block1842.size=256 := beq_iff_eq.mp rawFrame00Block1842_size_checked
            have hh := of_decide_eq_true rawFrame00Block1843_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1843[255]!).singletonWord<(rawFrame00Block1844[0]!).singletonWord
            have hs : rawFrame00Block1843.size=256 := beq_iff_eq.mp rawFrame00Block1843_size_checked
            have hh := of_decide_eq_true rawFrame00Block1844_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1844[255]!).singletonWord<(rawFrame00Block1845[0]!).singletonWord
            have hs : rawFrame00Block1844.size=256 := beq_iff_eq.mp rawFrame00Block1844_size_checked
            have hh := of_decide_eq_true rawFrame00Block1845_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1845[255]!).singletonWord<(rawFrame00Block1846[0]!).singletonWord
            have hs : rawFrame00Block1845.size=256 := beq_iff_eq.mp rawFrame00Block1845_size_checked
            have hh := of_decide_eq_true rawFrame00Block1846_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1846[255]!).singletonWord<(rawFrame00Block1847[0]!).singletonWord
            have hs : rawFrame00Block1846.size=256 := beq_iff_eq.mp rawFrame00Block1846_size_checked
            have hh := of_decide_eq_true rawFrame00Block1847_boundary_checked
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
            change (rawFrame00Block1847[255]!).singletonWord<(rawFrame00Block1848[0]!).singletonWord
            have hs : rawFrame00Block1847.size=256 := beq_iff_eq.mp rawFrame00Block1847_size_checked
            have hh := of_decide_eq_true rawFrame00Block1848_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1848[255]!).singletonWord<(rawFrame00Block1849[0]!).singletonWord
            have hs : rawFrame00Block1848.size=256 := beq_iff_eq.mp rawFrame00Block1848_size_checked
            have hh := of_decide_eq_true rawFrame00Block1849_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1849[255]!).singletonWord<(rawFrame00Block1850[0]!).singletonWord
            have hs : rawFrame00Block1849.size=256 := beq_iff_eq.mp rawFrame00Block1849_size_checked
            have hh := of_decide_eq_true rawFrame00Block1850_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1850[255]!).singletonWord<(rawFrame00Block1851[0]!).singletonWord
            have hs : rawFrame00Block1850.size=256 := beq_iff_eq.mp rawFrame00Block1850_size_checked
            have hh := of_decide_eq_true rawFrame00Block1851_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1851[255]!).singletonWord<(rawFrame00Block1852[0]!).singletonWord
            have hs : rawFrame00Block1851.size=256 := beq_iff_eq.mp rawFrame00Block1851_size_checked
            have hh := of_decide_eq_true rawFrame00Block1852_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1852[255]!).singletonWord<(rawFrame00Block1853[0]!).singletonWord
            have hs : rawFrame00Block1852.size=256 := beq_iff_eq.mp rawFrame00Block1852_size_checked
            have hh := of_decide_eq_true rawFrame00Block1853_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1853[255]!).singletonWord<(rawFrame00Block1854[0]!).singletonWord
            have hs : rawFrame00Block1853.size=256 := beq_iff_eq.mp rawFrame00Block1853_size_checked
            have hh := of_decide_eq_true rawFrame00Block1854_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1854[255]!).singletonWord<(rawFrame00Block1855[0]!).singletonWord
            have hs : rawFrame00Block1854.size=256 := beq_iff_eq.mp rawFrame00Block1854_size_checked
            have hh := of_decide_eq_true rawFrame00Block1855_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00057_checked
#print axioms RawPart00057_size
#print axioms RawPart00057_boundary

end TanukiP62.RawSyndromeCover.CertificateData

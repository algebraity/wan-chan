import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00058Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part058Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part057Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00058_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00058Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1856=true
              exact rawFrame00Block1856_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1857=true
              exact rawFrame00Block1857_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1858=true
              exact rawFrame00Block1858_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1859=true
              exact rawFrame00Block1859_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1860=true
              exact rawFrame00Block1860_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1861=true
              exact rawFrame00Block1861_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1862=true
              exact rawFrame00Block1862_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1863=true
              exact rawFrame00Block1863_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1864=true
              exact rawFrame00Block1864_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1865=true
              exact rawFrame00Block1865_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1866=true
              exact rawFrame00Block1866_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1867=true
              exact rawFrame00Block1867_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1868=true
              exact rawFrame00Block1868_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1869=true
              exact rawFrame00Block1869_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1870=true
              exact rawFrame00Block1870_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1871=true
              exact rawFrame00Block1871_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1872=true
              exact rawFrame00Block1872_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1873=true
              exact rawFrame00Block1873_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1874=true
              exact rawFrame00Block1874_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1875=true
              exact rawFrame00Block1875_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1876=true
              exact rawFrame00Block1876_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1877=true
              exact rawFrame00Block1877_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1878=true
              exact rawFrame00Block1878_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1879=true
              exact rawFrame00Block1879_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1880=true
              exact rawFrame00Block1880_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1881=true
              exact rawFrame00Block1881_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1882=true
              exact rawFrame00Block1882_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1883=true
              exact rawFrame00Block1883_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1884=true
              exact rawFrame00Block1884_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1885=true
              exact rawFrame00Block1885_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1886=true
              exact rawFrame00Block1886_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1887=true
              exact rawFrame00Block1887_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00058Lookup b)=true
    rw [show rawPart00058Lookup b=#[] by simp only [rawPart00058Lookup,if_neg hc]]
    rfl

theorem RawPart00058_size (b : Nat) (hb : b<32) : (rawPart00058Lookup b).size=min 256 (1562275-256*(1856+b)) := by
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
              change rawFrame00Block1856.size=min 256 (1562275-256*(1856+0))
              have he : min 256 (1562275-256*(1856+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1856_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1857.size=min 256 (1562275-256*(1856+1))
              have he : min 256 (1562275-256*(1856+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1857_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1858.size=min 256 (1562275-256*(1856+2))
              have he : min 256 (1562275-256*(1856+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1858_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1859.size=min 256 (1562275-256*(1856+3))
              have he : min 256 (1562275-256*(1856+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1859_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1860.size=min 256 (1562275-256*(1856+4))
              have he : min 256 (1562275-256*(1856+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1860_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1861.size=min 256 (1562275-256*(1856+5))
              have he : min 256 (1562275-256*(1856+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1861_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1862.size=min 256 (1562275-256*(1856+6))
              have he : min 256 (1562275-256*(1856+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1862_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1863.size=min 256 (1562275-256*(1856+7))
              have he : min 256 (1562275-256*(1856+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1863_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1864.size=min 256 (1562275-256*(1856+8))
              have he : min 256 (1562275-256*(1856+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1864_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1865.size=min 256 (1562275-256*(1856+9))
              have he : min 256 (1562275-256*(1856+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1865_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1866.size=min 256 (1562275-256*(1856+10))
              have he : min 256 (1562275-256*(1856+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1866_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1867.size=min 256 (1562275-256*(1856+11))
              have he : min 256 (1562275-256*(1856+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1867_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1868.size=min 256 (1562275-256*(1856+12))
              have he : min 256 (1562275-256*(1856+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1868_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1869.size=min 256 (1562275-256*(1856+13))
              have he : min 256 (1562275-256*(1856+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1869_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1870.size=min 256 (1562275-256*(1856+14))
              have he : min 256 (1562275-256*(1856+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1870_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1871.size=min 256 (1562275-256*(1856+15))
              have he : min 256 (1562275-256*(1856+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1871_size_checked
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
              change rawFrame00Block1872.size=min 256 (1562275-256*(1856+16))
              have he : min 256 (1562275-256*(1856+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1872_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1873.size=min 256 (1562275-256*(1856+17))
              have he : min 256 (1562275-256*(1856+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1873_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1874.size=min 256 (1562275-256*(1856+18))
              have he : min 256 (1562275-256*(1856+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1874_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1875.size=min 256 (1562275-256*(1856+19))
              have he : min 256 (1562275-256*(1856+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1875_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1876.size=min 256 (1562275-256*(1856+20))
              have he : min 256 (1562275-256*(1856+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1876_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1877.size=min 256 (1562275-256*(1856+21))
              have he : min 256 (1562275-256*(1856+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1877_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1878.size=min 256 (1562275-256*(1856+22))
              have he : min 256 (1562275-256*(1856+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1878_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1879.size=min 256 (1562275-256*(1856+23))
              have he : min 256 (1562275-256*(1856+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1879_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1880.size=min 256 (1562275-256*(1856+24))
              have he : min 256 (1562275-256*(1856+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1880_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1881.size=min 256 (1562275-256*(1856+25))
              have he : min 256 (1562275-256*(1856+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1881_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1882.size=min 256 (1562275-256*(1856+26))
              have he : min 256 (1562275-256*(1856+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1882_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1883.size=min 256 (1562275-256*(1856+27))
              have he : min 256 (1562275-256*(1856+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1883_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1884.size=min 256 (1562275-256*(1856+28))
              have he : min 256 (1562275-256*(1856+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1884_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1885.size=min 256 (1562275-256*(1856+29))
              have he : min 256 (1562275-256*(1856+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1885_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1886.size=min 256 (1562275-256*(1856+30))
              have he : min 256 (1562275-256*(1856+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1886_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1887.size=min 256 (1562275-256*(1856+31))
              have he : min 256 (1562275-256*(1856+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1887_size_checked
  ·
    have he : 1562275≤256*(1856+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00058Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00058_boundary (b : Nat) (hb : b<32) (hpos : 0<1856+b) (hactive : 256*(1856+b)<1562275) :
    ((if b=0 then rawPart00058Previous else rawPart00058Lookup (b-1))[255]!).singletonWord <
      ((rawPart00058Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1855[255]!).singletonWord<(rawFrame00Block1856[0]!).singletonWord
            have hs : rawFrame00Block1855.size=256 := beq_iff_eq.mp rawFrame00Block1855_size_checked
            have hh := of_decide_eq_true rawFrame00Block1856_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1856[255]!).singletonWord<(rawFrame00Block1857[0]!).singletonWord
            have hs : rawFrame00Block1856.size=256 := beq_iff_eq.mp rawFrame00Block1856_size_checked
            have hh := of_decide_eq_true rawFrame00Block1857_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1857[255]!).singletonWord<(rawFrame00Block1858[0]!).singletonWord
            have hs : rawFrame00Block1857.size=256 := beq_iff_eq.mp rawFrame00Block1857_size_checked
            have hh := of_decide_eq_true rawFrame00Block1858_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1858[255]!).singletonWord<(rawFrame00Block1859[0]!).singletonWord
            have hs : rawFrame00Block1858.size=256 := beq_iff_eq.mp rawFrame00Block1858_size_checked
            have hh := of_decide_eq_true rawFrame00Block1859_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1859[255]!).singletonWord<(rawFrame00Block1860[0]!).singletonWord
            have hs : rawFrame00Block1859.size=256 := beq_iff_eq.mp rawFrame00Block1859_size_checked
            have hh := of_decide_eq_true rawFrame00Block1860_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1860[255]!).singletonWord<(rawFrame00Block1861[0]!).singletonWord
            have hs : rawFrame00Block1860.size=256 := beq_iff_eq.mp rawFrame00Block1860_size_checked
            have hh := of_decide_eq_true rawFrame00Block1861_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1861[255]!).singletonWord<(rawFrame00Block1862[0]!).singletonWord
            have hs : rawFrame00Block1861.size=256 := beq_iff_eq.mp rawFrame00Block1861_size_checked
            have hh := of_decide_eq_true rawFrame00Block1862_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1862[255]!).singletonWord<(rawFrame00Block1863[0]!).singletonWord
            have hs : rawFrame00Block1862.size=256 := beq_iff_eq.mp rawFrame00Block1862_size_checked
            have hh := of_decide_eq_true rawFrame00Block1863_boundary_checked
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
            change (rawFrame00Block1863[255]!).singletonWord<(rawFrame00Block1864[0]!).singletonWord
            have hs : rawFrame00Block1863.size=256 := beq_iff_eq.mp rawFrame00Block1863_size_checked
            have hh := of_decide_eq_true rawFrame00Block1864_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1864[255]!).singletonWord<(rawFrame00Block1865[0]!).singletonWord
            have hs : rawFrame00Block1864.size=256 := beq_iff_eq.mp rawFrame00Block1864_size_checked
            have hh := of_decide_eq_true rawFrame00Block1865_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1865[255]!).singletonWord<(rawFrame00Block1866[0]!).singletonWord
            have hs : rawFrame00Block1865.size=256 := beq_iff_eq.mp rawFrame00Block1865_size_checked
            have hh := of_decide_eq_true rawFrame00Block1866_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1866[255]!).singletonWord<(rawFrame00Block1867[0]!).singletonWord
            have hs : rawFrame00Block1866.size=256 := beq_iff_eq.mp rawFrame00Block1866_size_checked
            have hh := of_decide_eq_true rawFrame00Block1867_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1867[255]!).singletonWord<(rawFrame00Block1868[0]!).singletonWord
            have hs : rawFrame00Block1867.size=256 := beq_iff_eq.mp rawFrame00Block1867_size_checked
            have hh := of_decide_eq_true rawFrame00Block1868_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1868[255]!).singletonWord<(rawFrame00Block1869[0]!).singletonWord
            have hs : rawFrame00Block1868.size=256 := beq_iff_eq.mp rawFrame00Block1868_size_checked
            have hh := of_decide_eq_true rawFrame00Block1869_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1869[255]!).singletonWord<(rawFrame00Block1870[0]!).singletonWord
            have hs : rawFrame00Block1869.size=256 := beq_iff_eq.mp rawFrame00Block1869_size_checked
            have hh := of_decide_eq_true rawFrame00Block1870_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1870[255]!).singletonWord<(rawFrame00Block1871[0]!).singletonWord
            have hs : rawFrame00Block1870.size=256 := beq_iff_eq.mp rawFrame00Block1870_size_checked
            have hh := of_decide_eq_true rawFrame00Block1871_boundary_checked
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
            change (rawFrame00Block1871[255]!).singletonWord<(rawFrame00Block1872[0]!).singletonWord
            have hs : rawFrame00Block1871.size=256 := beq_iff_eq.mp rawFrame00Block1871_size_checked
            have hh := of_decide_eq_true rawFrame00Block1872_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1872[255]!).singletonWord<(rawFrame00Block1873[0]!).singletonWord
            have hs : rawFrame00Block1872.size=256 := beq_iff_eq.mp rawFrame00Block1872_size_checked
            have hh := of_decide_eq_true rawFrame00Block1873_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1873[255]!).singletonWord<(rawFrame00Block1874[0]!).singletonWord
            have hs : rawFrame00Block1873.size=256 := beq_iff_eq.mp rawFrame00Block1873_size_checked
            have hh := of_decide_eq_true rawFrame00Block1874_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1874[255]!).singletonWord<(rawFrame00Block1875[0]!).singletonWord
            have hs : rawFrame00Block1874.size=256 := beq_iff_eq.mp rawFrame00Block1874_size_checked
            have hh := of_decide_eq_true rawFrame00Block1875_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1875[255]!).singletonWord<(rawFrame00Block1876[0]!).singletonWord
            have hs : rawFrame00Block1875.size=256 := beq_iff_eq.mp rawFrame00Block1875_size_checked
            have hh := of_decide_eq_true rawFrame00Block1876_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1876[255]!).singletonWord<(rawFrame00Block1877[0]!).singletonWord
            have hs : rawFrame00Block1876.size=256 := beq_iff_eq.mp rawFrame00Block1876_size_checked
            have hh := of_decide_eq_true rawFrame00Block1877_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1877[255]!).singletonWord<(rawFrame00Block1878[0]!).singletonWord
            have hs : rawFrame00Block1877.size=256 := beq_iff_eq.mp rawFrame00Block1877_size_checked
            have hh := of_decide_eq_true rawFrame00Block1878_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1878[255]!).singletonWord<(rawFrame00Block1879[0]!).singletonWord
            have hs : rawFrame00Block1878.size=256 := beq_iff_eq.mp rawFrame00Block1878_size_checked
            have hh := of_decide_eq_true rawFrame00Block1879_boundary_checked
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
            change (rawFrame00Block1879[255]!).singletonWord<(rawFrame00Block1880[0]!).singletonWord
            have hs : rawFrame00Block1879.size=256 := beq_iff_eq.mp rawFrame00Block1879_size_checked
            have hh := of_decide_eq_true rawFrame00Block1880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1880[255]!).singletonWord<(rawFrame00Block1881[0]!).singletonWord
            have hs : rawFrame00Block1880.size=256 := beq_iff_eq.mp rawFrame00Block1880_size_checked
            have hh := of_decide_eq_true rawFrame00Block1881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1881[255]!).singletonWord<(rawFrame00Block1882[0]!).singletonWord
            have hs : rawFrame00Block1881.size=256 := beq_iff_eq.mp rawFrame00Block1881_size_checked
            have hh := of_decide_eq_true rawFrame00Block1882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1882[255]!).singletonWord<(rawFrame00Block1883[0]!).singletonWord
            have hs : rawFrame00Block1882.size=256 := beq_iff_eq.mp rawFrame00Block1882_size_checked
            have hh := of_decide_eq_true rawFrame00Block1883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1883[255]!).singletonWord<(rawFrame00Block1884[0]!).singletonWord
            have hs : rawFrame00Block1883.size=256 := beq_iff_eq.mp rawFrame00Block1883_size_checked
            have hh := of_decide_eq_true rawFrame00Block1884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1884[255]!).singletonWord<(rawFrame00Block1885[0]!).singletonWord
            have hs : rawFrame00Block1884.size=256 := beq_iff_eq.mp rawFrame00Block1884_size_checked
            have hh := of_decide_eq_true rawFrame00Block1885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1885[255]!).singletonWord<(rawFrame00Block1886[0]!).singletonWord
            have hs : rawFrame00Block1885.size=256 := beq_iff_eq.mp rawFrame00Block1885_size_checked
            have hh := of_decide_eq_true rawFrame00Block1886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1886[255]!).singletonWord<(rawFrame00Block1887[0]!).singletonWord
            have hs : rawFrame00Block1886.size=256 := beq_iff_eq.mp rawFrame00Block1886_size_checked
            have hh := of_decide_eq_true rawFrame00Block1887_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00058_checked
#print axioms RawPart00058_size
#print axioms RawPart00058_boundary

end TanukiP62.RawSyndromeCover.CertificateData

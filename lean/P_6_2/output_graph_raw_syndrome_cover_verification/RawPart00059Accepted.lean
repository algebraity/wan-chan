import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00059Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part059Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part058Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00059_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00059Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1888=true
              exact rawFrame00Block1888_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1889=true
              exact rawFrame00Block1889_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1890=true
              exact rawFrame00Block1890_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1891=true
              exact rawFrame00Block1891_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1892=true
              exact rawFrame00Block1892_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1893=true
              exact rawFrame00Block1893_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1894=true
              exact rawFrame00Block1894_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1895=true
              exact rawFrame00Block1895_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1896=true
              exact rawFrame00Block1896_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1897=true
              exact rawFrame00Block1897_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1898=true
              exact rawFrame00Block1898_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1899=true
              exact rawFrame00Block1899_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1900=true
              exact rawFrame00Block1900_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1901=true
              exact rawFrame00Block1901_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1902=true
              exact rawFrame00Block1902_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1903=true
              exact rawFrame00Block1903_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1904=true
              exact rawFrame00Block1904_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1905=true
              exact rawFrame00Block1905_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1906=true
              exact rawFrame00Block1906_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1907=true
              exact rawFrame00Block1907_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1908=true
              exact rawFrame00Block1908_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1909=true
              exact rawFrame00Block1909_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1910=true
              exact rawFrame00Block1910_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1911=true
              exact rawFrame00Block1911_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1912=true
              exact rawFrame00Block1912_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1913=true
              exact rawFrame00Block1913_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1914=true
              exact rawFrame00Block1914_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1915=true
              exact rawFrame00Block1915_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1916=true
              exact rawFrame00Block1916_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1917=true
              exact rawFrame00Block1917_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1918=true
              exact rawFrame00Block1918_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1919=true
              exact rawFrame00Block1919_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00059Lookup b)=true
    rw [show rawPart00059Lookup b=#[] by simp only [rawPart00059Lookup,if_neg hc]]
    rfl

theorem RawPart00059_size (b : Nat) (hb : b<32) : (rawPart00059Lookup b).size=min 256 (1562275-256*(1888+b)) := by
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
              change rawFrame00Block1888.size=min 256 (1562275-256*(1888+0))
              have he : min 256 (1562275-256*(1888+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1888_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1889.size=min 256 (1562275-256*(1888+1))
              have he : min 256 (1562275-256*(1888+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1889_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1890.size=min 256 (1562275-256*(1888+2))
              have he : min 256 (1562275-256*(1888+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1890_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1891.size=min 256 (1562275-256*(1888+3))
              have he : min 256 (1562275-256*(1888+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1891_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1892.size=min 256 (1562275-256*(1888+4))
              have he : min 256 (1562275-256*(1888+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1892_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1893.size=min 256 (1562275-256*(1888+5))
              have he : min 256 (1562275-256*(1888+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1893_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1894.size=min 256 (1562275-256*(1888+6))
              have he : min 256 (1562275-256*(1888+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1894_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1895.size=min 256 (1562275-256*(1888+7))
              have he : min 256 (1562275-256*(1888+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1895_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1896.size=min 256 (1562275-256*(1888+8))
              have he : min 256 (1562275-256*(1888+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1896_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1897.size=min 256 (1562275-256*(1888+9))
              have he : min 256 (1562275-256*(1888+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1897_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1898.size=min 256 (1562275-256*(1888+10))
              have he : min 256 (1562275-256*(1888+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1898_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1899.size=min 256 (1562275-256*(1888+11))
              have he : min 256 (1562275-256*(1888+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1899_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1900.size=min 256 (1562275-256*(1888+12))
              have he : min 256 (1562275-256*(1888+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1900_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1901.size=min 256 (1562275-256*(1888+13))
              have he : min 256 (1562275-256*(1888+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1901_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1902.size=min 256 (1562275-256*(1888+14))
              have he : min 256 (1562275-256*(1888+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1902_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1903.size=min 256 (1562275-256*(1888+15))
              have he : min 256 (1562275-256*(1888+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1903_size_checked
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
              change rawFrame00Block1904.size=min 256 (1562275-256*(1888+16))
              have he : min 256 (1562275-256*(1888+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1904_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1905.size=min 256 (1562275-256*(1888+17))
              have he : min 256 (1562275-256*(1888+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1905_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1906.size=min 256 (1562275-256*(1888+18))
              have he : min 256 (1562275-256*(1888+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1906_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1907.size=min 256 (1562275-256*(1888+19))
              have he : min 256 (1562275-256*(1888+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1907_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1908.size=min 256 (1562275-256*(1888+20))
              have he : min 256 (1562275-256*(1888+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1908_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1909.size=min 256 (1562275-256*(1888+21))
              have he : min 256 (1562275-256*(1888+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1909_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1910.size=min 256 (1562275-256*(1888+22))
              have he : min 256 (1562275-256*(1888+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1910_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1911.size=min 256 (1562275-256*(1888+23))
              have he : min 256 (1562275-256*(1888+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1911_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1912.size=min 256 (1562275-256*(1888+24))
              have he : min 256 (1562275-256*(1888+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1912_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1913.size=min 256 (1562275-256*(1888+25))
              have he : min 256 (1562275-256*(1888+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1913_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1914.size=min 256 (1562275-256*(1888+26))
              have he : min 256 (1562275-256*(1888+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1914_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1915.size=min 256 (1562275-256*(1888+27))
              have he : min 256 (1562275-256*(1888+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1915_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1916.size=min 256 (1562275-256*(1888+28))
              have he : min 256 (1562275-256*(1888+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1916_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1917.size=min 256 (1562275-256*(1888+29))
              have he : min 256 (1562275-256*(1888+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1917_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1918.size=min 256 (1562275-256*(1888+30))
              have he : min 256 (1562275-256*(1888+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1918_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1919.size=min 256 (1562275-256*(1888+31))
              have he : min 256 (1562275-256*(1888+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1919_size_checked
  ·
    have he : 1562275≤256*(1888+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00059Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00059_boundary (b : Nat) (hb : b<32) (hpos : 0<1888+b) (hactive : 256*(1888+b)<1562275) :
    ((if b=0 then rawPart00059Previous else rawPart00059Lookup (b-1))[255]!).singletonWord <
      ((rawPart00059Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1887[255]!).singletonWord<(rawFrame00Block1888[0]!).singletonWord
            have hs : rawFrame00Block1887.size=256 := beq_iff_eq.mp rawFrame00Block1887_size_checked
            have hh := of_decide_eq_true rawFrame00Block1888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1888[255]!).singletonWord<(rawFrame00Block1889[0]!).singletonWord
            have hs : rawFrame00Block1888.size=256 := beq_iff_eq.mp rawFrame00Block1888_size_checked
            have hh := of_decide_eq_true rawFrame00Block1889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1889[255]!).singletonWord<(rawFrame00Block1890[0]!).singletonWord
            have hs : rawFrame00Block1889.size=256 := beq_iff_eq.mp rawFrame00Block1889_size_checked
            have hh := of_decide_eq_true rawFrame00Block1890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1890[255]!).singletonWord<(rawFrame00Block1891[0]!).singletonWord
            have hs : rawFrame00Block1890.size=256 := beq_iff_eq.mp rawFrame00Block1890_size_checked
            have hh := of_decide_eq_true rawFrame00Block1891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1891[255]!).singletonWord<(rawFrame00Block1892[0]!).singletonWord
            have hs : rawFrame00Block1891.size=256 := beq_iff_eq.mp rawFrame00Block1891_size_checked
            have hh := of_decide_eq_true rawFrame00Block1892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1892[255]!).singletonWord<(rawFrame00Block1893[0]!).singletonWord
            have hs : rawFrame00Block1892.size=256 := beq_iff_eq.mp rawFrame00Block1892_size_checked
            have hh := of_decide_eq_true rawFrame00Block1893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1893[255]!).singletonWord<(rawFrame00Block1894[0]!).singletonWord
            have hs : rawFrame00Block1893.size=256 := beq_iff_eq.mp rawFrame00Block1893_size_checked
            have hh := of_decide_eq_true rawFrame00Block1894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1894[255]!).singletonWord<(rawFrame00Block1895[0]!).singletonWord
            have hs : rawFrame00Block1894.size=256 := beq_iff_eq.mp rawFrame00Block1894_size_checked
            have hh := of_decide_eq_true rawFrame00Block1895_boundary_checked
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
            change (rawFrame00Block1895[255]!).singletonWord<(rawFrame00Block1896[0]!).singletonWord
            have hs : rawFrame00Block1895.size=256 := beq_iff_eq.mp rawFrame00Block1895_size_checked
            have hh := of_decide_eq_true rawFrame00Block1896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1896[255]!).singletonWord<(rawFrame00Block1897[0]!).singletonWord
            have hs : rawFrame00Block1896.size=256 := beq_iff_eq.mp rawFrame00Block1896_size_checked
            have hh := of_decide_eq_true rawFrame00Block1897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1897[255]!).singletonWord<(rawFrame00Block1898[0]!).singletonWord
            have hs : rawFrame00Block1897.size=256 := beq_iff_eq.mp rawFrame00Block1897_size_checked
            have hh := of_decide_eq_true rawFrame00Block1898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1898[255]!).singletonWord<(rawFrame00Block1899[0]!).singletonWord
            have hs : rawFrame00Block1898.size=256 := beq_iff_eq.mp rawFrame00Block1898_size_checked
            have hh := of_decide_eq_true rawFrame00Block1899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1899[255]!).singletonWord<(rawFrame00Block1900[0]!).singletonWord
            have hs : rawFrame00Block1899.size=256 := beq_iff_eq.mp rawFrame00Block1899_size_checked
            have hh := of_decide_eq_true rawFrame00Block1900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1900[255]!).singletonWord<(rawFrame00Block1901[0]!).singletonWord
            have hs : rawFrame00Block1900.size=256 := beq_iff_eq.mp rawFrame00Block1900_size_checked
            have hh := of_decide_eq_true rawFrame00Block1901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1901[255]!).singletonWord<(rawFrame00Block1902[0]!).singletonWord
            have hs : rawFrame00Block1901.size=256 := beq_iff_eq.mp rawFrame00Block1901_size_checked
            have hh := of_decide_eq_true rawFrame00Block1902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1902[255]!).singletonWord<(rawFrame00Block1903[0]!).singletonWord
            have hs : rawFrame00Block1902.size=256 := beq_iff_eq.mp rawFrame00Block1902_size_checked
            have hh := of_decide_eq_true rawFrame00Block1903_boundary_checked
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
            change (rawFrame00Block1903[255]!).singletonWord<(rawFrame00Block1904[0]!).singletonWord
            have hs : rawFrame00Block1903.size=256 := beq_iff_eq.mp rawFrame00Block1903_size_checked
            have hh := of_decide_eq_true rawFrame00Block1904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1904[255]!).singletonWord<(rawFrame00Block1905[0]!).singletonWord
            have hs : rawFrame00Block1904.size=256 := beq_iff_eq.mp rawFrame00Block1904_size_checked
            have hh := of_decide_eq_true rawFrame00Block1905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1905[255]!).singletonWord<(rawFrame00Block1906[0]!).singletonWord
            have hs : rawFrame00Block1905.size=256 := beq_iff_eq.mp rawFrame00Block1905_size_checked
            have hh := of_decide_eq_true rawFrame00Block1906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1906[255]!).singletonWord<(rawFrame00Block1907[0]!).singletonWord
            have hs : rawFrame00Block1906.size=256 := beq_iff_eq.mp rawFrame00Block1906_size_checked
            have hh := of_decide_eq_true rawFrame00Block1907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1907[255]!).singletonWord<(rawFrame00Block1908[0]!).singletonWord
            have hs : rawFrame00Block1907.size=256 := beq_iff_eq.mp rawFrame00Block1907_size_checked
            have hh := of_decide_eq_true rawFrame00Block1908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1908[255]!).singletonWord<(rawFrame00Block1909[0]!).singletonWord
            have hs : rawFrame00Block1908.size=256 := beq_iff_eq.mp rawFrame00Block1908_size_checked
            have hh := of_decide_eq_true rawFrame00Block1909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1909[255]!).singletonWord<(rawFrame00Block1910[0]!).singletonWord
            have hs : rawFrame00Block1909.size=256 := beq_iff_eq.mp rawFrame00Block1909_size_checked
            have hh := of_decide_eq_true rawFrame00Block1910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1910[255]!).singletonWord<(rawFrame00Block1911[0]!).singletonWord
            have hs : rawFrame00Block1910.size=256 := beq_iff_eq.mp rawFrame00Block1910_size_checked
            have hh := of_decide_eq_true rawFrame00Block1911_boundary_checked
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
            change (rawFrame00Block1911[255]!).singletonWord<(rawFrame00Block1912[0]!).singletonWord
            have hs : rawFrame00Block1911.size=256 := beq_iff_eq.mp rawFrame00Block1911_size_checked
            have hh := of_decide_eq_true rawFrame00Block1912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1912[255]!).singletonWord<(rawFrame00Block1913[0]!).singletonWord
            have hs : rawFrame00Block1912.size=256 := beq_iff_eq.mp rawFrame00Block1912_size_checked
            have hh := of_decide_eq_true rawFrame00Block1913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1913[255]!).singletonWord<(rawFrame00Block1914[0]!).singletonWord
            have hs : rawFrame00Block1913.size=256 := beq_iff_eq.mp rawFrame00Block1913_size_checked
            have hh := of_decide_eq_true rawFrame00Block1914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1914[255]!).singletonWord<(rawFrame00Block1915[0]!).singletonWord
            have hs : rawFrame00Block1914.size=256 := beq_iff_eq.mp rawFrame00Block1914_size_checked
            have hh := of_decide_eq_true rawFrame00Block1915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1915[255]!).singletonWord<(rawFrame00Block1916[0]!).singletonWord
            have hs : rawFrame00Block1915.size=256 := beq_iff_eq.mp rawFrame00Block1915_size_checked
            have hh := of_decide_eq_true rawFrame00Block1916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1916[255]!).singletonWord<(rawFrame00Block1917[0]!).singletonWord
            have hs : rawFrame00Block1916.size=256 := beq_iff_eq.mp rawFrame00Block1916_size_checked
            have hh := of_decide_eq_true rawFrame00Block1917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1917[255]!).singletonWord<(rawFrame00Block1918[0]!).singletonWord
            have hs : rawFrame00Block1917.size=256 := beq_iff_eq.mp rawFrame00Block1917_size_checked
            have hh := of_decide_eq_true rawFrame00Block1918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1918[255]!).singletonWord<(rawFrame00Block1919[0]!).singletonWord
            have hs : rawFrame00Block1918.size=256 := beq_iff_eq.mp rawFrame00Block1918_size_checked
            have hh := of_decide_eq_true rawFrame00Block1919_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00059_checked
#print axioms RawPart00059_size
#print axioms RawPart00059_boundary

end TanukiP62.RawSyndromeCover.CertificateData

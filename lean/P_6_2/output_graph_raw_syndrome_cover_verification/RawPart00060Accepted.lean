import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00060Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part060Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part059Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00060_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00060Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1920=true
              exact rawFrame00Block1920_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1921=true
              exact rawFrame00Block1921_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1922=true
              exact rawFrame00Block1922_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1923=true
              exact rawFrame00Block1923_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1924=true
              exact rawFrame00Block1924_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1925=true
              exact rawFrame00Block1925_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1926=true
              exact rawFrame00Block1926_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1927=true
              exact rawFrame00Block1927_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1928=true
              exact rawFrame00Block1928_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1929=true
              exact rawFrame00Block1929_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1930=true
              exact rawFrame00Block1930_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1931=true
              exact rawFrame00Block1931_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1932=true
              exact rawFrame00Block1932_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1933=true
              exact rawFrame00Block1933_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1934=true
              exact rawFrame00Block1934_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1935=true
              exact rawFrame00Block1935_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1936=true
              exact rawFrame00Block1936_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1937=true
              exact rawFrame00Block1937_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1938=true
              exact rawFrame00Block1938_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1939=true
              exact rawFrame00Block1939_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1940=true
              exact rawFrame00Block1940_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1941=true
              exact rawFrame00Block1941_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1942=true
              exact rawFrame00Block1942_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1943=true
              exact rawFrame00Block1943_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1944=true
              exact rawFrame00Block1944_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1945=true
              exact rawFrame00Block1945_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1946=true
              exact rawFrame00Block1946_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1947=true
              exact rawFrame00Block1947_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1948=true
              exact rawFrame00Block1948_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1949=true
              exact rawFrame00Block1949_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1950=true
              exact rawFrame00Block1950_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1951=true
              exact rawFrame00Block1951_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00060Lookup b)=true
    rw [show rawPart00060Lookup b=#[] by simp only [rawPart00060Lookup,if_neg hc]]
    rfl

theorem RawPart00060_size (b : Nat) (hb : b<32) : (rawPart00060Lookup b).size=min 256 (1562275-256*(1920+b)) := by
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
              change rawFrame00Block1920.size=min 256 (1562275-256*(1920+0))
              have he : min 256 (1562275-256*(1920+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1920_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1921.size=min 256 (1562275-256*(1920+1))
              have he : min 256 (1562275-256*(1920+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1921_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1922.size=min 256 (1562275-256*(1920+2))
              have he : min 256 (1562275-256*(1920+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1922_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1923.size=min 256 (1562275-256*(1920+3))
              have he : min 256 (1562275-256*(1920+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1923_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1924.size=min 256 (1562275-256*(1920+4))
              have he : min 256 (1562275-256*(1920+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1924_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1925.size=min 256 (1562275-256*(1920+5))
              have he : min 256 (1562275-256*(1920+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1925_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1926.size=min 256 (1562275-256*(1920+6))
              have he : min 256 (1562275-256*(1920+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1926_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1927.size=min 256 (1562275-256*(1920+7))
              have he : min 256 (1562275-256*(1920+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1927_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1928.size=min 256 (1562275-256*(1920+8))
              have he : min 256 (1562275-256*(1920+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1928_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1929.size=min 256 (1562275-256*(1920+9))
              have he : min 256 (1562275-256*(1920+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1929_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1930.size=min 256 (1562275-256*(1920+10))
              have he : min 256 (1562275-256*(1920+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1930_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1931.size=min 256 (1562275-256*(1920+11))
              have he : min 256 (1562275-256*(1920+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1931_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1932.size=min 256 (1562275-256*(1920+12))
              have he : min 256 (1562275-256*(1920+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1932_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1933.size=min 256 (1562275-256*(1920+13))
              have he : min 256 (1562275-256*(1920+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1933_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1934.size=min 256 (1562275-256*(1920+14))
              have he : min 256 (1562275-256*(1920+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1934_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1935.size=min 256 (1562275-256*(1920+15))
              have he : min 256 (1562275-256*(1920+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1935_size_checked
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
              change rawFrame00Block1936.size=min 256 (1562275-256*(1920+16))
              have he : min 256 (1562275-256*(1920+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1936_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1937.size=min 256 (1562275-256*(1920+17))
              have he : min 256 (1562275-256*(1920+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1937_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1938.size=min 256 (1562275-256*(1920+18))
              have he : min 256 (1562275-256*(1920+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1938_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1939.size=min 256 (1562275-256*(1920+19))
              have he : min 256 (1562275-256*(1920+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1939_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1940.size=min 256 (1562275-256*(1920+20))
              have he : min 256 (1562275-256*(1920+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1940_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1941.size=min 256 (1562275-256*(1920+21))
              have he : min 256 (1562275-256*(1920+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1941_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1942.size=min 256 (1562275-256*(1920+22))
              have he : min 256 (1562275-256*(1920+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1942_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1943.size=min 256 (1562275-256*(1920+23))
              have he : min 256 (1562275-256*(1920+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1943_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1944.size=min 256 (1562275-256*(1920+24))
              have he : min 256 (1562275-256*(1920+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1944_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1945.size=min 256 (1562275-256*(1920+25))
              have he : min 256 (1562275-256*(1920+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1945_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1946.size=min 256 (1562275-256*(1920+26))
              have he : min 256 (1562275-256*(1920+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1946_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1947.size=min 256 (1562275-256*(1920+27))
              have he : min 256 (1562275-256*(1920+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1947_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1948.size=min 256 (1562275-256*(1920+28))
              have he : min 256 (1562275-256*(1920+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1948_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1949.size=min 256 (1562275-256*(1920+29))
              have he : min 256 (1562275-256*(1920+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1949_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1950.size=min 256 (1562275-256*(1920+30))
              have he : min 256 (1562275-256*(1920+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1950_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1951.size=min 256 (1562275-256*(1920+31))
              have he : min 256 (1562275-256*(1920+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1951_size_checked
  ·
    have he : 1562275≤256*(1920+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00060Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00060_boundary (b : Nat) (hb : b<32) (hpos : 0<1920+b) (hactive : 256*(1920+b)<1562275) :
    ((if b=0 then rawPart00060Previous else rawPart00060Lookup (b-1))[255]!).singletonWord <
      ((rawPart00060Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1919[255]!).singletonWord<(rawFrame00Block1920[0]!).singletonWord
            have hs : rawFrame00Block1919.size=256 := beq_iff_eq.mp rawFrame00Block1919_size_checked
            have hh := of_decide_eq_true rawFrame00Block1920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1920[255]!).singletonWord<(rawFrame00Block1921[0]!).singletonWord
            have hs : rawFrame00Block1920.size=256 := beq_iff_eq.mp rawFrame00Block1920_size_checked
            have hh := of_decide_eq_true rawFrame00Block1921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1921[255]!).singletonWord<(rawFrame00Block1922[0]!).singletonWord
            have hs : rawFrame00Block1921.size=256 := beq_iff_eq.mp rawFrame00Block1921_size_checked
            have hh := of_decide_eq_true rawFrame00Block1922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1922[255]!).singletonWord<(rawFrame00Block1923[0]!).singletonWord
            have hs : rawFrame00Block1922.size=256 := beq_iff_eq.mp rawFrame00Block1922_size_checked
            have hh := of_decide_eq_true rawFrame00Block1923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1923[255]!).singletonWord<(rawFrame00Block1924[0]!).singletonWord
            have hs : rawFrame00Block1923.size=256 := beq_iff_eq.mp rawFrame00Block1923_size_checked
            have hh := of_decide_eq_true rawFrame00Block1924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1924[255]!).singletonWord<(rawFrame00Block1925[0]!).singletonWord
            have hs : rawFrame00Block1924.size=256 := beq_iff_eq.mp rawFrame00Block1924_size_checked
            have hh := of_decide_eq_true rawFrame00Block1925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1925[255]!).singletonWord<(rawFrame00Block1926[0]!).singletonWord
            have hs : rawFrame00Block1925.size=256 := beq_iff_eq.mp rawFrame00Block1925_size_checked
            have hh := of_decide_eq_true rawFrame00Block1926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1926[255]!).singletonWord<(rawFrame00Block1927[0]!).singletonWord
            have hs : rawFrame00Block1926.size=256 := beq_iff_eq.mp rawFrame00Block1926_size_checked
            have hh := of_decide_eq_true rawFrame00Block1927_boundary_checked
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
            change (rawFrame00Block1927[255]!).singletonWord<(rawFrame00Block1928[0]!).singletonWord
            have hs : rawFrame00Block1927.size=256 := beq_iff_eq.mp rawFrame00Block1927_size_checked
            have hh := of_decide_eq_true rawFrame00Block1928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1928[255]!).singletonWord<(rawFrame00Block1929[0]!).singletonWord
            have hs : rawFrame00Block1928.size=256 := beq_iff_eq.mp rawFrame00Block1928_size_checked
            have hh := of_decide_eq_true rawFrame00Block1929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1929[255]!).singletonWord<(rawFrame00Block1930[0]!).singletonWord
            have hs : rawFrame00Block1929.size=256 := beq_iff_eq.mp rawFrame00Block1929_size_checked
            have hh := of_decide_eq_true rawFrame00Block1930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1930[255]!).singletonWord<(rawFrame00Block1931[0]!).singletonWord
            have hs : rawFrame00Block1930.size=256 := beq_iff_eq.mp rawFrame00Block1930_size_checked
            have hh := of_decide_eq_true rawFrame00Block1931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1931[255]!).singletonWord<(rawFrame00Block1932[0]!).singletonWord
            have hs : rawFrame00Block1931.size=256 := beq_iff_eq.mp rawFrame00Block1931_size_checked
            have hh := of_decide_eq_true rawFrame00Block1932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1932[255]!).singletonWord<(rawFrame00Block1933[0]!).singletonWord
            have hs : rawFrame00Block1932.size=256 := beq_iff_eq.mp rawFrame00Block1932_size_checked
            have hh := of_decide_eq_true rawFrame00Block1933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1933[255]!).singletonWord<(rawFrame00Block1934[0]!).singletonWord
            have hs : rawFrame00Block1933.size=256 := beq_iff_eq.mp rawFrame00Block1933_size_checked
            have hh := of_decide_eq_true rawFrame00Block1934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1934[255]!).singletonWord<(rawFrame00Block1935[0]!).singletonWord
            have hs : rawFrame00Block1934.size=256 := beq_iff_eq.mp rawFrame00Block1934_size_checked
            have hh := of_decide_eq_true rawFrame00Block1935_boundary_checked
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
            change (rawFrame00Block1935[255]!).singletonWord<(rawFrame00Block1936[0]!).singletonWord
            have hs : rawFrame00Block1935.size=256 := beq_iff_eq.mp rawFrame00Block1935_size_checked
            have hh := of_decide_eq_true rawFrame00Block1936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1936[255]!).singletonWord<(rawFrame00Block1937[0]!).singletonWord
            have hs : rawFrame00Block1936.size=256 := beq_iff_eq.mp rawFrame00Block1936_size_checked
            have hh := of_decide_eq_true rawFrame00Block1937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1937[255]!).singletonWord<(rawFrame00Block1938[0]!).singletonWord
            have hs : rawFrame00Block1937.size=256 := beq_iff_eq.mp rawFrame00Block1937_size_checked
            have hh := of_decide_eq_true rawFrame00Block1938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1938[255]!).singletonWord<(rawFrame00Block1939[0]!).singletonWord
            have hs : rawFrame00Block1938.size=256 := beq_iff_eq.mp rawFrame00Block1938_size_checked
            have hh := of_decide_eq_true rawFrame00Block1939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1939[255]!).singletonWord<(rawFrame00Block1940[0]!).singletonWord
            have hs : rawFrame00Block1939.size=256 := beq_iff_eq.mp rawFrame00Block1939_size_checked
            have hh := of_decide_eq_true rawFrame00Block1940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1940[255]!).singletonWord<(rawFrame00Block1941[0]!).singletonWord
            have hs : rawFrame00Block1940.size=256 := beq_iff_eq.mp rawFrame00Block1940_size_checked
            have hh := of_decide_eq_true rawFrame00Block1941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1941[255]!).singletonWord<(rawFrame00Block1942[0]!).singletonWord
            have hs : rawFrame00Block1941.size=256 := beq_iff_eq.mp rawFrame00Block1941_size_checked
            have hh := of_decide_eq_true rawFrame00Block1942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1942[255]!).singletonWord<(rawFrame00Block1943[0]!).singletonWord
            have hs : rawFrame00Block1942.size=256 := beq_iff_eq.mp rawFrame00Block1942_size_checked
            have hh := of_decide_eq_true rawFrame00Block1943_boundary_checked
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
            change (rawFrame00Block1943[255]!).singletonWord<(rawFrame00Block1944[0]!).singletonWord
            have hs : rawFrame00Block1943.size=256 := beq_iff_eq.mp rawFrame00Block1943_size_checked
            have hh := of_decide_eq_true rawFrame00Block1944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1944[255]!).singletonWord<(rawFrame00Block1945[0]!).singletonWord
            have hs : rawFrame00Block1944.size=256 := beq_iff_eq.mp rawFrame00Block1944_size_checked
            have hh := of_decide_eq_true rawFrame00Block1945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1945[255]!).singletonWord<(rawFrame00Block1946[0]!).singletonWord
            have hs : rawFrame00Block1945.size=256 := beq_iff_eq.mp rawFrame00Block1945_size_checked
            have hh := of_decide_eq_true rawFrame00Block1946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1946[255]!).singletonWord<(rawFrame00Block1947[0]!).singletonWord
            have hs : rawFrame00Block1946.size=256 := beq_iff_eq.mp rawFrame00Block1946_size_checked
            have hh := of_decide_eq_true rawFrame00Block1947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1947[255]!).singletonWord<(rawFrame00Block1948[0]!).singletonWord
            have hs : rawFrame00Block1947.size=256 := beq_iff_eq.mp rawFrame00Block1947_size_checked
            have hh := of_decide_eq_true rawFrame00Block1948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1948[255]!).singletonWord<(rawFrame00Block1949[0]!).singletonWord
            have hs : rawFrame00Block1948.size=256 := beq_iff_eq.mp rawFrame00Block1948_size_checked
            have hh := of_decide_eq_true rawFrame00Block1949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1949[255]!).singletonWord<(rawFrame00Block1950[0]!).singletonWord
            have hs : rawFrame00Block1949.size=256 := beq_iff_eq.mp rawFrame00Block1949_size_checked
            have hh := of_decide_eq_true rawFrame00Block1950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1950[255]!).singletonWord<(rawFrame00Block1951[0]!).singletonWord
            have hs : rawFrame00Block1950.size=256 := beq_iff_eq.mp rawFrame00Block1950_size_checked
            have hh := of_decide_eq_true rawFrame00Block1951_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00060_checked
#print axioms RawPart00060_size
#print axioms RawPart00060_boundary

end TanukiP62.RawSyndromeCover.CertificateData

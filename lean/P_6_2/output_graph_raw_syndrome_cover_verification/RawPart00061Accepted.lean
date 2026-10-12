import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00061Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part061Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part060Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00061_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00061Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1952=true
              exact rawFrame00Block1952_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1953=true
              exact rawFrame00Block1953_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1954=true
              exact rawFrame00Block1954_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1955=true
              exact rawFrame00Block1955_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1956=true
              exact rawFrame00Block1956_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1957=true
              exact rawFrame00Block1957_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1958=true
              exact rawFrame00Block1958_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1959=true
              exact rawFrame00Block1959_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1960=true
              exact rawFrame00Block1960_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1961=true
              exact rawFrame00Block1961_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1962=true
              exact rawFrame00Block1962_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1963=true
              exact rawFrame00Block1963_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1964=true
              exact rawFrame00Block1964_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1965=true
              exact rawFrame00Block1965_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1966=true
              exact rawFrame00Block1966_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1967=true
              exact rawFrame00Block1967_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1968=true
              exact rawFrame00Block1968_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1969=true
              exact rawFrame00Block1969_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1970=true
              exact rawFrame00Block1970_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1971=true
              exact rawFrame00Block1971_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1972=true
              exact rawFrame00Block1972_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1973=true
              exact rawFrame00Block1973_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1974=true
              exact rawFrame00Block1974_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1975=true
              exact rawFrame00Block1975_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1976=true
              exact rawFrame00Block1976_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1977=true
              exact rawFrame00Block1977_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1978=true
              exact rawFrame00Block1978_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1979=true
              exact rawFrame00Block1979_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1980=true
              exact rawFrame00Block1980_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1981=true
              exact rawFrame00Block1981_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1982=true
              exact rawFrame00Block1982_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1983=true
              exact rawFrame00Block1983_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00061Lookup b)=true
    rw [show rawPart00061Lookup b=#[] by simp only [rawPart00061Lookup,if_neg hc]]
    rfl

theorem RawPart00061_size (b : Nat) (hb : b<32) : (rawPart00061Lookup b).size=min 256 (1562275-256*(1952+b)) := by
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
              change rawFrame00Block1952.size=min 256 (1562275-256*(1952+0))
              have he : min 256 (1562275-256*(1952+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1952_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1953.size=min 256 (1562275-256*(1952+1))
              have he : min 256 (1562275-256*(1952+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1953_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1954.size=min 256 (1562275-256*(1952+2))
              have he : min 256 (1562275-256*(1952+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1954_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1955.size=min 256 (1562275-256*(1952+3))
              have he : min 256 (1562275-256*(1952+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1955_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1956.size=min 256 (1562275-256*(1952+4))
              have he : min 256 (1562275-256*(1952+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1956_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1957.size=min 256 (1562275-256*(1952+5))
              have he : min 256 (1562275-256*(1952+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1957_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1958.size=min 256 (1562275-256*(1952+6))
              have he : min 256 (1562275-256*(1952+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1958_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1959.size=min 256 (1562275-256*(1952+7))
              have he : min 256 (1562275-256*(1952+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1959_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1960.size=min 256 (1562275-256*(1952+8))
              have he : min 256 (1562275-256*(1952+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1960_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1961.size=min 256 (1562275-256*(1952+9))
              have he : min 256 (1562275-256*(1952+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1961_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1962.size=min 256 (1562275-256*(1952+10))
              have he : min 256 (1562275-256*(1952+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1962_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1963.size=min 256 (1562275-256*(1952+11))
              have he : min 256 (1562275-256*(1952+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1963_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1964.size=min 256 (1562275-256*(1952+12))
              have he : min 256 (1562275-256*(1952+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1964_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1965.size=min 256 (1562275-256*(1952+13))
              have he : min 256 (1562275-256*(1952+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1965_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1966.size=min 256 (1562275-256*(1952+14))
              have he : min 256 (1562275-256*(1952+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1966_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1967.size=min 256 (1562275-256*(1952+15))
              have he : min 256 (1562275-256*(1952+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1967_size_checked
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
              change rawFrame00Block1968.size=min 256 (1562275-256*(1952+16))
              have he : min 256 (1562275-256*(1952+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1968_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1969.size=min 256 (1562275-256*(1952+17))
              have he : min 256 (1562275-256*(1952+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1969_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1970.size=min 256 (1562275-256*(1952+18))
              have he : min 256 (1562275-256*(1952+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1970_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1971.size=min 256 (1562275-256*(1952+19))
              have he : min 256 (1562275-256*(1952+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1971_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1972.size=min 256 (1562275-256*(1952+20))
              have he : min 256 (1562275-256*(1952+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1972_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1973.size=min 256 (1562275-256*(1952+21))
              have he : min 256 (1562275-256*(1952+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1973_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1974.size=min 256 (1562275-256*(1952+22))
              have he : min 256 (1562275-256*(1952+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1974_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1975.size=min 256 (1562275-256*(1952+23))
              have he : min 256 (1562275-256*(1952+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1975_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1976.size=min 256 (1562275-256*(1952+24))
              have he : min 256 (1562275-256*(1952+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1976_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1977.size=min 256 (1562275-256*(1952+25))
              have he : min 256 (1562275-256*(1952+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1977_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1978.size=min 256 (1562275-256*(1952+26))
              have he : min 256 (1562275-256*(1952+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1978_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1979.size=min 256 (1562275-256*(1952+27))
              have he : min 256 (1562275-256*(1952+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1979_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1980.size=min 256 (1562275-256*(1952+28))
              have he : min 256 (1562275-256*(1952+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1980_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1981.size=min 256 (1562275-256*(1952+29))
              have he : min 256 (1562275-256*(1952+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1981_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1982.size=min 256 (1562275-256*(1952+30))
              have he : min 256 (1562275-256*(1952+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1982_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1983.size=min 256 (1562275-256*(1952+31))
              have he : min 256 (1562275-256*(1952+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1983_size_checked
  ·
    have he : 1562275≤256*(1952+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00061Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00061_boundary (b : Nat) (hb : b<32) (hpos : 0<1952+b) (hactive : 256*(1952+b)<1562275) :
    ((if b=0 then rawPart00061Previous else rawPart00061Lookup (b-1))[255]!).singletonWord <
      ((rawPart00061Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1951[255]!).singletonWord<(rawFrame00Block1952[0]!).singletonWord
            have hs : rawFrame00Block1951.size=256 := beq_iff_eq.mp rawFrame00Block1951_size_checked
            have hh := of_decide_eq_true rawFrame00Block1952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1952[255]!).singletonWord<(rawFrame00Block1953[0]!).singletonWord
            have hs : rawFrame00Block1952.size=256 := beq_iff_eq.mp rawFrame00Block1952_size_checked
            have hh := of_decide_eq_true rawFrame00Block1953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1953[255]!).singletonWord<(rawFrame00Block1954[0]!).singletonWord
            have hs : rawFrame00Block1953.size=256 := beq_iff_eq.mp rawFrame00Block1953_size_checked
            have hh := of_decide_eq_true rawFrame00Block1954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1954[255]!).singletonWord<(rawFrame00Block1955[0]!).singletonWord
            have hs : rawFrame00Block1954.size=256 := beq_iff_eq.mp rawFrame00Block1954_size_checked
            have hh := of_decide_eq_true rawFrame00Block1955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1955[255]!).singletonWord<(rawFrame00Block1956[0]!).singletonWord
            have hs : rawFrame00Block1955.size=256 := beq_iff_eq.mp rawFrame00Block1955_size_checked
            have hh := of_decide_eq_true rawFrame00Block1956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1956[255]!).singletonWord<(rawFrame00Block1957[0]!).singletonWord
            have hs : rawFrame00Block1956.size=256 := beq_iff_eq.mp rawFrame00Block1956_size_checked
            have hh := of_decide_eq_true rawFrame00Block1957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1957[255]!).singletonWord<(rawFrame00Block1958[0]!).singletonWord
            have hs : rawFrame00Block1957.size=256 := beq_iff_eq.mp rawFrame00Block1957_size_checked
            have hh := of_decide_eq_true rawFrame00Block1958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1958[255]!).singletonWord<(rawFrame00Block1959[0]!).singletonWord
            have hs : rawFrame00Block1958.size=256 := beq_iff_eq.mp rawFrame00Block1958_size_checked
            have hh := of_decide_eq_true rawFrame00Block1959_boundary_checked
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
            change (rawFrame00Block1959[255]!).singletonWord<(rawFrame00Block1960[0]!).singletonWord
            have hs : rawFrame00Block1959.size=256 := beq_iff_eq.mp rawFrame00Block1959_size_checked
            have hh := of_decide_eq_true rawFrame00Block1960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1960[255]!).singletonWord<(rawFrame00Block1961[0]!).singletonWord
            have hs : rawFrame00Block1960.size=256 := beq_iff_eq.mp rawFrame00Block1960_size_checked
            have hh := of_decide_eq_true rawFrame00Block1961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1961[255]!).singletonWord<(rawFrame00Block1962[0]!).singletonWord
            have hs : rawFrame00Block1961.size=256 := beq_iff_eq.mp rawFrame00Block1961_size_checked
            have hh := of_decide_eq_true rawFrame00Block1962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1962[255]!).singletonWord<(rawFrame00Block1963[0]!).singletonWord
            have hs : rawFrame00Block1962.size=256 := beq_iff_eq.mp rawFrame00Block1962_size_checked
            have hh := of_decide_eq_true rawFrame00Block1963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1963[255]!).singletonWord<(rawFrame00Block1964[0]!).singletonWord
            have hs : rawFrame00Block1963.size=256 := beq_iff_eq.mp rawFrame00Block1963_size_checked
            have hh := of_decide_eq_true rawFrame00Block1964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1964[255]!).singletonWord<(rawFrame00Block1965[0]!).singletonWord
            have hs : rawFrame00Block1964.size=256 := beq_iff_eq.mp rawFrame00Block1964_size_checked
            have hh := of_decide_eq_true rawFrame00Block1965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1965[255]!).singletonWord<(rawFrame00Block1966[0]!).singletonWord
            have hs : rawFrame00Block1965.size=256 := beq_iff_eq.mp rawFrame00Block1965_size_checked
            have hh := of_decide_eq_true rawFrame00Block1966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1966[255]!).singletonWord<(rawFrame00Block1967[0]!).singletonWord
            have hs : rawFrame00Block1966.size=256 := beq_iff_eq.mp rawFrame00Block1966_size_checked
            have hh := of_decide_eq_true rawFrame00Block1967_boundary_checked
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
            change (rawFrame00Block1967[255]!).singletonWord<(rawFrame00Block1968[0]!).singletonWord
            have hs : rawFrame00Block1967.size=256 := beq_iff_eq.mp rawFrame00Block1967_size_checked
            have hh := of_decide_eq_true rawFrame00Block1968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1968[255]!).singletonWord<(rawFrame00Block1969[0]!).singletonWord
            have hs : rawFrame00Block1968.size=256 := beq_iff_eq.mp rawFrame00Block1968_size_checked
            have hh := of_decide_eq_true rawFrame00Block1969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1969[255]!).singletonWord<(rawFrame00Block1970[0]!).singletonWord
            have hs : rawFrame00Block1969.size=256 := beq_iff_eq.mp rawFrame00Block1969_size_checked
            have hh := of_decide_eq_true rawFrame00Block1970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1970[255]!).singletonWord<(rawFrame00Block1971[0]!).singletonWord
            have hs : rawFrame00Block1970.size=256 := beq_iff_eq.mp rawFrame00Block1970_size_checked
            have hh := of_decide_eq_true rawFrame00Block1971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1971[255]!).singletonWord<(rawFrame00Block1972[0]!).singletonWord
            have hs : rawFrame00Block1971.size=256 := beq_iff_eq.mp rawFrame00Block1971_size_checked
            have hh := of_decide_eq_true rawFrame00Block1972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1972[255]!).singletonWord<(rawFrame00Block1973[0]!).singletonWord
            have hs : rawFrame00Block1972.size=256 := beq_iff_eq.mp rawFrame00Block1972_size_checked
            have hh := of_decide_eq_true rawFrame00Block1973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1973[255]!).singletonWord<(rawFrame00Block1974[0]!).singletonWord
            have hs : rawFrame00Block1973.size=256 := beq_iff_eq.mp rawFrame00Block1973_size_checked
            have hh := of_decide_eq_true rawFrame00Block1974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1974[255]!).singletonWord<(rawFrame00Block1975[0]!).singletonWord
            have hs : rawFrame00Block1974.size=256 := beq_iff_eq.mp rawFrame00Block1974_size_checked
            have hh := of_decide_eq_true rawFrame00Block1975_boundary_checked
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
            change (rawFrame00Block1975[255]!).singletonWord<(rawFrame00Block1976[0]!).singletonWord
            have hs : rawFrame00Block1975.size=256 := beq_iff_eq.mp rawFrame00Block1975_size_checked
            have hh := of_decide_eq_true rawFrame00Block1976_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1976[255]!).singletonWord<(rawFrame00Block1977[0]!).singletonWord
            have hs : rawFrame00Block1976.size=256 := beq_iff_eq.mp rawFrame00Block1976_size_checked
            have hh := of_decide_eq_true rawFrame00Block1977_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1977[255]!).singletonWord<(rawFrame00Block1978[0]!).singletonWord
            have hs : rawFrame00Block1977.size=256 := beq_iff_eq.mp rawFrame00Block1977_size_checked
            have hh := of_decide_eq_true rawFrame00Block1978_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1978[255]!).singletonWord<(rawFrame00Block1979[0]!).singletonWord
            have hs : rawFrame00Block1978.size=256 := beq_iff_eq.mp rawFrame00Block1978_size_checked
            have hh := of_decide_eq_true rawFrame00Block1979_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1979[255]!).singletonWord<(rawFrame00Block1980[0]!).singletonWord
            have hs : rawFrame00Block1979.size=256 := beq_iff_eq.mp rawFrame00Block1979_size_checked
            have hh := of_decide_eq_true rawFrame00Block1980_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1980[255]!).singletonWord<(rawFrame00Block1981[0]!).singletonWord
            have hs : rawFrame00Block1980.size=256 := beq_iff_eq.mp rawFrame00Block1980_size_checked
            have hh := of_decide_eq_true rawFrame00Block1981_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1981[255]!).singletonWord<(rawFrame00Block1982[0]!).singletonWord
            have hs : rawFrame00Block1981.size=256 := beq_iff_eq.mp rawFrame00Block1981_size_checked
            have hh := of_decide_eq_true rawFrame00Block1982_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1982[255]!).singletonWord<(rawFrame00Block1983[0]!).singletonWord
            have hs : rawFrame00Block1982.size=256 := beq_iff_eq.mp rawFrame00Block1982_size_checked
            have hh := of_decide_eq_true rawFrame00Block1983_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00061_checked
#print axioms RawPart00061_size
#print axioms RawPart00061_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00068Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part068Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00068_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00068Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2176=true
              exact rawFrame00Block2176_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2177=true
              exact rawFrame00Block2177_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2178=true
              exact rawFrame00Block2178_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2179=true
              exact rawFrame00Block2179_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2180=true
              exact rawFrame00Block2180_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2181=true
              exact rawFrame00Block2181_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2182=true
              exact rawFrame00Block2182_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2183=true
              exact rawFrame00Block2183_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2184=true
              exact rawFrame00Block2184_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2185=true
              exact rawFrame00Block2185_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2186=true
              exact rawFrame00Block2186_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2187=true
              exact rawFrame00Block2187_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2188=true
              exact rawFrame00Block2188_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2189=true
              exact rawFrame00Block2189_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2190=true
              exact rawFrame00Block2190_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2191=true
              exact rawFrame00Block2191_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2192=true
              exact rawFrame00Block2192_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2193=true
              exact rawFrame00Block2193_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2194=true
              exact rawFrame00Block2194_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2195=true
              exact rawFrame00Block2195_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2196=true
              exact rawFrame00Block2196_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2197=true
              exact rawFrame00Block2197_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2198=true
              exact rawFrame00Block2198_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2199=true
              exact rawFrame00Block2199_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2200=true
              exact rawFrame00Block2200_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2201=true
              exact rawFrame00Block2201_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2202=true
              exact rawFrame00Block2202_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2203=true
              exact rawFrame00Block2203_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2204=true
              exact rawFrame00Block2204_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2205=true
              exact rawFrame00Block2205_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2206=true
              exact rawFrame00Block2206_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2207=true
              exact rawFrame00Block2207_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00068Lookup b)=true
    rw [show rawPart00068Lookup b=#[] by simp only [rawPart00068Lookup,if_neg hc]]
    rfl

theorem RawPart00068_size (b : Nat) (hb : b<32) : (rawPart00068Lookup b).size=min 256 (1562275-256*(2176+b)) := by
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
              change rawFrame00Block2176.size=min 256 (1562275-256*(2176+0))
              have he : min 256 (1562275-256*(2176+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2176_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2177.size=min 256 (1562275-256*(2176+1))
              have he : min 256 (1562275-256*(2176+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2177_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2178.size=min 256 (1562275-256*(2176+2))
              have he : min 256 (1562275-256*(2176+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2178_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2179.size=min 256 (1562275-256*(2176+3))
              have he : min 256 (1562275-256*(2176+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2179_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2180.size=min 256 (1562275-256*(2176+4))
              have he : min 256 (1562275-256*(2176+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2180_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2181.size=min 256 (1562275-256*(2176+5))
              have he : min 256 (1562275-256*(2176+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2181_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2182.size=min 256 (1562275-256*(2176+6))
              have he : min 256 (1562275-256*(2176+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2182_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2183.size=min 256 (1562275-256*(2176+7))
              have he : min 256 (1562275-256*(2176+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2183_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2184.size=min 256 (1562275-256*(2176+8))
              have he : min 256 (1562275-256*(2176+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2184_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2185.size=min 256 (1562275-256*(2176+9))
              have he : min 256 (1562275-256*(2176+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2185_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2186.size=min 256 (1562275-256*(2176+10))
              have he : min 256 (1562275-256*(2176+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2186_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2187.size=min 256 (1562275-256*(2176+11))
              have he : min 256 (1562275-256*(2176+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2187_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2188.size=min 256 (1562275-256*(2176+12))
              have he : min 256 (1562275-256*(2176+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2188_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2189.size=min 256 (1562275-256*(2176+13))
              have he : min 256 (1562275-256*(2176+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2189_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2190.size=min 256 (1562275-256*(2176+14))
              have he : min 256 (1562275-256*(2176+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2190_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2191.size=min 256 (1562275-256*(2176+15))
              have he : min 256 (1562275-256*(2176+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2191_size_checked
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
              change rawFrame00Block2192.size=min 256 (1562275-256*(2176+16))
              have he : min 256 (1562275-256*(2176+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2192_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2193.size=min 256 (1562275-256*(2176+17))
              have he : min 256 (1562275-256*(2176+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2193_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2194.size=min 256 (1562275-256*(2176+18))
              have he : min 256 (1562275-256*(2176+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2194_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2195.size=min 256 (1562275-256*(2176+19))
              have he : min 256 (1562275-256*(2176+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2195_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2196.size=min 256 (1562275-256*(2176+20))
              have he : min 256 (1562275-256*(2176+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2196_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2197.size=min 256 (1562275-256*(2176+21))
              have he : min 256 (1562275-256*(2176+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2197_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2198.size=min 256 (1562275-256*(2176+22))
              have he : min 256 (1562275-256*(2176+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2198_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2199.size=min 256 (1562275-256*(2176+23))
              have he : min 256 (1562275-256*(2176+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2199_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2200.size=min 256 (1562275-256*(2176+24))
              have he : min 256 (1562275-256*(2176+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2200_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2201.size=min 256 (1562275-256*(2176+25))
              have he : min 256 (1562275-256*(2176+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2201_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2202.size=min 256 (1562275-256*(2176+26))
              have he : min 256 (1562275-256*(2176+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2202_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2203.size=min 256 (1562275-256*(2176+27))
              have he : min 256 (1562275-256*(2176+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2203_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2204.size=min 256 (1562275-256*(2176+28))
              have he : min 256 (1562275-256*(2176+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2204_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2205.size=min 256 (1562275-256*(2176+29))
              have he : min 256 (1562275-256*(2176+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2205_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2206.size=min 256 (1562275-256*(2176+30))
              have he : min 256 (1562275-256*(2176+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2206_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2207.size=min 256 (1562275-256*(2176+31))
              have he : min 256 (1562275-256*(2176+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2207_size_checked
  ·
    have he : 1562275≤256*(2176+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00068Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00068_boundary (b : Nat) (hb : b<32) (hpos : 0<2176+b) (hactive : 256*(2176+b)<1562275) :
    ((if b=0 then rawPart00068Previous else rawPart00068Lookup (b-1))[255]!).singletonWord <
      ((rawPart00068Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2175[255]!).singletonWord<(rawFrame00Block2176[0]!).singletonWord
            have hs : rawFrame00Block2175.size=256 := beq_iff_eq.mp rawFrame00Block2175_size_checked
            have hh := of_decide_eq_true rawFrame00Block2176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2176[255]!).singletonWord<(rawFrame00Block2177[0]!).singletonWord
            have hs : rawFrame00Block2176.size=256 := beq_iff_eq.mp rawFrame00Block2176_size_checked
            have hh := of_decide_eq_true rawFrame00Block2177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2177[255]!).singletonWord<(rawFrame00Block2178[0]!).singletonWord
            have hs : rawFrame00Block2177.size=256 := beq_iff_eq.mp rawFrame00Block2177_size_checked
            have hh := of_decide_eq_true rawFrame00Block2178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2178[255]!).singletonWord<(rawFrame00Block2179[0]!).singletonWord
            have hs : rawFrame00Block2178.size=256 := beq_iff_eq.mp rawFrame00Block2178_size_checked
            have hh := of_decide_eq_true rawFrame00Block2179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2179[255]!).singletonWord<(rawFrame00Block2180[0]!).singletonWord
            have hs : rawFrame00Block2179.size=256 := beq_iff_eq.mp rawFrame00Block2179_size_checked
            have hh := of_decide_eq_true rawFrame00Block2180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2180[255]!).singletonWord<(rawFrame00Block2181[0]!).singletonWord
            have hs : rawFrame00Block2180.size=256 := beq_iff_eq.mp rawFrame00Block2180_size_checked
            have hh := of_decide_eq_true rawFrame00Block2181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2181[255]!).singletonWord<(rawFrame00Block2182[0]!).singletonWord
            have hs : rawFrame00Block2181.size=256 := beq_iff_eq.mp rawFrame00Block2181_size_checked
            have hh := of_decide_eq_true rawFrame00Block2182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2182[255]!).singletonWord<(rawFrame00Block2183[0]!).singletonWord
            have hs : rawFrame00Block2182.size=256 := beq_iff_eq.mp rawFrame00Block2182_size_checked
            have hh := of_decide_eq_true rawFrame00Block2183_boundary_checked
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
            change (rawFrame00Block2183[255]!).singletonWord<(rawFrame00Block2184[0]!).singletonWord
            have hs : rawFrame00Block2183.size=256 := beq_iff_eq.mp rawFrame00Block2183_size_checked
            have hh := of_decide_eq_true rawFrame00Block2184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2184[255]!).singletonWord<(rawFrame00Block2185[0]!).singletonWord
            have hs : rawFrame00Block2184.size=256 := beq_iff_eq.mp rawFrame00Block2184_size_checked
            have hh := of_decide_eq_true rawFrame00Block2185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2185[255]!).singletonWord<(rawFrame00Block2186[0]!).singletonWord
            have hs : rawFrame00Block2185.size=256 := beq_iff_eq.mp rawFrame00Block2185_size_checked
            have hh := of_decide_eq_true rawFrame00Block2186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2186[255]!).singletonWord<(rawFrame00Block2187[0]!).singletonWord
            have hs : rawFrame00Block2186.size=256 := beq_iff_eq.mp rawFrame00Block2186_size_checked
            have hh := of_decide_eq_true rawFrame00Block2187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2187[255]!).singletonWord<(rawFrame00Block2188[0]!).singletonWord
            have hs : rawFrame00Block2187.size=256 := beq_iff_eq.mp rawFrame00Block2187_size_checked
            have hh := of_decide_eq_true rawFrame00Block2188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2188[255]!).singletonWord<(rawFrame00Block2189[0]!).singletonWord
            have hs : rawFrame00Block2188.size=256 := beq_iff_eq.mp rawFrame00Block2188_size_checked
            have hh := of_decide_eq_true rawFrame00Block2189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2189[255]!).singletonWord<(rawFrame00Block2190[0]!).singletonWord
            have hs : rawFrame00Block2189.size=256 := beq_iff_eq.mp rawFrame00Block2189_size_checked
            have hh := of_decide_eq_true rawFrame00Block2190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2190[255]!).singletonWord<(rawFrame00Block2191[0]!).singletonWord
            have hs : rawFrame00Block2190.size=256 := beq_iff_eq.mp rawFrame00Block2190_size_checked
            have hh := of_decide_eq_true rawFrame00Block2191_boundary_checked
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
            change (rawFrame00Block2191[255]!).singletonWord<(rawFrame00Block2192[0]!).singletonWord
            have hs : rawFrame00Block2191.size=256 := beq_iff_eq.mp rawFrame00Block2191_size_checked
            have hh := of_decide_eq_true rawFrame00Block2192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2192[255]!).singletonWord<(rawFrame00Block2193[0]!).singletonWord
            have hs : rawFrame00Block2192.size=256 := beq_iff_eq.mp rawFrame00Block2192_size_checked
            have hh := of_decide_eq_true rawFrame00Block2193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2193[255]!).singletonWord<(rawFrame00Block2194[0]!).singletonWord
            have hs : rawFrame00Block2193.size=256 := beq_iff_eq.mp rawFrame00Block2193_size_checked
            have hh := of_decide_eq_true rawFrame00Block2194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2194[255]!).singletonWord<(rawFrame00Block2195[0]!).singletonWord
            have hs : rawFrame00Block2194.size=256 := beq_iff_eq.mp rawFrame00Block2194_size_checked
            have hh := of_decide_eq_true rawFrame00Block2195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2195[255]!).singletonWord<(rawFrame00Block2196[0]!).singletonWord
            have hs : rawFrame00Block2195.size=256 := beq_iff_eq.mp rawFrame00Block2195_size_checked
            have hh := of_decide_eq_true rawFrame00Block2196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2196[255]!).singletonWord<(rawFrame00Block2197[0]!).singletonWord
            have hs : rawFrame00Block2196.size=256 := beq_iff_eq.mp rawFrame00Block2196_size_checked
            have hh := of_decide_eq_true rawFrame00Block2197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2197[255]!).singletonWord<(rawFrame00Block2198[0]!).singletonWord
            have hs : rawFrame00Block2197.size=256 := beq_iff_eq.mp rawFrame00Block2197_size_checked
            have hh := of_decide_eq_true rawFrame00Block2198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2198[255]!).singletonWord<(rawFrame00Block2199[0]!).singletonWord
            have hs : rawFrame00Block2198.size=256 := beq_iff_eq.mp rawFrame00Block2198_size_checked
            have hh := of_decide_eq_true rawFrame00Block2199_boundary_checked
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
            change (rawFrame00Block2199[255]!).singletonWord<(rawFrame00Block2200[0]!).singletonWord
            have hs : rawFrame00Block2199.size=256 := beq_iff_eq.mp rawFrame00Block2199_size_checked
            have hh := of_decide_eq_true rawFrame00Block2200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2200[255]!).singletonWord<(rawFrame00Block2201[0]!).singletonWord
            have hs : rawFrame00Block2200.size=256 := beq_iff_eq.mp rawFrame00Block2200_size_checked
            have hh := of_decide_eq_true rawFrame00Block2201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2201[255]!).singletonWord<(rawFrame00Block2202[0]!).singletonWord
            have hs : rawFrame00Block2201.size=256 := beq_iff_eq.mp rawFrame00Block2201_size_checked
            have hh := of_decide_eq_true rawFrame00Block2202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2202[255]!).singletonWord<(rawFrame00Block2203[0]!).singletonWord
            have hs : rawFrame00Block2202.size=256 := beq_iff_eq.mp rawFrame00Block2202_size_checked
            have hh := of_decide_eq_true rawFrame00Block2203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2203[255]!).singletonWord<(rawFrame00Block2204[0]!).singletonWord
            have hs : rawFrame00Block2203.size=256 := beq_iff_eq.mp rawFrame00Block2203_size_checked
            have hh := of_decide_eq_true rawFrame00Block2204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2204[255]!).singletonWord<(rawFrame00Block2205[0]!).singletonWord
            have hs : rawFrame00Block2204.size=256 := beq_iff_eq.mp rawFrame00Block2204_size_checked
            have hh := of_decide_eq_true rawFrame00Block2205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2205[255]!).singletonWord<(rawFrame00Block2206[0]!).singletonWord
            have hs : rawFrame00Block2205.size=256 := beq_iff_eq.mp rawFrame00Block2205_size_checked
            have hh := of_decide_eq_true rawFrame00Block2206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2206[255]!).singletonWord<(rawFrame00Block2207[0]!).singletonWord
            have hs : rawFrame00Block2206.size=256 := beq_iff_eq.mp rawFrame00Block2206_size_checked
            have hh := of_decide_eq_true rawFrame00Block2207_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00068_checked
#print axioms RawPart00068_size
#print axioms RawPart00068_boundary

end TanukiP62.RawSyndromeCover.CertificateData

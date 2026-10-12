import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00067Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part067Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part066Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00067_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00067Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2144=true
              exact rawFrame00Block2144_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2145=true
              exact rawFrame00Block2145_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2146=true
              exact rawFrame00Block2146_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2147=true
              exact rawFrame00Block2147_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2148=true
              exact rawFrame00Block2148_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2149=true
              exact rawFrame00Block2149_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2150=true
              exact rawFrame00Block2150_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2151=true
              exact rawFrame00Block2151_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2152=true
              exact rawFrame00Block2152_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2153=true
              exact rawFrame00Block2153_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2154=true
              exact rawFrame00Block2154_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2155=true
              exact rawFrame00Block2155_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2156=true
              exact rawFrame00Block2156_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2157=true
              exact rawFrame00Block2157_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2158=true
              exact rawFrame00Block2158_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2159=true
              exact rawFrame00Block2159_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2160=true
              exact rawFrame00Block2160_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2161=true
              exact rawFrame00Block2161_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2162=true
              exact rawFrame00Block2162_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2163=true
              exact rawFrame00Block2163_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2164=true
              exact rawFrame00Block2164_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2165=true
              exact rawFrame00Block2165_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2166=true
              exact rawFrame00Block2166_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2167=true
              exact rawFrame00Block2167_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2168=true
              exact rawFrame00Block2168_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2169=true
              exact rawFrame00Block2169_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2170=true
              exact rawFrame00Block2170_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2171=true
              exact rawFrame00Block2171_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2172=true
              exact rawFrame00Block2172_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2173=true
              exact rawFrame00Block2173_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2174=true
              exact rawFrame00Block2174_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2175=true
              exact rawFrame00Block2175_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00067Lookup b)=true
    rw [show rawPart00067Lookup b=#[] by simp only [rawPart00067Lookup,if_neg hc]]
    rfl

theorem RawPart00067_size (b : Nat) (hb : b<32) : (rawPart00067Lookup b).size=min 256 (1562275-256*(2144+b)) := by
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
              change rawFrame00Block2144.size=min 256 (1562275-256*(2144+0))
              have he : min 256 (1562275-256*(2144+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2144_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2145.size=min 256 (1562275-256*(2144+1))
              have he : min 256 (1562275-256*(2144+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2145_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2146.size=min 256 (1562275-256*(2144+2))
              have he : min 256 (1562275-256*(2144+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2146_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2147.size=min 256 (1562275-256*(2144+3))
              have he : min 256 (1562275-256*(2144+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2147_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2148.size=min 256 (1562275-256*(2144+4))
              have he : min 256 (1562275-256*(2144+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2148_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2149.size=min 256 (1562275-256*(2144+5))
              have he : min 256 (1562275-256*(2144+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2149_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2150.size=min 256 (1562275-256*(2144+6))
              have he : min 256 (1562275-256*(2144+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2150_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2151.size=min 256 (1562275-256*(2144+7))
              have he : min 256 (1562275-256*(2144+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2151_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2152.size=min 256 (1562275-256*(2144+8))
              have he : min 256 (1562275-256*(2144+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2152_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2153.size=min 256 (1562275-256*(2144+9))
              have he : min 256 (1562275-256*(2144+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2153_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2154.size=min 256 (1562275-256*(2144+10))
              have he : min 256 (1562275-256*(2144+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2154_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2155.size=min 256 (1562275-256*(2144+11))
              have he : min 256 (1562275-256*(2144+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2155_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2156.size=min 256 (1562275-256*(2144+12))
              have he : min 256 (1562275-256*(2144+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2156_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2157.size=min 256 (1562275-256*(2144+13))
              have he : min 256 (1562275-256*(2144+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2157_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2158.size=min 256 (1562275-256*(2144+14))
              have he : min 256 (1562275-256*(2144+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2158_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2159.size=min 256 (1562275-256*(2144+15))
              have he : min 256 (1562275-256*(2144+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2159_size_checked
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
              change rawFrame00Block2160.size=min 256 (1562275-256*(2144+16))
              have he : min 256 (1562275-256*(2144+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2160_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2161.size=min 256 (1562275-256*(2144+17))
              have he : min 256 (1562275-256*(2144+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2161_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2162.size=min 256 (1562275-256*(2144+18))
              have he : min 256 (1562275-256*(2144+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2162_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2163.size=min 256 (1562275-256*(2144+19))
              have he : min 256 (1562275-256*(2144+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2163_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2164.size=min 256 (1562275-256*(2144+20))
              have he : min 256 (1562275-256*(2144+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2164_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2165.size=min 256 (1562275-256*(2144+21))
              have he : min 256 (1562275-256*(2144+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2165_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2166.size=min 256 (1562275-256*(2144+22))
              have he : min 256 (1562275-256*(2144+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2166_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2167.size=min 256 (1562275-256*(2144+23))
              have he : min 256 (1562275-256*(2144+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2167_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2168.size=min 256 (1562275-256*(2144+24))
              have he : min 256 (1562275-256*(2144+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2168_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2169.size=min 256 (1562275-256*(2144+25))
              have he : min 256 (1562275-256*(2144+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2169_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2170.size=min 256 (1562275-256*(2144+26))
              have he : min 256 (1562275-256*(2144+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2170_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2171.size=min 256 (1562275-256*(2144+27))
              have he : min 256 (1562275-256*(2144+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2171_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2172.size=min 256 (1562275-256*(2144+28))
              have he : min 256 (1562275-256*(2144+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2172_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2173.size=min 256 (1562275-256*(2144+29))
              have he : min 256 (1562275-256*(2144+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2173_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2174.size=min 256 (1562275-256*(2144+30))
              have he : min 256 (1562275-256*(2144+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2174_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2175.size=min 256 (1562275-256*(2144+31))
              have he : min 256 (1562275-256*(2144+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2175_size_checked
  ·
    have he : 1562275≤256*(2144+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00067Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00067_boundary (b : Nat) (hb : b<32) (hpos : 0<2144+b) (hactive : 256*(2144+b)<1562275) :
    ((if b=0 then rawPart00067Previous else rawPart00067Lookup (b-1))[255]!).singletonWord <
      ((rawPart00067Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2143[255]!).singletonWord<(rawFrame00Block2144[0]!).singletonWord
            have hs : rawFrame00Block2143.size=256 := beq_iff_eq.mp rawFrame00Block2143_size_checked
            have hh := of_decide_eq_true rawFrame00Block2144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2144[255]!).singletonWord<(rawFrame00Block2145[0]!).singletonWord
            have hs : rawFrame00Block2144.size=256 := beq_iff_eq.mp rawFrame00Block2144_size_checked
            have hh := of_decide_eq_true rawFrame00Block2145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2145[255]!).singletonWord<(rawFrame00Block2146[0]!).singletonWord
            have hs : rawFrame00Block2145.size=256 := beq_iff_eq.mp rawFrame00Block2145_size_checked
            have hh := of_decide_eq_true rawFrame00Block2146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2146[255]!).singletonWord<(rawFrame00Block2147[0]!).singletonWord
            have hs : rawFrame00Block2146.size=256 := beq_iff_eq.mp rawFrame00Block2146_size_checked
            have hh := of_decide_eq_true rawFrame00Block2147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2147[255]!).singletonWord<(rawFrame00Block2148[0]!).singletonWord
            have hs : rawFrame00Block2147.size=256 := beq_iff_eq.mp rawFrame00Block2147_size_checked
            have hh := of_decide_eq_true rawFrame00Block2148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2148[255]!).singletonWord<(rawFrame00Block2149[0]!).singletonWord
            have hs : rawFrame00Block2148.size=256 := beq_iff_eq.mp rawFrame00Block2148_size_checked
            have hh := of_decide_eq_true rawFrame00Block2149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2149[255]!).singletonWord<(rawFrame00Block2150[0]!).singletonWord
            have hs : rawFrame00Block2149.size=256 := beq_iff_eq.mp rawFrame00Block2149_size_checked
            have hh := of_decide_eq_true rawFrame00Block2150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2150[255]!).singletonWord<(rawFrame00Block2151[0]!).singletonWord
            have hs : rawFrame00Block2150.size=256 := beq_iff_eq.mp rawFrame00Block2150_size_checked
            have hh := of_decide_eq_true rawFrame00Block2151_boundary_checked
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
            change (rawFrame00Block2151[255]!).singletonWord<(rawFrame00Block2152[0]!).singletonWord
            have hs : rawFrame00Block2151.size=256 := beq_iff_eq.mp rawFrame00Block2151_size_checked
            have hh := of_decide_eq_true rawFrame00Block2152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2152[255]!).singletonWord<(rawFrame00Block2153[0]!).singletonWord
            have hs : rawFrame00Block2152.size=256 := beq_iff_eq.mp rawFrame00Block2152_size_checked
            have hh := of_decide_eq_true rawFrame00Block2153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2153[255]!).singletonWord<(rawFrame00Block2154[0]!).singletonWord
            have hs : rawFrame00Block2153.size=256 := beq_iff_eq.mp rawFrame00Block2153_size_checked
            have hh := of_decide_eq_true rawFrame00Block2154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2154[255]!).singletonWord<(rawFrame00Block2155[0]!).singletonWord
            have hs : rawFrame00Block2154.size=256 := beq_iff_eq.mp rawFrame00Block2154_size_checked
            have hh := of_decide_eq_true rawFrame00Block2155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2155[255]!).singletonWord<(rawFrame00Block2156[0]!).singletonWord
            have hs : rawFrame00Block2155.size=256 := beq_iff_eq.mp rawFrame00Block2155_size_checked
            have hh := of_decide_eq_true rawFrame00Block2156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2156[255]!).singletonWord<(rawFrame00Block2157[0]!).singletonWord
            have hs : rawFrame00Block2156.size=256 := beq_iff_eq.mp rawFrame00Block2156_size_checked
            have hh := of_decide_eq_true rawFrame00Block2157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2157[255]!).singletonWord<(rawFrame00Block2158[0]!).singletonWord
            have hs : rawFrame00Block2157.size=256 := beq_iff_eq.mp rawFrame00Block2157_size_checked
            have hh := of_decide_eq_true rawFrame00Block2158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2158[255]!).singletonWord<(rawFrame00Block2159[0]!).singletonWord
            have hs : rawFrame00Block2158.size=256 := beq_iff_eq.mp rawFrame00Block2158_size_checked
            have hh := of_decide_eq_true rawFrame00Block2159_boundary_checked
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
            change (rawFrame00Block2159[255]!).singletonWord<(rawFrame00Block2160[0]!).singletonWord
            have hs : rawFrame00Block2159.size=256 := beq_iff_eq.mp rawFrame00Block2159_size_checked
            have hh := of_decide_eq_true rawFrame00Block2160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2160[255]!).singletonWord<(rawFrame00Block2161[0]!).singletonWord
            have hs : rawFrame00Block2160.size=256 := beq_iff_eq.mp rawFrame00Block2160_size_checked
            have hh := of_decide_eq_true rawFrame00Block2161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2161[255]!).singletonWord<(rawFrame00Block2162[0]!).singletonWord
            have hs : rawFrame00Block2161.size=256 := beq_iff_eq.mp rawFrame00Block2161_size_checked
            have hh := of_decide_eq_true rawFrame00Block2162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2162[255]!).singletonWord<(rawFrame00Block2163[0]!).singletonWord
            have hs : rawFrame00Block2162.size=256 := beq_iff_eq.mp rawFrame00Block2162_size_checked
            have hh := of_decide_eq_true rawFrame00Block2163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2163[255]!).singletonWord<(rawFrame00Block2164[0]!).singletonWord
            have hs : rawFrame00Block2163.size=256 := beq_iff_eq.mp rawFrame00Block2163_size_checked
            have hh := of_decide_eq_true rawFrame00Block2164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2164[255]!).singletonWord<(rawFrame00Block2165[0]!).singletonWord
            have hs : rawFrame00Block2164.size=256 := beq_iff_eq.mp rawFrame00Block2164_size_checked
            have hh := of_decide_eq_true rawFrame00Block2165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2165[255]!).singletonWord<(rawFrame00Block2166[0]!).singletonWord
            have hs : rawFrame00Block2165.size=256 := beq_iff_eq.mp rawFrame00Block2165_size_checked
            have hh := of_decide_eq_true rawFrame00Block2166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2166[255]!).singletonWord<(rawFrame00Block2167[0]!).singletonWord
            have hs : rawFrame00Block2166.size=256 := beq_iff_eq.mp rawFrame00Block2166_size_checked
            have hh := of_decide_eq_true rawFrame00Block2167_boundary_checked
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
            change (rawFrame00Block2167[255]!).singletonWord<(rawFrame00Block2168[0]!).singletonWord
            have hs : rawFrame00Block2167.size=256 := beq_iff_eq.mp rawFrame00Block2167_size_checked
            have hh := of_decide_eq_true rawFrame00Block2168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2168[255]!).singletonWord<(rawFrame00Block2169[0]!).singletonWord
            have hs : rawFrame00Block2168.size=256 := beq_iff_eq.mp rawFrame00Block2168_size_checked
            have hh := of_decide_eq_true rawFrame00Block2169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2169[255]!).singletonWord<(rawFrame00Block2170[0]!).singletonWord
            have hs : rawFrame00Block2169.size=256 := beq_iff_eq.mp rawFrame00Block2169_size_checked
            have hh := of_decide_eq_true rawFrame00Block2170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2170[255]!).singletonWord<(rawFrame00Block2171[0]!).singletonWord
            have hs : rawFrame00Block2170.size=256 := beq_iff_eq.mp rawFrame00Block2170_size_checked
            have hh := of_decide_eq_true rawFrame00Block2171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2171[255]!).singletonWord<(rawFrame00Block2172[0]!).singletonWord
            have hs : rawFrame00Block2171.size=256 := beq_iff_eq.mp rawFrame00Block2171_size_checked
            have hh := of_decide_eq_true rawFrame00Block2172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2172[255]!).singletonWord<(rawFrame00Block2173[0]!).singletonWord
            have hs : rawFrame00Block2172.size=256 := beq_iff_eq.mp rawFrame00Block2172_size_checked
            have hh := of_decide_eq_true rawFrame00Block2173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2173[255]!).singletonWord<(rawFrame00Block2174[0]!).singletonWord
            have hs : rawFrame00Block2173.size=256 := beq_iff_eq.mp rawFrame00Block2173_size_checked
            have hh := of_decide_eq_true rawFrame00Block2174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2174[255]!).singletonWord<(rawFrame00Block2175[0]!).singletonWord
            have hs : rawFrame00Block2174.size=256 := beq_iff_eq.mp rawFrame00Block2174_size_checked
            have hh := of_decide_eq_true rawFrame00Block2175_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00067_checked
#print axioms RawPart00067_size
#print axioms RawPart00067_boundary

end TanukiP62.RawSyndromeCover.CertificateData

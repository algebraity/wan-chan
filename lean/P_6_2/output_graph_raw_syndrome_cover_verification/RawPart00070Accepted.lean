import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00070Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part070Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part069Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00070_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00070Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2240=true
              exact rawFrame00Block2240_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2241=true
              exact rawFrame00Block2241_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2242=true
              exact rawFrame00Block2242_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2243=true
              exact rawFrame00Block2243_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2244=true
              exact rawFrame00Block2244_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2245=true
              exact rawFrame00Block2245_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2246=true
              exact rawFrame00Block2246_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2247=true
              exact rawFrame00Block2247_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2248=true
              exact rawFrame00Block2248_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2249=true
              exact rawFrame00Block2249_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2250=true
              exact rawFrame00Block2250_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2251=true
              exact rawFrame00Block2251_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2252=true
              exact rawFrame00Block2252_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2253=true
              exact rawFrame00Block2253_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2254=true
              exact rawFrame00Block2254_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2255=true
              exact rawFrame00Block2255_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2256=true
              exact rawFrame00Block2256_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2257=true
              exact rawFrame00Block2257_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2258=true
              exact rawFrame00Block2258_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2259=true
              exact rawFrame00Block2259_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2260=true
              exact rawFrame00Block2260_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2261=true
              exact rawFrame00Block2261_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2262=true
              exact rawFrame00Block2262_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2263=true
              exact rawFrame00Block2263_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2264=true
              exact rawFrame00Block2264_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2265=true
              exact rawFrame00Block2265_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2266=true
              exact rawFrame00Block2266_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2267=true
              exact rawFrame00Block2267_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2268=true
              exact rawFrame00Block2268_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2269=true
              exact rawFrame00Block2269_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2270=true
              exact rawFrame00Block2270_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2271=true
              exact rawFrame00Block2271_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00070Lookup b)=true
    rw [show rawPart00070Lookup b=#[] by simp only [rawPart00070Lookup,if_neg hc]]
    rfl

theorem RawPart00070_size (b : Nat) (hb : b<32) : (rawPart00070Lookup b).size=min 256 (1562275-256*(2240+b)) := by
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
              change rawFrame00Block2240.size=min 256 (1562275-256*(2240+0))
              have he : min 256 (1562275-256*(2240+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2240_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2241.size=min 256 (1562275-256*(2240+1))
              have he : min 256 (1562275-256*(2240+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2241_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2242.size=min 256 (1562275-256*(2240+2))
              have he : min 256 (1562275-256*(2240+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2242_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2243.size=min 256 (1562275-256*(2240+3))
              have he : min 256 (1562275-256*(2240+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2243_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2244.size=min 256 (1562275-256*(2240+4))
              have he : min 256 (1562275-256*(2240+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2244_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2245.size=min 256 (1562275-256*(2240+5))
              have he : min 256 (1562275-256*(2240+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2245_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2246.size=min 256 (1562275-256*(2240+6))
              have he : min 256 (1562275-256*(2240+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2246_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2247.size=min 256 (1562275-256*(2240+7))
              have he : min 256 (1562275-256*(2240+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2247_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2248.size=min 256 (1562275-256*(2240+8))
              have he : min 256 (1562275-256*(2240+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2248_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2249.size=min 256 (1562275-256*(2240+9))
              have he : min 256 (1562275-256*(2240+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2249_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2250.size=min 256 (1562275-256*(2240+10))
              have he : min 256 (1562275-256*(2240+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2250_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2251.size=min 256 (1562275-256*(2240+11))
              have he : min 256 (1562275-256*(2240+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2251_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2252.size=min 256 (1562275-256*(2240+12))
              have he : min 256 (1562275-256*(2240+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2252_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2253.size=min 256 (1562275-256*(2240+13))
              have he : min 256 (1562275-256*(2240+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2253_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2254.size=min 256 (1562275-256*(2240+14))
              have he : min 256 (1562275-256*(2240+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2254_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2255.size=min 256 (1562275-256*(2240+15))
              have he : min 256 (1562275-256*(2240+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2255_size_checked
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
              change rawFrame00Block2256.size=min 256 (1562275-256*(2240+16))
              have he : min 256 (1562275-256*(2240+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2256_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2257.size=min 256 (1562275-256*(2240+17))
              have he : min 256 (1562275-256*(2240+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2257_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2258.size=min 256 (1562275-256*(2240+18))
              have he : min 256 (1562275-256*(2240+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2258_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2259.size=min 256 (1562275-256*(2240+19))
              have he : min 256 (1562275-256*(2240+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2259_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2260.size=min 256 (1562275-256*(2240+20))
              have he : min 256 (1562275-256*(2240+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2260_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2261.size=min 256 (1562275-256*(2240+21))
              have he : min 256 (1562275-256*(2240+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2261_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2262.size=min 256 (1562275-256*(2240+22))
              have he : min 256 (1562275-256*(2240+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2262_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2263.size=min 256 (1562275-256*(2240+23))
              have he : min 256 (1562275-256*(2240+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2263_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2264.size=min 256 (1562275-256*(2240+24))
              have he : min 256 (1562275-256*(2240+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2264_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2265.size=min 256 (1562275-256*(2240+25))
              have he : min 256 (1562275-256*(2240+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2265_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2266.size=min 256 (1562275-256*(2240+26))
              have he : min 256 (1562275-256*(2240+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2266_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2267.size=min 256 (1562275-256*(2240+27))
              have he : min 256 (1562275-256*(2240+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2267_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2268.size=min 256 (1562275-256*(2240+28))
              have he : min 256 (1562275-256*(2240+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2268_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2269.size=min 256 (1562275-256*(2240+29))
              have he : min 256 (1562275-256*(2240+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2269_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2270.size=min 256 (1562275-256*(2240+30))
              have he : min 256 (1562275-256*(2240+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2270_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2271.size=min 256 (1562275-256*(2240+31))
              have he : min 256 (1562275-256*(2240+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2271_size_checked
  ·
    have he : 1562275≤256*(2240+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00070Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00070_boundary (b : Nat) (hb : b<32) (hpos : 0<2240+b) (hactive : 256*(2240+b)<1562275) :
    ((if b=0 then rawPart00070Previous else rawPart00070Lookup (b-1))[255]!).singletonWord <
      ((rawPart00070Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2239[255]!).singletonWord<(rawFrame00Block2240[0]!).singletonWord
            have hs : rawFrame00Block2239.size=256 := beq_iff_eq.mp rawFrame00Block2239_size_checked
            have hh := of_decide_eq_true rawFrame00Block2240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2240[255]!).singletonWord<(rawFrame00Block2241[0]!).singletonWord
            have hs : rawFrame00Block2240.size=256 := beq_iff_eq.mp rawFrame00Block2240_size_checked
            have hh := of_decide_eq_true rawFrame00Block2241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2241[255]!).singletonWord<(rawFrame00Block2242[0]!).singletonWord
            have hs : rawFrame00Block2241.size=256 := beq_iff_eq.mp rawFrame00Block2241_size_checked
            have hh := of_decide_eq_true rawFrame00Block2242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2242[255]!).singletonWord<(rawFrame00Block2243[0]!).singletonWord
            have hs : rawFrame00Block2242.size=256 := beq_iff_eq.mp rawFrame00Block2242_size_checked
            have hh := of_decide_eq_true rawFrame00Block2243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2243[255]!).singletonWord<(rawFrame00Block2244[0]!).singletonWord
            have hs : rawFrame00Block2243.size=256 := beq_iff_eq.mp rawFrame00Block2243_size_checked
            have hh := of_decide_eq_true rawFrame00Block2244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2244[255]!).singletonWord<(rawFrame00Block2245[0]!).singletonWord
            have hs : rawFrame00Block2244.size=256 := beq_iff_eq.mp rawFrame00Block2244_size_checked
            have hh := of_decide_eq_true rawFrame00Block2245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2245[255]!).singletonWord<(rawFrame00Block2246[0]!).singletonWord
            have hs : rawFrame00Block2245.size=256 := beq_iff_eq.mp rawFrame00Block2245_size_checked
            have hh := of_decide_eq_true rawFrame00Block2246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2246[255]!).singletonWord<(rawFrame00Block2247[0]!).singletonWord
            have hs : rawFrame00Block2246.size=256 := beq_iff_eq.mp rawFrame00Block2246_size_checked
            have hh := of_decide_eq_true rawFrame00Block2247_boundary_checked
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
            change (rawFrame00Block2247[255]!).singletonWord<(rawFrame00Block2248[0]!).singletonWord
            have hs : rawFrame00Block2247.size=256 := beq_iff_eq.mp rawFrame00Block2247_size_checked
            have hh := of_decide_eq_true rawFrame00Block2248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2248[255]!).singletonWord<(rawFrame00Block2249[0]!).singletonWord
            have hs : rawFrame00Block2248.size=256 := beq_iff_eq.mp rawFrame00Block2248_size_checked
            have hh := of_decide_eq_true rawFrame00Block2249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2249[255]!).singletonWord<(rawFrame00Block2250[0]!).singletonWord
            have hs : rawFrame00Block2249.size=256 := beq_iff_eq.mp rawFrame00Block2249_size_checked
            have hh := of_decide_eq_true rawFrame00Block2250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2250[255]!).singletonWord<(rawFrame00Block2251[0]!).singletonWord
            have hs : rawFrame00Block2250.size=256 := beq_iff_eq.mp rawFrame00Block2250_size_checked
            have hh := of_decide_eq_true rawFrame00Block2251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2251[255]!).singletonWord<(rawFrame00Block2252[0]!).singletonWord
            have hs : rawFrame00Block2251.size=256 := beq_iff_eq.mp rawFrame00Block2251_size_checked
            have hh := of_decide_eq_true rawFrame00Block2252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2252[255]!).singletonWord<(rawFrame00Block2253[0]!).singletonWord
            have hs : rawFrame00Block2252.size=256 := beq_iff_eq.mp rawFrame00Block2252_size_checked
            have hh := of_decide_eq_true rawFrame00Block2253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2253[255]!).singletonWord<(rawFrame00Block2254[0]!).singletonWord
            have hs : rawFrame00Block2253.size=256 := beq_iff_eq.mp rawFrame00Block2253_size_checked
            have hh := of_decide_eq_true rawFrame00Block2254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2254[255]!).singletonWord<(rawFrame00Block2255[0]!).singletonWord
            have hs : rawFrame00Block2254.size=256 := beq_iff_eq.mp rawFrame00Block2254_size_checked
            have hh := of_decide_eq_true rawFrame00Block2255_boundary_checked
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
            change (rawFrame00Block2255[255]!).singletonWord<(rawFrame00Block2256[0]!).singletonWord
            have hs : rawFrame00Block2255.size=256 := beq_iff_eq.mp rawFrame00Block2255_size_checked
            have hh := of_decide_eq_true rawFrame00Block2256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2256[255]!).singletonWord<(rawFrame00Block2257[0]!).singletonWord
            have hs : rawFrame00Block2256.size=256 := beq_iff_eq.mp rawFrame00Block2256_size_checked
            have hh := of_decide_eq_true rawFrame00Block2257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2257[255]!).singletonWord<(rawFrame00Block2258[0]!).singletonWord
            have hs : rawFrame00Block2257.size=256 := beq_iff_eq.mp rawFrame00Block2257_size_checked
            have hh := of_decide_eq_true rawFrame00Block2258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2258[255]!).singletonWord<(rawFrame00Block2259[0]!).singletonWord
            have hs : rawFrame00Block2258.size=256 := beq_iff_eq.mp rawFrame00Block2258_size_checked
            have hh := of_decide_eq_true rawFrame00Block2259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2259[255]!).singletonWord<(rawFrame00Block2260[0]!).singletonWord
            have hs : rawFrame00Block2259.size=256 := beq_iff_eq.mp rawFrame00Block2259_size_checked
            have hh := of_decide_eq_true rawFrame00Block2260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2260[255]!).singletonWord<(rawFrame00Block2261[0]!).singletonWord
            have hs : rawFrame00Block2260.size=256 := beq_iff_eq.mp rawFrame00Block2260_size_checked
            have hh := of_decide_eq_true rawFrame00Block2261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2261[255]!).singletonWord<(rawFrame00Block2262[0]!).singletonWord
            have hs : rawFrame00Block2261.size=256 := beq_iff_eq.mp rawFrame00Block2261_size_checked
            have hh := of_decide_eq_true rawFrame00Block2262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2262[255]!).singletonWord<(rawFrame00Block2263[0]!).singletonWord
            have hs : rawFrame00Block2262.size=256 := beq_iff_eq.mp rawFrame00Block2262_size_checked
            have hh := of_decide_eq_true rawFrame00Block2263_boundary_checked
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
            change (rawFrame00Block2263[255]!).singletonWord<(rawFrame00Block2264[0]!).singletonWord
            have hs : rawFrame00Block2263.size=256 := beq_iff_eq.mp rawFrame00Block2263_size_checked
            have hh := of_decide_eq_true rawFrame00Block2264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2264[255]!).singletonWord<(rawFrame00Block2265[0]!).singletonWord
            have hs : rawFrame00Block2264.size=256 := beq_iff_eq.mp rawFrame00Block2264_size_checked
            have hh := of_decide_eq_true rawFrame00Block2265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2265[255]!).singletonWord<(rawFrame00Block2266[0]!).singletonWord
            have hs : rawFrame00Block2265.size=256 := beq_iff_eq.mp rawFrame00Block2265_size_checked
            have hh := of_decide_eq_true rawFrame00Block2266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2266[255]!).singletonWord<(rawFrame00Block2267[0]!).singletonWord
            have hs : rawFrame00Block2266.size=256 := beq_iff_eq.mp rawFrame00Block2266_size_checked
            have hh := of_decide_eq_true rawFrame00Block2267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2267[255]!).singletonWord<(rawFrame00Block2268[0]!).singletonWord
            have hs : rawFrame00Block2267.size=256 := beq_iff_eq.mp rawFrame00Block2267_size_checked
            have hh := of_decide_eq_true rawFrame00Block2268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2268[255]!).singletonWord<(rawFrame00Block2269[0]!).singletonWord
            have hs : rawFrame00Block2268.size=256 := beq_iff_eq.mp rawFrame00Block2268_size_checked
            have hh := of_decide_eq_true rawFrame00Block2269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2269[255]!).singletonWord<(rawFrame00Block2270[0]!).singletonWord
            have hs : rawFrame00Block2269.size=256 := beq_iff_eq.mp rawFrame00Block2269_size_checked
            have hh := of_decide_eq_true rawFrame00Block2270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2270[255]!).singletonWord<(rawFrame00Block2271[0]!).singletonWord
            have hs : rawFrame00Block2270.size=256 := beq_iff_eq.mp rawFrame00Block2270_size_checked
            have hh := of_decide_eq_true rawFrame00Block2271_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00070_checked
#print axioms RawPart00070_size
#print axioms RawPart00070_boundary

end TanukiP62.RawSyndromeCover.CertificateData

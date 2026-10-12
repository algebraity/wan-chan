import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01071Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part071Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part070Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01071_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01071Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2272=true
              exact rawFrame01Block2272_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2273=true
              exact rawFrame01Block2273_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2274=true
              exact rawFrame01Block2274_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2275=true
              exact rawFrame01Block2275_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2276=true
              exact rawFrame01Block2276_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2277=true
              exact rawFrame01Block2277_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2278=true
              exact rawFrame01Block2278_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2279=true
              exact rawFrame01Block2279_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2280=true
              exact rawFrame01Block2280_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2281=true
              exact rawFrame01Block2281_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2282=true
              exact rawFrame01Block2282_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2283=true
              exact rawFrame01Block2283_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2284=true
              exact rawFrame01Block2284_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2285=true
              exact rawFrame01Block2285_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2286=true
              exact rawFrame01Block2286_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2287=true
              exact rawFrame01Block2287_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2288=true
              exact rawFrame01Block2288_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2289=true
              exact rawFrame01Block2289_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2290=true
              exact rawFrame01Block2290_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2291=true
              exact rawFrame01Block2291_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2292=true
              exact rawFrame01Block2292_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2293=true
              exact rawFrame01Block2293_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2294=true
              exact rawFrame01Block2294_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2295=true
              exact rawFrame01Block2295_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2296=true
              exact rawFrame01Block2296_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2297=true
              exact rawFrame01Block2297_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2298=true
              exact rawFrame01Block2298_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2299=true
              exact rawFrame01Block2299_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2300=true
              exact rawFrame01Block2300_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2301=true
              exact rawFrame01Block2301_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2302=true
              exact rawFrame01Block2302_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2303=true
              exact rawFrame01Block2303_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01071Lookup b)=true
    rw [show rawPart01071Lookup b=#[] by simp only [rawPart01071Lookup,if_neg hc]]
    rfl

theorem RawPart01071_size (b : Nat) (hb : b<32) : (rawPart01071Lookup b).size=min 256 (657800-256*(2272+b)) := by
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
              change rawFrame01Block2272.size=min 256 (657800-256*(2272+0))
              have he : min 256 (657800-256*(2272+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2272_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block2273.size=min 256 (657800-256*(2272+1))
              have he : min 256 (657800-256*(2272+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2273_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block2274.size=min 256 (657800-256*(2272+2))
              have he : min 256 (657800-256*(2272+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2274_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block2275.size=min 256 (657800-256*(2272+3))
              have he : min 256 (657800-256*(2272+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2275_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block2276.size=min 256 (657800-256*(2272+4))
              have he : min 256 (657800-256*(2272+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2276_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block2277.size=min 256 (657800-256*(2272+5))
              have he : min 256 (657800-256*(2272+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2277_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block2278.size=min 256 (657800-256*(2272+6))
              have he : min 256 (657800-256*(2272+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2278_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block2279.size=min 256 (657800-256*(2272+7))
              have he : min 256 (657800-256*(2272+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2279_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block2280.size=min 256 (657800-256*(2272+8))
              have he : min 256 (657800-256*(2272+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2280_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block2281.size=min 256 (657800-256*(2272+9))
              have he : min 256 (657800-256*(2272+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2281_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block2282.size=min 256 (657800-256*(2272+10))
              have he : min 256 (657800-256*(2272+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2282_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block2283.size=min 256 (657800-256*(2272+11))
              have he : min 256 (657800-256*(2272+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2283_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block2284.size=min 256 (657800-256*(2272+12))
              have he : min 256 (657800-256*(2272+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2284_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block2285.size=min 256 (657800-256*(2272+13))
              have he : min 256 (657800-256*(2272+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2285_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block2286.size=min 256 (657800-256*(2272+14))
              have he : min 256 (657800-256*(2272+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2286_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block2287.size=min 256 (657800-256*(2272+15))
              have he : min 256 (657800-256*(2272+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2287_size_checked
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
              change rawFrame01Block2288.size=min 256 (657800-256*(2272+16))
              have he : min 256 (657800-256*(2272+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2288_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block2289.size=min 256 (657800-256*(2272+17))
              have he : min 256 (657800-256*(2272+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2289_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block2290.size=min 256 (657800-256*(2272+18))
              have he : min 256 (657800-256*(2272+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2290_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block2291.size=min 256 (657800-256*(2272+19))
              have he : min 256 (657800-256*(2272+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2291_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block2292.size=min 256 (657800-256*(2272+20))
              have he : min 256 (657800-256*(2272+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2292_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block2293.size=min 256 (657800-256*(2272+21))
              have he : min 256 (657800-256*(2272+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2293_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block2294.size=min 256 (657800-256*(2272+22))
              have he : min 256 (657800-256*(2272+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2294_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block2295.size=min 256 (657800-256*(2272+23))
              have he : min 256 (657800-256*(2272+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2295_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block2296.size=min 256 (657800-256*(2272+24))
              have he : min 256 (657800-256*(2272+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2296_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block2297.size=min 256 (657800-256*(2272+25))
              have he : min 256 (657800-256*(2272+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2297_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block2298.size=min 256 (657800-256*(2272+26))
              have he : min 256 (657800-256*(2272+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2298_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block2299.size=min 256 (657800-256*(2272+27))
              have he : min 256 (657800-256*(2272+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2299_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block2300.size=min 256 (657800-256*(2272+28))
              have he : min 256 (657800-256*(2272+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2300_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block2301.size=min 256 (657800-256*(2272+29))
              have he : min 256 (657800-256*(2272+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2301_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block2302.size=min 256 (657800-256*(2272+30))
              have he : min 256 (657800-256*(2272+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2302_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block2303.size=min 256 (657800-256*(2272+31))
              have he : min 256 (657800-256*(2272+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2303_size_checked
  ·
    have he : 657800≤256*(2272+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01071Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01071_boundary (b : Nat) (hb : b<32) (hpos : 0<2272+b) (hactive : 256*(2272+b)<657800) :
    ((if b=0 then rawPart01071Previous else rawPart01071Lookup (b-1))[255]!).singletonWord <
      ((rawPart01071Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block2271[255]!).singletonWord<(rawFrame01Block2272[0]!).singletonWord
            have hs : rawFrame01Block2271.size=256 := beq_iff_eq.mp rawFrame01Block2271_size_checked
            have hh := of_decide_eq_true rawFrame01Block2272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block2272[255]!).singletonWord<(rawFrame01Block2273[0]!).singletonWord
            have hs : rawFrame01Block2272.size=256 := beq_iff_eq.mp rawFrame01Block2272_size_checked
            have hh := of_decide_eq_true rawFrame01Block2273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block2273[255]!).singletonWord<(rawFrame01Block2274[0]!).singletonWord
            have hs : rawFrame01Block2273.size=256 := beq_iff_eq.mp rawFrame01Block2273_size_checked
            have hh := of_decide_eq_true rawFrame01Block2274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block2274[255]!).singletonWord<(rawFrame01Block2275[0]!).singletonWord
            have hs : rawFrame01Block2274.size=256 := beq_iff_eq.mp rawFrame01Block2274_size_checked
            have hh := of_decide_eq_true rawFrame01Block2275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block2275[255]!).singletonWord<(rawFrame01Block2276[0]!).singletonWord
            have hs : rawFrame01Block2275.size=256 := beq_iff_eq.mp rawFrame01Block2275_size_checked
            have hh := of_decide_eq_true rawFrame01Block2276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block2276[255]!).singletonWord<(rawFrame01Block2277[0]!).singletonWord
            have hs : rawFrame01Block2276.size=256 := beq_iff_eq.mp rawFrame01Block2276_size_checked
            have hh := of_decide_eq_true rawFrame01Block2277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block2277[255]!).singletonWord<(rawFrame01Block2278[0]!).singletonWord
            have hs : rawFrame01Block2277.size=256 := beq_iff_eq.mp rawFrame01Block2277_size_checked
            have hh := of_decide_eq_true rawFrame01Block2278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block2278[255]!).singletonWord<(rawFrame01Block2279[0]!).singletonWord
            have hs : rawFrame01Block2278.size=256 := beq_iff_eq.mp rawFrame01Block2278_size_checked
            have hh := of_decide_eq_true rawFrame01Block2279_boundary_checked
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
            change (rawFrame01Block2279[255]!).singletonWord<(rawFrame01Block2280[0]!).singletonWord
            have hs : rawFrame01Block2279.size=256 := beq_iff_eq.mp rawFrame01Block2279_size_checked
            have hh := of_decide_eq_true rawFrame01Block2280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block2280[255]!).singletonWord<(rawFrame01Block2281[0]!).singletonWord
            have hs : rawFrame01Block2280.size=256 := beq_iff_eq.mp rawFrame01Block2280_size_checked
            have hh := of_decide_eq_true rawFrame01Block2281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block2281[255]!).singletonWord<(rawFrame01Block2282[0]!).singletonWord
            have hs : rawFrame01Block2281.size=256 := beq_iff_eq.mp rawFrame01Block2281_size_checked
            have hh := of_decide_eq_true rawFrame01Block2282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block2282[255]!).singletonWord<(rawFrame01Block2283[0]!).singletonWord
            have hs : rawFrame01Block2282.size=256 := beq_iff_eq.mp rawFrame01Block2282_size_checked
            have hh := of_decide_eq_true rawFrame01Block2283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block2283[255]!).singletonWord<(rawFrame01Block2284[0]!).singletonWord
            have hs : rawFrame01Block2283.size=256 := beq_iff_eq.mp rawFrame01Block2283_size_checked
            have hh := of_decide_eq_true rawFrame01Block2284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block2284[255]!).singletonWord<(rawFrame01Block2285[0]!).singletonWord
            have hs : rawFrame01Block2284.size=256 := beq_iff_eq.mp rawFrame01Block2284_size_checked
            have hh := of_decide_eq_true rawFrame01Block2285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block2285[255]!).singletonWord<(rawFrame01Block2286[0]!).singletonWord
            have hs : rawFrame01Block2285.size=256 := beq_iff_eq.mp rawFrame01Block2285_size_checked
            have hh := of_decide_eq_true rawFrame01Block2286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block2286[255]!).singletonWord<(rawFrame01Block2287[0]!).singletonWord
            have hs : rawFrame01Block2286.size=256 := beq_iff_eq.mp rawFrame01Block2286_size_checked
            have hh := of_decide_eq_true rawFrame01Block2287_boundary_checked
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
            change (rawFrame01Block2287[255]!).singletonWord<(rawFrame01Block2288[0]!).singletonWord
            have hs : rawFrame01Block2287.size=256 := beq_iff_eq.mp rawFrame01Block2287_size_checked
            have hh := of_decide_eq_true rawFrame01Block2288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block2288[255]!).singletonWord<(rawFrame01Block2289[0]!).singletonWord
            have hs : rawFrame01Block2288.size=256 := beq_iff_eq.mp rawFrame01Block2288_size_checked
            have hh := of_decide_eq_true rawFrame01Block2289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block2289[255]!).singletonWord<(rawFrame01Block2290[0]!).singletonWord
            have hs : rawFrame01Block2289.size=256 := beq_iff_eq.mp rawFrame01Block2289_size_checked
            have hh := of_decide_eq_true rawFrame01Block2290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block2290[255]!).singletonWord<(rawFrame01Block2291[0]!).singletonWord
            have hs : rawFrame01Block2290.size=256 := beq_iff_eq.mp rawFrame01Block2290_size_checked
            have hh := of_decide_eq_true rawFrame01Block2291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block2291[255]!).singletonWord<(rawFrame01Block2292[0]!).singletonWord
            have hs : rawFrame01Block2291.size=256 := beq_iff_eq.mp rawFrame01Block2291_size_checked
            have hh := of_decide_eq_true rawFrame01Block2292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block2292[255]!).singletonWord<(rawFrame01Block2293[0]!).singletonWord
            have hs : rawFrame01Block2292.size=256 := beq_iff_eq.mp rawFrame01Block2292_size_checked
            have hh := of_decide_eq_true rawFrame01Block2293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block2293[255]!).singletonWord<(rawFrame01Block2294[0]!).singletonWord
            have hs : rawFrame01Block2293.size=256 := beq_iff_eq.mp rawFrame01Block2293_size_checked
            have hh := of_decide_eq_true rawFrame01Block2294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block2294[255]!).singletonWord<(rawFrame01Block2295[0]!).singletonWord
            have hs : rawFrame01Block2294.size=256 := beq_iff_eq.mp rawFrame01Block2294_size_checked
            have hh := of_decide_eq_true rawFrame01Block2295_boundary_checked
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
            change (rawFrame01Block2295[255]!).singletonWord<(rawFrame01Block2296[0]!).singletonWord
            have hs : rawFrame01Block2295.size=256 := beq_iff_eq.mp rawFrame01Block2295_size_checked
            have hh := of_decide_eq_true rawFrame01Block2296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block2296[255]!).singletonWord<(rawFrame01Block2297[0]!).singletonWord
            have hs : rawFrame01Block2296.size=256 := beq_iff_eq.mp rawFrame01Block2296_size_checked
            have hh := of_decide_eq_true rawFrame01Block2297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block2297[255]!).singletonWord<(rawFrame01Block2298[0]!).singletonWord
            have hs : rawFrame01Block2297.size=256 := beq_iff_eq.mp rawFrame01Block2297_size_checked
            have hh := of_decide_eq_true rawFrame01Block2298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block2298[255]!).singletonWord<(rawFrame01Block2299[0]!).singletonWord
            have hs : rawFrame01Block2298.size=256 := beq_iff_eq.mp rawFrame01Block2298_size_checked
            have hh := of_decide_eq_true rawFrame01Block2299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block2299[255]!).singletonWord<(rawFrame01Block2300[0]!).singletonWord
            have hs : rawFrame01Block2299.size=256 := beq_iff_eq.mp rawFrame01Block2299_size_checked
            have hh := of_decide_eq_true rawFrame01Block2300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block2300[255]!).singletonWord<(rawFrame01Block2301[0]!).singletonWord
            have hs : rawFrame01Block2300.size=256 := beq_iff_eq.mp rawFrame01Block2300_size_checked
            have hh := of_decide_eq_true rawFrame01Block2301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block2301[255]!).singletonWord<(rawFrame01Block2302[0]!).singletonWord
            have hs : rawFrame01Block2301.size=256 := beq_iff_eq.mp rawFrame01Block2301_size_checked
            have hh := of_decide_eq_true rawFrame01Block2302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block2302[255]!).singletonWord<(rawFrame01Block2303[0]!).singletonWord
            have hs : rawFrame01Block2302.size=256 := beq_iff_eq.mp rawFrame01Block2302_size_checked
            have hh := of_decide_eq_true rawFrame01Block2303_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01071_checked
#print axioms RawPart01071_size
#print axioms RawPart01071_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01072Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part072Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part071Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01072_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01072Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2304=true
              exact rawFrame01Block2304_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2305=true
              exact rawFrame01Block2305_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2306=true
              exact rawFrame01Block2306_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2307=true
              exact rawFrame01Block2307_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2308=true
              exact rawFrame01Block2308_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2309=true
              exact rawFrame01Block2309_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2310=true
              exact rawFrame01Block2310_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2311=true
              exact rawFrame01Block2311_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2312=true
              exact rawFrame01Block2312_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2313=true
              exact rawFrame01Block2313_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2314=true
              exact rawFrame01Block2314_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2315=true
              exact rawFrame01Block2315_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2316=true
              exact rawFrame01Block2316_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2317=true
              exact rawFrame01Block2317_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2318=true
              exact rawFrame01Block2318_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2319=true
              exact rawFrame01Block2319_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2320=true
              exact rawFrame01Block2320_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2321=true
              exact rawFrame01Block2321_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2322=true
              exact rawFrame01Block2322_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2323=true
              exact rawFrame01Block2323_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2324=true
              exact rawFrame01Block2324_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2325=true
              exact rawFrame01Block2325_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2326=true
              exact rawFrame01Block2326_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2327=true
              exact rawFrame01Block2327_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2328=true
              exact rawFrame01Block2328_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2329=true
              exact rawFrame01Block2329_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2330=true
              exact rawFrame01Block2330_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2331=true
              exact rawFrame01Block2331_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2332=true
              exact rawFrame01Block2332_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2333=true
              exact rawFrame01Block2333_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2334=true
              exact rawFrame01Block2334_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2335=true
              exact rawFrame01Block2335_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01072Lookup b)=true
    rw [show rawPart01072Lookup b=#[] by simp only [rawPart01072Lookup,if_neg hc]]
    rfl

theorem RawPart01072_size (b : Nat) (hb : b<32) : (rawPart01072Lookup b).size=min 256 (657800-256*(2304+b)) := by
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
              change rawFrame01Block2304.size=min 256 (657800-256*(2304+0))
              have he : min 256 (657800-256*(2304+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2304_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block2305.size=min 256 (657800-256*(2304+1))
              have he : min 256 (657800-256*(2304+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2305_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block2306.size=min 256 (657800-256*(2304+2))
              have he : min 256 (657800-256*(2304+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2306_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block2307.size=min 256 (657800-256*(2304+3))
              have he : min 256 (657800-256*(2304+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2307_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block2308.size=min 256 (657800-256*(2304+4))
              have he : min 256 (657800-256*(2304+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2308_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block2309.size=min 256 (657800-256*(2304+5))
              have he : min 256 (657800-256*(2304+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2309_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block2310.size=min 256 (657800-256*(2304+6))
              have he : min 256 (657800-256*(2304+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2310_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block2311.size=min 256 (657800-256*(2304+7))
              have he : min 256 (657800-256*(2304+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2311_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block2312.size=min 256 (657800-256*(2304+8))
              have he : min 256 (657800-256*(2304+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2312_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block2313.size=min 256 (657800-256*(2304+9))
              have he : min 256 (657800-256*(2304+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2313_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block2314.size=min 256 (657800-256*(2304+10))
              have he : min 256 (657800-256*(2304+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2314_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block2315.size=min 256 (657800-256*(2304+11))
              have he : min 256 (657800-256*(2304+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2315_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block2316.size=min 256 (657800-256*(2304+12))
              have he : min 256 (657800-256*(2304+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2316_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block2317.size=min 256 (657800-256*(2304+13))
              have he : min 256 (657800-256*(2304+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2317_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block2318.size=min 256 (657800-256*(2304+14))
              have he : min 256 (657800-256*(2304+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2318_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block2319.size=min 256 (657800-256*(2304+15))
              have he : min 256 (657800-256*(2304+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2319_size_checked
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
              change rawFrame01Block2320.size=min 256 (657800-256*(2304+16))
              have he : min 256 (657800-256*(2304+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2320_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block2321.size=min 256 (657800-256*(2304+17))
              have he : min 256 (657800-256*(2304+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2321_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block2322.size=min 256 (657800-256*(2304+18))
              have he : min 256 (657800-256*(2304+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2322_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block2323.size=min 256 (657800-256*(2304+19))
              have he : min 256 (657800-256*(2304+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2323_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block2324.size=min 256 (657800-256*(2304+20))
              have he : min 256 (657800-256*(2304+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2324_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block2325.size=min 256 (657800-256*(2304+21))
              have he : min 256 (657800-256*(2304+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2325_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block2326.size=min 256 (657800-256*(2304+22))
              have he : min 256 (657800-256*(2304+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2326_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block2327.size=min 256 (657800-256*(2304+23))
              have he : min 256 (657800-256*(2304+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2327_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block2328.size=min 256 (657800-256*(2304+24))
              have he : min 256 (657800-256*(2304+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2328_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block2329.size=min 256 (657800-256*(2304+25))
              have he : min 256 (657800-256*(2304+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2329_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block2330.size=min 256 (657800-256*(2304+26))
              have he : min 256 (657800-256*(2304+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2330_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block2331.size=min 256 (657800-256*(2304+27))
              have he : min 256 (657800-256*(2304+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2331_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block2332.size=min 256 (657800-256*(2304+28))
              have he : min 256 (657800-256*(2304+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2332_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block2333.size=min 256 (657800-256*(2304+29))
              have he : min 256 (657800-256*(2304+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2333_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block2334.size=min 256 (657800-256*(2304+30))
              have he : min 256 (657800-256*(2304+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2334_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block2335.size=min 256 (657800-256*(2304+31))
              have he : min 256 (657800-256*(2304+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2335_size_checked
  ·
    have he : 657800≤256*(2304+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01072Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01072_boundary (b : Nat) (hb : b<32) (hpos : 0<2304+b) (hactive : 256*(2304+b)<657800) :
    ((if b=0 then rawPart01072Previous else rawPart01072Lookup (b-1))[255]!).singletonWord <
      ((rawPart01072Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block2303[255]!).singletonWord<(rawFrame01Block2304[0]!).singletonWord
            have hs : rawFrame01Block2303.size=256 := beq_iff_eq.mp rawFrame01Block2303_size_checked
            have hh := of_decide_eq_true rawFrame01Block2304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block2304[255]!).singletonWord<(rawFrame01Block2305[0]!).singletonWord
            have hs : rawFrame01Block2304.size=256 := beq_iff_eq.mp rawFrame01Block2304_size_checked
            have hh := of_decide_eq_true rawFrame01Block2305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block2305[255]!).singletonWord<(rawFrame01Block2306[0]!).singletonWord
            have hs : rawFrame01Block2305.size=256 := beq_iff_eq.mp rawFrame01Block2305_size_checked
            have hh := of_decide_eq_true rawFrame01Block2306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block2306[255]!).singletonWord<(rawFrame01Block2307[0]!).singletonWord
            have hs : rawFrame01Block2306.size=256 := beq_iff_eq.mp rawFrame01Block2306_size_checked
            have hh := of_decide_eq_true rawFrame01Block2307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block2307[255]!).singletonWord<(rawFrame01Block2308[0]!).singletonWord
            have hs : rawFrame01Block2307.size=256 := beq_iff_eq.mp rawFrame01Block2307_size_checked
            have hh := of_decide_eq_true rawFrame01Block2308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block2308[255]!).singletonWord<(rawFrame01Block2309[0]!).singletonWord
            have hs : rawFrame01Block2308.size=256 := beq_iff_eq.mp rawFrame01Block2308_size_checked
            have hh := of_decide_eq_true rawFrame01Block2309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block2309[255]!).singletonWord<(rawFrame01Block2310[0]!).singletonWord
            have hs : rawFrame01Block2309.size=256 := beq_iff_eq.mp rawFrame01Block2309_size_checked
            have hh := of_decide_eq_true rawFrame01Block2310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block2310[255]!).singletonWord<(rawFrame01Block2311[0]!).singletonWord
            have hs : rawFrame01Block2310.size=256 := beq_iff_eq.mp rawFrame01Block2310_size_checked
            have hh := of_decide_eq_true rawFrame01Block2311_boundary_checked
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
            change (rawFrame01Block2311[255]!).singletonWord<(rawFrame01Block2312[0]!).singletonWord
            have hs : rawFrame01Block2311.size=256 := beq_iff_eq.mp rawFrame01Block2311_size_checked
            have hh := of_decide_eq_true rawFrame01Block2312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block2312[255]!).singletonWord<(rawFrame01Block2313[0]!).singletonWord
            have hs : rawFrame01Block2312.size=256 := beq_iff_eq.mp rawFrame01Block2312_size_checked
            have hh := of_decide_eq_true rawFrame01Block2313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block2313[255]!).singletonWord<(rawFrame01Block2314[0]!).singletonWord
            have hs : rawFrame01Block2313.size=256 := beq_iff_eq.mp rawFrame01Block2313_size_checked
            have hh := of_decide_eq_true rawFrame01Block2314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block2314[255]!).singletonWord<(rawFrame01Block2315[0]!).singletonWord
            have hs : rawFrame01Block2314.size=256 := beq_iff_eq.mp rawFrame01Block2314_size_checked
            have hh := of_decide_eq_true rawFrame01Block2315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block2315[255]!).singletonWord<(rawFrame01Block2316[0]!).singletonWord
            have hs : rawFrame01Block2315.size=256 := beq_iff_eq.mp rawFrame01Block2315_size_checked
            have hh := of_decide_eq_true rawFrame01Block2316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block2316[255]!).singletonWord<(rawFrame01Block2317[0]!).singletonWord
            have hs : rawFrame01Block2316.size=256 := beq_iff_eq.mp rawFrame01Block2316_size_checked
            have hh := of_decide_eq_true rawFrame01Block2317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block2317[255]!).singletonWord<(rawFrame01Block2318[0]!).singletonWord
            have hs : rawFrame01Block2317.size=256 := beq_iff_eq.mp rawFrame01Block2317_size_checked
            have hh := of_decide_eq_true rawFrame01Block2318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block2318[255]!).singletonWord<(rawFrame01Block2319[0]!).singletonWord
            have hs : rawFrame01Block2318.size=256 := beq_iff_eq.mp rawFrame01Block2318_size_checked
            have hh := of_decide_eq_true rawFrame01Block2319_boundary_checked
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
            change (rawFrame01Block2319[255]!).singletonWord<(rawFrame01Block2320[0]!).singletonWord
            have hs : rawFrame01Block2319.size=256 := beq_iff_eq.mp rawFrame01Block2319_size_checked
            have hh := of_decide_eq_true rawFrame01Block2320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block2320[255]!).singletonWord<(rawFrame01Block2321[0]!).singletonWord
            have hs : rawFrame01Block2320.size=256 := beq_iff_eq.mp rawFrame01Block2320_size_checked
            have hh := of_decide_eq_true rawFrame01Block2321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block2321[255]!).singletonWord<(rawFrame01Block2322[0]!).singletonWord
            have hs : rawFrame01Block2321.size=256 := beq_iff_eq.mp rawFrame01Block2321_size_checked
            have hh := of_decide_eq_true rawFrame01Block2322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block2322[255]!).singletonWord<(rawFrame01Block2323[0]!).singletonWord
            have hs : rawFrame01Block2322.size=256 := beq_iff_eq.mp rawFrame01Block2322_size_checked
            have hh := of_decide_eq_true rawFrame01Block2323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block2323[255]!).singletonWord<(rawFrame01Block2324[0]!).singletonWord
            have hs : rawFrame01Block2323.size=256 := beq_iff_eq.mp rawFrame01Block2323_size_checked
            have hh := of_decide_eq_true rawFrame01Block2324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block2324[255]!).singletonWord<(rawFrame01Block2325[0]!).singletonWord
            have hs : rawFrame01Block2324.size=256 := beq_iff_eq.mp rawFrame01Block2324_size_checked
            have hh := of_decide_eq_true rawFrame01Block2325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block2325[255]!).singletonWord<(rawFrame01Block2326[0]!).singletonWord
            have hs : rawFrame01Block2325.size=256 := beq_iff_eq.mp rawFrame01Block2325_size_checked
            have hh := of_decide_eq_true rawFrame01Block2326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block2326[255]!).singletonWord<(rawFrame01Block2327[0]!).singletonWord
            have hs : rawFrame01Block2326.size=256 := beq_iff_eq.mp rawFrame01Block2326_size_checked
            have hh := of_decide_eq_true rawFrame01Block2327_boundary_checked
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
            change (rawFrame01Block2327[255]!).singletonWord<(rawFrame01Block2328[0]!).singletonWord
            have hs : rawFrame01Block2327.size=256 := beq_iff_eq.mp rawFrame01Block2327_size_checked
            have hh := of_decide_eq_true rawFrame01Block2328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block2328[255]!).singletonWord<(rawFrame01Block2329[0]!).singletonWord
            have hs : rawFrame01Block2328.size=256 := beq_iff_eq.mp rawFrame01Block2328_size_checked
            have hh := of_decide_eq_true rawFrame01Block2329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block2329[255]!).singletonWord<(rawFrame01Block2330[0]!).singletonWord
            have hs : rawFrame01Block2329.size=256 := beq_iff_eq.mp rawFrame01Block2329_size_checked
            have hh := of_decide_eq_true rawFrame01Block2330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block2330[255]!).singletonWord<(rawFrame01Block2331[0]!).singletonWord
            have hs : rawFrame01Block2330.size=256 := beq_iff_eq.mp rawFrame01Block2330_size_checked
            have hh := of_decide_eq_true rawFrame01Block2331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block2331[255]!).singletonWord<(rawFrame01Block2332[0]!).singletonWord
            have hs : rawFrame01Block2331.size=256 := beq_iff_eq.mp rawFrame01Block2331_size_checked
            have hh := of_decide_eq_true rawFrame01Block2332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block2332[255]!).singletonWord<(rawFrame01Block2333[0]!).singletonWord
            have hs : rawFrame01Block2332.size=256 := beq_iff_eq.mp rawFrame01Block2332_size_checked
            have hh := of_decide_eq_true rawFrame01Block2333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block2333[255]!).singletonWord<(rawFrame01Block2334[0]!).singletonWord
            have hs : rawFrame01Block2333.size=256 := beq_iff_eq.mp rawFrame01Block2333_size_checked
            have hh := of_decide_eq_true rawFrame01Block2334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block2334[255]!).singletonWord<(rawFrame01Block2335[0]!).singletonWord
            have hs : rawFrame01Block2334.size=256 := beq_iff_eq.mp rawFrame01Block2334_size_checked
            have hh := of_decide_eq_true rawFrame01Block2335_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01072_checked
#print axioms RawPart01072_size
#print axioms RawPart01072_boundary

end TanukiP62.RawSyndromeCover.CertificateData

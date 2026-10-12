import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00073Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part073Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part072Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00073_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00073Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2336=true
              exact rawFrame00Block2336_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2337=true
              exact rawFrame00Block2337_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2338=true
              exact rawFrame00Block2338_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2339=true
              exact rawFrame00Block2339_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2340=true
              exact rawFrame00Block2340_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2341=true
              exact rawFrame00Block2341_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2342=true
              exact rawFrame00Block2342_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2343=true
              exact rawFrame00Block2343_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2344=true
              exact rawFrame00Block2344_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2345=true
              exact rawFrame00Block2345_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2346=true
              exact rawFrame00Block2346_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2347=true
              exact rawFrame00Block2347_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2348=true
              exact rawFrame00Block2348_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2349=true
              exact rawFrame00Block2349_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2350=true
              exact rawFrame00Block2350_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2351=true
              exact rawFrame00Block2351_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2352=true
              exact rawFrame00Block2352_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2353=true
              exact rawFrame00Block2353_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2354=true
              exact rawFrame00Block2354_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2355=true
              exact rawFrame00Block2355_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2356=true
              exact rawFrame00Block2356_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2357=true
              exact rawFrame00Block2357_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2358=true
              exact rawFrame00Block2358_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2359=true
              exact rawFrame00Block2359_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2360=true
              exact rawFrame00Block2360_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2361=true
              exact rawFrame00Block2361_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2362=true
              exact rawFrame00Block2362_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2363=true
              exact rawFrame00Block2363_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2364=true
              exact rawFrame00Block2364_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2365=true
              exact rawFrame00Block2365_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2366=true
              exact rawFrame00Block2366_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2367=true
              exact rawFrame00Block2367_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00073Lookup b)=true
    rw [show rawPart00073Lookup b=#[] by simp only [rawPart00073Lookup,if_neg hc]]
    rfl

theorem RawPart00073_size (b : Nat) (hb : b<32) : (rawPart00073Lookup b).size=min 256 (1562275-256*(2336+b)) := by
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
              change rawFrame00Block2336.size=min 256 (1562275-256*(2336+0))
              have he : min 256 (1562275-256*(2336+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2336_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2337.size=min 256 (1562275-256*(2336+1))
              have he : min 256 (1562275-256*(2336+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2337_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2338.size=min 256 (1562275-256*(2336+2))
              have he : min 256 (1562275-256*(2336+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2338_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2339.size=min 256 (1562275-256*(2336+3))
              have he : min 256 (1562275-256*(2336+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2339_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2340.size=min 256 (1562275-256*(2336+4))
              have he : min 256 (1562275-256*(2336+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2340_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2341.size=min 256 (1562275-256*(2336+5))
              have he : min 256 (1562275-256*(2336+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2341_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2342.size=min 256 (1562275-256*(2336+6))
              have he : min 256 (1562275-256*(2336+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2342_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2343.size=min 256 (1562275-256*(2336+7))
              have he : min 256 (1562275-256*(2336+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2343_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2344.size=min 256 (1562275-256*(2336+8))
              have he : min 256 (1562275-256*(2336+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2344_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2345.size=min 256 (1562275-256*(2336+9))
              have he : min 256 (1562275-256*(2336+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2345_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2346.size=min 256 (1562275-256*(2336+10))
              have he : min 256 (1562275-256*(2336+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2346_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2347.size=min 256 (1562275-256*(2336+11))
              have he : min 256 (1562275-256*(2336+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2347_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2348.size=min 256 (1562275-256*(2336+12))
              have he : min 256 (1562275-256*(2336+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2348_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2349.size=min 256 (1562275-256*(2336+13))
              have he : min 256 (1562275-256*(2336+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2349_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2350.size=min 256 (1562275-256*(2336+14))
              have he : min 256 (1562275-256*(2336+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2350_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2351.size=min 256 (1562275-256*(2336+15))
              have he : min 256 (1562275-256*(2336+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2351_size_checked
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
              change rawFrame00Block2352.size=min 256 (1562275-256*(2336+16))
              have he : min 256 (1562275-256*(2336+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2352_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2353.size=min 256 (1562275-256*(2336+17))
              have he : min 256 (1562275-256*(2336+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2353_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2354.size=min 256 (1562275-256*(2336+18))
              have he : min 256 (1562275-256*(2336+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2354_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2355.size=min 256 (1562275-256*(2336+19))
              have he : min 256 (1562275-256*(2336+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2355_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2356.size=min 256 (1562275-256*(2336+20))
              have he : min 256 (1562275-256*(2336+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2356_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2357.size=min 256 (1562275-256*(2336+21))
              have he : min 256 (1562275-256*(2336+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2357_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2358.size=min 256 (1562275-256*(2336+22))
              have he : min 256 (1562275-256*(2336+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2358_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2359.size=min 256 (1562275-256*(2336+23))
              have he : min 256 (1562275-256*(2336+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2359_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2360.size=min 256 (1562275-256*(2336+24))
              have he : min 256 (1562275-256*(2336+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2360_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2361.size=min 256 (1562275-256*(2336+25))
              have he : min 256 (1562275-256*(2336+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2361_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2362.size=min 256 (1562275-256*(2336+26))
              have he : min 256 (1562275-256*(2336+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2362_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2363.size=min 256 (1562275-256*(2336+27))
              have he : min 256 (1562275-256*(2336+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2363_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2364.size=min 256 (1562275-256*(2336+28))
              have he : min 256 (1562275-256*(2336+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2364_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2365.size=min 256 (1562275-256*(2336+29))
              have he : min 256 (1562275-256*(2336+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2365_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2366.size=min 256 (1562275-256*(2336+30))
              have he : min 256 (1562275-256*(2336+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2366_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2367.size=min 256 (1562275-256*(2336+31))
              have he : min 256 (1562275-256*(2336+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2367_size_checked
  ·
    have he : 1562275≤256*(2336+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00073Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00073_boundary (b : Nat) (hb : b<32) (hpos : 0<2336+b) (hactive : 256*(2336+b)<1562275) :
    ((if b=0 then rawPart00073Previous else rawPart00073Lookup (b-1))[255]!).singletonWord <
      ((rawPart00073Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2335[255]!).singletonWord<(rawFrame00Block2336[0]!).singletonWord
            have hs : rawFrame00Block2335.size=256 := beq_iff_eq.mp rawFrame00Block2335_size_checked
            have hh := of_decide_eq_true rawFrame00Block2336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2336[255]!).singletonWord<(rawFrame00Block2337[0]!).singletonWord
            have hs : rawFrame00Block2336.size=256 := beq_iff_eq.mp rawFrame00Block2336_size_checked
            have hh := of_decide_eq_true rawFrame00Block2337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2337[255]!).singletonWord<(rawFrame00Block2338[0]!).singletonWord
            have hs : rawFrame00Block2337.size=256 := beq_iff_eq.mp rawFrame00Block2337_size_checked
            have hh := of_decide_eq_true rawFrame00Block2338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2338[255]!).singletonWord<(rawFrame00Block2339[0]!).singletonWord
            have hs : rawFrame00Block2338.size=256 := beq_iff_eq.mp rawFrame00Block2338_size_checked
            have hh := of_decide_eq_true rawFrame00Block2339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2339[255]!).singletonWord<(rawFrame00Block2340[0]!).singletonWord
            have hs : rawFrame00Block2339.size=256 := beq_iff_eq.mp rawFrame00Block2339_size_checked
            have hh := of_decide_eq_true rawFrame00Block2340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2340[255]!).singletonWord<(rawFrame00Block2341[0]!).singletonWord
            have hs : rawFrame00Block2340.size=256 := beq_iff_eq.mp rawFrame00Block2340_size_checked
            have hh := of_decide_eq_true rawFrame00Block2341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2341[255]!).singletonWord<(rawFrame00Block2342[0]!).singletonWord
            have hs : rawFrame00Block2341.size=256 := beq_iff_eq.mp rawFrame00Block2341_size_checked
            have hh := of_decide_eq_true rawFrame00Block2342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2342[255]!).singletonWord<(rawFrame00Block2343[0]!).singletonWord
            have hs : rawFrame00Block2342.size=256 := beq_iff_eq.mp rawFrame00Block2342_size_checked
            have hh := of_decide_eq_true rawFrame00Block2343_boundary_checked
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
            change (rawFrame00Block2343[255]!).singletonWord<(rawFrame00Block2344[0]!).singletonWord
            have hs : rawFrame00Block2343.size=256 := beq_iff_eq.mp rawFrame00Block2343_size_checked
            have hh := of_decide_eq_true rawFrame00Block2344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2344[255]!).singletonWord<(rawFrame00Block2345[0]!).singletonWord
            have hs : rawFrame00Block2344.size=256 := beq_iff_eq.mp rawFrame00Block2344_size_checked
            have hh := of_decide_eq_true rawFrame00Block2345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2345[255]!).singletonWord<(rawFrame00Block2346[0]!).singletonWord
            have hs : rawFrame00Block2345.size=256 := beq_iff_eq.mp rawFrame00Block2345_size_checked
            have hh := of_decide_eq_true rawFrame00Block2346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2346[255]!).singletonWord<(rawFrame00Block2347[0]!).singletonWord
            have hs : rawFrame00Block2346.size=256 := beq_iff_eq.mp rawFrame00Block2346_size_checked
            have hh := of_decide_eq_true rawFrame00Block2347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2347[255]!).singletonWord<(rawFrame00Block2348[0]!).singletonWord
            have hs : rawFrame00Block2347.size=256 := beq_iff_eq.mp rawFrame00Block2347_size_checked
            have hh := of_decide_eq_true rawFrame00Block2348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2348[255]!).singletonWord<(rawFrame00Block2349[0]!).singletonWord
            have hs : rawFrame00Block2348.size=256 := beq_iff_eq.mp rawFrame00Block2348_size_checked
            have hh := of_decide_eq_true rawFrame00Block2349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2349[255]!).singletonWord<(rawFrame00Block2350[0]!).singletonWord
            have hs : rawFrame00Block2349.size=256 := beq_iff_eq.mp rawFrame00Block2349_size_checked
            have hh := of_decide_eq_true rawFrame00Block2350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2350[255]!).singletonWord<(rawFrame00Block2351[0]!).singletonWord
            have hs : rawFrame00Block2350.size=256 := beq_iff_eq.mp rawFrame00Block2350_size_checked
            have hh := of_decide_eq_true rawFrame00Block2351_boundary_checked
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
            change (rawFrame00Block2351[255]!).singletonWord<(rawFrame00Block2352[0]!).singletonWord
            have hs : rawFrame00Block2351.size=256 := beq_iff_eq.mp rawFrame00Block2351_size_checked
            have hh := of_decide_eq_true rawFrame00Block2352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2352[255]!).singletonWord<(rawFrame00Block2353[0]!).singletonWord
            have hs : rawFrame00Block2352.size=256 := beq_iff_eq.mp rawFrame00Block2352_size_checked
            have hh := of_decide_eq_true rawFrame00Block2353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2353[255]!).singletonWord<(rawFrame00Block2354[0]!).singletonWord
            have hs : rawFrame00Block2353.size=256 := beq_iff_eq.mp rawFrame00Block2353_size_checked
            have hh := of_decide_eq_true rawFrame00Block2354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2354[255]!).singletonWord<(rawFrame00Block2355[0]!).singletonWord
            have hs : rawFrame00Block2354.size=256 := beq_iff_eq.mp rawFrame00Block2354_size_checked
            have hh := of_decide_eq_true rawFrame00Block2355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2355[255]!).singletonWord<(rawFrame00Block2356[0]!).singletonWord
            have hs : rawFrame00Block2355.size=256 := beq_iff_eq.mp rawFrame00Block2355_size_checked
            have hh := of_decide_eq_true rawFrame00Block2356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2356[255]!).singletonWord<(rawFrame00Block2357[0]!).singletonWord
            have hs : rawFrame00Block2356.size=256 := beq_iff_eq.mp rawFrame00Block2356_size_checked
            have hh := of_decide_eq_true rawFrame00Block2357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2357[255]!).singletonWord<(rawFrame00Block2358[0]!).singletonWord
            have hs : rawFrame00Block2357.size=256 := beq_iff_eq.mp rawFrame00Block2357_size_checked
            have hh := of_decide_eq_true rawFrame00Block2358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2358[255]!).singletonWord<(rawFrame00Block2359[0]!).singletonWord
            have hs : rawFrame00Block2358.size=256 := beq_iff_eq.mp rawFrame00Block2358_size_checked
            have hh := of_decide_eq_true rawFrame00Block2359_boundary_checked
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
            change (rawFrame00Block2359[255]!).singletonWord<(rawFrame00Block2360[0]!).singletonWord
            have hs : rawFrame00Block2359.size=256 := beq_iff_eq.mp rawFrame00Block2359_size_checked
            have hh := of_decide_eq_true rawFrame00Block2360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2360[255]!).singletonWord<(rawFrame00Block2361[0]!).singletonWord
            have hs : rawFrame00Block2360.size=256 := beq_iff_eq.mp rawFrame00Block2360_size_checked
            have hh := of_decide_eq_true rawFrame00Block2361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2361[255]!).singletonWord<(rawFrame00Block2362[0]!).singletonWord
            have hs : rawFrame00Block2361.size=256 := beq_iff_eq.mp rawFrame00Block2361_size_checked
            have hh := of_decide_eq_true rawFrame00Block2362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2362[255]!).singletonWord<(rawFrame00Block2363[0]!).singletonWord
            have hs : rawFrame00Block2362.size=256 := beq_iff_eq.mp rawFrame00Block2362_size_checked
            have hh := of_decide_eq_true rawFrame00Block2363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2363[255]!).singletonWord<(rawFrame00Block2364[0]!).singletonWord
            have hs : rawFrame00Block2363.size=256 := beq_iff_eq.mp rawFrame00Block2363_size_checked
            have hh := of_decide_eq_true rawFrame00Block2364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2364[255]!).singletonWord<(rawFrame00Block2365[0]!).singletonWord
            have hs : rawFrame00Block2364.size=256 := beq_iff_eq.mp rawFrame00Block2364_size_checked
            have hh := of_decide_eq_true rawFrame00Block2365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2365[255]!).singletonWord<(rawFrame00Block2366[0]!).singletonWord
            have hs : rawFrame00Block2365.size=256 := beq_iff_eq.mp rawFrame00Block2365_size_checked
            have hh := of_decide_eq_true rawFrame00Block2366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2366[255]!).singletonWord<(rawFrame00Block2367[0]!).singletonWord
            have hs : rawFrame00Block2366.size=256 := beq_iff_eq.mp rawFrame00Block2366_size_checked
            have hh := of_decide_eq_true rawFrame00Block2367_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00073_checked
#print axioms RawPart00073_size
#print axioms RawPart00073_boundary

end TanukiP62.RawSyndromeCover.CertificateData

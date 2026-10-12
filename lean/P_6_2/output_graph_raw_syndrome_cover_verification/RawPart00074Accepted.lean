import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00074Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part074Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part073Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00074_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00074Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2368=true
              exact rawFrame00Block2368_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2369=true
              exact rawFrame00Block2369_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2370=true
              exact rawFrame00Block2370_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2371=true
              exact rawFrame00Block2371_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2372=true
              exact rawFrame00Block2372_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2373=true
              exact rawFrame00Block2373_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2374=true
              exact rawFrame00Block2374_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2375=true
              exact rawFrame00Block2375_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2376=true
              exact rawFrame00Block2376_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2377=true
              exact rawFrame00Block2377_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2378=true
              exact rawFrame00Block2378_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2379=true
              exact rawFrame00Block2379_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2380=true
              exact rawFrame00Block2380_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2381=true
              exact rawFrame00Block2381_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2382=true
              exact rawFrame00Block2382_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2383=true
              exact rawFrame00Block2383_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2384=true
              exact rawFrame00Block2384_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2385=true
              exact rawFrame00Block2385_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2386=true
              exact rawFrame00Block2386_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2387=true
              exact rawFrame00Block2387_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2388=true
              exact rawFrame00Block2388_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2389=true
              exact rawFrame00Block2389_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2390=true
              exact rawFrame00Block2390_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2391=true
              exact rawFrame00Block2391_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2392=true
              exact rawFrame00Block2392_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2393=true
              exact rawFrame00Block2393_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2394=true
              exact rawFrame00Block2394_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2395=true
              exact rawFrame00Block2395_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2396=true
              exact rawFrame00Block2396_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2397=true
              exact rawFrame00Block2397_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2398=true
              exact rawFrame00Block2398_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2399=true
              exact rawFrame00Block2399_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00074Lookup b)=true
    rw [show rawPart00074Lookup b=#[] by simp only [rawPart00074Lookup,if_neg hc]]
    rfl

theorem RawPart00074_size (b : Nat) (hb : b<32) : (rawPart00074Lookup b).size=min 256 (1562275-256*(2368+b)) := by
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
              change rawFrame00Block2368.size=min 256 (1562275-256*(2368+0))
              have he : min 256 (1562275-256*(2368+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2368_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2369.size=min 256 (1562275-256*(2368+1))
              have he : min 256 (1562275-256*(2368+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2369_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2370.size=min 256 (1562275-256*(2368+2))
              have he : min 256 (1562275-256*(2368+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2370_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2371.size=min 256 (1562275-256*(2368+3))
              have he : min 256 (1562275-256*(2368+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2371_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2372.size=min 256 (1562275-256*(2368+4))
              have he : min 256 (1562275-256*(2368+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2372_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2373.size=min 256 (1562275-256*(2368+5))
              have he : min 256 (1562275-256*(2368+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2373_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2374.size=min 256 (1562275-256*(2368+6))
              have he : min 256 (1562275-256*(2368+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2374_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2375.size=min 256 (1562275-256*(2368+7))
              have he : min 256 (1562275-256*(2368+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2375_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2376.size=min 256 (1562275-256*(2368+8))
              have he : min 256 (1562275-256*(2368+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2376_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2377.size=min 256 (1562275-256*(2368+9))
              have he : min 256 (1562275-256*(2368+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2377_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2378.size=min 256 (1562275-256*(2368+10))
              have he : min 256 (1562275-256*(2368+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2378_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2379.size=min 256 (1562275-256*(2368+11))
              have he : min 256 (1562275-256*(2368+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2379_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2380.size=min 256 (1562275-256*(2368+12))
              have he : min 256 (1562275-256*(2368+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2380_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2381.size=min 256 (1562275-256*(2368+13))
              have he : min 256 (1562275-256*(2368+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2381_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2382.size=min 256 (1562275-256*(2368+14))
              have he : min 256 (1562275-256*(2368+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2382_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2383.size=min 256 (1562275-256*(2368+15))
              have he : min 256 (1562275-256*(2368+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2383_size_checked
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
              change rawFrame00Block2384.size=min 256 (1562275-256*(2368+16))
              have he : min 256 (1562275-256*(2368+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2384_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2385.size=min 256 (1562275-256*(2368+17))
              have he : min 256 (1562275-256*(2368+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2385_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2386.size=min 256 (1562275-256*(2368+18))
              have he : min 256 (1562275-256*(2368+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2386_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2387.size=min 256 (1562275-256*(2368+19))
              have he : min 256 (1562275-256*(2368+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2387_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2388.size=min 256 (1562275-256*(2368+20))
              have he : min 256 (1562275-256*(2368+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2388_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2389.size=min 256 (1562275-256*(2368+21))
              have he : min 256 (1562275-256*(2368+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2389_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2390.size=min 256 (1562275-256*(2368+22))
              have he : min 256 (1562275-256*(2368+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2390_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2391.size=min 256 (1562275-256*(2368+23))
              have he : min 256 (1562275-256*(2368+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2391_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2392.size=min 256 (1562275-256*(2368+24))
              have he : min 256 (1562275-256*(2368+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2392_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2393.size=min 256 (1562275-256*(2368+25))
              have he : min 256 (1562275-256*(2368+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2393_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2394.size=min 256 (1562275-256*(2368+26))
              have he : min 256 (1562275-256*(2368+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2394_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2395.size=min 256 (1562275-256*(2368+27))
              have he : min 256 (1562275-256*(2368+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2395_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2396.size=min 256 (1562275-256*(2368+28))
              have he : min 256 (1562275-256*(2368+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2396_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2397.size=min 256 (1562275-256*(2368+29))
              have he : min 256 (1562275-256*(2368+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2397_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2398.size=min 256 (1562275-256*(2368+30))
              have he : min 256 (1562275-256*(2368+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2398_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2399.size=min 256 (1562275-256*(2368+31))
              have he : min 256 (1562275-256*(2368+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2399_size_checked
  ·
    have he : 1562275≤256*(2368+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00074Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00074_boundary (b : Nat) (hb : b<32) (hpos : 0<2368+b) (hactive : 256*(2368+b)<1562275) :
    ((if b=0 then rawPart00074Previous else rawPart00074Lookup (b-1))[255]!).singletonWord <
      ((rawPart00074Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2367[255]!).singletonWord<(rawFrame00Block2368[0]!).singletonWord
            have hs : rawFrame00Block2367.size=256 := beq_iff_eq.mp rawFrame00Block2367_size_checked
            have hh := of_decide_eq_true rawFrame00Block2368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2368[255]!).singletonWord<(rawFrame00Block2369[0]!).singletonWord
            have hs : rawFrame00Block2368.size=256 := beq_iff_eq.mp rawFrame00Block2368_size_checked
            have hh := of_decide_eq_true rawFrame00Block2369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2369[255]!).singletonWord<(rawFrame00Block2370[0]!).singletonWord
            have hs : rawFrame00Block2369.size=256 := beq_iff_eq.mp rawFrame00Block2369_size_checked
            have hh := of_decide_eq_true rawFrame00Block2370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2370[255]!).singletonWord<(rawFrame00Block2371[0]!).singletonWord
            have hs : rawFrame00Block2370.size=256 := beq_iff_eq.mp rawFrame00Block2370_size_checked
            have hh := of_decide_eq_true rawFrame00Block2371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2371[255]!).singletonWord<(rawFrame00Block2372[0]!).singletonWord
            have hs : rawFrame00Block2371.size=256 := beq_iff_eq.mp rawFrame00Block2371_size_checked
            have hh := of_decide_eq_true rawFrame00Block2372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2372[255]!).singletonWord<(rawFrame00Block2373[0]!).singletonWord
            have hs : rawFrame00Block2372.size=256 := beq_iff_eq.mp rawFrame00Block2372_size_checked
            have hh := of_decide_eq_true rawFrame00Block2373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2373[255]!).singletonWord<(rawFrame00Block2374[0]!).singletonWord
            have hs : rawFrame00Block2373.size=256 := beq_iff_eq.mp rawFrame00Block2373_size_checked
            have hh := of_decide_eq_true rawFrame00Block2374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2374[255]!).singletonWord<(rawFrame00Block2375[0]!).singletonWord
            have hs : rawFrame00Block2374.size=256 := beq_iff_eq.mp rawFrame00Block2374_size_checked
            have hh := of_decide_eq_true rawFrame00Block2375_boundary_checked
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
            change (rawFrame00Block2375[255]!).singletonWord<(rawFrame00Block2376[0]!).singletonWord
            have hs : rawFrame00Block2375.size=256 := beq_iff_eq.mp rawFrame00Block2375_size_checked
            have hh := of_decide_eq_true rawFrame00Block2376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2376[255]!).singletonWord<(rawFrame00Block2377[0]!).singletonWord
            have hs : rawFrame00Block2376.size=256 := beq_iff_eq.mp rawFrame00Block2376_size_checked
            have hh := of_decide_eq_true rawFrame00Block2377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2377[255]!).singletonWord<(rawFrame00Block2378[0]!).singletonWord
            have hs : rawFrame00Block2377.size=256 := beq_iff_eq.mp rawFrame00Block2377_size_checked
            have hh := of_decide_eq_true rawFrame00Block2378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2378[255]!).singletonWord<(rawFrame00Block2379[0]!).singletonWord
            have hs : rawFrame00Block2378.size=256 := beq_iff_eq.mp rawFrame00Block2378_size_checked
            have hh := of_decide_eq_true rawFrame00Block2379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2379[255]!).singletonWord<(rawFrame00Block2380[0]!).singletonWord
            have hs : rawFrame00Block2379.size=256 := beq_iff_eq.mp rawFrame00Block2379_size_checked
            have hh := of_decide_eq_true rawFrame00Block2380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2380[255]!).singletonWord<(rawFrame00Block2381[0]!).singletonWord
            have hs : rawFrame00Block2380.size=256 := beq_iff_eq.mp rawFrame00Block2380_size_checked
            have hh := of_decide_eq_true rawFrame00Block2381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2381[255]!).singletonWord<(rawFrame00Block2382[0]!).singletonWord
            have hs : rawFrame00Block2381.size=256 := beq_iff_eq.mp rawFrame00Block2381_size_checked
            have hh := of_decide_eq_true rawFrame00Block2382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2382[255]!).singletonWord<(rawFrame00Block2383[0]!).singletonWord
            have hs : rawFrame00Block2382.size=256 := beq_iff_eq.mp rawFrame00Block2382_size_checked
            have hh := of_decide_eq_true rawFrame00Block2383_boundary_checked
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
            change (rawFrame00Block2383[255]!).singletonWord<(rawFrame00Block2384[0]!).singletonWord
            have hs : rawFrame00Block2383.size=256 := beq_iff_eq.mp rawFrame00Block2383_size_checked
            have hh := of_decide_eq_true rawFrame00Block2384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2384[255]!).singletonWord<(rawFrame00Block2385[0]!).singletonWord
            have hs : rawFrame00Block2384.size=256 := beq_iff_eq.mp rawFrame00Block2384_size_checked
            have hh := of_decide_eq_true rawFrame00Block2385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2385[255]!).singletonWord<(rawFrame00Block2386[0]!).singletonWord
            have hs : rawFrame00Block2385.size=256 := beq_iff_eq.mp rawFrame00Block2385_size_checked
            have hh := of_decide_eq_true rawFrame00Block2386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2386[255]!).singletonWord<(rawFrame00Block2387[0]!).singletonWord
            have hs : rawFrame00Block2386.size=256 := beq_iff_eq.mp rawFrame00Block2386_size_checked
            have hh := of_decide_eq_true rawFrame00Block2387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2387[255]!).singletonWord<(rawFrame00Block2388[0]!).singletonWord
            have hs : rawFrame00Block2387.size=256 := beq_iff_eq.mp rawFrame00Block2387_size_checked
            have hh := of_decide_eq_true rawFrame00Block2388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2388[255]!).singletonWord<(rawFrame00Block2389[0]!).singletonWord
            have hs : rawFrame00Block2388.size=256 := beq_iff_eq.mp rawFrame00Block2388_size_checked
            have hh := of_decide_eq_true rawFrame00Block2389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2389[255]!).singletonWord<(rawFrame00Block2390[0]!).singletonWord
            have hs : rawFrame00Block2389.size=256 := beq_iff_eq.mp rawFrame00Block2389_size_checked
            have hh := of_decide_eq_true rawFrame00Block2390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2390[255]!).singletonWord<(rawFrame00Block2391[0]!).singletonWord
            have hs : rawFrame00Block2390.size=256 := beq_iff_eq.mp rawFrame00Block2390_size_checked
            have hh := of_decide_eq_true rawFrame00Block2391_boundary_checked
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
            change (rawFrame00Block2391[255]!).singletonWord<(rawFrame00Block2392[0]!).singletonWord
            have hs : rawFrame00Block2391.size=256 := beq_iff_eq.mp rawFrame00Block2391_size_checked
            have hh := of_decide_eq_true rawFrame00Block2392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2392[255]!).singletonWord<(rawFrame00Block2393[0]!).singletonWord
            have hs : rawFrame00Block2392.size=256 := beq_iff_eq.mp rawFrame00Block2392_size_checked
            have hh := of_decide_eq_true rawFrame00Block2393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2393[255]!).singletonWord<(rawFrame00Block2394[0]!).singletonWord
            have hs : rawFrame00Block2393.size=256 := beq_iff_eq.mp rawFrame00Block2393_size_checked
            have hh := of_decide_eq_true rawFrame00Block2394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2394[255]!).singletonWord<(rawFrame00Block2395[0]!).singletonWord
            have hs : rawFrame00Block2394.size=256 := beq_iff_eq.mp rawFrame00Block2394_size_checked
            have hh := of_decide_eq_true rawFrame00Block2395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2395[255]!).singletonWord<(rawFrame00Block2396[0]!).singletonWord
            have hs : rawFrame00Block2395.size=256 := beq_iff_eq.mp rawFrame00Block2395_size_checked
            have hh := of_decide_eq_true rawFrame00Block2396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2396[255]!).singletonWord<(rawFrame00Block2397[0]!).singletonWord
            have hs : rawFrame00Block2396.size=256 := beq_iff_eq.mp rawFrame00Block2396_size_checked
            have hh := of_decide_eq_true rawFrame00Block2397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2397[255]!).singletonWord<(rawFrame00Block2398[0]!).singletonWord
            have hs : rawFrame00Block2397.size=256 := beq_iff_eq.mp rawFrame00Block2397_size_checked
            have hh := of_decide_eq_true rawFrame00Block2398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2398[255]!).singletonWord<(rawFrame00Block2399[0]!).singletonWord
            have hs : rawFrame00Block2398.size=256 := beq_iff_eq.mp rawFrame00Block2398_size_checked
            have hh := of_decide_eq_true rawFrame00Block2399_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00074_checked
#print axioms RawPart00074_size
#print axioms RawPart00074_boundary

end TanukiP62.RawSyndromeCover.CertificateData

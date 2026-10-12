import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00078Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part078Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part077Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00078_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00078Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2496=true
              exact rawFrame00Block2496_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2497=true
              exact rawFrame00Block2497_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2498=true
              exact rawFrame00Block2498_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2499=true
              exact rawFrame00Block2499_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2500=true
              exact rawFrame00Block2500_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2501=true
              exact rawFrame00Block2501_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2502=true
              exact rawFrame00Block2502_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2503=true
              exact rawFrame00Block2503_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2504=true
              exact rawFrame00Block2504_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2505=true
              exact rawFrame00Block2505_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2506=true
              exact rawFrame00Block2506_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2507=true
              exact rawFrame00Block2507_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2508=true
              exact rawFrame00Block2508_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2509=true
              exact rawFrame00Block2509_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2510=true
              exact rawFrame00Block2510_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2511=true
              exact rawFrame00Block2511_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2512=true
              exact rawFrame00Block2512_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2513=true
              exact rawFrame00Block2513_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2514=true
              exact rawFrame00Block2514_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2515=true
              exact rawFrame00Block2515_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2516=true
              exact rawFrame00Block2516_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2517=true
              exact rawFrame00Block2517_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2518=true
              exact rawFrame00Block2518_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2519=true
              exact rawFrame00Block2519_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2520=true
              exact rawFrame00Block2520_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2521=true
              exact rawFrame00Block2521_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2522=true
              exact rawFrame00Block2522_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2523=true
              exact rawFrame00Block2523_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2524=true
              exact rawFrame00Block2524_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2525=true
              exact rawFrame00Block2525_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2526=true
              exact rawFrame00Block2526_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2527=true
              exact rawFrame00Block2527_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00078Lookup b)=true
    rw [show rawPart00078Lookup b=#[] by simp only [rawPart00078Lookup,if_neg hc]]
    rfl

theorem RawPart00078_size (b : Nat) (hb : b<32) : (rawPart00078Lookup b).size=min 256 (1562275-256*(2496+b)) := by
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
              change rawFrame00Block2496.size=min 256 (1562275-256*(2496+0))
              have he : min 256 (1562275-256*(2496+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2496_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2497.size=min 256 (1562275-256*(2496+1))
              have he : min 256 (1562275-256*(2496+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2497_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2498.size=min 256 (1562275-256*(2496+2))
              have he : min 256 (1562275-256*(2496+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2498_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2499.size=min 256 (1562275-256*(2496+3))
              have he : min 256 (1562275-256*(2496+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2499_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2500.size=min 256 (1562275-256*(2496+4))
              have he : min 256 (1562275-256*(2496+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2500_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2501.size=min 256 (1562275-256*(2496+5))
              have he : min 256 (1562275-256*(2496+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2501_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2502.size=min 256 (1562275-256*(2496+6))
              have he : min 256 (1562275-256*(2496+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2502_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2503.size=min 256 (1562275-256*(2496+7))
              have he : min 256 (1562275-256*(2496+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2503_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2504.size=min 256 (1562275-256*(2496+8))
              have he : min 256 (1562275-256*(2496+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2504_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2505.size=min 256 (1562275-256*(2496+9))
              have he : min 256 (1562275-256*(2496+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2505_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2506.size=min 256 (1562275-256*(2496+10))
              have he : min 256 (1562275-256*(2496+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2506_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2507.size=min 256 (1562275-256*(2496+11))
              have he : min 256 (1562275-256*(2496+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2507_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2508.size=min 256 (1562275-256*(2496+12))
              have he : min 256 (1562275-256*(2496+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2508_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2509.size=min 256 (1562275-256*(2496+13))
              have he : min 256 (1562275-256*(2496+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2509_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2510.size=min 256 (1562275-256*(2496+14))
              have he : min 256 (1562275-256*(2496+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2510_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2511.size=min 256 (1562275-256*(2496+15))
              have he : min 256 (1562275-256*(2496+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2511_size_checked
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
              change rawFrame00Block2512.size=min 256 (1562275-256*(2496+16))
              have he : min 256 (1562275-256*(2496+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2512_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2513.size=min 256 (1562275-256*(2496+17))
              have he : min 256 (1562275-256*(2496+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2513_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2514.size=min 256 (1562275-256*(2496+18))
              have he : min 256 (1562275-256*(2496+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2514_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2515.size=min 256 (1562275-256*(2496+19))
              have he : min 256 (1562275-256*(2496+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2515_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2516.size=min 256 (1562275-256*(2496+20))
              have he : min 256 (1562275-256*(2496+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2516_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2517.size=min 256 (1562275-256*(2496+21))
              have he : min 256 (1562275-256*(2496+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2517_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2518.size=min 256 (1562275-256*(2496+22))
              have he : min 256 (1562275-256*(2496+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2518_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2519.size=min 256 (1562275-256*(2496+23))
              have he : min 256 (1562275-256*(2496+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2519_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2520.size=min 256 (1562275-256*(2496+24))
              have he : min 256 (1562275-256*(2496+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2520_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2521.size=min 256 (1562275-256*(2496+25))
              have he : min 256 (1562275-256*(2496+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2521_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2522.size=min 256 (1562275-256*(2496+26))
              have he : min 256 (1562275-256*(2496+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2522_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2523.size=min 256 (1562275-256*(2496+27))
              have he : min 256 (1562275-256*(2496+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2523_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2524.size=min 256 (1562275-256*(2496+28))
              have he : min 256 (1562275-256*(2496+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2524_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2525.size=min 256 (1562275-256*(2496+29))
              have he : min 256 (1562275-256*(2496+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2525_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2526.size=min 256 (1562275-256*(2496+30))
              have he : min 256 (1562275-256*(2496+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2526_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2527.size=min 256 (1562275-256*(2496+31))
              have he : min 256 (1562275-256*(2496+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2527_size_checked
  ·
    have he : 1562275≤256*(2496+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00078Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00078_boundary (b : Nat) (hb : b<32) (hpos : 0<2496+b) (hactive : 256*(2496+b)<1562275) :
    ((if b=0 then rawPart00078Previous else rawPart00078Lookup (b-1))[255]!).singletonWord <
      ((rawPart00078Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2495[255]!).singletonWord<(rawFrame00Block2496[0]!).singletonWord
            have hs : rawFrame00Block2495.size=256 := beq_iff_eq.mp rawFrame00Block2495_size_checked
            have hh := of_decide_eq_true rawFrame00Block2496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2496[255]!).singletonWord<(rawFrame00Block2497[0]!).singletonWord
            have hs : rawFrame00Block2496.size=256 := beq_iff_eq.mp rawFrame00Block2496_size_checked
            have hh := of_decide_eq_true rawFrame00Block2497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2497[255]!).singletonWord<(rawFrame00Block2498[0]!).singletonWord
            have hs : rawFrame00Block2497.size=256 := beq_iff_eq.mp rawFrame00Block2497_size_checked
            have hh := of_decide_eq_true rawFrame00Block2498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2498[255]!).singletonWord<(rawFrame00Block2499[0]!).singletonWord
            have hs : rawFrame00Block2498.size=256 := beq_iff_eq.mp rawFrame00Block2498_size_checked
            have hh := of_decide_eq_true rawFrame00Block2499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2499[255]!).singletonWord<(rawFrame00Block2500[0]!).singletonWord
            have hs : rawFrame00Block2499.size=256 := beq_iff_eq.mp rawFrame00Block2499_size_checked
            have hh := of_decide_eq_true rawFrame00Block2500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2500[255]!).singletonWord<(rawFrame00Block2501[0]!).singletonWord
            have hs : rawFrame00Block2500.size=256 := beq_iff_eq.mp rawFrame00Block2500_size_checked
            have hh := of_decide_eq_true rawFrame00Block2501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2501[255]!).singletonWord<(rawFrame00Block2502[0]!).singletonWord
            have hs : rawFrame00Block2501.size=256 := beq_iff_eq.mp rawFrame00Block2501_size_checked
            have hh := of_decide_eq_true rawFrame00Block2502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2502[255]!).singletonWord<(rawFrame00Block2503[0]!).singletonWord
            have hs : rawFrame00Block2502.size=256 := beq_iff_eq.mp rawFrame00Block2502_size_checked
            have hh := of_decide_eq_true rawFrame00Block2503_boundary_checked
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
            change (rawFrame00Block2503[255]!).singletonWord<(rawFrame00Block2504[0]!).singletonWord
            have hs : rawFrame00Block2503.size=256 := beq_iff_eq.mp rawFrame00Block2503_size_checked
            have hh := of_decide_eq_true rawFrame00Block2504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2504[255]!).singletonWord<(rawFrame00Block2505[0]!).singletonWord
            have hs : rawFrame00Block2504.size=256 := beq_iff_eq.mp rawFrame00Block2504_size_checked
            have hh := of_decide_eq_true rawFrame00Block2505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2505[255]!).singletonWord<(rawFrame00Block2506[0]!).singletonWord
            have hs : rawFrame00Block2505.size=256 := beq_iff_eq.mp rawFrame00Block2505_size_checked
            have hh := of_decide_eq_true rawFrame00Block2506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2506[255]!).singletonWord<(rawFrame00Block2507[0]!).singletonWord
            have hs : rawFrame00Block2506.size=256 := beq_iff_eq.mp rawFrame00Block2506_size_checked
            have hh := of_decide_eq_true rawFrame00Block2507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2507[255]!).singletonWord<(rawFrame00Block2508[0]!).singletonWord
            have hs : rawFrame00Block2507.size=256 := beq_iff_eq.mp rawFrame00Block2507_size_checked
            have hh := of_decide_eq_true rawFrame00Block2508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2508[255]!).singletonWord<(rawFrame00Block2509[0]!).singletonWord
            have hs : rawFrame00Block2508.size=256 := beq_iff_eq.mp rawFrame00Block2508_size_checked
            have hh := of_decide_eq_true rawFrame00Block2509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2509[255]!).singletonWord<(rawFrame00Block2510[0]!).singletonWord
            have hs : rawFrame00Block2509.size=256 := beq_iff_eq.mp rawFrame00Block2509_size_checked
            have hh := of_decide_eq_true rawFrame00Block2510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2510[255]!).singletonWord<(rawFrame00Block2511[0]!).singletonWord
            have hs : rawFrame00Block2510.size=256 := beq_iff_eq.mp rawFrame00Block2510_size_checked
            have hh := of_decide_eq_true rawFrame00Block2511_boundary_checked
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
            change (rawFrame00Block2511[255]!).singletonWord<(rawFrame00Block2512[0]!).singletonWord
            have hs : rawFrame00Block2511.size=256 := beq_iff_eq.mp rawFrame00Block2511_size_checked
            have hh := of_decide_eq_true rawFrame00Block2512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2512[255]!).singletonWord<(rawFrame00Block2513[0]!).singletonWord
            have hs : rawFrame00Block2512.size=256 := beq_iff_eq.mp rawFrame00Block2512_size_checked
            have hh := of_decide_eq_true rawFrame00Block2513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2513[255]!).singletonWord<(rawFrame00Block2514[0]!).singletonWord
            have hs : rawFrame00Block2513.size=256 := beq_iff_eq.mp rawFrame00Block2513_size_checked
            have hh := of_decide_eq_true rawFrame00Block2514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2514[255]!).singletonWord<(rawFrame00Block2515[0]!).singletonWord
            have hs : rawFrame00Block2514.size=256 := beq_iff_eq.mp rawFrame00Block2514_size_checked
            have hh := of_decide_eq_true rawFrame00Block2515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2515[255]!).singletonWord<(rawFrame00Block2516[0]!).singletonWord
            have hs : rawFrame00Block2515.size=256 := beq_iff_eq.mp rawFrame00Block2515_size_checked
            have hh := of_decide_eq_true rawFrame00Block2516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2516[255]!).singletonWord<(rawFrame00Block2517[0]!).singletonWord
            have hs : rawFrame00Block2516.size=256 := beq_iff_eq.mp rawFrame00Block2516_size_checked
            have hh := of_decide_eq_true rawFrame00Block2517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2517[255]!).singletonWord<(rawFrame00Block2518[0]!).singletonWord
            have hs : rawFrame00Block2517.size=256 := beq_iff_eq.mp rawFrame00Block2517_size_checked
            have hh := of_decide_eq_true rawFrame00Block2518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2518[255]!).singletonWord<(rawFrame00Block2519[0]!).singletonWord
            have hs : rawFrame00Block2518.size=256 := beq_iff_eq.mp rawFrame00Block2518_size_checked
            have hh := of_decide_eq_true rawFrame00Block2519_boundary_checked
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
            change (rawFrame00Block2519[255]!).singletonWord<(rawFrame00Block2520[0]!).singletonWord
            have hs : rawFrame00Block2519.size=256 := beq_iff_eq.mp rawFrame00Block2519_size_checked
            have hh := of_decide_eq_true rawFrame00Block2520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2520[255]!).singletonWord<(rawFrame00Block2521[0]!).singletonWord
            have hs : rawFrame00Block2520.size=256 := beq_iff_eq.mp rawFrame00Block2520_size_checked
            have hh := of_decide_eq_true rawFrame00Block2521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2521[255]!).singletonWord<(rawFrame00Block2522[0]!).singletonWord
            have hs : rawFrame00Block2521.size=256 := beq_iff_eq.mp rawFrame00Block2521_size_checked
            have hh := of_decide_eq_true rawFrame00Block2522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2522[255]!).singletonWord<(rawFrame00Block2523[0]!).singletonWord
            have hs : rawFrame00Block2522.size=256 := beq_iff_eq.mp rawFrame00Block2522_size_checked
            have hh := of_decide_eq_true rawFrame00Block2523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2523[255]!).singletonWord<(rawFrame00Block2524[0]!).singletonWord
            have hs : rawFrame00Block2523.size=256 := beq_iff_eq.mp rawFrame00Block2523_size_checked
            have hh := of_decide_eq_true rawFrame00Block2524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2524[255]!).singletonWord<(rawFrame00Block2525[0]!).singletonWord
            have hs : rawFrame00Block2524.size=256 := beq_iff_eq.mp rawFrame00Block2524_size_checked
            have hh := of_decide_eq_true rawFrame00Block2525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2525[255]!).singletonWord<(rawFrame00Block2526[0]!).singletonWord
            have hs : rawFrame00Block2525.size=256 := beq_iff_eq.mp rawFrame00Block2525_size_checked
            have hh := of_decide_eq_true rawFrame00Block2526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2526[255]!).singletonWord<(rawFrame00Block2527[0]!).singletonWord
            have hs : rawFrame00Block2526.size=256 := beq_iff_eq.mp rawFrame00Block2526_size_checked
            have hh := of_decide_eq_true rawFrame00Block2527_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00078_checked
#print axioms RawPart00078_size
#print axioms RawPart00078_boundary

end TanukiP62.RawSyndromeCover.CertificateData

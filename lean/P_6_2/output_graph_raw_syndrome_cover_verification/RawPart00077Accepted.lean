import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00077Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part077Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part076Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00077_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00077Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2464=true
              exact rawFrame00Block2464_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2465=true
              exact rawFrame00Block2465_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2466=true
              exact rawFrame00Block2466_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2467=true
              exact rawFrame00Block2467_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2468=true
              exact rawFrame00Block2468_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2469=true
              exact rawFrame00Block2469_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2470=true
              exact rawFrame00Block2470_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2471=true
              exact rawFrame00Block2471_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2472=true
              exact rawFrame00Block2472_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2473=true
              exact rawFrame00Block2473_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2474=true
              exact rawFrame00Block2474_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2475=true
              exact rawFrame00Block2475_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2476=true
              exact rawFrame00Block2476_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2477=true
              exact rawFrame00Block2477_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2478=true
              exact rawFrame00Block2478_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2479=true
              exact rawFrame00Block2479_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2480=true
              exact rawFrame00Block2480_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2481=true
              exact rawFrame00Block2481_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2482=true
              exact rawFrame00Block2482_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2483=true
              exact rawFrame00Block2483_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2484=true
              exact rawFrame00Block2484_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2485=true
              exact rawFrame00Block2485_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2486=true
              exact rawFrame00Block2486_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2487=true
              exact rawFrame00Block2487_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2488=true
              exact rawFrame00Block2488_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2489=true
              exact rawFrame00Block2489_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2490=true
              exact rawFrame00Block2490_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2491=true
              exact rawFrame00Block2491_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2492=true
              exact rawFrame00Block2492_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2493=true
              exact rawFrame00Block2493_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2494=true
              exact rawFrame00Block2494_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2495=true
              exact rawFrame00Block2495_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00077Lookup b)=true
    rw [show rawPart00077Lookup b=#[] by simp only [rawPart00077Lookup,if_neg hc]]
    rfl

theorem RawPart00077_size (b : Nat) (hb : b<32) : (rawPart00077Lookup b).size=min 256 (1562275-256*(2464+b)) := by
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
              change rawFrame00Block2464.size=min 256 (1562275-256*(2464+0))
              have he : min 256 (1562275-256*(2464+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2464_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2465.size=min 256 (1562275-256*(2464+1))
              have he : min 256 (1562275-256*(2464+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2465_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2466.size=min 256 (1562275-256*(2464+2))
              have he : min 256 (1562275-256*(2464+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2466_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2467.size=min 256 (1562275-256*(2464+3))
              have he : min 256 (1562275-256*(2464+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2467_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2468.size=min 256 (1562275-256*(2464+4))
              have he : min 256 (1562275-256*(2464+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2468_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2469.size=min 256 (1562275-256*(2464+5))
              have he : min 256 (1562275-256*(2464+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2469_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2470.size=min 256 (1562275-256*(2464+6))
              have he : min 256 (1562275-256*(2464+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2470_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2471.size=min 256 (1562275-256*(2464+7))
              have he : min 256 (1562275-256*(2464+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2471_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2472.size=min 256 (1562275-256*(2464+8))
              have he : min 256 (1562275-256*(2464+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2472_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2473.size=min 256 (1562275-256*(2464+9))
              have he : min 256 (1562275-256*(2464+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2473_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2474.size=min 256 (1562275-256*(2464+10))
              have he : min 256 (1562275-256*(2464+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2474_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2475.size=min 256 (1562275-256*(2464+11))
              have he : min 256 (1562275-256*(2464+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2475_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2476.size=min 256 (1562275-256*(2464+12))
              have he : min 256 (1562275-256*(2464+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2476_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2477.size=min 256 (1562275-256*(2464+13))
              have he : min 256 (1562275-256*(2464+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2477_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2478.size=min 256 (1562275-256*(2464+14))
              have he : min 256 (1562275-256*(2464+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2478_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2479.size=min 256 (1562275-256*(2464+15))
              have he : min 256 (1562275-256*(2464+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2479_size_checked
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
              change rawFrame00Block2480.size=min 256 (1562275-256*(2464+16))
              have he : min 256 (1562275-256*(2464+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2480_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2481.size=min 256 (1562275-256*(2464+17))
              have he : min 256 (1562275-256*(2464+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2481_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2482.size=min 256 (1562275-256*(2464+18))
              have he : min 256 (1562275-256*(2464+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2482_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2483.size=min 256 (1562275-256*(2464+19))
              have he : min 256 (1562275-256*(2464+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2483_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2484.size=min 256 (1562275-256*(2464+20))
              have he : min 256 (1562275-256*(2464+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2484_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2485.size=min 256 (1562275-256*(2464+21))
              have he : min 256 (1562275-256*(2464+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2485_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2486.size=min 256 (1562275-256*(2464+22))
              have he : min 256 (1562275-256*(2464+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2486_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2487.size=min 256 (1562275-256*(2464+23))
              have he : min 256 (1562275-256*(2464+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2487_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2488.size=min 256 (1562275-256*(2464+24))
              have he : min 256 (1562275-256*(2464+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2488_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2489.size=min 256 (1562275-256*(2464+25))
              have he : min 256 (1562275-256*(2464+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2489_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2490.size=min 256 (1562275-256*(2464+26))
              have he : min 256 (1562275-256*(2464+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2490_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2491.size=min 256 (1562275-256*(2464+27))
              have he : min 256 (1562275-256*(2464+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2491_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2492.size=min 256 (1562275-256*(2464+28))
              have he : min 256 (1562275-256*(2464+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2492_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2493.size=min 256 (1562275-256*(2464+29))
              have he : min 256 (1562275-256*(2464+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2493_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2494.size=min 256 (1562275-256*(2464+30))
              have he : min 256 (1562275-256*(2464+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2494_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2495.size=min 256 (1562275-256*(2464+31))
              have he : min 256 (1562275-256*(2464+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2495_size_checked
  ·
    have he : 1562275≤256*(2464+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00077Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00077_boundary (b : Nat) (hb : b<32) (hpos : 0<2464+b) (hactive : 256*(2464+b)<1562275) :
    ((if b=0 then rawPart00077Previous else rawPart00077Lookup (b-1))[255]!).singletonWord <
      ((rawPart00077Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2463[255]!).singletonWord<(rawFrame00Block2464[0]!).singletonWord
            have hs : rawFrame00Block2463.size=256 := beq_iff_eq.mp rawFrame00Block2463_size_checked
            have hh := of_decide_eq_true rawFrame00Block2464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2464[255]!).singletonWord<(rawFrame00Block2465[0]!).singletonWord
            have hs : rawFrame00Block2464.size=256 := beq_iff_eq.mp rawFrame00Block2464_size_checked
            have hh := of_decide_eq_true rawFrame00Block2465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2465[255]!).singletonWord<(rawFrame00Block2466[0]!).singletonWord
            have hs : rawFrame00Block2465.size=256 := beq_iff_eq.mp rawFrame00Block2465_size_checked
            have hh := of_decide_eq_true rawFrame00Block2466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2466[255]!).singletonWord<(rawFrame00Block2467[0]!).singletonWord
            have hs : rawFrame00Block2466.size=256 := beq_iff_eq.mp rawFrame00Block2466_size_checked
            have hh := of_decide_eq_true rawFrame00Block2467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2467[255]!).singletonWord<(rawFrame00Block2468[0]!).singletonWord
            have hs : rawFrame00Block2467.size=256 := beq_iff_eq.mp rawFrame00Block2467_size_checked
            have hh := of_decide_eq_true rawFrame00Block2468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2468[255]!).singletonWord<(rawFrame00Block2469[0]!).singletonWord
            have hs : rawFrame00Block2468.size=256 := beq_iff_eq.mp rawFrame00Block2468_size_checked
            have hh := of_decide_eq_true rawFrame00Block2469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2469[255]!).singletonWord<(rawFrame00Block2470[0]!).singletonWord
            have hs : rawFrame00Block2469.size=256 := beq_iff_eq.mp rawFrame00Block2469_size_checked
            have hh := of_decide_eq_true rawFrame00Block2470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2470[255]!).singletonWord<(rawFrame00Block2471[0]!).singletonWord
            have hs : rawFrame00Block2470.size=256 := beq_iff_eq.mp rawFrame00Block2470_size_checked
            have hh := of_decide_eq_true rawFrame00Block2471_boundary_checked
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
            change (rawFrame00Block2471[255]!).singletonWord<(rawFrame00Block2472[0]!).singletonWord
            have hs : rawFrame00Block2471.size=256 := beq_iff_eq.mp rawFrame00Block2471_size_checked
            have hh := of_decide_eq_true rawFrame00Block2472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2472[255]!).singletonWord<(rawFrame00Block2473[0]!).singletonWord
            have hs : rawFrame00Block2472.size=256 := beq_iff_eq.mp rawFrame00Block2472_size_checked
            have hh := of_decide_eq_true rawFrame00Block2473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2473[255]!).singletonWord<(rawFrame00Block2474[0]!).singletonWord
            have hs : rawFrame00Block2473.size=256 := beq_iff_eq.mp rawFrame00Block2473_size_checked
            have hh := of_decide_eq_true rawFrame00Block2474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2474[255]!).singletonWord<(rawFrame00Block2475[0]!).singletonWord
            have hs : rawFrame00Block2474.size=256 := beq_iff_eq.mp rawFrame00Block2474_size_checked
            have hh := of_decide_eq_true rawFrame00Block2475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2475[255]!).singletonWord<(rawFrame00Block2476[0]!).singletonWord
            have hs : rawFrame00Block2475.size=256 := beq_iff_eq.mp rawFrame00Block2475_size_checked
            have hh := of_decide_eq_true rawFrame00Block2476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2476[255]!).singletonWord<(rawFrame00Block2477[0]!).singletonWord
            have hs : rawFrame00Block2476.size=256 := beq_iff_eq.mp rawFrame00Block2476_size_checked
            have hh := of_decide_eq_true rawFrame00Block2477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2477[255]!).singletonWord<(rawFrame00Block2478[0]!).singletonWord
            have hs : rawFrame00Block2477.size=256 := beq_iff_eq.mp rawFrame00Block2477_size_checked
            have hh := of_decide_eq_true rawFrame00Block2478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2478[255]!).singletonWord<(rawFrame00Block2479[0]!).singletonWord
            have hs : rawFrame00Block2478.size=256 := beq_iff_eq.mp rawFrame00Block2478_size_checked
            have hh := of_decide_eq_true rawFrame00Block2479_boundary_checked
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
            change (rawFrame00Block2479[255]!).singletonWord<(rawFrame00Block2480[0]!).singletonWord
            have hs : rawFrame00Block2479.size=256 := beq_iff_eq.mp rawFrame00Block2479_size_checked
            have hh := of_decide_eq_true rawFrame00Block2480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2480[255]!).singletonWord<(rawFrame00Block2481[0]!).singletonWord
            have hs : rawFrame00Block2480.size=256 := beq_iff_eq.mp rawFrame00Block2480_size_checked
            have hh := of_decide_eq_true rawFrame00Block2481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2481[255]!).singletonWord<(rawFrame00Block2482[0]!).singletonWord
            have hs : rawFrame00Block2481.size=256 := beq_iff_eq.mp rawFrame00Block2481_size_checked
            have hh := of_decide_eq_true rawFrame00Block2482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2482[255]!).singletonWord<(rawFrame00Block2483[0]!).singletonWord
            have hs : rawFrame00Block2482.size=256 := beq_iff_eq.mp rawFrame00Block2482_size_checked
            have hh := of_decide_eq_true rawFrame00Block2483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2483[255]!).singletonWord<(rawFrame00Block2484[0]!).singletonWord
            have hs : rawFrame00Block2483.size=256 := beq_iff_eq.mp rawFrame00Block2483_size_checked
            have hh := of_decide_eq_true rawFrame00Block2484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2484[255]!).singletonWord<(rawFrame00Block2485[0]!).singletonWord
            have hs : rawFrame00Block2484.size=256 := beq_iff_eq.mp rawFrame00Block2484_size_checked
            have hh := of_decide_eq_true rawFrame00Block2485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2485[255]!).singletonWord<(rawFrame00Block2486[0]!).singletonWord
            have hs : rawFrame00Block2485.size=256 := beq_iff_eq.mp rawFrame00Block2485_size_checked
            have hh := of_decide_eq_true rawFrame00Block2486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2486[255]!).singletonWord<(rawFrame00Block2487[0]!).singletonWord
            have hs : rawFrame00Block2486.size=256 := beq_iff_eq.mp rawFrame00Block2486_size_checked
            have hh := of_decide_eq_true rawFrame00Block2487_boundary_checked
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
            change (rawFrame00Block2487[255]!).singletonWord<(rawFrame00Block2488[0]!).singletonWord
            have hs : rawFrame00Block2487.size=256 := beq_iff_eq.mp rawFrame00Block2487_size_checked
            have hh := of_decide_eq_true rawFrame00Block2488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2488[255]!).singletonWord<(rawFrame00Block2489[0]!).singletonWord
            have hs : rawFrame00Block2488.size=256 := beq_iff_eq.mp rawFrame00Block2488_size_checked
            have hh := of_decide_eq_true rawFrame00Block2489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2489[255]!).singletonWord<(rawFrame00Block2490[0]!).singletonWord
            have hs : rawFrame00Block2489.size=256 := beq_iff_eq.mp rawFrame00Block2489_size_checked
            have hh := of_decide_eq_true rawFrame00Block2490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2490[255]!).singletonWord<(rawFrame00Block2491[0]!).singletonWord
            have hs : rawFrame00Block2490.size=256 := beq_iff_eq.mp rawFrame00Block2490_size_checked
            have hh := of_decide_eq_true rawFrame00Block2491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2491[255]!).singletonWord<(rawFrame00Block2492[0]!).singletonWord
            have hs : rawFrame00Block2491.size=256 := beq_iff_eq.mp rawFrame00Block2491_size_checked
            have hh := of_decide_eq_true rawFrame00Block2492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2492[255]!).singletonWord<(rawFrame00Block2493[0]!).singletonWord
            have hs : rawFrame00Block2492.size=256 := beq_iff_eq.mp rawFrame00Block2492_size_checked
            have hh := of_decide_eq_true rawFrame00Block2493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2493[255]!).singletonWord<(rawFrame00Block2494[0]!).singletonWord
            have hs : rawFrame00Block2493.size=256 := beq_iff_eq.mp rawFrame00Block2493_size_checked
            have hh := of_decide_eq_true rawFrame00Block2494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2494[255]!).singletonWord<(rawFrame00Block2495[0]!).singletonWord
            have hs : rawFrame00Block2494.size=256 := beq_iff_eq.mp rawFrame00Block2494_size_checked
            have hh := of_decide_eq_true rawFrame00Block2495_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00077_checked
#print axioms RawPart00077_size
#print axioms RawPart00077_boundary

end TanukiP62.RawSyndromeCover.CertificateData

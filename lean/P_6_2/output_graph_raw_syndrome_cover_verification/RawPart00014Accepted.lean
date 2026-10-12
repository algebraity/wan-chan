import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00014Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part014Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part013Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00014_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00014Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0448=true
              exact rawFrame00Block0448_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0449=true
              exact rawFrame00Block0449_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0450=true
              exact rawFrame00Block0450_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0451=true
              exact rawFrame00Block0451_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0452=true
              exact rawFrame00Block0452_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0453=true
              exact rawFrame00Block0453_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0454=true
              exact rawFrame00Block0454_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0455=true
              exact rawFrame00Block0455_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0456=true
              exact rawFrame00Block0456_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0457=true
              exact rawFrame00Block0457_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0458=true
              exact rawFrame00Block0458_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0459=true
              exact rawFrame00Block0459_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0460=true
              exact rawFrame00Block0460_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0461=true
              exact rawFrame00Block0461_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0462=true
              exact rawFrame00Block0462_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0463=true
              exact rawFrame00Block0463_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0464=true
              exact rawFrame00Block0464_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0465=true
              exact rawFrame00Block0465_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0466=true
              exact rawFrame00Block0466_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0467=true
              exact rawFrame00Block0467_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0468=true
              exact rawFrame00Block0468_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0469=true
              exact rawFrame00Block0469_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0470=true
              exact rawFrame00Block0470_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0471=true
              exact rawFrame00Block0471_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0472=true
              exact rawFrame00Block0472_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0473=true
              exact rawFrame00Block0473_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0474=true
              exact rawFrame00Block0474_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0475=true
              exact rawFrame00Block0475_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0476=true
              exact rawFrame00Block0476_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0477=true
              exact rawFrame00Block0477_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0478=true
              exact rawFrame00Block0478_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0479=true
              exact rawFrame00Block0479_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00014Lookup b)=true
    rw [show rawPart00014Lookup b=#[] by simp only [rawPart00014Lookup,if_neg hc]]
    rfl

theorem RawPart00014_size (b : Nat) (hb : b<32) : (rawPart00014Lookup b).size=min 256 (1562275-256*(448+b)) := by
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
              change rawFrame00Block0448.size=min 256 (1562275-256*(448+0))
              have he : min 256 (1562275-256*(448+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0448_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0449.size=min 256 (1562275-256*(448+1))
              have he : min 256 (1562275-256*(448+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0449_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0450.size=min 256 (1562275-256*(448+2))
              have he : min 256 (1562275-256*(448+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0450_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0451.size=min 256 (1562275-256*(448+3))
              have he : min 256 (1562275-256*(448+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0451_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0452.size=min 256 (1562275-256*(448+4))
              have he : min 256 (1562275-256*(448+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0452_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0453.size=min 256 (1562275-256*(448+5))
              have he : min 256 (1562275-256*(448+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0453_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0454.size=min 256 (1562275-256*(448+6))
              have he : min 256 (1562275-256*(448+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0454_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0455.size=min 256 (1562275-256*(448+7))
              have he : min 256 (1562275-256*(448+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0455_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0456.size=min 256 (1562275-256*(448+8))
              have he : min 256 (1562275-256*(448+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0456_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0457.size=min 256 (1562275-256*(448+9))
              have he : min 256 (1562275-256*(448+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0457_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0458.size=min 256 (1562275-256*(448+10))
              have he : min 256 (1562275-256*(448+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0458_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0459.size=min 256 (1562275-256*(448+11))
              have he : min 256 (1562275-256*(448+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0459_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0460.size=min 256 (1562275-256*(448+12))
              have he : min 256 (1562275-256*(448+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0460_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0461.size=min 256 (1562275-256*(448+13))
              have he : min 256 (1562275-256*(448+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0461_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0462.size=min 256 (1562275-256*(448+14))
              have he : min 256 (1562275-256*(448+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0462_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0463.size=min 256 (1562275-256*(448+15))
              have he : min 256 (1562275-256*(448+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0463_size_checked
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
              change rawFrame00Block0464.size=min 256 (1562275-256*(448+16))
              have he : min 256 (1562275-256*(448+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0464_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0465.size=min 256 (1562275-256*(448+17))
              have he : min 256 (1562275-256*(448+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0465_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0466.size=min 256 (1562275-256*(448+18))
              have he : min 256 (1562275-256*(448+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0466_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0467.size=min 256 (1562275-256*(448+19))
              have he : min 256 (1562275-256*(448+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0467_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0468.size=min 256 (1562275-256*(448+20))
              have he : min 256 (1562275-256*(448+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0468_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0469.size=min 256 (1562275-256*(448+21))
              have he : min 256 (1562275-256*(448+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0469_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0470.size=min 256 (1562275-256*(448+22))
              have he : min 256 (1562275-256*(448+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0470_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0471.size=min 256 (1562275-256*(448+23))
              have he : min 256 (1562275-256*(448+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0471_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0472.size=min 256 (1562275-256*(448+24))
              have he : min 256 (1562275-256*(448+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0472_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0473.size=min 256 (1562275-256*(448+25))
              have he : min 256 (1562275-256*(448+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0473_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0474.size=min 256 (1562275-256*(448+26))
              have he : min 256 (1562275-256*(448+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0474_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0475.size=min 256 (1562275-256*(448+27))
              have he : min 256 (1562275-256*(448+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0475_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0476.size=min 256 (1562275-256*(448+28))
              have he : min 256 (1562275-256*(448+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0476_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0477.size=min 256 (1562275-256*(448+29))
              have he : min 256 (1562275-256*(448+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0477_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0478.size=min 256 (1562275-256*(448+30))
              have he : min 256 (1562275-256*(448+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0478_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0479.size=min 256 (1562275-256*(448+31))
              have he : min 256 (1562275-256*(448+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0479_size_checked
  ·
    have he : 1562275≤256*(448+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00014Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00014_boundary (b : Nat) (hb : b<32) (hpos : 0<448+b) (hactive : 256*(448+b)<1562275) :
    ((if b=0 then rawPart00014Previous else rawPart00014Lookup (b-1))[255]!).singletonWord <
      ((rawPart00014Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0447[255]!).singletonWord<(rawFrame00Block0448[0]!).singletonWord
            have hs : rawFrame00Block0447.size=256 := beq_iff_eq.mp rawFrame00Block0447_size_checked
            have hh := of_decide_eq_true rawFrame00Block0448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0448[255]!).singletonWord<(rawFrame00Block0449[0]!).singletonWord
            have hs : rawFrame00Block0448.size=256 := beq_iff_eq.mp rawFrame00Block0448_size_checked
            have hh := of_decide_eq_true rawFrame00Block0449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0449[255]!).singletonWord<(rawFrame00Block0450[0]!).singletonWord
            have hs : rawFrame00Block0449.size=256 := beq_iff_eq.mp rawFrame00Block0449_size_checked
            have hh := of_decide_eq_true rawFrame00Block0450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0450[255]!).singletonWord<(rawFrame00Block0451[0]!).singletonWord
            have hs : rawFrame00Block0450.size=256 := beq_iff_eq.mp rawFrame00Block0450_size_checked
            have hh := of_decide_eq_true rawFrame00Block0451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0451[255]!).singletonWord<(rawFrame00Block0452[0]!).singletonWord
            have hs : rawFrame00Block0451.size=256 := beq_iff_eq.mp rawFrame00Block0451_size_checked
            have hh := of_decide_eq_true rawFrame00Block0452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0452[255]!).singletonWord<(rawFrame00Block0453[0]!).singletonWord
            have hs : rawFrame00Block0452.size=256 := beq_iff_eq.mp rawFrame00Block0452_size_checked
            have hh := of_decide_eq_true rawFrame00Block0453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0453[255]!).singletonWord<(rawFrame00Block0454[0]!).singletonWord
            have hs : rawFrame00Block0453.size=256 := beq_iff_eq.mp rawFrame00Block0453_size_checked
            have hh := of_decide_eq_true rawFrame00Block0454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0454[255]!).singletonWord<(rawFrame00Block0455[0]!).singletonWord
            have hs : rawFrame00Block0454.size=256 := beq_iff_eq.mp rawFrame00Block0454_size_checked
            have hh := of_decide_eq_true rawFrame00Block0455_boundary_checked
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
            change (rawFrame00Block0455[255]!).singletonWord<(rawFrame00Block0456[0]!).singletonWord
            have hs : rawFrame00Block0455.size=256 := beq_iff_eq.mp rawFrame00Block0455_size_checked
            have hh := of_decide_eq_true rawFrame00Block0456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0456[255]!).singletonWord<(rawFrame00Block0457[0]!).singletonWord
            have hs : rawFrame00Block0456.size=256 := beq_iff_eq.mp rawFrame00Block0456_size_checked
            have hh := of_decide_eq_true rawFrame00Block0457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0457[255]!).singletonWord<(rawFrame00Block0458[0]!).singletonWord
            have hs : rawFrame00Block0457.size=256 := beq_iff_eq.mp rawFrame00Block0457_size_checked
            have hh := of_decide_eq_true rawFrame00Block0458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0458[255]!).singletonWord<(rawFrame00Block0459[0]!).singletonWord
            have hs : rawFrame00Block0458.size=256 := beq_iff_eq.mp rawFrame00Block0458_size_checked
            have hh := of_decide_eq_true rawFrame00Block0459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0459[255]!).singletonWord<(rawFrame00Block0460[0]!).singletonWord
            have hs : rawFrame00Block0459.size=256 := beq_iff_eq.mp rawFrame00Block0459_size_checked
            have hh := of_decide_eq_true rawFrame00Block0460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0460[255]!).singletonWord<(rawFrame00Block0461[0]!).singletonWord
            have hs : rawFrame00Block0460.size=256 := beq_iff_eq.mp rawFrame00Block0460_size_checked
            have hh := of_decide_eq_true rawFrame00Block0461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0461[255]!).singletonWord<(rawFrame00Block0462[0]!).singletonWord
            have hs : rawFrame00Block0461.size=256 := beq_iff_eq.mp rawFrame00Block0461_size_checked
            have hh := of_decide_eq_true rawFrame00Block0462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0462[255]!).singletonWord<(rawFrame00Block0463[0]!).singletonWord
            have hs : rawFrame00Block0462.size=256 := beq_iff_eq.mp rawFrame00Block0462_size_checked
            have hh := of_decide_eq_true rawFrame00Block0463_boundary_checked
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
            change (rawFrame00Block0463[255]!).singletonWord<(rawFrame00Block0464[0]!).singletonWord
            have hs : rawFrame00Block0463.size=256 := beq_iff_eq.mp rawFrame00Block0463_size_checked
            have hh := of_decide_eq_true rawFrame00Block0464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0464[255]!).singletonWord<(rawFrame00Block0465[0]!).singletonWord
            have hs : rawFrame00Block0464.size=256 := beq_iff_eq.mp rawFrame00Block0464_size_checked
            have hh := of_decide_eq_true rawFrame00Block0465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0465[255]!).singletonWord<(rawFrame00Block0466[0]!).singletonWord
            have hs : rawFrame00Block0465.size=256 := beq_iff_eq.mp rawFrame00Block0465_size_checked
            have hh := of_decide_eq_true rawFrame00Block0466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0466[255]!).singletonWord<(rawFrame00Block0467[0]!).singletonWord
            have hs : rawFrame00Block0466.size=256 := beq_iff_eq.mp rawFrame00Block0466_size_checked
            have hh := of_decide_eq_true rawFrame00Block0467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0467[255]!).singletonWord<(rawFrame00Block0468[0]!).singletonWord
            have hs : rawFrame00Block0467.size=256 := beq_iff_eq.mp rawFrame00Block0467_size_checked
            have hh := of_decide_eq_true rawFrame00Block0468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0468[255]!).singletonWord<(rawFrame00Block0469[0]!).singletonWord
            have hs : rawFrame00Block0468.size=256 := beq_iff_eq.mp rawFrame00Block0468_size_checked
            have hh := of_decide_eq_true rawFrame00Block0469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0469[255]!).singletonWord<(rawFrame00Block0470[0]!).singletonWord
            have hs : rawFrame00Block0469.size=256 := beq_iff_eq.mp rawFrame00Block0469_size_checked
            have hh := of_decide_eq_true rawFrame00Block0470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0470[255]!).singletonWord<(rawFrame00Block0471[0]!).singletonWord
            have hs : rawFrame00Block0470.size=256 := beq_iff_eq.mp rawFrame00Block0470_size_checked
            have hh := of_decide_eq_true rawFrame00Block0471_boundary_checked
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
            change (rawFrame00Block0471[255]!).singletonWord<(rawFrame00Block0472[0]!).singletonWord
            have hs : rawFrame00Block0471.size=256 := beq_iff_eq.mp rawFrame00Block0471_size_checked
            have hh := of_decide_eq_true rawFrame00Block0472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0472[255]!).singletonWord<(rawFrame00Block0473[0]!).singletonWord
            have hs : rawFrame00Block0472.size=256 := beq_iff_eq.mp rawFrame00Block0472_size_checked
            have hh := of_decide_eq_true rawFrame00Block0473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0473[255]!).singletonWord<(rawFrame00Block0474[0]!).singletonWord
            have hs : rawFrame00Block0473.size=256 := beq_iff_eq.mp rawFrame00Block0473_size_checked
            have hh := of_decide_eq_true rawFrame00Block0474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0474[255]!).singletonWord<(rawFrame00Block0475[0]!).singletonWord
            have hs : rawFrame00Block0474.size=256 := beq_iff_eq.mp rawFrame00Block0474_size_checked
            have hh := of_decide_eq_true rawFrame00Block0475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0475[255]!).singletonWord<(rawFrame00Block0476[0]!).singletonWord
            have hs : rawFrame00Block0475.size=256 := beq_iff_eq.mp rawFrame00Block0475_size_checked
            have hh := of_decide_eq_true rawFrame00Block0476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0476[255]!).singletonWord<(rawFrame00Block0477[0]!).singletonWord
            have hs : rawFrame00Block0476.size=256 := beq_iff_eq.mp rawFrame00Block0476_size_checked
            have hh := of_decide_eq_true rawFrame00Block0477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0477[255]!).singletonWord<(rawFrame00Block0478[0]!).singletonWord
            have hs : rawFrame00Block0477.size=256 := beq_iff_eq.mp rawFrame00Block0477_size_checked
            have hh := of_decide_eq_true rawFrame00Block0478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0478[255]!).singletonWord<(rawFrame00Block0479[0]!).singletonWord
            have hs : rawFrame00Block0478.size=256 := beq_iff_eq.mp rawFrame00Block0478_size_checked
            have hh := of_decide_eq_true rawFrame00Block0479_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00014_checked
#print axioms RawPart00014_size
#print axioms RawPart00014_boundary

end TanukiP62.RawSyndromeCover.CertificateData

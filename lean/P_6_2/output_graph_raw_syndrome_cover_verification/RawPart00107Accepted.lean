import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00107Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part106Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00107_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00107Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3424=true
              exact rawFrame00Block3424_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3425=true
              exact rawFrame00Block3425_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3426=true
              exact rawFrame00Block3426_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3427=true
              exact rawFrame00Block3427_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3428=true
              exact rawFrame00Block3428_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3429=true
              exact rawFrame00Block3429_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3430=true
              exact rawFrame00Block3430_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3431=true
              exact rawFrame00Block3431_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3432=true
              exact rawFrame00Block3432_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3433=true
              exact rawFrame00Block3433_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3434=true
              exact rawFrame00Block3434_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3435=true
              exact rawFrame00Block3435_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3436=true
              exact rawFrame00Block3436_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3437=true
              exact rawFrame00Block3437_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3438=true
              exact rawFrame00Block3438_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3439=true
              exact rawFrame00Block3439_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3440=true
              exact rawFrame00Block3440_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3441=true
              exact rawFrame00Block3441_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3442=true
              exact rawFrame00Block3442_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3443=true
              exact rawFrame00Block3443_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3444=true
              exact rawFrame00Block3444_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3445=true
              exact rawFrame00Block3445_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3446=true
              exact rawFrame00Block3446_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3447=true
              exact rawFrame00Block3447_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3448=true
              exact rawFrame00Block3448_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3449=true
              exact rawFrame00Block3449_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3450=true
              exact rawFrame00Block3450_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3451=true
              exact rawFrame00Block3451_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3452=true
              exact rawFrame00Block3452_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3453=true
              exact rawFrame00Block3453_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3454=true
              exact rawFrame00Block3454_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3455=true
              exact rawFrame00Block3455_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00107Lookup b)=true
    rw [show rawPart00107Lookup b=#[] by simp only [rawPart00107Lookup,if_neg hc]]
    rfl

theorem RawPart00107_size (b : Nat) (hb : b<32) : (rawPart00107Lookup b).size=min 256 (1562275-256*(3424+b)) := by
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
              change rawFrame00Block3424.size=min 256 (1562275-256*(3424+0))
              have he : min 256 (1562275-256*(3424+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3424_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3425.size=min 256 (1562275-256*(3424+1))
              have he : min 256 (1562275-256*(3424+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3425_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3426.size=min 256 (1562275-256*(3424+2))
              have he : min 256 (1562275-256*(3424+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3426_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3427.size=min 256 (1562275-256*(3424+3))
              have he : min 256 (1562275-256*(3424+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3427_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3428.size=min 256 (1562275-256*(3424+4))
              have he : min 256 (1562275-256*(3424+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3428_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3429.size=min 256 (1562275-256*(3424+5))
              have he : min 256 (1562275-256*(3424+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3429_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3430.size=min 256 (1562275-256*(3424+6))
              have he : min 256 (1562275-256*(3424+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3430_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3431.size=min 256 (1562275-256*(3424+7))
              have he : min 256 (1562275-256*(3424+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3431_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3432.size=min 256 (1562275-256*(3424+8))
              have he : min 256 (1562275-256*(3424+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3432_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3433.size=min 256 (1562275-256*(3424+9))
              have he : min 256 (1562275-256*(3424+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3433_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3434.size=min 256 (1562275-256*(3424+10))
              have he : min 256 (1562275-256*(3424+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3434_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3435.size=min 256 (1562275-256*(3424+11))
              have he : min 256 (1562275-256*(3424+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3435_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3436.size=min 256 (1562275-256*(3424+12))
              have he : min 256 (1562275-256*(3424+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3436_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3437.size=min 256 (1562275-256*(3424+13))
              have he : min 256 (1562275-256*(3424+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3437_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3438.size=min 256 (1562275-256*(3424+14))
              have he : min 256 (1562275-256*(3424+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3438_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3439.size=min 256 (1562275-256*(3424+15))
              have he : min 256 (1562275-256*(3424+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3439_size_checked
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
              change rawFrame00Block3440.size=min 256 (1562275-256*(3424+16))
              have he : min 256 (1562275-256*(3424+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3440_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3441.size=min 256 (1562275-256*(3424+17))
              have he : min 256 (1562275-256*(3424+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3441_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3442.size=min 256 (1562275-256*(3424+18))
              have he : min 256 (1562275-256*(3424+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3442_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3443.size=min 256 (1562275-256*(3424+19))
              have he : min 256 (1562275-256*(3424+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3443_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3444.size=min 256 (1562275-256*(3424+20))
              have he : min 256 (1562275-256*(3424+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3444_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3445.size=min 256 (1562275-256*(3424+21))
              have he : min 256 (1562275-256*(3424+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3445_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3446.size=min 256 (1562275-256*(3424+22))
              have he : min 256 (1562275-256*(3424+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3446_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3447.size=min 256 (1562275-256*(3424+23))
              have he : min 256 (1562275-256*(3424+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3447_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3448.size=min 256 (1562275-256*(3424+24))
              have he : min 256 (1562275-256*(3424+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3448_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3449.size=min 256 (1562275-256*(3424+25))
              have he : min 256 (1562275-256*(3424+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3449_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3450.size=min 256 (1562275-256*(3424+26))
              have he : min 256 (1562275-256*(3424+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3450_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3451.size=min 256 (1562275-256*(3424+27))
              have he : min 256 (1562275-256*(3424+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3451_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3452.size=min 256 (1562275-256*(3424+28))
              have he : min 256 (1562275-256*(3424+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3452_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3453.size=min 256 (1562275-256*(3424+29))
              have he : min 256 (1562275-256*(3424+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3453_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3454.size=min 256 (1562275-256*(3424+30))
              have he : min 256 (1562275-256*(3424+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3454_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3455.size=min 256 (1562275-256*(3424+31))
              have he : min 256 (1562275-256*(3424+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3455_size_checked
  ·
    have he : 1562275≤256*(3424+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00107Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00107_boundary (b : Nat) (hb : b<32) (hpos : 0<3424+b) (hactive : 256*(3424+b)<1562275) :
    ((if b=0 then rawPart00107Previous else rawPart00107Lookup (b-1))[255]!).singletonWord <
      ((rawPart00107Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3423[255]!).singletonWord<(rawFrame00Block3424[0]!).singletonWord
            have hs : rawFrame00Block3423.size=256 := beq_iff_eq.mp rawFrame00Block3423_size_checked
            have hh := of_decide_eq_true rawFrame00Block3424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3424[255]!).singletonWord<(rawFrame00Block3425[0]!).singletonWord
            have hs : rawFrame00Block3424.size=256 := beq_iff_eq.mp rawFrame00Block3424_size_checked
            have hh := of_decide_eq_true rawFrame00Block3425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3425[255]!).singletonWord<(rawFrame00Block3426[0]!).singletonWord
            have hs : rawFrame00Block3425.size=256 := beq_iff_eq.mp rawFrame00Block3425_size_checked
            have hh := of_decide_eq_true rawFrame00Block3426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3426[255]!).singletonWord<(rawFrame00Block3427[0]!).singletonWord
            have hs : rawFrame00Block3426.size=256 := beq_iff_eq.mp rawFrame00Block3426_size_checked
            have hh := of_decide_eq_true rawFrame00Block3427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3427[255]!).singletonWord<(rawFrame00Block3428[0]!).singletonWord
            have hs : rawFrame00Block3427.size=256 := beq_iff_eq.mp rawFrame00Block3427_size_checked
            have hh := of_decide_eq_true rawFrame00Block3428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3428[255]!).singletonWord<(rawFrame00Block3429[0]!).singletonWord
            have hs : rawFrame00Block3428.size=256 := beq_iff_eq.mp rawFrame00Block3428_size_checked
            have hh := of_decide_eq_true rawFrame00Block3429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3429[255]!).singletonWord<(rawFrame00Block3430[0]!).singletonWord
            have hs : rawFrame00Block3429.size=256 := beq_iff_eq.mp rawFrame00Block3429_size_checked
            have hh := of_decide_eq_true rawFrame00Block3430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3430[255]!).singletonWord<(rawFrame00Block3431[0]!).singletonWord
            have hs : rawFrame00Block3430.size=256 := beq_iff_eq.mp rawFrame00Block3430_size_checked
            have hh := of_decide_eq_true rawFrame00Block3431_boundary_checked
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
            change (rawFrame00Block3431[255]!).singletonWord<(rawFrame00Block3432[0]!).singletonWord
            have hs : rawFrame00Block3431.size=256 := beq_iff_eq.mp rawFrame00Block3431_size_checked
            have hh := of_decide_eq_true rawFrame00Block3432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3432[255]!).singletonWord<(rawFrame00Block3433[0]!).singletonWord
            have hs : rawFrame00Block3432.size=256 := beq_iff_eq.mp rawFrame00Block3432_size_checked
            have hh := of_decide_eq_true rawFrame00Block3433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3433[255]!).singletonWord<(rawFrame00Block3434[0]!).singletonWord
            have hs : rawFrame00Block3433.size=256 := beq_iff_eq.mp rawFrame00Block3433_size_checked
            have hh := of_decide_eq_true rawFrame00Block3434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3434[255]!).singletonWord<(rawFrame00Block3435[0]!).singletonWord
            have hs : rawFrame00Block3434.size=256 := beq_iff_eq.mp rawFrame00Block3434_size_checked
            have hh := of_decide_eq_true rawFrame00Block3435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3435[255]!).singletonWord<(rawFrame00Block3436[0]!).singletonWord
            have hs : rawFrame00Block3435.size=256 := beq_iff_eq.mp rawFrame00Block3435_size_checked
            have hh := of_decide_eq_true rawFrame00Block3436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3436[255]!).singletonWord<(rawFrame00Block3437[0]!).singletonWord
            have hs : rawFrame00Block3436.size=256 := beq_iff_eq.mp rawFrame00Block3436_size_checked
            have hh := of_decide_eq_true rawFrame00Block3437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3437[255]!).singletonWord<(rawFrame00Block3438[0]!).singletonWord
            have hs : rawFrame00Block3437.size=256 := beq_iff_eq.mp rawFrame00Block3437_size_checked
            have hh := of_decide_eq_true rawFrame00Block3438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3438[255]!).singletonWord<(rawFrame00Block3439[0]!).singletonWord
            have hs : rawFrame00Block3438.size=256 := beq_iff_eq.mp rawFrame00Block3438_size_checked
            have hh := of_decide_eq_true rawFrame00Block3439_boundary_checked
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
            change (rawFrame00Block3439[255]!).singletonWord<(rawFrame00Block3440[0]!).singletonWord
            have hs : rawFrame00Block3439.size=256 := beq_iff_eq.mp rawFrame00Block3439_size_checked
            have hh := of_decide_eq_true rawFrame00Block3440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3440[255]!).singletonWord<(rawFrame00Block3441[0]!).singletonWord
            have hs : rawFrame00Block3440.size=256 := beq_iff_eq.mp rawFrame00Block3440_size_checked
            have hh := of_decide_eq_true rawFrame00Block3441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3441[255]!).singletonWord<(rawFrame00Block3442[0]!).singletonWord
            have hs : rawFrame00Block3441.size=256 := beq_iff_eq.mp rawFrame00Block3441_size_checked
            have hh := of_decide_eq_true rawFrame00Block3442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3442[255]!).singletonWord<(rawFrame00Block3443[0]!).singletonWord
            have hs : rawFrame00Block3442.size=256 := beq_iff_eq.mp rawFrame00Block3442_size_checked
            have hh := of_decide_eq_true rawFrame00Block3443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3443[255]!).singletonWord<(rawFrame00Block3444[0]!).singletonWord
            have hs : rawFrame00Block3443.size=256 := beq_iff_eq.mp rawFrame00Block3443_size_checked
            have hh := of_decide_eq_true rawFrame00Block3444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3444[255]!).singletonWord<(rawFrame00Block3445[0]!).singletonWord
            have hs : rawFrame00Block3444.size=256 := beq_iff_eq.mp rawFrame00Block3444_size_checked
            have hh := of_decide_eq_true rawFrame00Block3445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3445[255]!).singletonWord<(rawFrame00Block3446[0]!).singletonWord
            have hs : rawFrame00Block3445.size=256 := beq_iff_eq.mp rawFrame00Block3445_size_checked
            have hh := of_decide_eq_true rawFrame00Block3446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3446[255]!).singletonWord<(rawFrame00Block3447[0]!).singletonWord
            have hs : rawFrame00Block3446.size=256 := beq_iff_eq.mp rawFrame00Block3446_size_checked
            have hh := of_decide_eq_true rawFrame00Block3447_boundary_checked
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
            change (rawFrame00Block3447[255]!).singletonWord<(rawFrame00Block3448[0]!).singletonWord
            have hs : rawFrame00Block3447.size=256 := beq_iff_eq.mp rawFrame00Block3447_size_checked
            have hh := of_decide_eq_true rawFrame00Block3448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3448[255]!).singletonWord<(rawFrame00Block3449[0]!).singletonWord
            have hs : rawFrame00Block3448.size=256 := beq_iff_eq.mp rawFrame00Block3448_size_checked
            have hh := of_decide_eq_true rawFrame00Block3449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3449[255]!).singletonWord<(rawFrame00Block3450[0]!).singletonWord
            have hs : rawFrame00Block3449.size=256 := beq_iff_eq.mp rawFrame00Block3449_size_checked
            have hh := of_decide_eq_true rawFrame00Block3450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3450[255]!).singletonWord<(rawFrame00Block3451[0]!).singletonWord
            have hs : rawFrame00Block3450.size=256 := beq_iff_eq.mp rawFrame00Block3450_size_checked
            have hh := of_decide_eq_true rawFrame00Block3451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3451[255]!).singletonWord<(rawFrame00Block3452[0]!).singletonWord
            have hs : rawFrame00Block3451.size=256 := beq_iff_eq.mp rawFrame00Block3451_size_checked
            have hh := of_decide_eq_true rawFrame00Block3452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3452[255]!).singletonWord<(rawFrame00Block3453[0]!).singletonWord
            have hs : rawFrame00Block3452.size=256 := beq_iff_eq.mp rawFrame00Block3452_size_checked
            have hh := of_decide_eq_true rawFrame00Block3453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3453[255]!).singletonWord<(rawFrame00Block3454[0]!).singletonWord
            have hs : rawFrame00Block3453.size=256 := beq_iff_eq.mp rawFrame00Block3453_size_checked
            have hh := of_decide_eq_true rawFrame00Block3454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3454[255]!).singletonWord<(rawFrame00Block3455[0]!).singletonWord
            have hs : rawFrame00Block3454.size=256 := beq_iff_eq.mp rawFrame00Block3454_size_checked
            have hh := of_decide_eq_true rawFrame00Block3455_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00107_checked
#print axioms RawPart00107_size
#print axioms RawPart00107_boundary

end TanukiP62.RawSyndromeCover.CertificateData

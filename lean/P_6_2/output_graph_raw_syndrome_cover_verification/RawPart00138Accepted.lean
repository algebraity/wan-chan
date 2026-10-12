import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00138Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part137Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00138_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00138Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4416=true
              exact rawFrame00Block4416_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4417=true
              exact rawFrame00Block4417_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4418=true
              exact rawFrame00Block4418_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4419=true
              exact rawFrame00Block4419_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4420=true
              exact rawFrame00Block4420_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4421=true
              exact rawFrame00Block4421_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4422=true
              exact rawFrame00Block4422_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4423=true
              exact rawFrame00Block4423_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4424=true
              exact rawFrame00Block4424_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4425=true
              exact rawFrame00Block4425_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4426=true
              exact rawFrame00Block4426_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4427=true
              exact rawFrame00Block4427_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4428=true
              exact rawFrame00Block4428_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4429=true
              exact rawFrame00Block4429_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4430=true
              exact rawFrame00Block4430_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4431=true
              exact rawFrame00Block4431_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4432=true
              exact rawFrame00Block4432_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4433=true
              exact rawFrame00Block4433_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4434=true
              exact rawFrame00Block4434_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4435=true
              exact rawFrame00Block4435_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4436=true
              exact rawFrame00Block4436_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4437=true
              exact rawFrame00Block4437_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4438=true
              exact rawFrame00Block4438_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4439=true
              exact rawFrame00Block4439_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4440=true
              exact rawFrame00Block4440_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4441=true
              exact rawFrame00Block4441_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4442=true
              exact rawFrame00Block4442_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4443=true
              exact rawFrame00Block4443_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4444=true
              exact rawFrame00Block4444_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4445=true
              exact rawFrame00Block4445_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4446=true
              exact rawFrame00Block4446_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4447=true
              exact rawFrame00Block4447_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00138Lookup b)=true
    rw [show rawPart00138Lookup b=#[] by simp only [rawPart00138Lookup,if_neg hc]]
    rfl

theorem RawPart00138_size (b : Nat) (hb : b<32) : (rawPart00138Lookup b).size=min 256 (1562275-256*(4416+b)) := by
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
              change rawFrame00Block4416.size=min 256 (1562275-256*(4416+0))
              have he : min 256 (1562275-256*(4416+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4416_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4417.size=min 256 (1562275-256*(4416+1))
              have he : min 256 (1562275-256*(4416+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4417_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4418.size=min 256 (1562275-256*(4416+2))
              have he : min 256 (1562275-256*(4416+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4418_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4419.size=min 256 (1562275-256*(4416+3))
              have he : min 256 (1562275-256*(4416+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4419_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4420.size=min 256 (1562275-256*(4416+4))
              have he : min 256 (1562275-256*(4416+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4420_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4421.size=min 256 (1562275-256*(4416+5))
              have he : min 256 (1562275-256*(4416+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4421_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4422.size=min 256 (1562275-256*(4416+6))
              have he : min 256 (1562275-256*(4416+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4422_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4423.size=min 256 (1562275-256*(4416+7))
              have he : min 256 (1562275-256*(4416+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4423_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4424.size=min 256 (1562275-256*(4416+8))
              have he : min 256 (1562275-256*(4416+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4424_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4425.size=min 256 (1562275-256*(4416+9))
              have he : min 256 (1562275-256*(4416+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4425_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4426.size=min 256 (1562275-256*(4416+10))
              have he : min 256 (1562275-256*(4416+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4426_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4427.size=min 256 (1562275-256*(4416+11))
              have he : min 256 (1562275-256*(4416+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4427_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4428.size=min 256 (1562275-256*(4416+12))
              have he : min 256 (1562275-256*(4416+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4428_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4429.size=min 256 (1562275-256*(4416+13))
              have he : min 256 (1562275-256*(4416+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4429_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4430.size=min 256 (1562275-256*(4416+14))
              have he : min 256 (1562275-256*(4416+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4430_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4431.size=min 256 (1562275-256*(4416+15))
              have he : min 256 (1562275-256*(4416+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4431_size_checked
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
              change rawFrame00Block4432.size=min 256 (1562275-256*(4416+16))
              have he : min 256 (1562275-256*(4416+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4432_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4433.size=min 256 (1562275-256*(4416+17))
              have he : min 256 (1562275-256*(4416+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4433_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4434.size=min 256 (1562275-256*(4416+18))
              have he : min 256 (1562275-256*(4416+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4434_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4435.size=min 256 (1562275-256*(4416+19))
              have he : min 256 (1562275-256*(4416+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4435_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4436.size=min 256 (1562275-256*(4416+20))
              have he : min 256 (1562275-256*(4416+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4436_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4437.size=min 256 (1562275-256*(4416+21))
              have he : min 256 (1562275-256*(4416+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4437_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4438.size=min 256 (1562275-256*(4416+22))
              have he : min 256 (1562275-256*(4416+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4438_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4439.size=min 256 (1562275-256*(4416+23))
              have he : min 256 (1562275-256*(4416+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4439_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4440.size=min 256 (1562275-256*(4416+24))
              have he : min 256 (1562275-256*(4416+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4440_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4441.size=min 256 (1562275-256*(4416+25))
              have he : min 256 (1562275-256*(4416+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4441_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4442.size=min 256 (1562275-256*(4416+26))
              have he : min 256 (1562275-256*(4416+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4442_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4443.size=min 256 (1562275-256*(4416+27))
              have he : min 256 (1562275-256*(4416+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4443_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4444.size=min 256 (1562275-256*(4416+28))
              have he : min 256 (1562275-256*(4416+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4444_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4445.size=min 256 (1562275-256*(4416+29))
              have he : min 256 (1562275-256*(4416+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4445_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4446.size=min 256 (1562275-256*(4416+30))
              have he : min 256 (1562275-256*(4416+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4446_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4447.size=min 256 (1562275-256*(4416+31))
              have he : min 256 (1562275-256*(4416+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4447_size_checked
  ·
    have he : 1562275≤256*(4416+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00138Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00138_boundary (b : Nat) (hb : b<32) (hpos : 0<4416+b) (hactive : 256*(4416+b)<1562275) :
    ((if b=0 then rawPart00138Previous else rawPart00138Lookup (b-1))[255]!).singletonWord <
      ((rawPart00138Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4415[255]!).singletonWord<(rawFrame00Block4416[0]!).singletonWord
            have hs : rawFrame00Block4415.size=256 := beq_iff_eq.mp rawFrame00Block4415_size_checked
            have hh := of_decide_eq_true rawFrame00Block4416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4416[255]!).singletonWord<(rawFrame00Block4417[0]!).singletonWord
            have hs : rawFrame00Block4416.size=256 := beq_iff_eq.mp rawFrame00Block4416_size_checked
            have hh := of_decide_eq_true rawFrame00Block4417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4417[255]!).singletonWord<(rawFrame00Block4418[0]!).singletonWord
            have hs : rawFrame00Block4417.size=256 := beq_iff_eq.mp rawFrame00Block4417_size_checked
            have hh := of_decide_eq_true rawFrame00Block4418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4418[255]!).singletonWord<(rawFrame00Block4419[0]!).singletonWord
            have hs : rawFrame00Block4418.size=256 := beq_iff_eq.mp rawFrame00Block4418_size_checked
            have hh := of_decide_eq_true rawFrame00Block4419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4419[255]!).singletonWord<(rawFrame00Block4420[0]!).singletonWord
            have hs : rawFrame00Block4419.size=256 := beq_iff_eq.mp rawFrame00Block4419_size_checked
            have hh := of_decide_eq_true rawFrame00Block4420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4420[255]!).singletonWord<(rawFrame00Block4421[0]!).singletonWord
            have hs : rawFrame00Block4420.size=256 := beq_iff_eq.mp rawFrame00Block4420_size_checked
            have hh := of_decide_eq_true rawFrame00Block4421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4421[255]!).singletonWord<(rawFrame00Block4422[0]!).singletonWord
            have hs : rawFrame00Block4421.size=256 := beq_iff_eq.mp rawFrame00Block4421_size_checked
            have hh := of_decide_eq_true rawFrame00Block4422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4422[255]!).singletonWord<(rawFrame00Block4423[0]!).singletonWord
            have hs : rawFrame00Block4422.size=256 := beq_iff_eq.mp rawFrame00Block4422_size_checked
            have hh := of_decide_eq_true rawFrame00Block4423_boundary_checked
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
            change (rawFrame00Block4423[255]!).singletonWord<(rawFrame00Block4424[0]!).singletonWord
            have hs : rawFrame00Block4423.size=256 := beq_iff_eq.mp rawFrame00Block4423_size_checked
            have hh := of_decide_eq_true rawFrame00Block4424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4424[255]!).singletonWord<(rawFrame00Block4425[0]!).singletonWord
            have hs : rawFrame00Block4424.size=256 := beq_iff_eq.mp rawFrame00Block4424_size_checked
            have hh := of_decide_eq_true rawFrame00Block4425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4425[255]!).singletonWord<(rawFrame00Block4426[0]!).singletonWord
            have hs : rawFrame00Block4425.size=256 := beq_iff_eq.mp rawFrame00Block4425_size_checked
            have hh := of_decide_eq_true rawFrame00Block4426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4426[255]!).singletonWord<(rawFrame00Block4427[0]!).singletonWord
            have hs : rawFrame00Block4426.size=256 := beq_iff_eq.mp rawFrame00Block4426_size_checked
            have hh := of_decide_eq_true rawFrame00Block4427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4427[255]!).singletonWord<(rawFrame00Block4428[0]!).singletonWord
            have hs : rawFrame00Block4427.size=256 := beq_iff_eq.mp rawFrame00Block4427_size_checked
            have hh := of_decide_eq_true rawFrame00Block4428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4428[255]!).singletonWord<(rawFrame00Block4429[0]!).singletonWord
            have hs : rawFrame00Block4428.size=256 := beq_iff_eq.mp rawFrame00Block4428_size_checked
            have hh := of_decide_eq_true rawFrame00Block4429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4429[255]!).singletonWord<(rawFrame00Block4430[0]!).singletonWord
            have hs : rawFrame00Block4429.size=256 := beq_iff_eq.mp rawFrame00Block4429_size_checked
            have hh := of_decide_eq_true rawFrame00Block4430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4430[255]!).singletonWord<(rawFrame00Block4431[0]!).singletonWord
            have hs : rawFrame00Block4430.size=256 := beq_iff_eq.mp rawFrame00Block4430_size_checked
            have hh := of_decide_eq_true rawFrame00Block4431_boundary_checked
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
            change (rawFrame00Block4431[255]!).singletonWord<(rawFrame00Block4432[0]!).singletonWord
            have hs : rawFrame00Block4431.size=256 := beq_iff_eq.mp rawFrame00Block4431_size_checked
            have hh := of_decide_eq_true rawFrame00Block4432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4432[255]!).singletonWord<(rawFrame00Block4433[0]!).singletonWord
            have hs : rawFrame00Block4432.size=256 := beq_iff_eq.mp rawFrame00Block4432_size_checked
            have hh := of_decide_eq_true rawFrame00Block4433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4433[255]!).singletonWord<(rawFrame00Block4434[0]!).singletonWord
            have hs : rawFrame00Block4433.size=256 := beq_iff_eq.mp rawFrame00Block4433_size_checked
            have hh := of_decide_eq_true rawFrame00Block4434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4434[255]!).singletonWord<(rawFrame00Block4435[0]!).singletonWord
            have hs : rawFrame00Block4434.size=256 := beq_iff_eq.mp rawFrame00Block4434_size_checked
            have hh := of_decide_eq_true rawFrame00Block4435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4435[255]!).singletonWord<(rawFrame00Block4436[0]!).singletonWord
            have hs : rawFrame00Block4435.size=256 := beq_iff_eq.mp rawFrame00Block4435_size_checked
            have hh := of_decide_eq_true rawFrame00Block4436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4436[255]!).singletonWord<(rawFrame00Block4437[0]!).singletonWord
            have hs : rawFrame00Block4436.size=256 := beq_iff_eq.mp rawFrame00Block4436_size_checked
            have hh := of_decide_eq_true rawFrame00Block4437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4437[255]!).singletonWord<(rawFrame00Block4438[0]!).singletonWord
            have hs : rawFrame00Block4437.size=256 := beq_iff_eq.mp rawFrame00Block4437_size_checked
            have hh := of_decide_eq_true rawFrame00Block4438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4438[255]!).singletonWord<(rawFrame00Block4439[0]!).singletonWord
            have hs : rawFrame00Block4438.size=256 := beq_iff_eq.mp rawFrame00Block4438_size_checked
            have hh := of_decide_eq_true rawFrame00Block4439_boundary_checked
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
            change (rawFrame00Block4439[255]!).singletonWord<(rawFrame00Block4440[0]!).singletonWord
            have hs : rawFrame00Block4439.size=256 := beq_iff_eq.mp rawFrame00Block4439_size_checked
            have hh := of_decide_eq_true rawFrame00Block4440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4440[255]!).singletonWord<(rawFrame00Block4441[0]!).singletonWord
            have hs : rawFrame00Block4440.size=256 := beq_iff_eq.mp rawFrame00Block4440_size_checked
            have hh := of_decide_eq_true rawFrame00Block4441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4441[255]!).singletonWord<(rawFrame00Block4442[0]!).singletonWord
            have hs : rawFrame00Block4441.size=256 := beq_iff_eq.mp rawFrame00Block4441_size_checked
            have hh := of_decide_eq_true rawFrame00Block4442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4442[255]!).singletonWord<(rawFrame00Block4443[0]!).singletonWord
            have hs : rawFrame00Block4442.size=256 := beq_iff_eq.mp rawFrame00Block4442_size_checked
            have hh := of_decide_eq_true rawFrame00Block4443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4443[255]!).singletonWord<(rawFrame00Block4444[0]!).singletonWord
            have hs : rawFrame00Block4443.size=256 := beq_iff_eq.mp rawFrame00Block4443_size_checked
            have hh := of_decide_eq_true rawFrame00Block4444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4444[255]!).singletonWord<(rawFrame00Block4445[0]!).singletonWord
            have hs : rawFrame00Block4444.size=256 := beq_iff_eq.mp rawFrame00Block4444_size_checked
            have hh := of_decide_eq_true rawFrame00Block4445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4445[255]!).singletonWord<(rawFrame00Block4446[0]!).singletonWord
            have hs : rawFrame00Block4445.size=256 := beq_iff_eq.mp rawFrame00Block4445_size_checked
            have hh := of_decide_eq_true rawFrame00Block4446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4446[255]!).singletonWord<(rawFrame00Block4447[0]!).singletonWord
            have hs : rawFrame00Block4446.size=256 := beq_iff_eq.mp rawFrame00Block4446_size_checked
            have hh := of_decide_eq_true rawFrame00Block4447_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00138_checked
#print axioms RawPart00138_size
#print axioms RawPart00138_boundary

end TanukiP62.RawSyndromeCover.CertificateData

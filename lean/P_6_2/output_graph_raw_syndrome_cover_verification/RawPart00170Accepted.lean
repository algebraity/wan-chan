import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00170Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part170Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00170_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00170Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5440=true
              exact rawFrame00Block5440_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5441=true
              exact rawFrame00Block5441_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5442=true
              exact rawFrame00Block5442_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5443=true
              exact rawFrame00Block5443_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5444=true
              exact rawFrame00Block5444_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5445=true
              exact rawFrame00Block5445_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5446=true
              exact rawFrame00Block5446_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5447=true
              exact rawFrame00Block5447_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5448=true
              exact rawFrame00Block5448_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5449=true
              exact rawFrame00Block5449_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5450=true
              exact rawFrame00Block5450_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5451=true
              exact rawFrame00Block5451_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5452=true
              exact rawFrame00Block5452_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5453=true
              exact rawFrame00Block5453_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5454=true
              exact rawFrame00Block5454_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5455=true
              exact rawFrame00Block5455_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5456=true
              exact rawFrame00Block5456_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5457=true
              exact rawFrame00Block5457_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5458=true
              exact rawFrame00Block5458_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5459=true
              exact rawFrame00Block5459_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5460=true
              exact rawFrame00Block5460_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5461=true
              exact rawFrame00Block5461_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5462=true
              exact rawFrame00Block5462_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5463=true
              exact rawFrame00Block5463_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5464=true
              exact rawFrame00Block5464_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5465=true
              exact rawFrame00Block5465_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5466=true
              exact rawFrame00Block5466_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5467=true
              exact rawFrame00Block5467_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5468=true
              exact rawFrame00Block5468_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5469=true
              exact rawFrame00Block5469_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5470=true
              exact rawFrame00Block5470_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5471=true
              exact rawFrame00Block5471_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00170Lookup b)=true
    rw [show rawPart00170Lookup b=#[] by simp only [rawPart00170Lookup,if_neg hc]]
    rfl

theorem RawPart00170_size (b : Nat) (hb : b<32) : (rawPart00170Lookup b).size=min 256 (1562275-256*(5440+b)) := by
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
              change rawFrame00Block5440.size=min 256 (1562275-256*(5440+0))
              have he : min 256 (1562275-256*(5440+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5440_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5441.size=min 256 (1562275-256*(5440+1))
              have he : min 256 (1562275-256*(5440+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5441_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5442.size=min 256 (1562275-256*(5440+2))
              have he : min 256 (1562275-256*(5440+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5442_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5443.size=min 256 (1562275-256*(5440+3))
              have he : min 256 (1562275-256*(5440+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5443_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5444.size=min 256 (1562275-256*(5440+4))
              have he : min 256 (1562275-256*(5440+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5444_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5445.size=min 256 (1562275-256*(5440+5))
              have he : min 256 (1562275-256*(5440+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5445_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5446.size=min 256 (1562275-256*(5440+6))
              have he : min 256 (1562275-256*(5440+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5446_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5447.size=min 256 (1562275-256*(5440+7))
              have he : min 256 (1562275-256*(5440+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5447_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5448.size=min 256 (1562275-256*(5440+8))
              have he : min 256 (1562275-256*(5440+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5448_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5449.size=min 256 (1562275-256*(5440+9))
              have he : min 256 (1562275-256*(5440+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5449_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5450.size=min 256 (1562275-256*(5440+10))
              have he : min 256 (1562275-256*(5440+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5450_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5451.size=min 256 (1562275-256*(5440+11))
              have he : min 256 (1562275-256*(5440+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5451_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5452.size=min 256 (1562275-256*(5440+12))
              have he : min 256 (1562275-256*(5440+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5452_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5453.size=min 256 (1562275-256*(5440+13))
              have he : min 256 (1562275-256*(5440+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5453_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5454.size=min 256 (1562275-256*(5440+14))
              have he : min 256 (1562275-256*(5440+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5454_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5455.size=min 256 (1562275-256*(5440+15))
              have he : min 256 (1562275-256*(5440+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5455_size_checked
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
              change rawFrame00Block5456.size=min 256 (1562275-256*(5440+16))
              have he : min 256 (1562275-256*(5440+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5456_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5457.size=min 256 (1562275-256*(5440+17))
              have he : min 256 (1562275-256*(5440+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5457_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5458.size=min 256 (1562275-256*(5440+18))
              have he : min 256 (1562275-256*(5440+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5458_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5459.size=min 256 (1562275-256*(5440+19))
              have he : min 256 (1562275-256*(5440+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5459_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5460.size=min 256 (1562275-256*(5440+20))
              have he : min 256 (1562275-256*(5440+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5460_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5461.size=min 256 (1562275-256*(5440+21))
              have he : min 256 (1562275-256*(5440+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5461_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5462.size=min 256 (1562275-256*(5440+22))
              have he : min 256 (1562275-256*(5440+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5462_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5463.size=min 256 (1562275-256*(5440+23))
              have he : min 256 (1562275-256*(5440+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5463_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5464.size=min 256 (1562275-256*(5440+24))
              have he : min 256 (1562275-256*(5440+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5464_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5465.size=min 256 (1562275-256*(5440+25))
              have he : min 256 (1562275-256*(5440+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5465_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5466.size=min 256 (1562275-256*(5440+26))
              have he : min 256 (1562275-256*(5440+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5466_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5467.size=min 256 (1562275-256*(5440+27))
              have he : min 256 (1562275-256*(5440+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5467_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5468.size=min 256 (1562275-256*(5440+28))
              have he : min 256 (1562275-256*(5440+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5468_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5469.size=min 256 (1562275-256*(5440+29))
              have he : min 256 (1562275-256*(5440+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5469_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5470.size=min 256 (1562275-256*(5440+30))
              have he : min 256 (1562275-256*(5440+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5470_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5471.size=min 256 (1562275-256*(5440+31))
              have he : min 256 (1562275-256*(5440+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5471_size_checked
  ·
    have he : 1562275≤256*(5440+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00170Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00170_boundary (b : Nat) (hb : b<32) (hpos : 0<5440+b) (hactive : 256*(5440+b)<1562275) :
    ((if b=0 then rawPart00170Previous else rawPart00170Lookup (b-1))[255]!).singletonWord <
      ((rawPart00170Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5439[255]!).singletonWord<(rawFrame00Block5440[0]!).singletonWord
            have hs : rawFrame00Block5439.size=256 := beq_iff_eq.mp rawFrame00Block5439_size_checked
            have hh := of_decide_eq_true rawFrame00Block5440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5440[255]!).singletonWord<(rawFrame00Block5441[0]!).singletonWord
            have hs : rawFrame00Block5440.size=256 := beq_iff_eq.mp rawFrame00Block5440_size_checked
            have hh := of_decide_eq_true rawFrame00Block5441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5441[255]!).singletonWord<(rawFrame00Block5442[0]!).singletonWord
            have hs : rawFrame00Block5441.size=256 := beq_iff_eq.mp rawFrame00Block5441_size_checked
            have hh := of_decide_eq_true rawFrame00Block5442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5442[255]!).singletonWord<(rawFrame00Block5443[0]!).singletonWord
            have hs : rawFrame00Block5442.size=256 := beq_iff_eq.mp rawFrame00Block5442_size_checked
            have hh := of_decide_eq_true rawFrame00Block5443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5443[255]!).singletonWord<(rawFrame00Block5444[0]!).singletonWord
            have hs : rawFrame00Block5443.size=256 := beq_iff_eq.mp rawFrame00Block5443_size_checked
            have hh := of_decide_eq_true rawFrame00Block5444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5444[255]!).singletonWord<(rawFrame00Block5445[0]!).singletonWord
            have hs : rawFrame00Block5444.size=256 := beq_iff_eq.mp rawFrame00Block5444_size_checked
            have hh := of_decide_eq_true rawFrame00Block5445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5445[255]!).singletonWord<(rawFrame00Block5446[0]!).singletonWord
            have hs : rawFrame00Block5445.size=256 := beq_iff_eq.mp rawFrame00Block5445_size_checked
            have hh := of_decide_eq_true rawFrame00Block5446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5446[255]!).singletonWord<(rawFrame00Block5447[0]!).singletonWord
            have hs : rawFrame00Block5446.size=256 := beq_iff_eq.mp rawFrame00Block5446_size_checked
            have hh := of_decide_eq_true rawFrame00Block5447_boundary_checked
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
            change (rawFrame00Block5447[255]!).singletonWord<(rawFrame00Block5448[0]!).singletonWord
            have hs : rawFrame00Block5447.size=256 := beq_iff_eq.mp rawFrame00Block5447_size_checked
            have hh := of_decide_eq_true rawFrame00Block5448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5448[255]!).singletonWord<(rawFrame00Block5449[0]!).singletonWord
            have hs : rawFrame00Block5448.size=256 := beq_iff_eq.mp rawFrame00Block5448_size_checked
            have hh := of_decide_eq_true rawFrame00Block5449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5449[255]!).singletonWord<(rawFrame00Block5450[0]!).singletonWord
            have hs : rawFrame00Block5449.size=256 := beq_iff_eq.mp rawFrame00Block5449_size_checked
            have hh := of_decide_eq_true rawFrame00Block5450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5450[255]!).singletonWord<(rawFrame00Block5451[0]!).singletonWord
            have hs : rawFrame00Block5450.size=256 := beq_iff_eq.mp rawFrame00Block5450_size_checked
            have hh := of_decide_eq_true rawFrame00Block5451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5451[255]!).singletonWord<(rawFrame00Block5452[0]!).singletonWord
            have hs : rawFrame00Block5451.size=256 := beq_iff_eq.mp rawFrame00Block5451_size_checked
            have hh := of_decide_eq_true rawFrame00Block5452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5452[255]!).singletonWord<(rawFrame00Block5453[0]!).singletonWord
            have hs : rawFrame00Block5452.size=256 := beq_iff_eq.mp rawFrame00Block5452_size_checked
            have hh := of_decide_eq_true rawFrame00Block5453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5453[255]!).singletonWord<(rawFrame00Block5454[0]!).singletonWord
            have hs : rawFrame00Block5453.size=256 := beq_iff_eq.mp rawFrame00Block5453_size_checked
            have hh := of_decide_eq_true rawFrame00Block5454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5454[255]!).singletonWord<(rawFrame00Block5455[0]!).singletonWord
            have hs : rawFrame00Block5454.size=256 := beq_iff_eq.mp rawFrame00Block5454_size_checked
            have hh := of_decide_eq_true rawFrame00Block5455_boundary_checked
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
            change (rawFrame00Block5455[255]!).singletonWord<(rawFrame00Block5456[0]!).singletonWord
            have hs : rawFrame00Block5455.size=256 := beq_iff_eq.mp rawFrame00Block5455_size_checked
            have hh := of_decide_eq_true rawFrame00Block5456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5456[255]!).singletonWord<(rawFrame00Block5457[0]!).singletonWord
            have hs : rawFrame00Block5456.size=256 := beq_iff_eq.mp rawFrame00Block5456_size_checked
            have hh := of_decide_eq_true rawFrame00Block5457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5457[255]!).singletonWord<(rawFrame00Block5458[0]!).singletonWord
            have hs : rawFrame00Block5457.size=256 := beq_iff_eq.mp rawFrame00Block5457_size_checked
            have hh := of_decide_eq_true rawFrame00Block5458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5458[255]!).singletonWord<(rawFrame00Block5459[0]!).singletonWord
            have hs : rawFrame00Block5458.size=256 := beq_iff_eq.mp rawFrame00Block5458_size_checked
            have hh := of_decide_eq_true rawFrame00Block5459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5459[255]!).singletonWord<(rawFrame00Block5460[0]!).singletonWord
            have hs : rawFrame00Block5459.size=256 := beq_iff_eq.mp rawFrame00Block5459_size_checked
            have hh := of_decide_eq_true rawFrame00Block5460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5460[255]!).singletonWord<(rawFrame00Block5461[0]!).singletonWord
            have hs : rawFrame00Block5460.size=256 := beq_iff_eq.mp rawFrame00Block5460_size_checked
            have hh := of_decide_eq_true rawFrame00Block5461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5461[255]!).singletonWord<(rawFrame00Block5462[0]!).singletonWord
            have hs : rawFrame00Block5461.size=256 := beq_iff_eq.mp rawFrame00Block5461_size_checked
            have hh := of_decide_eq_true rawFrame00Block5462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5462[255]!).singletonWord<(rawFrame00Block5463[0]!).singletonWord
            have hs : rawFrame00Block5462.size=256 := beq_iff_eq.mp rawFrame00Block5462_size_checked
            have hh := of_decide_eq_true rawFrame00Block5463_boundary_checked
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
            change (rawFrame00Block5463[255]!).singletonWord<(rawFrame00Block5464[0]!).singletonWord
            have hs : rawFrame00Block5463.size=256 := beq_iff_eq.mp rawFrame00Block5463_size_checked
            have hh := of_decide_eq_true rawFrame00Block5464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5464[255]!).singletonWord<(rawFrame00Block5465[0]!).singletonWord
            have hs : rawFrame00Block5464.size=256 := beq_iff_eq.mp rawFrame00Block5464_size_checked
            have hh := of_decide_eq_true rawFrame00Block5465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5465[255]!).singletonWord<(rawFrame00Block5466[0]!).singletonWord
            have hs : rawFrame00Block5465.size=256 := beq_iff_eq.mp rawFrame00Block5465_size_checked
            have hh := of_decide_eq_true rawFrame00Block5466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5466[255]!).singletonWord<(rawFrame00Block5467[0]!).singletonWord
            have hs : rawFrame00Block5466.size=256 := beq_iff_eq.mp rawFrame00Block5466_size_checked
            have hh := of_decide_eq_true rawFrame00Block5467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5467[255]!).singletonWord<(rawFrame00Block5468[0]!).singletonWord
            have hs : rawFrame00Block5467.size=256 := beq_iff_eq.mp rawFrame00Block5467_size_checked
            have hh := of_decide_eq_true rawFrame00Block5468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5468[255]!).singletonWord<(rawFrame00Block5469[0]!).singletonWord
            have hs : rawFrame00Block5468.size=256 := beq_iff_eq.mp rawFrame00Block5468_size_checked
            have hh := of_decide_eq_true rawFrame00Block5469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5469[255]!).singletonWord<(rawFrame00Block5470[0]!).singletonWord
            have hs : rawFrame00Block5469.size=256 := beq_iff_eq.mp rawFrame00Block5469_size_checked
            have hh := of_decide_eq_true rawFrame00Block5470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5470[255]!).singletonWord<(rawFrame00Block5471[0]!).singletonWord
            have hs : rawFrame00Block5470.size=256 := beq_iff_eq.mp rawFrame00Block5470_size_checked
            have hh := of_decide_eq_true rawFrame00Block5471_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00170_checked
#print axioms RawPart00170_size
#print axioms RawPart00170_boundary

end TanukiP62.RawSyndromeCover.CertificateData

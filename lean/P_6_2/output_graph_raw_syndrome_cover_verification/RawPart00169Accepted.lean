import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00169Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part169Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part168Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00169_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00169Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5408=true
              exact rawFrame00Block5408_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5409=true
              exact rawFrame00Block5409_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5410=true
              exact rawFrame00Block5410_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5411=true
              exact rawFrame00Block5411_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5412=true
              exact rawFrame00Block5412_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5413=true
              exact rawFrame00Block5413_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5414=true
              exact rawFrame00Block5414_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5415=true
              exact rawFrame00Block5415_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5416=true
              exact rawFrame00Block5416_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5417=true
              exact rawFrame00Block5417_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5418=true
              exact rawFrame00Block5418_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5419=true
              exact rawFrame00Block5419_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5420=true
              exact rawFrame00Block5420_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5421=true
              exact rawFrame00Block5421_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5422=true
              exact rawFrame00Block5422_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5423=true
              exact rawFrame00Block5423_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5424=true
              exact rawFrame00Block5424_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5425=true
              exact rawFrame00Block5425_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5426=true
              exact rawFrame00Block5426_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5427=true
              exact rawFrame00Block5427_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5428=true
              exact rawFrame00Block5428_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5429=true
              exact rawFrame00Block5429_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5430=true
              exact rawFrame00Block5430_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5431=true
              exact rawFrame00Block5431_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5432=true
              exact rawFrame00Block5432_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5433=true
              exact rawFrame00Block5433_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5434=true
              exact rawFrame00Block5434_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5435=true
              exact rawFrame00Block5435_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5436=true
              exact rawFrame00Block5436_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5437=true
              exact rawFrame00Block5437_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5438=true
              exact rawFrame00Block5438_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5439=true
              exact rawFrame00Block5439_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00169Lookup b)=true
    rw [show rawPart00169Lookup b=#[] by simp only [rawPart00169Lookup,if_neg hc]]
    rfl

theorem RawPart00169_size (b : Nat) (hb : b<32) : (rawPart00169Lookup b).size=min 256 (1562275-256*(5408+b)) := by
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
              change rawFrame00Block5408.size=min 256 (1562275-256*(5408+0))
              have he : min 256 (1562275-256*(5408+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5408_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5409.size=min 256 (1562275-256*(5408+1))
              have he : min 256 (1562275-256*(5408+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5409_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5410.size=min 256 (1562275-256*(5408+2))
              have he : min 256 (1562275-256*(5408+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5410_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5411.size=min 256 (1562275-256*(5408+3))
              have he : min 256 (1562275-256*(5408+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5411_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5412.size=min 256 (1562275-256*(5408+4))
              have he : min 256 (1562275-256*(5408+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5412_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5413.size=min 256 (1562275-256*(5408+5))
              have he : min 256 (1562275-256*(5408+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5413_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5414.size=min 256 (1562275-256*(5408+6))
              have he : min 256 (1562275-256*(5408+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5414_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5415.size=min 256 (1562275-256*(5408+7))
              have he : min 256 (1562275-256*(5408+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5415_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5416.size=min 256 (1562275-256*(5408+8))
              have he : min 256 (1562275-256*(5408+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5416_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5417.size=min 256 (1562275-256*(5408+9))
              have he : min 256 (1562275-256*(5408+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5417_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5418.size=min 256 (1562275-256*(5408+10))
              have he : min 256 (1562275-256*(5408+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5418_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5419.size=min 256 (1562275-256*(5408+11))
              have he : min 256 (1562275-256*(5408+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5419_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5420.size=min 256 (1562275-256*(5408+12))
              have he : min 256 (1562275-256*(5408+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5420_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5421.size=min 256 (1562275-256*(5408+13))
              have he : min 256 (1562275-256*(5408+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5421_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5422.size=min 256 (1562275-256*(5408+14))
              have he : min 256 (1562275-256*(5408+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5422_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5423.size=min 256 (1562275-256*(5408+15))
              have he : min 256 (1562275-256*(5408+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5423_size_checked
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
              change rawFrame00Block5424.size=min 256 (1562275-256*(5408+16))
              have he : min 256 (1562275-256*(5408+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5424_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5425.size=min 256 (1562275-256*(5408+17))
              have he : min 256 (1562275-256*(5408+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5425_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5426.size=min 256 (1562275-256*(5408+18))
              have he : min 256 (1562275-256*(5408+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5426_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5427.size=min 256 (1562275-256*(5408+19))
              have he : min 256 (1562275-256*(5408+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5427_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5428.size=min 256 (1562275-256*(5408+20))
              have he : min 256 (1562275-256*(5408+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5428_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5429.size=min 256 (1562275-256*(5408+21))
              have he : min 256 (1562275-256*(5408+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5429_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5430.size=min 256 (1562275-256*(5408+22))
              have he : min 256 (1562275-256*(5408+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5430_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5431.size=min 256 (1562275-256*(5408+23))
              have he : min 256 (1562275-256*(5408+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5431_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5432.size=min 256 (1562275-256*(5408+24))
              have he : min 256 (1562275-256*(5408+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5432_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5433.size=min 256 (1562275-256*(5408+25))
              have he : min 256 (1562275-256*(5408+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5433_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5434.size=min 256 (1562275-256*(5408+26))
              have he : min 256 (1562275-256*(5408+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5434_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5435.size=min 256 (1562275-256*(5408+27))
              have he : min 256 (1562275-256*(5408+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5435_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5436.size=min 256 (1562275-256*(5408+28))
              have he : min 256 (1562275-256*(5408+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5436_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5437.size=min 256 (1562275-256*(5408+29))
              have he : min 256 (1562275-256*(5408+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5437_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5438.size=min 256 (1562275-256*(5408+30))
              have he : min 256 (1562275-256*(5408+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5438_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5439.size=min 256 (1562275-256*(5408+31))
              have he : min 256 (1562275-256*(5408+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5439_size_checked
  ·
    have he : 1562275≤256*(5408+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00169Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00169_boundary (b : Nat) (hb : b<32) (hpos : 0<5408+b) (hactive : 256*(5408+b)<1562275) :
    ((if b=0 then rawPart00169Previous else rawPart00169Lookup (b-1))[255]!).singletonWord <
      ((rawPart00169Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5407[255]!).singletonWord<(rawFrame00Block5408[0]!).singletonWord
            have hs : rawFrame00Block5407.size=256 := beq_iff_eq.mp rawFrame00Block5407_size_checked
            have hh := of_decide_eq_true rawFrame00Block5408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5408[255]!).singletonWord<(rawFrame00Block5409[0]!).singletonWord
            have hs : rawFrame00Block5408.size=256 := beq_iff_eq.mp rawFrame00Block5408_size_checked
            have hh := of_decide_eq_true rawFrame00Block5409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5409[255]!).singletonWord<(rawFrame00Block5410[0]!).singletonWord
            have hs : rawFrame00Block5409.size=256 := beq_iff_eq.mp rawFrame00Block5409_size_checked
            have hh := of_decide_eq_true rawFrame00Block5410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5410[255]!).singletonWord<(rawFrame00Block5411[0]!).singletonWord
            have hs : rawFrame00Block5410.size=256 := beq_iff_eq.mp rawFrame00Block5410_size_checked
            have hh := of_decide_eq_true rawFrame00Block5411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5411[255]!).singletonWord<(rawFrame00Block5412[0]!).singletonWord
            have hs : rawFrame00Block5411.size=256 := beq_iff_eq.mp rawFrame00Block5411_size_checked
            have hh := of_decide_eq_true rawFrame00Block5412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5412[255]!).singletonWord<(rawFrame00Block5413[0]!).singletonWord
            have hs : rawFrame00Block5412.size=256 := beq_iff_eq.mp rawFrame00Block5412_size_checked
            have hh := of_decide_eq_true rawFrame00Block5413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5413[255]!).singletonWord<(rawFrame00Block5414[0]!).singletonWord
            have hs : rawFrame00Block5413.size=256 := beq_iff_eq.mp rawFrame00Block5413_size_checked
            have hh := of_decide_eq_true rawFrame00Block5414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5414[255]!).singletonWord<(rawFrame00Block5415[0]!).singletonWord
            have hs : rawFrame00Block5414.size=256 := beq_iff_eq.mp rawFrame00Block5414_size_checked
            have hh := of_decide_eq_true rawFrame00Block5415_boundary_checked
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
            change (rawFrame00Block5415[255]!).singletonWord<(rawFrame00Block5416[0]!).singletonWord
            have hs : rawFrame00Block5415.size=256 := beq_iff_eq.mp rawFrame00Block5415_size_checked
            have hh := of_decide_eq_true rawFrame00Block5416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5416[255]!).singletonWord<(rawFrame00Block5417[0]!).singletonWord
            have hs : rawFrame00Block5416.size=256 := beq_iff_eq.mp rawFrame00Block5416_size_checked
            have hh := of_decide_eq_true rawFrame00Block5417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5417[255]!).singletonWord<(rawFrame00Block5418[0]!).singletonWord
            have hs : rawFrame00Block5417.size=256 := beq_iff_eq.mp rawFrame00Block5417_size_checked
            have hh := of_decide_eq_true rawFrame00Block5418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5418[255]!).singletonWord<(rawFrame00Block5419[0]!).singletonWord
            have hs : rawFrame00Block5418.size=256 := beq_iff_eq.mp rawFrame00Block5418_size_checked
            have hh := of_decide_eq_true rawFrame00Block5419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5419[255]!).singletonWord<(rawFrame00Block5420[0]!).singletonWord
            have hs : rawFrame00Block5419.size=256 := beq_iff_eq.mp rawFrame00Block5419_size_checked
            have hh := of_decide_eq_true rawFrame00Block5420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5420[255]!).singletonWord<(rawFrame00Block5421[0]!).singletonWord
            have hs : rawFrame00Block5420.size=256 := beq_iff_eq.mp rawFrame00Block5420_size_checked
            have hh := of_decide_eq_true rawFrame00Block5421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5421[255]!).singletonWord<(rawFrame00Block5422[0]!).singletonWord
            have hs : rawFrame00Block5421.size=256 := beq_iff_eq.mp rawFrame00Block5421_size_checked
            have hh := of_decide_eq_true rawFrame00Block5422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5422[255]!).singletonWord<(rawFrame00Block5423[0]!).singletonWord
            have hs : rawFrame00Block5422.size=256 := beq_iff_eq.mp rawFrame00Block5422_size_checked
            have hh := of_decide_eq_true rawFrame00Block5423_boundary_checked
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
            change (rawFrame00Block5423[255]!).singletonWord<(rawFrame00Block5424[0]!).singletonWord
            have hs : rawFrame00Block5423.size=256 := beq_iff_eq.mp rawFrame00Block5423_size_checked
            have hh := of_decide_eq_true rawFrame00Block5424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5424[255]!).singletonWord<(rawFrame00Block5425[0]!).singletonWord
            have hs : rawFrame00Block5424.size=256 := beq_iff_eq.mp rawFrame00Block5424_size_checked
            have hh := of_decide_eq_true rawFrame00Block5425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5425[255]!).singletonWord<(rawFrame00Block5426[0]!).singletonWord
            have hs : rawFrame00Block5425.size=256 := beq_iff_eq.mp rawFrame00Block5425_size_checked
            have hh := of_decide_eq_true rawFrame00Block5426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5426[255]!).singletonWord<(rawFrame00Block5427[0]!).singletonWord
            have hs : rawFrame00Block5426.size=256 := beq_iff_eq.mp rawFrame00Block5426_size_checked
            have hh := of_decide_eq_true rawFrame00Block5427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5427[255]!).singletonWord<(rawFrame00Block5428[0]!).singletonWord
            have hs : rawFrame00Block5427.size=256 := beq_iff_eq.mp rawFrame00Block5427_size_checked
            have hh := of_decide_eq_true rawFrame00Block5428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5428[255]!).singletonWord<(rawFrame00Block5429[0]!).singletonWord
            have hs : rawFrame00Block5428.size=256 := beq_iff_eq.mp rawFrame00Block5428_size_checked
            have hh := of_decide_eq_true rawFrame00Block5429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5429[255]!).singletonWord<(rawFrame00Block5430[0]!).singletonWord
            have hs : rawFrame00Block5429.size=256 := beq_iff_eq.mp rawFrame00Block5429_size_checked
            have hh := of_decide_eq_true rawFrame00Block5430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5430[255]!).singletonWord<(rawFrame00Block5431[0]!).singletonWord
            have hs : rawFrame00Block5430.size=256 := beq_iff_eq.mp rawFrame00Block5430_size_checked
            have hh := of_decide_eq_true rawFrame00Block5431_boundary_checked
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
            change (rawFrame00Block5431[255]!).singletonWord<(rawFrame00Block5432[0]!).singletonWord
            have hs : rawFrame00Block5431.size=256 := beq_iff_eq.mp rawFrame00Block5431_size_checked
            have hh := of_decide_eq_true rawFrame00Block5432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5432[255]!).singletonWord<(rawFrame00Block5433[0]!).singletonWord
            have hs : rawFrame00Block5432.size=256 := beq_iff_eq.mp rawFrame00Block5432_size_checked
            have hh := of_decide_eq_true rawFrame00Block5433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5433[255]!).singletonWord<(rawFrame00Block5434[0]!).singletonWord
            have hs : rawFrame00Block5433.size=256 := beq_iff_eq.mp rawFrame00Block5433_size_checked
            have hh := of_decide_eq_true rawFrame00Block5434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5434[255]!).singletonWord<(rawFrame00Block5435[0]!).singletonWord
            have hs : rawFrame00Block5434.size=256 := beq_iff_eq.mp rawFrame00Block5434_size_checked
            have hh := of_decide_eq_true rawFrame00Block5435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5435[255]!).singletonWord<(rawFrame00Block5436[0]!).singletonWord
            have hs : rawFrame00Block5435.size=256 := beq_iff_eq.mp rawFrame00Block5435_size_checked
            have hh := of_decide_eq_true rawFrame00Block5436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5436[255]!).singletonWord<(rawFrame00Block5437[0]!).singletonWord
            have hs : rawFrame00Block5436.size=256 := beq_iff_eq.mp rawFrame00Block5436_size_checked
            have hh := of_decide_eq_true rawFrame00Block5437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5437[255]!).singletonWord<(rawFrame00Block5438[0]!).singletonWord
            have hs : rawFrame00Block5437.size=256 := beq_iff_eq.mp rawFrame00Block5437_size_checked
            have hh := of_decide_eq_true rawFrame00Block5438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5438[255]!).singletonWord<(rawFrame00Block5439[0]!).singletonWord
            have hs : rawFrame00Block5438.size=256 := beq_iff_eq.mp rawFrame00Block5438_size_checked
            have hh := of_decide_eq_true rawFrame00Block5439_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00169_checked
#print axioms RawPart00169_size
#print axioms RawPart00169_boundary

end TanukiP62.RawSyndromeCover.CertificateData

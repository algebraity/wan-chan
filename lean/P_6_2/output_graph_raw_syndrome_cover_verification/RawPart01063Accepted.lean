import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01063Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part063Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part062Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01063_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01063Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2016=true
              exact rawFrame01Block2016_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2017=true
              exact rawFrame01Block2017_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2018=true
              exact rawFrame01Block2018_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2019=true
              exact rawFrame01Block2019_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2020=true
              exact rawFrame01Block2020_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2021=true
              exact rawFrame01Block2021_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2022=true
              exact rawFrame01Block2022_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2023=true
              exact rawFrame01Block2023_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2024=true
              exact rawFrame01Block2024_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2025=true
              exact rawFrame01Block2025_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2026=true
              exact rawFrame01Block2026_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2027=true
              exact rawFrame01Block2027_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2028=true
              exact rawFrame01Block2028_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2029=true
              exact rawFrame01Block2029_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2030=true
              exact rawFrame01Block2030_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2031=true
              exact rawFrame01Block2031_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2032=true
              exact rawFrame01Block2032_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2033=true
              exact rawFrame01Block2033_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2034=true
              exact rawFrame01Block2034_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2035=true
              exact rawFrame01Block2035_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2036=true
              exact rawFrame01Block2036_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2037=true
              exact rawFrame01Block2037_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2038=true
              exact rawFrame01Block2038_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2039=true
              exact rawFrame01Block2039_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2040=true
              exact rawFrame01Block2040_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2041=true
              exact rawFrame01Block2041_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2042=true
              exact rawFrame01Block2042_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2043=true
              exact rawFrame01Block2043_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2044=true
              exact rawFrame01Block2044_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2045=true
              exact rawFrame01Block2045_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2046=true
              exact rawFrame01Block2046_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2047=true
              exact rawFrame01Block2047_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01063Lookup b)=true
    rw [show rawPart01063Lookup b=#[] by simp only [rawPart01063Lookup,if_neg hc]]
    rfl

theorem RawPart01063_size (b : Nat) (hb : b<32) : (rawPart01063Lookup b).size=min 256 (657800-256*(2016+b)) := by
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
              change rawFrame01Block2016.size=min 256 (657800-256*(2016+0))
              have he : min 256 (657800-256*(2016+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2016_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block2017.size=min 256 (657800-256*(2016+1))
              have he : min 256 (657800-256*(2016+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2017_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block2018.size=min 256 (657800-256*(2016+2))
              have he : min 256 (657800-256*(2016+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2018_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block2019.size=min 256 (657800-256*(2016+3))
              have he : min 256 (657800-256*(2016+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2019_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block2020.size=min 256 (657800-256*(2016+4))
              have he : min 256 (657800-256*(2016+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2020_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block2021.size=min 256 (657800-256*(2016+5))
              have he : min 256 (657800-256*(2016+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2021_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block2022.size=min 256 (657800-256*(2016+6))
              have he : min 256 (657800-256*(2016+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2022_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block2023.size=min 256 (657800-256*(2016+7))
              have he : min 256 (657800-256*(2016+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2023_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block2024.size=min 256 (657800-256*(2016+8))
              have he : min 256 (657800-256*(2016+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2024_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block2025.size=min 256 (657800-256*(2016+9))
              have he : min 256 (657800-256*(2016+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2025_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block2026.size=min 256 (657800-256*(2016+10))
              have he : min 256 (657800-256*(2016+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2026_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block2027.size=min 256 (657800-256*(2016+11))
              have he : min 256 (657800-256*(2016+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2027_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block2028.size=min 256 (657800-256*(2016+12))
              have he : min 256 (657800-256*(2016+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2028_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block2029.size=min 256 (657800-256*(2016+13))
              have he : min 256 (657800-256*(2016+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2029_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block2030.size=min 256 (657800-256*(2016+14))
              have he : min 256 (657800-256*(2016+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2030_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block2031.size=min 256 (657800-256*(2016+15))
              have he : min 256 (657800-256*(2016+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2031_size_checked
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
              change rawFrame01Block2032.size=min 256 (657800-256*(2016+16))
              have he : min 256 (657800-256*(2016+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2032_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block2033.size=min 256 (657800-256*(2016+17))
              have he : min 256 (657800-256*(2016+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2033_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block2034.size=min 256 (657800-256*(2016+18))
              have he : min 256 (657800-256*(2016+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2034_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block2035.size=min 256 (657800-256*(2016+19))
              have he : min 256 (657800-256*(2016+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2035_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block2036.size=min 256 (657800-256*(2016+20))
              have he : min 256 (657800-256*(2016+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2036_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block2037.size=min 256 (657800-256*(2016+21))
              have he : min 256 (657800-256*(2016+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2037_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block2038.size=min 256 (657800-256*(2016+22))
              have he : min 256 (657800-256*(2016+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2038_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block2039.size=min 256 (657800-256*(2016+23))
              have he : min 256 (657800-256*(2016+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2039_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block2040.size=min 256 (657800-256*(2016+24))
              have he : min 256 (657800-256*(2016+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2040_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block2041.size=min 256 (657800-256*(2016+25))
              have he : min 256 (657800-256*(2016+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2041_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block2042.size=min 256 (657800-256*(2016+26))
              have he : min 256 (657800-256*(2016+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2042_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block2043.size=min 256 (657800-256*(2016+27))
              have he : min 256 (657800-256*(2016+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2043_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block2044.size=min 256 (657800-256*(2016+28))
              have he : min 256 (657800-256*(2016+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2044_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block2045.size=min 256 (657800-256*(2016+29))
              have he : min 256 (657800-256*(2016+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2045_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block2046.size=min 256 (657800-256*(2016+30))
              have he : min 256 (657800-256*(2016+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2046_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block2047.size=min 256 (657800-256*(2016+31))
              have he : min 256 (657800-256*(2016+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2047_size_checked
  ·
    have he : 657800≤256*(2016+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01063Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01063_boundary (b : Nat) (hb : b<32) (hpos : 0<2016+b) (hactive : 256*(2016+b)<657800) :
    ((if b=0 then rawPart01063Previous else rawPart01063Lookup (b-1))[255]!).singletonWord <
      ((rawPart01063Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block2015[255]!).singletonWord<(rawFrame01Block2016[0]!).singletonWord
            have hs : rawFrame01Block2015.size=256 := beq_iff_eq.mp rawFrame01Block2015_size_checked
            have hh := of_decide_eq_true rawFrame01Block2016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block2016[255]!).singletonWord<(rawFrame01Block2017[0]!).singletonWord
            have hs : rawFrame01Block2016.size=256 := beq_iff_eq.mp rawFrame01Block2016_size_checked
            have hh := of_decide_eq_true rawFrame01Block2017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block2017[255]!).singletonWord<(rawFrame01Block2018[0]!).singletonWord
            have hs : rawFrame01Block2017.size=256 := beq_iff_eq.mp rawFrame01Block2017_size_checked
            have hh := of_decide_eq_true rawFrame01Block2018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block2018[255]!).singletonWord<(rawFrame01Block2019[0]!).singletonWord
            have hs : rawFrame01Block2018.size=256 := beq_iff_eq.mp rawFrame01Block2018_size_checked
            have hh := of_decide_eq_true rawFrame01Block2019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block2019[255]!).singletonWord<(rawFrame01Block2020[0]!).singletonWord
            have hs : rawFrame01Block2019.size=256 := beq_iff_eq.mp rawFrame01Block2019_size_checked
            have hh := of_decide_eq_true rawFrame01Block2020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block2020[255]!).singletonWord<(rawFrame01Block2021[0]!).singletonWord
            have hs : rawFrame01Block2020.size=256 := beq_iff_eq.mp rawFrame01Block2020_size_checked
            have hh := of_decide_eq_true rawFrame01Block2021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block2021[255]!).singletonWord<(rawFrame01Block2022[0]!).singletonWord
            have hs : rawFrame01Block2021.size=256 := beq_iff_eq.mp rawFrame01Block2021_size_checked
            have hh := of_decide_eq_true rawFrame01Block2022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block2022[255]!).singletonWord<(rawFrame01Block2023[0]!).singletonWord
            have hs : rawFrame01Block2022.size=256 := beq_iff_eq.mp rawFrame01Block2022_size_checked
            have hh := of_decide_eq_true rawFrame01Block2023_boundary_checked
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
            change (rawFrame01Block2023[255]!).singletonWord<(rawFrame01Block2024[0]!).singletonWord
            have hs : rawFrame01Block2023.size=256 := beq_iff_eq.mp rawFrame01Block2023_size_checked
            have hh := of_decide_eq_true rawFrame01Block2024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block2024[255]!).singletonWord<(rawFrame01Block2025[0]!).singletonWord
            have hs : rawFrame01Block2024.size=256 := beq_iff_eq.mp rawFrame01Block2024_size_checked
            have hh := of_decide_eq_true rawFrame01Block2025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block2025[255]!).singletonWord<(rawFrame01Block2026[0]!).singletonWord
            have hs : rawFrame01Block2025.size=256 := beq_iff_eq.mp rawFrame01Block2025_size_checked
            have hh := of_decide_eq_true rawFrame01Block2026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block2026[255]!).singletonWord<(rawFrame01Block2027[0]!).singletonWord
            have hs : rawFrame01Block2026.size=256 := beq_iff_eq.mp rawFrame01Block2026_size_checked
            have hh := of_decide_eq_true rawFrame01Block2027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block2027[255]!).singletonWord<(rawFrame01Block2028[0]!).singletonWord
            have hs : rawFrame01Block2027.size=256 := beq_iff_eq.mp rawFrame01Block2027_size_checked
            have hh := of_decide_eq_true rawFrame01Block2028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block2028[255]!).singletonWord<(rawFrame01Block2029[0]!).singletonWord
            have hs : rawFrame01Block2028.size=256 := beq_iff_eq.mp rawFrame01Block2028_size_checked
            have hh := of_decide_eq_true rawFrame01Block2029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block2029[255]!).singletonWord<(rawFrame01Block2030[0]!).singletonWord
            have hs : rawFrame01Block2029.size=256 := beq_iff_eq.mp rawFrame01Block2029_size_checked
            have hh := of_decide_eq_true rawFrame01Block2030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block2030[255]!).singletonWord<(rawFrame01Block2031[0]!).singletonWord
            have hs : rawFrame01Block2030.size=256 := beq_iff_eq.mp rawFrame01Block2030_size_checked
            have hh := of_decide_eq_true rawFrame01Block2031_boundary_checked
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
            change (rawFrame01Block2031[255]!).singletonWord<(rawFrame01Block2032[0]!).singletonWord
            have hs : rawFrame01Block2031.size=256 := beq_iff_eq.mp rawFrame01Block2031_size_checked
            have hh := of_decide_eq_true rawFrame01Block2032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block2032[255]!).singletonWord<(rawFrame01Block2033[0]!).singletonWord
            have hs : rawFrame01Block2032.size=256 := beq_iff_eq.mp rawFrame01Block2032_size_checked
            have hh := of_decide_eq_true rawFrame01Block2033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block2033[255]!).singletonWord<(rawFrame01Block2034[0]!).singletonWord
            have hs : rawFrame01Block2033.size=256 := beq_iff_eq.mp rawFrame01Block2033_size_checked
            have hh := of_decide_eq_true rawFrame01Block2034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block2034[255]!).singletonWord<(rawFrame01Block2035[0]!).singletonWord
            have hs : rawFrame01Block2034.size=256 := beq_iff_eq.mp rawFrame01Block2034_size_checked
            have hh := of_decide_eq_true rawFrame01Block2035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block2035[255]!).singletonWord<(rawFrame01Block2036[0]!).singletonWord
            have hs : rawFrame01Block2035.size=256 := beq_iff_eq.mp rawFrame01Block2035_size_checked
            have hh := of_decide_eq_true rawFrame01Block2036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block2036[255]!).singletonWord<(rawFrame01Block2037[0]!).singletonWord
            have hs : rawFrame01Block2036.size=256 := beq_iff_eq.mp rawFrame01Block2036_size_checked
            have hh := of_decide_eq_true rawFrame01Block2037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block2037[255]!).singletonWord<(rawFrame01Block2038[0]!).singletonWord
            have hs : rawFrame01Block2037.size=256 := beq_iff_eq.mp rawFrame01Block2037_size_checked
            have hh := of_decide_eq_true rawFrame01Block2038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block2038[255]!).singletonWord<(rawFrame01Block2039[0]!).singletonWord
            have hs : rawFrame01Block2038.size=256 := beq_iff_eq.mp rawFrame01Block2038_size_checked
            have hh := of_decide_eq_true rawFrame01Block2039_boundary_checked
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
            change (rawFrame01Block2039[255]!).singletonWord<(rawFrame01Block2040[0]!).singletonWord
            have hs : rawFrame01Block2039.size=256 := beq_iff_eq.mp rawFrame01Block2039_size_checked
            have hh := of_decide_eq_true rawFrame01Block2040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block2040[255]!).singletonWord<(rawFrame01Block2041[0]!).singletonWord
            have hs : rawFrame01Block2040.size=256 := beq_iff_eq.mp rawFrame01Block2040_size_checked
            have hh := of_decide_eq_true rawFrame01Block2041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block2041[255]!).singletonWord<(rawFrame01Block2042[0]!).singletonWord
            have hs : rawFrame01Block2041.size=256 := beq_iff_eq.mp rawFrame01Block2041_size_checked
            have hh := of_decide_eq_true rawFrame01Block2042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block2042[255]!).singletonWord<(rawFrame01Block2043[0]!).singletonWord
            have hs : rawFrame01Block2042.size=256 := beq_iff_eq.mp rawFrame01Block2042_size_checked
            have hh := of_decide_eq_true rawFrame01Block2043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block2043[255]!).singletonWord<(rawFrame01Block2044[0]!).singletonWord
            have hs : rawFrame01Block2043.size=256 := beq_iff_eq.mp rawFrame01Block2043_size_checked
            have hh := of_decide_eq_true rawFrame01Block2044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block2044[255]!).singletonWord<(rawFrame01Block2045[0]!).singletonWord
            have hs : rawFrame01Block2044.size=256 := beq_iff_eq.mp rawFrame01Block2044_size_checked
            have hh := of_decide_eq_true rawFrame01Block2045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block2045[255]!).singletonWord<(rawFrame01Block2046[0]!).singletonWord
            have hs : rawFrame01Block2045.size=256 := beq_iff_eq.mp rawFrame01Block2045_size_checked
            have hh := of_decide_eq_true rawFrame01Block2046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block2046[255]!).singletonWord<(rawFrame01Block2047[0]!).singletonWord
            have hs : rawFrame01Block2046.size=256 := beq_iff_eq.mp rawFrame01Block2046_size_checked
            have hh := of_decide_eq_true rawFrame01Block2047_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01063_checked
#print axioms RawPart01063_size
#print axioms RawPart01063_boundary

end TanukiP62.RawSyndromeCover.CertificateData

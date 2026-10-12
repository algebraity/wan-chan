import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01065Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part065Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part064Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01065_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01065Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2080=true
              exact rawFrame01Block2080_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2081=true
              exact rawFrame01Block2081_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2082=true
              exact rawFrame01Block2082_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2083=true
              exact rawFrame01Block2083_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2084=true
              exact rawFrame01Block2084_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2085=true
              exact rawFrame01Block2085_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2086=true
              exact rawFrame01Block2086_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2087=true
              exact rawFrame01Block2087_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2088=true
              exact rawFrame01Block2088_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2089=true
              exact rawFrame01Block2089_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2090=true
              exact rawFrame01Block2090_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2091=true
              exact rawFrame01Block2091_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2092=true
              exact rawFrame01Block2092_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2093=true
              exact rawFrame01Block2093_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2094=true
              exact rawFrame01Block2094_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2095=true
              exact rawFrame01Block2095_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2096=true
              exact rawFrame01Block2096_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2097=true
              exact rawFrame01Block2097_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2098=true
              exact rawFrame01Block2098_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2099=true
              exact rawFrame01Block2099_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2100=true
              exact rawFrame01Block2100_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2101=true
              exact rawFrame01Block2101_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2102=true
              exact rawFrame01Block2102_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2103=true
              exact rawFrame01Block2103_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2104=true
              exact rawFrame01Block2104_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2105=true
              exact rawFrame01Block2105_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2106=true
              exact rawFrame01Block2106_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2107=true
              exact rawFrame01Block2107_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2108=true
              exact rawFrame01Block2108_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2109=true
              exact rawFrame01Block2109_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2110=true
              exact rawFrame01Block2110_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block2111=true
              exact rawFrame01Block2111_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01065Lookup b)=true
    rw [show rawPart01065Lookup b=#[] by simp only [rawPart01065Lookup,if_neg hc]]
    rfl

theorem RawPart01065_size (b : Nat) (hb : b<32) : (rawPart01065Lookup b).size=min 256 (657800-256*(2080+b)) := by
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
              change rawFrame01Block2080.size=min 256 (657800-256*(2080+0))
              have he : min 256 (657800-256*(2080+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2080_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block2081.size=min 256 (657800-256*(2080+1))
              have he : min 256 (657800-256*(2080+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2081_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block2082.size=min 256 (657800-256*(2080+2))
              have he : min 256 (657800-256*(2080+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2082_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block2083.size=min 256 (657800-256*(2080+3))
              have he : min 256 (657800-256*(2080+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2083_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block2084.size=min 256 (657800-256*(2080+4))
              have he : min 256 (657800-256*(2080+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2084_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block2085.size=min 256 (657800-256*(2080+5))
              have he : min 256 (657800-256*(2080+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2085_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block2086.size=min 256 (657800-256*(2080+6))
              have he : min 256 (657800-256*(2080+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2086_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block2087.size=min 256 (657800-256*(2080+7))
              have he : min 256 (657800-256*(2080+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2087_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block2088.size=min 256 (657800-256*(2080+8))
              have he : min 256 (657800-256*(2080+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2088_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block2089.size=min 256 (657800-256*(2080+9))
              have he : min 256 (657800-256*(2080+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2089_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block2090.size=min 256 (657800-256*(2080+10))
              have he : min 256 (657800-256*(2080+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2090_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block2091.size=min 256 (657800-256*(2080+11))
              have he : min 256 (657800-256*(2080+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2091_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block2092.size=min 256 (657800-256*(2080+12))
              have he : min 256 (657800-256*(2080+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2092_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block2093.size=min 256 (657800-256*(2080+13))
              have he : min 256 (657800-256*(2080+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2093_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block2094.size=min 256 (657800-256*(2080+14))
              have he : min 256 (657800-256*(2080+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2094_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block2095.size=min 256 (657800-256*(2080+15))
              have he : min 256 (657800-256*(2080+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2095_size_checked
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
              change rawFrame01Block2096.size=min 256 (657800-256*(2080+16))
              have he : min 256 (657800-256*(2080+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2096_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block2097.size=min 256 (657800-256*(2080+17))
              have he : min 256 (657800-256*(2080+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2097_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block2098.size=min 256 (657800-256*(2080+18))
              have he : min 256 (657800-256*(2080+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2098_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block2099.size=min 256 (657800-256*(2080+19))
              have he : min 256 (657800-256*(2080+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2099_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block2100.size=min 256 (657800-256*(2080+20))
              have he : min 256 (657800-256*(2080+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2100_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block2101.size=min 256 (657800-256*(2080+21))
              have he : min 256 (657800-256*(2080+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2101_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block2102.size=min 256 (657800-256*(2080+22))
              have he : min 256 (657800-256*(2080+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2102_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block2103.size=min 256 (657800-256*(2080+23))
              have he : min 256 (657800-256*(2080+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2103_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block2104.size=min 256 (657800-256*(2080+24))
              have he : min 256 (657800-256*(2080+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2104_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block2105.size=min 256 (657800-256*(2080+25))
              have he : min 256 (657800-256*(2080+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2105_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block2106.size=min 256 (657800-256*(2080+26))
              have he : min 256 (657800-256*(2080+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2106_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block2107.size=min 256 (657800-256*(2080+27))
              have he : min 256 (657800-256*(2080+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2107_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block2108.size=min 256 (657800-256*(2080+28))
              have he : min 256 (657800-256*(2080+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2108_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block2109.size=min 256 (657800-256*(2080+29))
              have he : min 256 (657800-256*(2080+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2109_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block2110.size=min 256 (657800-256*(2080+30))
              have he : min 256 (657800-256*(2080+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2110_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block2111.size=min 256 (657800-256*(2080+31))
              have he : min 256 (657800-256*(2080+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block2111_size_checked
  ·
    have he : 657800≤256*(2080+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01065Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01065_boundary (b : Nat) (hb : b<32) (hpos : 0<2080+b) (hactive : 256*(2080+b)<657800) :
    ((if b=0 then rawPart01065Previous else rawPart01065Lookup (b-1))[255]!).singletonWord <
      ((rawPart01065Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block2079[255]!).singletonWord<(rawFrame01Block2080[0]!).singletonWord
            have hs : rawFrame01Block2079.size=256 := beq_iff_eq.mp rawFrame01Block2079_size_checked
            have hh := of_decide_eq_true rawFrame01Block2080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block2080[255]!).singletonWord<(rawFrame01Block2081[0]!).singletonWord
            have hs : rawFrame01Block2080.size=256 := beq_iff_eq.mp rawFrame01Block2080_size_checked
            have hh := of_decide_eq_true rawFrame01Block2081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block2081[255]!).singletonWord<(rawFrame01Block2082[0]!).singletonWord
            have hs : rawFrame01Block2081.size=256 := beq_iff_eq.mp rawFrame01Block2081_size_checked
            have hh := of_decide_eq_true rawFrame01Block2082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block2082[255]!).singletonWord<(rawFrame01Block2083[0]!).singletonWord
            have hs : rawFrame01Block2082.size=256 := beq_iff_eq.mp rawFrame01Block2082_size_checked
            have hh := of_decide_eq_true rawFrame01Block2083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block2083[255]!).singletonWord<(rawFrame01Block2084[0]!).singletonWord
            have hs : rawFrame01Block2083.size=256 := beq_iff_eq.mp rawFrame01Block2083_size_checked
            have hh := of_decide_eq_true rawFrame01Block2084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block2084[255]!).singletonWord<(rawFrame01Block2085[0]!).singletonWord
            have hs : rawFrame01Block2084.size=256 := beq_iff_eq.mp rawFrame01Block2084_size_checked
            have hh := of_decide_eq_true rawFrame01Block2085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block2085[255]!).singletonWord<(rawFrame01Block2086[0]!).singletonWord
            have hs : rawFrame01Block2085.size=256 := beq_iff_eq.mp rawFrame01Block2085_size_checked
            have hh := of_decide_eq_true rawFrame01Block2086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block2086[255]!).singletonWord<(rawFrame01Block2087[0]!).singletonWord
            have hs : rawFrame01Block2086.size=256 := beq_iff_eq.mp rawFrame01Block2086_size_checked
            have hh := of_decide_eq_true rawFrame01Block2087_boundary_checked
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
            change (rawFrame01Block2087[255]!).singletonWord<(rawFrame01Block2088[0]!).singletonWord
            have hs : rawFrame01Block2087.size=256 := beq_iff_eq.mp rawFrame01Block2087_size_checked
            have hh := of_decide_eq_true rawFrame01Block2088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block2088[255]!).singletonWord<(rawFrame01Block2089[0]!).singletonWord
            have hs : rawFrame01Block2088.size=256 := beq_iff_eq.mp rawFrame01Block2088_size_checked
            have hh := of_decide_eq_true rawFrame01Block2089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block2089[255]!).singletonWord<(rawFrame01Block2090[0]!).singletonWord
            have hs : rawFrame01Block2089.size=256 := beq_iff_eq.mp rawFrame01Block2089_size_checked
            have hh := of_decide_eq_true rawFrame01Block2090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block2090[255]!).singletonWord<(rawFrame01Block2091[0]!).singletonWord
            have hs : rawFrame01Block2090.size=256 := beq_iff_eq.mp rawFrame01Block2090_size_checked
            have hh := of_decide_eq_true rawFrame01Block2091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block2091[255]!).singletonWord<(rawFrame01Block2092[0]!).singletonWord
            have hs : rawFrame01Block2091.size=256 := beq_iff_eq.mp rawFrame01Block2091_size_checked
            have hh := of_decide_eq_true rawFrame01Block2092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block2092[255]!).singletonWord<(rawFrame01Block2093[0]!).singletonWord
            have hs : rawFrame01Block2092.size=256 := beq_iff_eq.mp rawFrame01Block2092_size_checked
            have hh := of_decide_eq_true rawFrame01Block2093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block2093[255]!).singletonWord<(rawFrame01Block2094[0]!).singletonWord
            have hs : rawFrame01Block2093.size=256 := beq_iff_eq.mp rawFrame01Block2093_size_checked
            have hh := of_decide_eq_true rawFrame01Block2094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block2094[255]!).singletonWord<(rawFrame01Block2095[0]!).singletonWord
            have hs : rawFrame01Block2094.size=256 := beq_iff_eq.mp rawFrame01Block2094_size_checked
            have hh := of_decide_eq_true rawFrame01Block2095_boundary_checked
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
            change (rawFrame01Block2095[255]!).singletonWord<(rawFrame01Block2096[0]!).singletonWord
            have hs : rawFrame01Block2095.size=256 := beq_iff_eq.mp rawFrame01Block2095_size_checked
            have hh := of_decide_eq_true rawFrame01Block2096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block2096[255]!).singletonWord<(rawFrame01Block2097[0]!).singletonWord
            have hs : rawFrame01Block2096.size=256 := beq_iff_eq.mp rawFrame01Block2096_size_checked
            have hh := of_decide_eq_true rawFrame01Block2097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block2097[255]!).singletonWord<(rawFrame01Block2098[0]!).singletonWord
            have hs : rawFrame01Block2097.size=256 := beq_iff_eq.mp rawFrame01Block2097_size_checked
            have hh := of_decide_eq_true rawFrame01Block2098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block2098[255]!).singletonWord<(rawFrame01Block2099[0]!).singletonWord
            have hs : rawFrame01Block2098.size=256 := beq_iff_eq.mp rawFrame01Block2098_size_checked
            have hh := of_decide_eq_true rawFrame01Block2099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block2099[255]!).singletonWord<(rawFrame01Block2100[0]!).singletonWord
            have hs : rawFrame01Block2099.size=256 := beq_iff_eq.mp rawFrame01Block2099_size_checked
            have hh := of_decide_eq_true rawFrame01Block2100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block2100[255]!).singletonWord<(rawFrame01Block2101[0]!).singletonWord
            have hs : rawFrame01Block2100.size=256 := beq_iff_eq.mp rawFrame01Block2100_size_checked
            have hh := of_decide_eq_true rawFrame01Block2101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block2101[255]!).singletonWord<(rawFrame01Block2102[0]!).singletonWord
            have hs : rawFrame01Block2101.size=256 := beq_iff_eq.mp rawFrame01Block2101_size_checked
            have hh := of_decide_eq_true rawFrame01Block2102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block2102[255]!).singletonWord<(rawFrame01Block2103[0]!).singletonWord
            have hs : rawFrame01Block2102.size=256 := beq_iff_eq.mp rawFrame01Block2102_size_checked
            have hh := of_decide_eq_true rawFrame01Block2103_boundary_checked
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
            change (rawFrame01Block2103[255]!).singletonWord<(rawFrame01Block2104[0]!).singletonWord
            have hs : rawFrame01Block2103.size=256 := beq_iff_eq.mp rawFrame01Block2103_size_checked
            have hh := of_decide_eq_true rawFrame01Block2104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block2104[255]!).singletonWord<(rawFrame01Block2105[0]!).singletonWord
            have hs : rawFrame01Block2104.size=256 := beq_iff_eq.mp rawFrame01Block2104_size_checked
            have hh := of_decide_eq_true rawFrame01Block2105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block2105[255]!).singletonWord<(rawFrame01Block2106[0]!).singletonWord
            have hs : rawFrame01Block2105.size=256 := beq_iff_eq.mp rawFrame01Block2105_size_checked
            have hh := of_decide_eq_true rawFrame01Block2106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block2106[255]!).singletonWord<(rawFrame01Block2107[0]!).singletonWord
            have hs : rawFrame01Block2106.size=256 := beq_iff_eq.mp rawFrame01Block2106_size_checked
            have hh := of_decide_eq_true rawFrame01Block2107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block2107[255]!).singletonWord<(rawFrame01Block2108[0]!).singletonWord
            have hs : rawFrame01Block2107.size=256 := beq_iff_eq.mp rawFrame01Block2107_size_checked
            have hh := of_decide_eq_true rawFrame01Block2108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block2108[255]!).singletonWord<(rawFrame01Block2109[0]!).singletonWord
            have hs : rawFrame01Block2108.size=256 := beq_iff_eq.mp rawFrame01Block2108_size_checked
            have hh := of_decide_eq_true rawFrame01Block2109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block2109[255]!).singletonWord<(rawFrame01Block2110[0]!).singletonWord
            have hs : rawFrame01Block2109.size=256 := beq_iff_eq.mp rawFrame01Block2109_size_checked
            have hh := of_decide_eq_true rawFrame01Block2110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block2110[255]!).singletonWord<(rawFrame01Block2111[0]!).singletonWord
            have hs : rawFrame01Block2110.size=256 := beq_iff_eq.mp rawFrame01Block2110_size_checked
            have hh := of_decide_eq_true rawFrame01Block2111_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01065_checked
#print axioms RawPart01065_size
#print axioms RawPart01065_boundary

end TanukiP62.RawSyndromeCover.CertificateData

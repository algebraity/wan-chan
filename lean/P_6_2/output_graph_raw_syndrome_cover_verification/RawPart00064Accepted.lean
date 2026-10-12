import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00064Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part064Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part063Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00064_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00064Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2048=true
              exact rawFrame00Block2048_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2049=true
              exact rawFrame00Block2049_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2050=true
              exact rawFrame00Block2050_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2051=true
              exact rawFrame00Block2051_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2052=true
              exact rawFrame00Block2052_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2053=true
              exact rawFrame00Block2053_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2054=true
              exact rawFrame00Block2054_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2055=true
              exact rawFrame00Block2055_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2056=true
              exact rawFrame00Block2056_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2057=true
              exact rawFrame00Block2057_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2058=true
              exact rawFrame00Block2058_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2059=true
              exact rawFrame00Block2059_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2060=true
              exact rawFrame00Block2060_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2061=true
              exact rawFrame00Block2061_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2062=true
              exact rawFrame00Block2062_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2063=true
              exact rawFrame00Block2063_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2064=true
              exact rawFrame00Block2064_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2065=true
              exact rawFrame00Block2065_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2066=true
              exact rawFrame00Block2066_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2067=true
              exact rawFrame00Block2067_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2068=true
              exact rawFrame00Block2068_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2069=true
              exact rawFrame00Block2069_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2070=true
              exact rawFrame00Block2070_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2071=true
              exact rawFrame00Block2071_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2072=true
              exact rawFrame00Block2072_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2073=true
              exact rawFrame00Block2073_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2074=true
              exact rawFrame00Block2074_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2075=true
              exact rawFrame00Block2075_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2076=true
              exact rawFrame00Block2076_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2077=true
              exact rawFrame00Block2077_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2078=true
              exact rawFrame00Block2078_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2079=true
              exact rawFrame00Block2079_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00064Lookup b)=true
    rw [show rawPart00064Lookup b=#[] by simp only [rawPart00064Lookup,if_neg hc]]
    rfl

theorem RawPart00064_size (b : Nat) (hb : b<32) : (rawPart00064Lookup b).size=min 256 (1562275-256*(2048+b)) := by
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
              change rawFrame00Block2048.size=min 256 (1562275-256*(2048+0))
              have he : min 256 (1562275-256*(2048+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2048_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2049.size=min 256 (1562275-256*(2048+1))
              have he : min 256 (1562275-256*(2048+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2049_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2050.size=min 256 (1562275-256*(2048+2))
              have he : min 256 (1562275-256*(2048+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2050_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2051.size=min 256 (1562275-256*(2048+3))
              have he : min 256 (1562275-256*(2048+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2051_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2052.size=min 256 (1562275-256*(2048+4))
              have he : min 256 (1562275-256*(2048+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2052_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2053.size=min 256 (1562275-256*(2048+5))
              have he : min 256 (1562275-256*(2048+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2053_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2054.size=min 256 (1562275-256*(2048+6))
              have he : min 256 (1562275-256*(2048+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2054_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2055.size=min 256 (1562275-256*(2048+7))
              have he : min 256 (1562275-256*(2048+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2055_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2056.size=min 256 (1562275-256*(2048+8))
              have he : min 256 (1562275-256*(2048+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2056_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2057.size=min 256 (1562275-256*(2048+9))
              have he : min 256 (1562275-256*(2048+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2057_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2058.size=min 256 (1562275-256*(2048+10))
              have he : min 256 (1562275-256*(2048+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2058_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2059.size=min 256 (1562275-256*(2048+11))
              have he : min 256 (1562275-256*(2048+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2059_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2060.size=min 256 (1562275-256*(2048+12))
              have he : min 256 (1562275-256*(2048+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2060_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2061.size=min 256 (1562275-256*(2048+13))
              have he : min 256 (1562275-256*(2048+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2061_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2062.size=min 256 (1562275-256*(2048+14))
              have he : min 256 (1562275-256*(2048+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2062_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2063.size=min 256 (1562275-256*(2048+15))
              have he : min 256 (1562275-256*(2048+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2063_size_checked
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
              change rawFrame00Block2064.size=min 256 (1562275-256*(2048+16))
              have he : min 256 (1562275-256*(2048+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2064_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2065.size=min 256 (1562275-256*(2048+17))
              have he : min 256 (1562275-256*(2048+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2065_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2066.size=min 256 (1562275-256*(2048+18))
              have he : min 256 (1562275-256*(2048+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2066_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2067.size=min 256 (1562275-256*(2048+19))
              have he : min 256 (1562275-256*(2048+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2067_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2068.size=min 256 (1562275-256*(2048+20))
              have he : min 256 (1562275-256*(2048+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2068_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2069.size=min 256 (1562275-256*(2048+21))
              have he : min 256 (1562275-256*(2048+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2069_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2070.size=min 256 (1562275-256*(2048+22))
              have he : min 256 (1562275-256*(2048+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2070_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2071.size=min 256 (1562275-256*(2048+23))
              have he : min 256 (1562275-256*(2048+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2071_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2072.size=min 256 (1562275-256*(2048+24))
              have he : min 256 (1562275-256*(2048+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2072_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2073.size=min 256 (1562275-256*(2048+25))
              have he : min 256 (1562275-256*(2048+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2073_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2074.size=min 256 (1562275-256*(2048+26))
              have he : min 256 (1562275-256*(2048+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2074_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2075.size=min 256 (1562275-256*(2048+27))
              have he : min 256 (1562275-256*(2048+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2075_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2076.size=min 256 (1562275-256*(2048+28))
              have he : min 256 (1562275-256*(2048+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2076_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2077.size=min 256 (1562275-256*(2048+29))
              have he : min 256 (1562275-256*(2048+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2077_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2078.size=min 256 (1562275-256*(2048+30))
              have he : min 256 (1562275-256*(2048+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2078_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2079.size=min 256 (1562275-256*(2048+31))
              have he : min 256 (1562275-256*(2048+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2079_size_checked
  ·
    have he : 1562275≤256*(2048+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00064Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00064_boundary (b : Nat) (hb : b<32) (hpos : 0<2048+b) (hactive : 256*(2048+b)<1562275) :
    ((if b=0 then rawPart00064Previous else rawPart00064Lookup (b-1))[255]!).singletonWord <
      ((rawPart00064Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2047[255]!).singletonWord<(rawFrame00Block2048[0]!).singletonWord
            have hs : rawFrame00Block2047.size=256 := beq_iff_eq.mp rawFrame00Block2047_size_checked
            have hh := of_decide_eq_true rawFrame00Block2048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2048[255]!).singletonWord<(rawFrame00Block2049[0]!).singletonWord
            have hs : rawFrame00Block2048.size=256 := beq_iff_eq.mp rawFrame00Block2048_size_checked
            have hh := of_decide_eq_true rawFrame00Block2049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2049[255]!).singletonWord<(rawFrame00Block2050[0]!).singletonWord
            have hs : rawFrame00Block2049.size=256 := beq_iff_eq.mp rawFrame00Block2049_size_checked
            have hh := of_decide_eq_true rawFrame00Block2050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2050[255]!).singletonWord<(rawFrame00Block2051[0]!).singletonWord
            have hs : rawFrame00Block2050.size=256 := beq_iff_eq.mp rawFrame00Block2050_size_checked
            have hh := of_decide_eq_true rawFrame00Block2051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2051[255]!).singletonWord<(rawFrame00Block2052[0]!).singletonWord
            have hs : rawFrame00Block2051.size=256 := beq_iff_eq.mp rawFrame00Block2051_size_checked
            have hh := of_decide_eq_true rawFrame00Block2052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2052[255]!).singletonWord<(rawFrame00Block2053[0]!).singletonWord
            have hs : rawFrame00Block2052.size=256 := beq_iff_eq.mp rawFrame00Block2052_size_checked
            have hh := of_decide_eq_true rawFrame00Block2053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2053[255]!).singletonWord<(rawFrame00Block2054[0]!).singletonWord
            have hs : rawFrame00Block2053.size=256 := beq_iff_eq.mp rawFrame00Block2053_size_checked
            have hh := of_decide_eq_true rawFrame00Block2054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2054[255]!).singletonWord<(rawFrame00Block2055[0]!).singletonWord
            have hs : rawFrame00Block2054.size=256 := beq_iff_eq.mp rawFrame00Block2054_size_checked
            have hh := of_decide_eq_true rawFrame00Block2055_boundary_checked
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
            change (rawFrame00Block2055[255]!).singletonWord<(rawFrame00Block2056[0]!).singletonWord
            have hs : rawFrame00Block2055.size=256 := beq_iff_eq.mp rawFrame00Block2055_size_checked
            have hh := of_decide_eq_true rawFrame00Block2056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2056[255]!).singletonWord<(rawFrame00Block2057[0]!).singletonWord
            have hs : rawFrame00Block2056.size=256 := beq_iff_eq.mp rawFrame00Block2056_size_checked
            have hh := of_decide_eq_true rawFrame00Block2057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2057[255]!).singletonWord<(rawFrame00Block2058[0]!).singletonWord
            have hs : rawFrame00Block2057.size=256 := beq_iff_eq.mp rawFrame00Block2057_size_checked
            have hh := of_decide_eq_true rawFrame00Block2058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2058[255]!).singletonWord<(rawFrame00Block2059[0]!).singletonWord
            have hs : rawFrame00Block2058.size=256 := beq_iff_eq.mp rawFrame00Block2058_size_checked
            have hh := of_decide_eq_true rawFrame00Block2059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2059[255]!).singletonWord<(rawFrame00Block2060[0]!).singletonWord
            have hs : rawFrame00Block2059.size=256 := beq_iff_eq.mp rawFrame00Block2059_size_checked
            have hh := of_decide_eq_true rawFrame00Block2060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2060[255]!).singletonWord<(rawFrame00Block2061[0]!).singletonWord
            have hs : rawFrame00Block2060.size=256 := beq_iff_eq.mp rawFrame00Block2060_size_checked
            have hh := of_decide_eq_true rawFrame00Block2061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2061[255]!).singletonWord<(rawFrame00Block2062[0]!).singletonWord
            have hs : rawFrame00Block2061.size=256 := beq_iff_eq.mp rawFrame00Block2061_size_checked
            have hh := of_decide_eq_true rawFrame00Block2062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2062[255]!).singletonWord<(rawFrame00Block2063[0]!).singletonWord
            have hs : rawFrame00Block2062.size=256 := beq_iff_eq.mp rawFrame00Block2062_size_checked
            have hh := of_decide_eq_true rawFrame00Block2063_boundary_checked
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
            change (rawFrame00Block2063[255]!).singletonWord<(rawFrame00Block2064[0]!).singletonWord
            have hs : rawFrame00Block2063.size=256 := beq_iff_eq.mp rawFrame00Block2063_size_checked
            have hh := of_decide_eq_true rawFrame00Block2064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2064[255]!).singletonWord<(rawFrame00Block2065[0]!).singletonWord
            have hs : rawFrame00Block2064.size=256 := beq_iff_eq.mp rawFrame00Block2064_size_checked
            have hh := of_decide_eq_true rawFrame00Block2065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2065[255]!).singletonWord<(rawFrame00Block2066[0]!).singletonWord
            have hs : rawFrame00Block2065.size=256 := beq_iff_eq.mp rawFrame00Block2065_size_checked
            have hh := of_decide_eq_true rawFrame00Block2066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2066[255]!).singletonWord<(rawFrame00Block2067[0]!).singletonWord
            have hs : rawFrame00Block2066.size=256 := beq_iff_eq.mp rawFrame00Block2066_size_checked
            have hh := of_decide_eq_true rawFrame00Block2067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2067[255]!).singletonWord<(rawFrame00Block2068[0]!).singletonWord
            have hs : rawFrame00Block2067.size=256 := beq_iff_eq.mp rawFrame00Block2067_size_checked
            have hh := of_decide_eq_true rawFrame00Block2068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2068[255]!).singletonWord<(rawFrame00Block2069[0]!).singletonWord
            have hs : rawFrame00Block2068.size=256 := beq_iff_eq.mp rawFrame00Block2068_size_checked
            have hh := of_decide_eq_true rawFrame00Block2069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2069[255]!).singletonWord<(rawFrame00Block2070[0]!).singletonWord
            have hs : rawFrame00Block2069.size=256 := beq_iff_eq.mp rawFrame00Block2069_size_checked
            have hh := of_decide_eq_true rawFrame00Block2070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2070[255]!).singletonWord<(rawFrame00Block2071[0]!).singletonWord
            have hs : rawFrame00Block2070.size=256 := beq_iff_eq.mp rawFrame00Block2070_size_checked
            have hh := of_decide_eq_true rawFrame00Block2071_boundary_checked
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
            change (rawFrame00Block2071[255]!).singletonWord<(rawFrame00Block2072[0]!).singletonWord
            have hs : rawFrame00Block2071.size=256 := beq_iff_eq.mp rawFrame00Block2071_size_checked
            have hh := of_decide_eq_true rawFrame00Block2072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2072[255]!).singletonWord<(rawFrame00Block2073[0]!).singletonWord
            have hs : rawFrame00Block2072.size=256 := beq_iff_eq.mp rawFrame00Block2072_size_checked
            have hh := of_decide_eq_true rawFrame00Block2073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2073[255]!).singletonWord<(rawFrame00Block2074[0]!).singletonWord
            have hs : rawFrame00Block2073.size=256 := beq_iff_eq.mp rawFrame00Block2073_size_checked
            have hh := of_decide_eq_true rawFrame00Block2074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2074[255]!).singletonWord<(rawFrame00Block2075[0]!).singletonWord
            have hs : rawFrame00Block2074.size=256 := beq_iff_eq.mp rawFrame00Block2074_size_checked
            have hh := of_decide_eq_true rawFrame00Block2075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2075[255]!).singletonWord<(rawFrame00Block2076[0]!).singletonWord
            have hs : rawFrame00Block2075.size=256 := beq_iff_eq.mp rawFrame00Block2075_size_checked
            have hh := of_decide_eq_true rawFrame00Block2076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2076[255]!).singletonWord<(rawFrame00Block2077[0]!).singletonWord
            have hs : rawFrame00Block2076.size=256 := beq_iff_eq.mp rawFrame00Block2076_size_checked
            have hh := of_decide_eq_true rawFrame00Block2077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2077[255]!).singletonWord<(rawFrame00Block2078[0]!).singletonWord
            have hs : rawFrame00Block2077.size=256 := beq_iff_eq.mp rawFrame00Block2077_size_checked
            have hh := of_decide_eq_true rawFrame00Block2078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2078[255]!).singletonWord<(rawFrame00Block2079[0]!).singletonWord
            have hs : rawFrame00Block2078.size=256 := beq_iff_eq.mp rawFrame00Block2078_size_checked
            have hh := of_decide_eq_true rawFrame00Block2079_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00064_checked
#print axioms RawPart00064_size
#print axioms RawPart00064_boundary

end TanukiP62.RawSyndromeCover.CertificateData

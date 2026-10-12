import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00066Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part066Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part065Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00066_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00066Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2112=true
              exact rawFrame00Block2112_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2113=true
              exact rawFrame00Block2113_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2114=true
              exact rawFrame00Block2114_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2115=true
              exact rawFrame00Block2115_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2116=true
              exact rawFrame00Block2116_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2117=true
              exact rawFrame00Block2117_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2118=true
              exact rawFrame00Block2118_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2119=true
              exact rawFrame00Block2119_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2120=true
              exact rawFrame00Block2120_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2121=true
              exact rawFrame00Block2121_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2122=true
              exact rawFrame00Block2122_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2123=true
              exact rawFrame00Block2123_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2124=true
              exact rawFrame00Block2124_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2125=true
              exact rawFrame00Block2125_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2126=true
              exact rawFrame00Block2126_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2127=true
              exact rawFrame00Block2127_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2128=true
              exact rawFrame00Block2128_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2129=true
              exact rawFrame00Block2129_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2130=true
              exact rawFrame00Block2130_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2131=true
              exact rawFrame00Block2131_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2132=true
              exact rawFrame00Block2132_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2133=true
              exact rawFrame00Block2133_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2134=true
              exact rawFrame00Block2134_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2135=true
              exact rawFrame00Block2135_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2136=true
              exact rawFrame00Block2136_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2137=true
              exact rawFrame00Block2137_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2138=true
              exact rawFrame00Block2138_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2139=true
              exact rawFrame00Block2139_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2140=true
              exact rawFrame00Block2140_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2141=true
              exact rawFrame00Block2141_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2142=true
              exact rawFrame00Block2142_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2143=true
              exact rawFrame00Block2143_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00066Lookup b)=true
    rw [show rawPart00066Lookup b=#[] by simp only [rawPart00066Lookup,if_neg hc]]
    rfl

theorem RawPart00066_size (b : Nat) (hb : b<32) : (rawPart00066Lookup b).size=min 256 (1562275-256*(2112+b)) := by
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
              change rawFrame00Block2112.size=min 256 (1562275-256*(2112+0))
              have he : min 256 (1562275-256*(2112+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2112_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2113.size=min 256 (1562275-256*(2112+1))
              have he : min 256 (1562275-256*(2112+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2113_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2114.size=min 256 (1562275-256*(2112+2))
              have he : min 256 (1562275-256*(2112+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2114_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2115.size=min 256 (1562275-256*(2112+3))
              have he : min 256 (1562275-256*(2112+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2115_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2116.size=min 256 (1562275-256*(2112+4))
              have he : min 256 (1562275-256*(2112+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2116_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2117.size=min 256 (1562275-256*(2112+5))
              have he : min 256 (1562275-256*(2112+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2117_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2118.size=min 256 (1562275-256*(2112+6))
              have he : min 256 (1562275-256*(2112+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2118_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2119.size=min 256 (1562275-256*(2112+7))
              have he : min 256 (1562275-256*(2112+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2119_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2120.size=min 256 (1562275-256*(2112+8))
              have he : min 256 (1562275-256*(2112+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2120_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2121.size=min 256 (1562275-256*(2112+9))
              have he : min 256 (1562275-256*(2112+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2121_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2122.size=min 256 (1562275-256*(2112+10))
              have he : min 256 (1562275-256*(2112+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2122_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2123.size=min 256 (1562275-256*(2112+11))
              have he : min 256 (1562275-256*(2112+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2123_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2124.size=min 256 (1562275-256*(2112+12))
              have he : min 256 (1562275-256*(2112+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2124_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2125.size=min 256 (1562275-256*(2112+13))
              have he : min 256 (1562275-256*(2112+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2125_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2126.size=min 256 (1562275-256*(2112+14))
              have he : min 256 (1562275-256*(2112+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2126_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2127.size=min 256 (1562275-256*(2112+15))
              have he : min 256 (1562275-256*(2112+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2127_size_checked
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
              change rawFrame00Block2128.size=min 256 (1562275-256*(2112+16))
              have he : min 256 (1562275-256*(2112+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2128_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2129.size=min 256 (1562275-256*(2112+17))
              have he : min 256 (1562275-256*(2112+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2129_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2130.size=min 256 (1562275-256*(2112+18))
              have he : min 256 (1562275-256*(2112+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2130_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2131.size=min 256 (1562275-256*(2112+19))
              have he : min 256 (1562275-256*(2112+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2131_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2132.size=min 256 (1562275-256*(2112+20))
              have he : min 256 (1562275-256*(2112+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2132_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2133.size=min 256 (1562275-256*(2112+21))
              have he : min 256 (1562275-256*(2112+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2133_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2134.size=min 256 (1562275-256*(2112+22))
              have he : min 256 (1562275-256*(2112+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2134_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2135.size=min 256 (1562275-256*(2112+23))
              have he : min 256 (1562275-256*(2112+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2135_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2136.size=min 256 (1562275-256*(2112+24))
              have he : min 256 (1562275-256*(2112+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2136_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2137.size=min 256 (1562275-256*(2112+25))
              have he : min 256 (1562275-256*(2112+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2137_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2138.size=min 256 (1562275-256*(2112+26))
              have he : min 256 (1562275-256*(2112+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2138_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2139.size=min 256 (1562275-256*(2112+27))
              have he : min 256 (1562275-256*(2112+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2139_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2140.size=min 256 (1562275-256*(2112+28))
              have he : min 256 (1562275-256*(2112+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2140_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2141.size=min 256 (1562275-256*(2112+29))
              have he : min 256 (1562275-256*(2112+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2141_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2142.size=min 256 (1562275-256*(2112+30))
              have he : min 256 (1562275-256*(2112+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2142_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2143.size=min 256 (1562275-256*(2112+31))
              have he : min 256 (1562275-256*(2112+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2143_size_checked
  ·
    have he : 1562275≤256*(2112+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00066Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00066_boundary (b : Nat) (hb : b<32) (hpos : 0<2112+b) (hactive : 256*(2112+b)<1562275) :
    ((if b=0 then rawPart00066Previous else rawPart00066Lookup (b-1))[255]!).singletonWord <
      ((rawPart00066Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2111[255]!).singletonWord<(rawFrame00Block2112[0]!).singletonWord
            have hs : rawFrame00Block2111.size=256 := beq_iff_eq.mp rawFrame00Block2111_size_checked
            have hh := of_decide_eq_true rawFrame00Block2112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2112[255]!).singletonWord<(rawFrame00Block2113[0]!).singletonWord
            have hs : rawFrame00Block2112.size=256 := beq_iff_eq.mp rawFrame00Block2112_size_checked
            have hh := of_decide_eq_true rawFrame00Block2113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2113[255]!).singletonWord<(rawFrame00Block2114[0]!).singletonWord
            have hs : rawFrame00Block2113.size=256 := beq_iff_eq.mp rawFrame00Block2113_size_checked
            have hh := of_decide_eq_true rawFrame00Block2114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2114[255]!).singletonWord<(rawFrame00Block2115[0]!).singletonWord
            have hs : rawFrame00Block2114.size=256 := beq_iff_eq.mp rawFrame00Block2114_size_checked
            have hh := of_decide_eq_true rawFrame00Block2115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2115[255]!).singletonWord<(rawFrame00Block2116[0]!).singletonWord
            have hs : rawFrame00Block2115.size=256 := beq_iff_eq.mp rawFrame00Block2115_size_checked
            have hh := of_decide_eq_true rawFrame00Block2116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2116[255]!).singletonWord<(rawFrame00Block2117[0]!).singletonWord
            have hs : rawFrame00Block2116.size=256 := beq_iff_eq.mp rawFrame00Block2116_size_checked
            have hh := of_decide_eq_true rawFrame00Block2117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2117[255]!).singletonWord<(rawFrame00Block2118[0]!).singletonWord
            have hs : rawFrame00Block2117.size=256 := beq_iff_eq.mp rawFrame00Block2117_size_checked
            have hh := of_decide_eq_true rawFrame00Block2118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2118[255]!).singletonWord<(rawFrame00Block2119[0]!).singletonWord
            have hs : rawFrame00Block2118.size=256 := beq_iff_eq.mp rawFrame00Block2118_size_checked
            have hh := of_decide_eq_true rawFrame00Block2119_boundary_checked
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
            change (rawFrame00Block2119[255]!).singletonWord<(rawFrame00Block2120[0]!).singletonWord
            have hs : rawFrame00Block2119.size=256 := beq_iff_eq.mp rawFrame00Block2119_size_checked
            have hh := of_decide_eq_true rawFrame00Block2120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2120[255]!).singletonWord<(rawFrame00Block2121[0]!).singletonWord
            have hs : rawFrame00Block2120.size=256 := beq_iff_eq.mp rawFrame00Block2120_size_checked
            have hh := of_decide_eq_true rawFrame00Block2121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2121[255]!).singletonWord<(rawFrame00Block2122[0]!).singletonWord
            have hs : rawFrame00Block2121.size=256 := beq_iff_eq.mp rawFrame00Block2121_size_checked
            have hh := of_decide_eq_true rawFrame00Block2122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2122[255]!).singletonWord<(rawFrame00Block2123[0]!).singletonWord
            have hs : rawFrame00Block2122.size=256 := beq_iff_eq.mp rawFrame00Block2122_size_checked
            have hh := of_decide_eq_true rawFrame00Block2123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2123[255]!).singletonWord<(rawFrame00Block2124[0]!).singletonWord
            have hs : rawFrame00Block2123.size=256 := beq_iff_eq.mp rawFrame00Block2123_size_checked
            have hh := of_decide_eq_true rawFrame00Block2124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2124[255]!).singletonWord<(rawFrame00Block2125[0]!).singletonWord
            have hs : rawFrame00Block2124.size=256 := beq_iff_eq.mp rawFrame00Block2124_size_checked
            have hh := of_decide_eq_true rawFrame00Block2125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2125[255]!).singletonWord<(rawFrame00Block2126[0]!).singletonWord
            have hs : rawFrame00Block2125.size=256 := beq_iff_eq.mp rawFrame00Block2125_size_checked
            have hh := of_decide_eq_true rawFrame00Block2126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2126[255]!).singletonWord<(rawFrame00Block2127[0]!).singletonWord
            have hs : rawFrame00Block2126.size=256 := beq_iff_eq.mp rawFrame00Block2126_size_checked
            have hh := of_decide_eq_true rawFrame00Block2127_boundary_checked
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
            change (rawFrame00Block2127[255]!).singletonWord<(rawFrame00Block2128[0]!).singletonWord
            have hs : rawFrame00Block2127.size=256 := beq_iff_eq.mp rawFrame00Block2127_size_checked
            have hh := of_decide_eq_true rawFrame00Block2128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2128[255]!).singletonWord<(rawFrame00Block2129[0]!).singletonWord
            have hs : rawFrame00Block2128.size=256 := beq_iff_eq.mp rawFrame00Block2128_size_checked
            have hh := of_decide_eq_true rawFrame00Block2129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2129[255]!).singletonWord<(rawFrame00Block2130[0]!).singletonWord
            have hs : rawFrame00Block2129.size=256 := beq_iff_eq.mp rawFrame00Block2129_size_checked
            have hh := of_decide_eq_true rawFrame00Block2130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2130[255]!).singletonWord<(rawFrame00Block2131[0]!).singletonWord
            have hs : rawFrame00Block2130.size=256 := beq_iff_eq.mp rawFrame00Block2130_size_checked
            have hh := of_decide_eq_true rawFrame00Block2131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2131[255]!).singletonWord<(rawFrame00Block2132[0]!).singletonWord
            have hs : rawFrame00Block2131.size=256 := beq_iff_eq.mp rawFrame00Block2131_size_checked
            have hh := of_decide_eq_true rawFrame00Block2132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2132[255]!).singletonWord<(rawFrame00Block2133[0]!).singletonWord
            have hs : rawFrame00Block2132.size=256 := beq_iff_eq.mp rawFrame00Block2132_size_checked
            have hh := of_decide_eq_true rawFrame00Block2133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2133[255]!).singletonWord<(rawFrame00Block2134[0]!).singletonWord
            have hs : rawFrame00Block2133.size=256 := beq_iff_eq.mp rawFrame00Block2133_size_checked
            have hh := of_decide_eq_true rawFrame00Block2134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2134[255]!).singletonWord<(rawFrame00Block2135[0]!).singletonWord
            have hs : rawFrame00Block2134.size=256 := beq_iff_eq.mp rawFrame00Block2134_size_checked
            have hh := of_decide_eq_true rawFrame00Block2135_boundary_checked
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
            change (rawFrame00Block2135[255]!).singletonWord<(rawFrame00Block2136[0]!).singletonWord
            have hs : rawFrame00Block2135.size=256 := beq_iff_eq.mp rawFrame00Block2135_size_checked
            have hh := of_decide_eq_true rawFrame00Block2136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2136[255]!).singletonWord<(rawFrame00Block2137[0]!).singletonWord
            have hs : rawFrame00Block2136.size=256 := beq_iff_eq.mp rawFrame00Block2136_size_checked
            have hh := of_decide_eq_true rawFrame00Block2137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2137[255]!).singletonWord<(rawFrame00Block2138[0]!).singletonWord
            have hs : rawFrame00Block2137.size=256 := beq_iff_eq.mp rawFrame00Block2137_size_checked
            have hh := of_decide_eq_true rawFrame00Block2138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2138[255]!).singletonWord<(rawFrame00Block2139[0]!).singletonWord
            have hs : rawFrame00Block2138.size=256 := beq_iff_eq.mp rawFrame00Block2138_size_checked
            have hh := of_decide_eq_true rawFrame00Block2139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2139[255]!).singletonWord<(rawFrame00Block2140[0]!).singletonWord
            have hs : rawFrame00Block2139.size=256 := beq_iff_eq.mp rawFrame00Block2139_size_checked
            have hh := of_decide_eq_true rawFrame00Block2140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2140[255]!).singletonWord<(rawFrame00Block2141[0]!).singletonWord
            have hs : rawFrame00Block2140.size=256 := beq_iff_eq.mp rawFrame00Block2140_size_checked
            have hh := of_decide_eq_true rawFrame00Block2141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2141[255]!).singletonWord<(rawFrame00Block2142[0]!).singletonWord
            have hs : rawFrame00Block2141.size=256 := beq_iff_eq.mp rawFrame00Block2141_size_checked
            have hh := of_decide_eq_true rawFrame00Block2142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2142[255]!).singletonWord<(rawFrame00Block2143[0]!).singletonWord
            have hs : rawFrame00Block2142.size=256 := beq_iff_eq.mp rawFrame00Block2142_size_checked
            have hh := of_decide_eq_true rawFrame00Block2143_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00066_checked
#print axioms RawPart00066_size
#print axioms RawPart00066_boundary

end TanukiP62.RawSyndromeCover.CertificateData

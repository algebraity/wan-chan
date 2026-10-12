import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00164Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part164Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part163Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00164_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00164Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5248=true
              exact rawFrame00Block5248_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5249=true
              exact rawFrame00Block5249_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5250=true
              exact rawFrame00Block5250_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5251=true
              exact rawFrame00Block5251_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5252=true
              exact rawFrame00Block5252_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5253=true
              exact rawFrame00Block5253_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5254=true
              exact rawFrame00Block5254_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5255=true
              exact rawFrame00Block5255_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5256=true
              exact rawFrame00Block5256_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5257=true
              exact rawFrame00Block5257_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5258=true
              exact rawFrame00Block5258_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5259=true
              exact rawFrame00Block5259_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5260=true
              exact rawFrame00Block5260_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5261=true
              exact rawFrame00Block5261_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5262=true
              exact rawFrame00Block5262_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5263=true
              exact rawFrame00Block5263_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5264=true
              exact rawFrame00Block5264_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5265=true
              exact rawFrame00Block5265_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5266=true
              exact rawFrame00Block5266_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5267=true
              exact rawFrame00Block5267_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5268=true
              exact rawFrame00Block5268_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5269=true
              exact rawFrame00Block5269_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5270=true
              exact rawFrame00Block5270_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5271=true
              exact rawFrame00Block5271_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5272=true
              exact rawFrame00Block5272_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5273=true
              exact rawFrame00Block5273_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5274=true
              exact rawFrame00Block5274_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5275=true
              exact rawFrame00Block5275_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5276=true
              exact rawFrame00Block5276_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5277=true
              exact rawFrame00Block5277_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5278=true
              exact rawFrame00Block5278_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5279=true
              exact rawFrame00Block5279_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00164Lookup b)=true
    rw [show rawPart00164Lookup b=#[] by simp only [rawPart00164Lookup,if_neg hc]]
    rfl

theorem RawPart00164_size (b : Nat) (hb : b<32) : (rawPart00164Lookup b).size=min 256 (1562275-256*(5248+b)) := by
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
              change rawFrame00Block5248.size=min 256 (1562275-256*(5248+0))
              have he : min 256 (1562275-256*(5248+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5248_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5249.size=min 256 (1562275-256*(5248+1))
              have he : min 256 (1562275-256*(5248+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5249_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5250.size=min 256 (1562275-256*(5248+2))
              have he : min 256 (1562275-256*(5248+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5250_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5251.size=min 256 (1562275-256*(5248+3))
              have he : min 256 (1562275-256*(5248+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5251_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5252.size=min 256 (1562275-256*(5248+4))
              have he : min 256 (1562275-256*(5248+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5252_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5253.size=min 256 (1562275-256*(5248+5))
              have he : min 256 (1562275-256*(5248+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5253_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5254.size=min 256 (1562275-256*(5248+6))
              have he : min 256 (1562275-256*(5248+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5254_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5255.size=min 256 (1562275-256*(5248+7))
              have he : min 256 (1562275-256*(5248+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5255_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5256.size=min 256 (1562275-256*(5248+8))
              have he : min 256 (1562275-256*(5248+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5256_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5257.size=min 256 (1562275-256*(5248+9))
              have he : min 256 (1562275-256*(5248+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5257_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5258.size=min 256 (1562275-256*(5248+10))
              have he : min 256 (1562275-256*(5248+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5258_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5259.size=min 256 (1562275-256*(5248+11))
              have he : min 256 (1562275-256*(5248+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5259_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5260.size=min 256 (1562275-256*(5248+12))
              have he : min 256 (1562275-256*(5248+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5260_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5261.size=min 256 (1562275-256*(5248+13))
              have he : min 256 (1562275-256*(5248+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5261_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5262.size=min 256 (1562275-256*(5248+14))
              have he : min 256 (1562275-256*(5248+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5262_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5263.size=min 256 (1562275-256*(5248+15))
              have he : min 256 (1562275-256*(5248+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5263_size_checked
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
              change rawFrame00Block5264.size=min 256 (1562275-256*(5248+16))
              have he : min 256 (1562275-256*(5248+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5264_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5265.size=min 256 (1562275-256*(5248+17))
              have he : min 256 (1562275-256*(5248+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5265_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5266.size=min 256 (1562275-256*(5248+18))
              have he : min 256 (1562275-256*(5248+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5266_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5267.size=min 256 (1562275-256*(5248+19))
              have he : min 256 (1562275-256*(5248+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5267_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5268.size=min 256 (1562275-256*(5248+20))
              have he : min 256 (1562275-256*(5248+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5268_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5269.size=min 256 (1562275-256*(5248+21))
              have he : min 256 (1562275-256*(5248+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5269_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5270.size=min 256 (1562275-256*(5248+22))
              have he : min 256 (1562275-256*(5248+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5270_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5271.size=min 256 (1562275-256*(5248+23))
              have he : min 256 (1562275-256*(5248+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5271_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5272.size=min 256 (1562275-256*(5248+24))
              have he : min 256 (1562275-256*(5248+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5272_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5273.size=min 256 (1562275-256*(5248+25))
              have he : min 256 (1562275-256*(5248+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5273_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5274.size=min 256 (1562275-256*(5248+26))
              have he : min 256 (1562275-256*(5248+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5274_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5275.size=min 256 (1562275-256*(5248+27))
              have he : min 256 (1562275-256*(5248+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5275_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5276.size=min 256 (1562275-256*(5248+28))
              have he : min 256 (1562275-256*(5248+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5276_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5277.size=min 256 (1562275-256*(5248+29))
              have he : min 256 (1562275-256*(5248+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5277_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5278.size=min 256 (1562275-256*(5248+30))
              have he : min 256 (1562275-256*(5248+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5278_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5279.size=min 256 (1562275-256*(5248+31))
              have he : min 256 (1562275-256*(5248+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5279_size_checked
  ·
    have he : 1562275≤256*(5248+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00164Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00164_boundary (b : Nat) (hb : b<32) (hpos : 0<5248+b) (hactive : 256*(5248+b)<1562275) :
    ((if b=0 then rawPart00164Previous else rawPart00164Lookup (b-1))[255]!).singletonWord <
      ((rawPart00164Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5247[255]!).singletonWord<(rawFrame00Block5248[0]!).singletonWord
            have hs : rawFrame00Block5247.size=256 := beq_iff_eq.mp rawFrame00Block5247_size_checked
            have hh := of_decide_eq_true rawFrame00Block5248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5248[255]!).singletonWord<(rawFrame00Block5249[0]!).singletonWord
            have hs : rawFrame00Block5248.size=256 := beq_iff_eq.mp rawFrame00Block5248_size_checked
            have hh := of_decide_eq_true rawFrame00Block5249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5249[255]!).singletonWord<(rawFrame00Block5250[0]!).singletonWord
            have hs : rawFrame00Block5249.size=256 := beq_iff_eq.mp rawFrame00Block5249_size_checked
            have hh := of_decide_eq_true rawFrame00Block5250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5250[255]!).singletonWord<(rawFrame00Block5251[0]!).singletonWord
            have hs : rawFrame00Block5250.size=256 := beq_iff_eq.mp rawFrame00Block5250_size_checked
            have hh := of_decide_eq_true rawFrame00Block5251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5251[255]!).singletonWord<(rawFrame00Block5252[0]!).singletonWord
            have hs : rawFrame00Block5251.size=256 := beq_iff_eq.mp rawFrame00Block5251_size_checked
            have hh := of_decide_eq_true rawFrame00Block5252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5252[255]!).singletonWord<(rawFrame00Block5253[0]!).singletonWord
            have hs : rawFrame00Block5252.size=256 := beq_iff_eq.mp rawFrame00Block5252_size_checked
            have hh := of_decide_eq_true rawFrame00Block5253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5253[255]!).singletonWord<(rawFrame00Block5254[0]!).singletonWord
            have hs : rawFrame00Block5253.size=256 := beq_iff_eq.mp rawFrame00Block5253_size_checked
            have hh := of_decide_eq_true rawFrame00Block5254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5254[255]!).singletonWord<(rawFrame00Block5255[0]!).singletonWord
            have hs : rawFrame00Block5254.size=256 := beq_iff_eq.mp rawFrame00Block5254_size_checked
            have hh := of_decide_eq_true rawFrame00Block5255_boundary_checked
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
            change (rawFrame00Block5255[255]!).singletonWord<(rawFrame00Block5256[0]!).singletonWord
            have hs : rawFrame00Block5255.size=256 := beq_iff_eq.mp rawFrame00Block5255_size_checked
            have hh := of_decide_eq_true rawFrame00Block5256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5256[255]!).singletonWord<(rawFrame00Block5257[0]!).singletonWord
            have hs : rawFrame00Block5256.size=256 := beq_iff_eq.mp rawFrame00Block5256_size_checked
            have hh := of_decide_eq_true rawFrame00Block5257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5257[255]!).singletonWord<(rawFrame00Block5258[0]!).singletonWord
            have hs : rawFrame00Block5257.size=256 := beq_iff_eq.mp rawFrame00Block5257_size_checked
            have hh := of_decide_eq_true rawFrame00Block5258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5258[255]!).singletonWord<(rawFrame00Block5259[0]!).singletonWord
            have hs : rawFrame00Block5258.size=256 := beq_iff_eq.mp rawFrame00Block5258_size_checked
            have hh := of_decide_eq_true rawFrame00Block5259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5259[255]!).singletonWord<(rawFrame00Block5260[0]!).singletonWord
            have hs : rawFrame00Block5259.size=256 := beq_iff_eq.mp rawFrame00Block5259_size_checked
            have hh := of_decide_eq_true rawFrame00Block5260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5260[255]!).singletonWord<(rawFrame00Block5261[0]!).singletonWord
            have hs : rawFrame00Block5260.size=256 := beq_iff_eq.mp rawFrame00Block5260_size_checked
            have hh := of_decide_eq_true rawFrame00Block5261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5261[255]!).singletonWord<(rawFrame00Block5262[0]!).singletonWord
            have hs : rawFrame00Block5261.size=256 := beq_iff_eq.mp rawFrame00Block5261_size_checked
            have hh := of_decide_eq_true rawFrame00Block5262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5262[255]!).singletonWord<(rawFrame00Block5263[0]!).singletonWord
            have hs : rawFrame00Block5262.size=256 := beq_iff_eq.mp rawFrame00Block5262_size_checked
            have hh := of_decide_eq_true rawFrame00Block5263_boundary_checked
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
            change (rawFrame00Block5263[255]!).singletonWord<(rawFrame00Block5264[0]!).singletonWord
            have hs : rawFrame00Block5263.size=256 := beq_iff_eq.mp rawFrame00Block5263_size_checked
            have hh := of_decide_eq_true rawFrame00Block5264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5264[255]!).singletonWord<(rawFrame00Block5265[0]!).singletonWord
            have hs : rawFrame00Block5264.size=256 := beq_iff_eq.mp rawFrame00Block5264_size_checked
            have hh := of_decide_eq_true rawFrame00Block5265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5265[255]!).singletonWord<(rawFrame00Block5266[0]!).singletonWord
            have hs : rawFrame00Block5265.size=256 := beq_iff_eq.mp rawFrame00Block5265_size_checked
            have hh := of_decide_eq_true rawFrame00Block5266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5266[255]!).singletonWord<(rawFrame00Block5267[0]!).singletonWord
            have hs : rawFrame00Block5266.size=256 := beq_iff_eq.mp rawFrame00Block5266_size_checked
            have hh := of_decide_eq_true rawFrame00Block5267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5267[255]!).singletonWord<(rawFrame00Block5268[0]!).singletonWord
            have hs : rawFrame00Block5267.size=256 := beq_iff_eq.mp rawFrame00Block5267_size_checked
            have hh := of_decide_eq_true rawFrame00Block5268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5268[255]!).singletonWord<(rawFrame00Block5269[0]!).singletonWord
            have hs : rawFrame00Block5268.size=256 := beq_iff_eq.mp rawFrame00Block5268_size_checked
            have hh := of_decide_eq_true rawFrame00Block5269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5269[255]!).singletonWord<(rawFrame00Block5270[0]!).singletonWord
            have hs : rawFrame00Block5269.size=256 := beq_iff_eq.mp rawFrame00Block5269_size_checked
            have hh := of_decide_eq_true rawFrame00Block5270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5270[255]!).singletonWord<(rawFrame00Block5271[0]!).singletonWord
            have hs : rawFrame00Block5270.size=256 := beq_iff_eq.mp rawFrame00Block5270_size_checked
            have hh := of_decide_eq_true rawFrame00Block5271_boundary_checked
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
            change (rawFrame00Block5271[255]!).singletonWord<(rawFrame00Block5272[0]!).singletonWord
            have hs : rawFrame00Block5271.size=256 := beq_iff_eq.mp rawFrame00Block5271_size_checked
            have hh := of_decide_eq_true rawFrame00Block5272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5272[255]!).singletonWord<(rawFrame00Block5273[0]!).singletonWord
            have hs : rawFrame00Block5272.size=256 := beq_iff_eq.mp rawFrame00Block5272_size_checked
            have hh := of_decide_eq_true rawFrame00Block5273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5273[255]!).singletonWord<(rawFrame00Block5274[0]!).singletonWord
            have hs : rawFrame00Block5273.size=256 := beq_iff_eq.mp rawFrame00Block5273_size_checked
            have hh := of_decide_eq_true rawFrame00Block5274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5274[255]!).singletonWord<(rawFrame00Block5275[0]!).singletonWord
            have hs : rawFrame00Block5274.size=256 := beq_iff_eq.mp rawFrame00Block5274_size_checked
            have hh := of_decide_eq_true rawFrame00Block5275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5275[255]!).singletonWord<(rawFrame00Block5276[0]!).singletonWord
            have hs : rawFrame00Block5275.size=256 := beq_iff_eq.mp rawFrame00Block5275_size_checked
            have hh := of_decide_eq_true rawFrame00Block5276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5276[255]!).singletonWord<(rawFrame00Block5277[0]!).singletonWord
            have hs : rawFrame00Block5276.size=256 := beq_iff_eq.mp rawFrame00Block5276_size_checked
            have hh := of_decide_eq_true rawFrame00Block5277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5277[255]!).singletonWord<(rawFrame00Block5278[0]!).singletonWord
            have hs : rawFrame00Block5277.size=256 := beq_iff_eq.mp rawFrame00Block5277_size_checked
            have hh := of_decide_eq_true rawFrame00Block5278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5278[255]!).singletonWord<(rawFrame00Block5279[0]!).singletonWord
            have hs : rawFrame00Block5278.size=256 := beq_iff_eq.mp rawFrame00Block5278_size_checked
            have hh := of_decide_eq_true rawFrame00Block5279_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00164_checked
#print axioms RawPart00164_size
#print axioms RawPart00164_boundary

end TanukiP62.RawSyndromeCover.CertificateData

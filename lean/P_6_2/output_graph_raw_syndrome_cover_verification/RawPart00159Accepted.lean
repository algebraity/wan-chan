import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00159Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part158Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00159_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00159Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5088=true
              exact rawFrame00Block5088_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5089=true
              exact rawFrame00Block5089_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5090=true
              exact rawFrame00Block5090_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5091=true
              exact rawFrame00Block5091_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5092=true
              exact rawFrame00Block5092_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5093=true
              exact rawFrame00Block5093_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5094=true
              exact rawFrame00Block5094_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5095=true
              exact rawFrame00Block5095_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5096=true
              exact rawFrame00Block5096_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5097=true
              exact rawFrame00Block5097_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5098=true
              exact rawFrame00Block5098_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5099=true
              exact rawFrame00Block5099_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5100=true
              exact rawFrame00Block5100_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5101=true
              exact rawFrame00Block5101_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5102=true
              exact rawFrame00Block5102_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5103=true
              exact rawFrame00Block5103_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5104=true
              exact rawFrame00Block5104_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5105=true
              exact rawFrame00Block5105_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5106=true
              exact rawFrame00Block5106_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5107=true
              exact rawFrame00Block5107_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5108=true
              exact rawFrame00Block5108_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5109=true
              exact rawFrame00Block5109_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5110=true
              exact rawFrame00Block5110_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5111=true
              exact rawFrame00Block5111_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5112=true
              exact rawFrame00Block5112_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5113=true
              exact rawFrame00Block5113_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5114=true
              exact rawFrame00Block5114_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5115=true
              exact rawFrame00Block5115_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5116=true
              exact rawFrame00Block5116_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5117=true
              exact rawFrame00Block5117_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5118=true
              exact rawFrame00Block5118_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5119=true
              exact rawFrame00Block5119_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00159Lookup b)=true
    rw [show rawPart00159Lookup b=#[] by simp only [rawPart00159Lookup,if_neg hc]]
    rfl

theorem RawPart00159_size (b : Nat) (hb : b<32) : (rawPart00159Lookup b).size=min 256 (1562275-256*(5088+b)) := by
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
              change rawFrame00Block5088.size=min 256 (1562275-256*(5088+0))
              have he : min 256 (1562275-256*(5088+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5088_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5089.size=min 256 (1562275-256*(5088+1))
              have he : min 256 (1562275-256*(5088+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5089_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5090.size=min 256 (1562275-256*(5088+2))
              have he : min 256 (1562275-256*(5088+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5090_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5091.size=min 256 (1562275-256*(5088+3))
              have he : min 256 (1562275-256*(5088+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5091_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5092.size=min 256 (1562275-256*(5088+4))
              have he : min 256 (1562275-256*(5088+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5092_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5093.size=min 256 (1562275-256*(5088+5))
              have he : min 256 (1562275-256*(5088+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5093_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5094.size=min 256 (1562275-256*(5088+6))
              have he : min 256 (1562275-256*(5088+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5094_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5095.size=min 256 (1562275-256*(5088+7))
              have he : min 256 (1562275-256*(5088+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5095_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5096.size=min 256 (1562275-256*(5088+8))
              have he : min 256 (1562275-256*(5088+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5096_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5097.size=min 256 (1562275-256*(5088+9))
              have he : min 256 (1562275-256*(5088+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5097_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5098.size=min 256 (1562275-256*(5088+10))
              have he : min 256 (1562275-256*(5088+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5098_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5099.size=min 256 (1562275-256*(5088+11))
              have he : min 256 (1562275-256*(5088+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5099_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5100.size=min 256 (1562275-256*(5088+12))
              have he : min 256 (1562275-256*(5088+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5100_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5101.size=min 256 (1562275-256*(5088+13))
              have he : min 256 (1562275-256*(5088+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5101_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5102.size=min 256 (1562275-256*(5088+14))
              have he : min 256 (1562275-256*(5088+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5102_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5103.size=min 256 (1562275-256*(5088+15))
              have he : min 256 (1562275-256*(5088+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5103_size_checked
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
              change rawFrame00Block5104.size=min 256 (1562275-256*(5088+16))
              have he : min 256 (1562275-256*(5088+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5104_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5105.size=min 256 (1562275-256*(5088+17))
              have he : min 256 (1562275-256*(5088+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5105_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5106.size=min 256 (1562275-256*(5088+18))
              have he : min 256 (1562275-256*(5088+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5106_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5107.size=min 256 (1562275-256*(5088+19))
              have he : min 256 (1562275-256*(5088+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5107_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5108.size=min 256 (1562275-256*(5088+20))
              have he : min 256 (1562275-256*(5088+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5108_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5109.size=min 256 (1562275-256*(5088+21))
              have he : min 256 (1562275-256*(5088+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5109_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5110.size=min 256 (1562275-256*(5088+22))
              have he : min 256 (1562275-256*(5088+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5110_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5111.size=min 256 (1562275-256*(5088+23))
              have he : min 256 (1562275-256*(5088+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5111_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5112.size=min 256 (1562275-256*(5088+24))
              have he : min 256 (1562275-256*(5088+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5112_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5113.size=min 256 (1562275-256*(5088+25))
              have he : min 256 (1562275-256*(5088+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5113_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5114.size=min 256 (1562275-256*(5088+26))
              have he : min 256 (1562275-256*(5088+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5114_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5115.size=min 256 (1562275-256*(5088+27))
              have he : min 256 (1562275-256*(5088+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5115_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5116.size=min 256 (1562275-256*(5088+28))
              have he : min 256 (1562275-256*(5088+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5116_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5117.size=min 256 (1562275-256*(5088+29))
              have he : min 256 (1562275-256*(5088+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5117_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5118.size=min 256 (1562275-256*(5088+30))
              have he : min 256 (1562275-256*(5088+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5118_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5119.size=min 256 (1562275-256*(5088+31))
              have he : min 256 (1562275-256*(5088+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5119_size_checked
  ·
    have he : 1562275≤256*(5088+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00159Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00159_boundary (b : Nat) (hb : b<32) (hpos : 0<5088+b) (hactive : 256*(5088+b)<1562275) :
    ((if b=0 then rawPart00159Previous else rawPart00159Lookup (b-1))[255]!).singletonWord <
      ((rawPart00159Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5087[255]!).singletonWord<(rawFrame00Block5088[0]!).singletonWord
            have hs : rawFrame00Block5087.size=256 := beq_iff_eq.mp rawFrame00Block5087_size_checked
            have hh := of_decide_eq_true rawFrame00Block5088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5088[255]!).singletonWord<(rawFrame00Block5089[0]!).singletonWord
            have hs : rawFrame00Block5088.size=256 := beq_iff_eq.mp rawFrame00Block5088_size_checked
            have hh := of_decide_eq_true rawFrame00Block5089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5089[255]!).singletonWord<(rawFrame00Block5090[0]!).singletonWord
            have hs : rawFrame00Block5089.size=256 := beq_iff_eq.mp rawFrame00Block5089_size_checked
            have hh := of_decide_eq_true rawFrame00Block5090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5090[255]!).singletonWord<(rawFrame00Block5091[0]!).singletonWord
            have hs : rawFrame00Block5090.size=256 := beq_iff_eq.mp rawFrame00Block5090_size_checked
            have hh := of_decide_eq_true rawFrame00Block5091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5091[255]!).singletonWord<(rawFrame00Block5092[0]!).singletonWord
            have hs : rawFrame00Block5091.size=256 := beq_iff_eq.mp rawFrame00Block5091_size_checked
            have hh := of_decide_eq_true rawFrame00Block5092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5092[255]!).singletonWord<(rawFrame00Block5093[0]!).singletonWord
            have hs : rawFrame00Block5092.size=256 := beq_iff_eq.mp rawFrame00Block5092_size_checked
            have hh := of_decide_eq_true rawFrame00Block5093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5093[255]!).singletonWord<(rawFrame00Block5094[0]!).singletonWord
            have hs : rawFrame00Block5093.size=256 := beq_iff_eq.mp rawFrame00Block5093_size_checked
            have hh := of_decide_eq_true rawFrame00Block5094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5094[255]!).singletonWord<(rawFrame00Block5095[0]!).singletonWord
            have hs : rawFrame00Block5094.size=256 := beq_iff_eq.mp rawFrame00Block5094_size_checked
            have hh := of_decide_eq_true rawFrame00Block5095_boundary_checked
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
            change (rawFrame00Block5095[255]!).singletonWord<(rawFrame00Block5096[0]!).singletonWord
            have hs : rawFrame00Block5095.size=256 := beq_iff_eq.mp rawFrame00Block5095_size_checked
            have hh := of_decide_eq_true rawFrame00Block5096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5096[255]!).singletonWord<(rawFrame00Block5097[0]!).singletonWord
            have hs : rawFrame00Block5096.size=256 := beq_iff_eq.mp rawFrame00Block5096_size_checked
            have hh := of_decide_eq_true rawFrame00Block5097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5097[255]!).singletonWord<(rawFrame00Block5098[0]!).singletonWord
            have hs : rawFrame00Block5097.size=256 := beq_iff_eq.mp rawFrame00Block5097_size_checked
            have hh := of_decide_eq_true rawFrame00Block5098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5098[255]!).singletonWord<(rawFrame00Block5099[0]!).singletonWord
            have hs : rawFrame00Block5098.size=256 := beq_iff_eq.mp rawFrame00Block5098_size_checked
            have hh := of_decide_eq_true rawFrame00Block5099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5099[255]!).singletonWord<(rawFrame00Block5100[0]!).singletonWord
            have hs : rawFrame00Block5099.size=256 := beq_iff_eq.mp rawFrame00Block5099_size_checked
            have hh := of_decide_eq_true rawFrame00Block5100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5100[255]!).singletonWord<(rawFrame00Block5101[0]!).singletonWord
            have hs : rawFrame00Block5100.size=256 := beq_iff_eq.mp rawFrame00Block5100_size_checked
            have hh := of_decide_eq_true rawFrame00Block5101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5101[255]!).singletonWord<(rawFrame00Block5102[0]!).singletonWord
            have hs : rawFrame00Block5101.size=256 := beq_iff_eq.mp rawFrame00Block5101_size_checked
            have hh := of_decide_eq_true rawFrame00Block5102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5102[255]!).singletonWord<(rawFrame00Block5103[0]!).singletonWord
            have hs : rawFrame00Block5102.size=256 := beq_iff_eq.mp rawFrame00Block5102_size_checked
            have hh := of_decide_eq_true rawFrame00Block5103_boundary_checked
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
            change (rawFrame00Block5103[255]!).singletonWord<(rawFrame00Block5104[0]!).singletonWord
            have hs : rawFrame00Block5103.size=256 := beq_iff_eq.mp rawFrame00Block5103_size_checked
            have hh := of_decide_eq_true rawFrame00Block5104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5104[255]!).singletonWord<(rawFrame00Block5105[0]!).singletonWord
            have hs : rawFrame00Block5104.size=256 := beq_iff_eq.mp rawFrame00Block5104_size_checked
            have hh := of_decide_eq_true rawFrame00Block5105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5105[255]!).singletonWord<(rawFrame00Block5106[0]!).singletonWord
            have hs : rawFrame00Block5105.size=256 := beq_iff_eq.mp rawFrame00Block5105_size_checked
            have hh := of_decide_eq_true rawFrame00Block5106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5106[255]!).singletonWord<(rawFrame00Block5107[0]!).singletonWord
            have hs : rawFrame00Block5106.size=256 := beq_iff_eq.mp rawFrame00Block5106_size_checked
            have hh := of_decide_eq_true rawFrame00Block5107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5107[255]!).singletonWord<(rawFrame00Block5108[0]!).singletonWord
            have hs : rawFrame00Block5107.size=256 := beq_iff_eq.mp rawFrame00Block5107_size_checked
            have hh := of_decide_eq_true rawFrame00Block5108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5108[255]!).singletonWord<(rawFrame00Block5109[0]!).singletonWord
            have hs : rawFrame00Block5108.size=256 := beq_iff_eq.mp rawFrame00Block5108_size_checked
            have hh := of_decide_eq_true rawFrame00Block5109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5109[255]!).singletonWord<(rawFrame00Block5110[0]!).singletonWord
            have hs : rawFrame00Block5109.size=256 := beq_iff_eq.mp rawFrame00Block5109_size_checked
            have hh := of_decide_eq_true rawFrame00Block5110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5110[255]!).singletonWord<(rawFrame00Block5111[0]!).singletonWord
            have hs : rawFrame00Block5110.size=256 := beq_iff_eq.mp rawFrame00Block5110_size_checked
            have hh := of_decide_eq_true rawFrame00Block5111_boundary_checked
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
            change (rawFrame00Block5111[255]!).singletonWord<(rawFrame00Block5112[0]!).singletonWord
            have hs : rawFrame00Block5111.size=256 := beq_iff_eq.mp rawFrame00Block5111_size_checked
            have hh := of_decide_eq_true rawFrame00Block5112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5112[255]!).singletonWord<(rawFrame00Block5113[0]!).singletonWord
            have hs : rawFrame00Block5112.size=256 := beq_iff_eq.mp rawFrame00Block5112_size_checked
            have hh := of_decide_eq_true rawFrame00Block5113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5113[255]!).singletonWord<(rawFrame00Block5114[0]!).singletonWord
            have hs : rawFrame00Block5113.size=256 := beq_iff_eq.mp rawFrame00Block5113_size_checked
            have hh := of_decide_eq_true rawFrame00Block5114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5114[255]!).singletonWord<(rawFrame00Block5115[0]!).singletonWord
            have hs : rawFrame00Block5114.size=256 := beq_iff_eq.mp rawFrame00Block5114_size_checked
            have hh := of_decide_eq_true rawFrame00Block5115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5115[255]!).singletonWord<(rawFrame00Block5116[0]!).singletonWord
            have hs : rawFrame00Block5115.size=256 := beq_iff_eq.mp rawFrame00Block5115_size_checked
            have hh := of_decide_eq_true rawFrame00Block5116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5116[255]!).singletonWord<(rawFrame00Block5117[0]!).singletonWord
            have hs : rawFrame00Block5116.size=256 := beq_iff_eq.mp rawFrame00Block5116_size_checked
            have hh := of_decide_eq_true rawFrame00Block5117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5117[255]!).singletonWord<(rawFrame00Block5118[0]!).singletonWord
            have hs : rawFrame00Block5117.size=256 := beq_iff_eq.mp rawFrame00Block5117_size_checked
            have hh := of_decide_eq_true rawFrame00Block5118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5118[255]!).singletonWord<(rawFrame00Block5119[0]!).singletonWord
            have hs : rawFrame00Block5118.size=256 := beq_iff_eq.mp rawFrame00Block5118_size_checked
            have hh := of_decide_eq_true rawFrame00Block5119_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00159_checked
#print axioms RawPart00159_size
#print axioms RawPart00159_boundary

end TanukiP62.RawSyndromeCover.CertificateData

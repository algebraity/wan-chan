import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00160Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part160Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part159Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00160_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00160Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5120=true
              exact rawFrame00Block5120_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5121=true
              exact rawFrame00Block5121_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5122=true
              exact rawFrame00Block5122_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5123=true
              exact rawFrame00Block5123_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5124=true
              exact rawFrame00Block5124_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5125=true
              exact rawFrame00Block5125_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5126=true
              exact rawFrame00Block5126_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5127=true
              exact rawFrame00Block5127_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5128=true
              exact rawFrame00Block5128_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5129=true
              exact rawFrame00Block5129_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5130=true
              exact rawFrame00Block5130_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5131=true
              exact rawFrame00Block5131_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5132=true
              exact rawFrame00Block5132_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5133=true
              exact rawFrame00Block5133_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5134=true
              exact rawFrame00Block5134_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5135=true
              exact rawFrame00Block5135_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5136=true
              exact rawFrame00Block5136_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5137=true
              exact rawFrame00Block5137_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5138=true
              exact rawFrame00Block5138_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5139=true
              exact rawFrame00Block5139_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5140=true
              exact rawFrame00Block5140_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5141=true
              exact rawFrame00Block5141_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5142=true
              exact rawFrame00Block5142_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5143=true
              exact rawFrame00Block5143_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5144=true
              exact rawFrame00Block5144_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5145=true
              exact rawFrame00Block5145_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5146=true
              exact rawFrame00Block5146_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5147=true
              exact rawFrame00Block5147_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5148=true
              exact rawFrame00Block5148_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5149=true
              exact rawFrame00Block5149_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5150=true
              exact rawFrame00Block5150_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5151=true
              exact rawFrame00Block5151_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00160Lookup b)=true
    rw [show rawPart00160Lookup b=#[] by simp only [rawPart00160Lookup,if_neg hc]]
    rfl

theorem RawPart00160_size (b : Nat) (hb : b<32) : (rawPart00160Lookup b).size=min 256 (1562275-256*(5120+b)) := by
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
              change rawFrame00Block5120.size=min 256 (1562275-256*(5120+0))
              have he : min 256 (1562275-256*(5120+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5120_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5121.size=min 256 (1562275-256*(5120+1))
              have he : min 256 (1562275-256*(5120+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5121_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5122.size=min 256 (1562275-256*(5120+2))
              have he : min 256 (1562275-256*(5120+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5122_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5123.size=min 256 (1562275-256*(5120+3))
              have he : min 256 (1562275-256*(5120+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5123_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5124.size=min 256 (1562275-256*(5120+4))
              have he : min 256 (1562275-256*(5120+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5124_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5125.size=min 256 (1562275-256*(5120+5))
              have he : min 256 (1562275-256*(5120+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5125_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5126.size=min 256 (1562275-256*(5120+6))
              have he : min 256 (1562275-256*(5120+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5126_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5127.size=min 256 (1562275-256*(5120+7))
              have he : min 256 (1562275-256*(5120+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5127_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5128.size=min 256 (1562275-256*(5120+8))
              have he : min 256 (1562275-256*(5120+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5128_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5129.size=min 256 (1562275-256*(5120+9))
              have he : min 256 (1562275-256*(5120+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5129_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5130.size=min 256 (1562275-256*(5120+10))
              have he : min 256 (1562275-256*(5120+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5130_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5131.size=min 256 (1562275-256*(5120+11))
              have he : min 256 (1562275-256*(5120+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5131_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5132.size=min 256 (1562275-256*(5120+12))
              have he : min 256 (1562275-256*(5120+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5132_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5133.size=min 256 (1562275-256*(5120+13))
              have he : min 256 (1562275-256*(5120+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5133_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5134.size=min 256 (1562275-256*(5120+14))
              have he : min 256 (1562275-256*(5120+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5134_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5135.size=min 256 (1562275-256*(5120+15))
              have he : min 256 (1562275-256*(5120+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5135_size_checked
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
              change rawFrame00Block5136.size=min 256 (1562275-256*(5120+16))
              have he : min 256 (1562275-256*(5120+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5136_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5137.size=min 256 (1562275-256*(5120+17))
              have he : min 256 (1562275-256*(5120+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5137_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5138.size=min 256 (1562275-256*(5120+18))
              have he : min 256 (1562275-256*(5120+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5138_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5139.size=min 256 (1562275-256*(5120+19))
              have he : min 256 (1562275-256*(5120+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5139_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5140.size=min 256 (1562275-256*(5120+20))
              have he : min 256 (1562275-256*(5120+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5140_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5141.size=min 256 (1562275-256*(5120+21))
              have he : min 256 (1562275-256*(5120+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5141_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5142.size=min 256 (1562275-256*(5120+22))
              have he : min 256 (1562275-256*(5120+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5142_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5143.size=min 256 (1562275-256*(5120+23))
              have he : min 256 (1562275-256*(5120+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5143_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5144.size=min 256 (1562275-256*(5120+24))
              have he : min 256 (1562275-256*(5120+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5144_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5145.size=min 256 (1562275-256*(5120+25))
              have he : min 256 (1562275-256*(5120+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5145_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5146.size=min 256 (1562275-256*(5120+26))
              have he : min 256 (1562275-256*(5120+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5146_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5147.size=min 256 (1562275-256*(5120+27))
              have he : min 256 (1562275-256*(5120+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5147_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5148.size=min 256 (1562275-256*(5120+28))
              have he : min 256 (1562275-256*(5120+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5148_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5149.size=min 256 (1562275-256*(5120+29))
              have he : min 256 (1562275-256*(5120+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5149_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5150.size=min 256 (1562275-256*(5120+30))
              have he : min 256 (1562275-256*(5120+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5150_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5151.size=min 256 (1562275-256*(5120+31))
              have he : min 256 (1562275-256*(5120+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5151_size_checked
  ·
    have he : 1562275≤256*(5120+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00160Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00160_boundary (b : Nat) (hb : b<32) (hpos : 0<5120+b) (hactive : 256*(5120+b)<1562275) :
    ((if b=0 then rawPart00160Previous else rawPart00160Lookup (b-1))[255]!).singletonWord <
      ((rawPart00160Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5119[255]!).singletonWord<(rawFrame00Block5120[0]!).singletonWord
            have hs : rawFrame00Block5119.size=256 := beq_iff_eq.mp rawFrame00Block5119_size_checked
            have hh := of_decide_eq_true rawFrame00Block5120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5120[255]!).singletonWord<(rawFrame00Block5121[0]!).singletonWord
            have hs : rawFrame00Block5120.size=256 := beq_iff_eq.mp rawFrame00Block5120_size_checked
            have hh := of_decide_eq_true rawFrame00Block5121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5121[255]!).singletonWord<(rawFrame00Block5122[0]!).singletonWord
            have hs : rawFrame00Block5121.size=256 := beq_iff_eq.mp rawFrame00Block5121_size_checked
            have hh := of_decide_eq_true rawFrame00Block5122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5122[255]!).singletonWord<(rawFrame00Block5123[0]!).singletonWord
            have hs : rawFrame00Block5122.size=256 := beq_iff_eq.mp rawFrame00Block5122_size_checked
            have hh := of_decide_eq_true rawFrame00Block5123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5123[255]!).singletonWord<(rawFrame00Block5124[0]!).singletonWord
            have hs : rawFrame00Block5123.size=256 := beq_iff_eq.mp rawFrame00Block5123_size_checked
            have hh := of_decide_eq_true rawFrame00Block5124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5124[255]!).singletonWord<(rawFrame00Block5125[0]!).singletonWord
            have hs : rawFrame00Block5124.size=256 := beq_iff_eq.mp rawFrame00Block5124_size_checked
            have hh := of_decide_eq_true rawFrame00Block5125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5125[255]!).singletonWord<(rawFrame00Block5126[0]!).singletonWord
            have hs : rawFrame00Block5125.size=256 := beq_iff_eq.mp rawFrame00Block5125_size_checked
            have hh := of_decide_eq_true rawFrame00Block5126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5126[255]!).singletonWord<(rawFrame00Block5127[0]!).singletonWord
            have hs : rawFrame00Block5126.size=256 := beq_iff_eq.mp rawFrame00Block5126_size_checked
            have hh := of_decide_eq_true rawFrame00Block5127_boundary_checked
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
            change (rawFrame00Block5127[255]!).singletonWord<(rawFrame00Block5128[0]!).singletonWord
            have hs : rawFrame00Block5127.size=256 := beq_iff_eq.mp rawFrame00Block5127_size_checked
            have hh := of_decide_eq_true rawFrame00Block5128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5128[255]!).singletonWord<(rawFrame00Block5129[0]!).singletonWord
            have hs : rawFrame00Block5128.size=256 := beq_iff_eq.mp rawFrame00Block5128_size_checked
            have hh := of_decide_eq_true rawFrame00Block5129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5129[255]!).singletonWord<(rawFrame00Block5130[0]!).singletonWord
            have hs : rawFrame00Block5129.size=256 := beq_iff_eq.mp rawFrame00Block5129_size_checked
            have hh := of_decide_eq_true rawFrame00Block5130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5130[255]!).singletonWord<(rawFrame00Block5131[0]!).singletonWord
            have hs : rawFrame00Block5130.size=256 := beq_iff_eq.mp rawFrame00Block5130_size_checked
            have hh := of_decide_eq_true rawFrame00Block5131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5131[255]!).singletonWord<(rawFrame00Block5132[0]!).singletonWord
            have hs : rawFrame00Block5131.size=256 := beq_iff_eq.mp rawFrame00Block5131_size_checked
            have hh := of_decide_eq_true rawFrame00Block5132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5132[255]!).singletonWord<(rawFrame00Block5133[0]!).singletonWord
            have hs : rawFrame00Block5132.size=256 := beq_iff_eq.mp rawFrame00Block5132_size_checked
            have hh := of_decide_eq_true rawFrame00Block5133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5133[255]!).singletonWord<(rawFrame00Block5134[0]!).singletonWord
            have hs : rawFrame00Block5133.size=256 := beq_iff_eq.mp rawFrame00Block5133_size_checked
            have hh := of_decide_eq_true rawFrame00Block5134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5134[255]!).singletonWord<(rawFrame00Block5135[0]!).singletonWord
            have hs : rawFrame00Block5134.size=256 := beq_iff_eq.mp rawFrame00Block5134_size_checked
            have hh := of_decide_eq_true rawFrame00Block5135_boundary_checked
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
            change (rawFrame00Block5135[255]!).singletonWord<(rawFrame00Block5136[0]!).singletonWord
            have hs : rawFrame00Block5135.size=256 := beq_iff_eq.mp rawFrame00Block5135_size_checked
            have hh := of_decide_eq_true rawFrame00Block5136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5136[255]!).singletonWord<(rawFrame00Block5137[0]!).singletonWord
            have hs : rawFrame00Block5136.size=256 := beq_iff_eq.mp rawFrame00Block5136_size_checked
            have hh := of_decide_eq_true rawFrame00Block5137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5137[255]!).singletonWord<(rawFrame00Block5138[0]!).singletonWord
            have hs : rawFrame00Block5137.size=256 := beq_iff_eq.mp rawFrame00Block5137_size_checked
            have hh := of_decide_eq_true rawFrame00Block5138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5138[255]!).singletonWord<(rawFrame00Block5139[0]!).singletonWord
            have hs : rawFrame00Block5138.size=256 := beq_iff_eq.mp rawFrame00Block5138_size_checked
            have hh := of_decide_eq_true rawFrame00Block5139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5139[255]!).singletonWord<(rawFrame00Block5140[0]!).singletonWord
            have hs : rawFrame00Block5139.size=256 := beq_iff_eq.mp rawFrame00Block5139_size_checked
            have hh := of_decide_eq_true rawFrame00Block5140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5140[255]!).singletonWord<(rawFrame00Block5141[0]!).singletonWord
            have hs : rawFrame00Block5140.size=256 := beq_iff_eq.mp rawFrame00Block5140_size_checked
            have hh := of_decide_eq_true rawFrame00Block5141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5141[255]!).singletonWord<(rawFrame00Block5142[0]!).singletonWord
            have hs : rawFrame00Block5141.size=256 := beq_iff_eq.mp rawFrame00Block5141_size_checked
            have hh := of_decide_eq_true rawFrame00Block5142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5142[255]!).singletonWord<(rawFrame00Block5143[0]!).singletonWord
            have hs : rawFrame00Block5142.size=256 := beq_iff_eq.mp rawFrame00Block5142_size_checked
            have hh := of_decide_eq_true rawFrame00Block5143_boundary_checked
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
            change (rawFrame00Block5143[255]!).singletonWord<(rawFrame00Block5144[0]!).singletonWord
            have hs : rawFrame00Block5143.size=256 := beq_iff_eq.mp rawFrame00Block5143_size_checked
            have hh := of_decide_eq_true rawFrame00Block5144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5144[255]!).singletonWord<(rawFrame00Block5145[0]!).singletonWord
            have hs : rawFrame00Block5144.size=256 := beq_iff_eq.mp rawFrame00Block5144_size_checked
            have hh := of_decide_eq_true rawFrame00Block5145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5145[255]!).singletonWord<(rawFrame00Block5146[0]!).singletonWord
            have hs : rawFrame00Block5145.size=256 := beq_iff_eq.mp rawFrame00Block5145_size_checked
            have hh := of_decide_eq_true rawFrame00Block5146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5146[255]!).singletonWord<(rawFrame00Block5147[0]!).singletonWord
            have hs : rawFrame00Block5146.size=256 := beq_iff_eq.mp rawFrame00Block5146_size_checked
            have hh := of_decide_eq_true rawFrame00Block5147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5147[255]!).singletonWord<(rawFrame00Block5148[0]!).singletonWord
            have hs : rawFrame00Block5147.size=256 := beq_iff_eq.mp rawFrame00Block5147_size_checked
            have hh := of_decide_eq_true rawFrame00Block5148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5148[255]!).singletonWord<(rawFrame00Block5149[0]!).singletonWord
            have hs : rawFrame00Block5148.size=256 := beq_iff_eq.mp rawFrame00Block5148_size_checked
            have hh := of_decide_eq_true rawFrame00Block5149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5149[255]!).singletonWord<(rawFrame00Block5150[0]!).singletonWord
            have hs : rawFrame00Block5149.size=256 := beq_iff_eq.mp rawFrame00Block5149_size_checked
            have hh := of_decide_eq_true rawFrame00Block5150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5150[255]!).singletonWord<(rawFrame00Block5151[0]!).singletonWord
            have hs : rawFrame00Block5150.size=256 := beq_iff_eq.mp rawFrame00Block5150_size_checked
            have hh := of_decide_eq_true rawFrame00Block5151_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00160_checked
#print axioms RawPart00160_size
#print axioms RawPart00160_boundary

end TanukiP62.RawSyndromeCover.CertificateData

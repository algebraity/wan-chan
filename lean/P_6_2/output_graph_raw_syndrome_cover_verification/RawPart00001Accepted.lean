import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00001Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part001Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00001_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00001Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0032=true
              exact rawFrame00Block0032_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0033=true
              exact rawFrame00Block0033_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0034=true
              exact rawFrame00Block0034_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0035=true
              exact rawFrame00Block0035_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0036=true
              exact rawFrame00Block0036_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0037=true
              exact rawFrame00Block0037_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0038=true
              exact rawFrame00Block0038_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0039=true
              exact rawFrame00Block0039_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0040=true
              exact rawFrame00Block0040_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0041=true
              exact rawFrame00Block0041_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0042=true
              exact rawFrame00Block0042_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0043=true
              exact rawFrame00Block0043_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0044=true
              exact rawFrame00Block0044_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0045=true
              exact rawFrame00Block0045_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0046=true
              exact rawFrame00Block0046_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0047=true
              exact rawFrame00Block0047_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0048=true
              exact rawFrame00Block0048_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0049=true
              exact rawFrame00Block0049_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0050=true
              exact rawFrame00Block0050_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0051=true
              exact rawFrame00Block0051_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0052=true
              exact rawFrame00Block0052_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0053=true
              exact rawFrame00Block0053_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0054=true
              exact rawFrame00Block0054_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0055=true
              exact rawFrame00Block0055_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0056=true
              exact rawFrame00Block0056_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0057=true
              exact rawFrame00Block0057_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0058=true
              exact rawFrame00Block0058_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0059=true
              exact rawFrame00Block0059_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0060=true
              exact rawFrame00Block0060_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0061=true
              exact rawFrame00Block0061_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0062=true
              exact rawFrame00Block0062_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0063=true
              exact rawFrame00Block0063_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00001Lookup b)=true
    rw [show rawPart00001Lookup b=#[] by simp only [rawPart00001Lookup,if_neg hc]]
    rfl

theorem RawPart00001_size (b : Nat) (hb : b<32) : (rawPart00001Lookup b).size=min 256 (1562275-256*(32+b)) := by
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
              change rawFrame00Block0032.size=min 256 (1562275-256*(32+0))
              have he : min 256 (1562275-256*(32+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0032_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0033.size=min 256 (1562275-256*(32+1))
              have he : min 256 (1562275-256*(32+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0033_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0034.size=min 256 (1562275-256*(32+2))
              have he : min 256 (1562275-256*(32+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0034_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0035.size=min 256 (1562275-256*(32+3))
              have he : min 256 (1562275-256*(32+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0035_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0036.size=min 256 (1562275-256*(32+4))
              have he : min 256 (1562275-256*(32+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0036_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0037.size=min 256 (1562275-256*(32+5))
              have he : min 256 (1562275-256*(32+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0037_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0038.size=min 256 (1562275-256*(32+6))
              have he : min 256 (1562275-256*(32+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0038_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0039.size=min 256 (1562275-256*(32+7))
              have he : min 256 (1562275-256*(32+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0039_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0040.size=min 256 (1562275-256*(32+8))
              have he : min 256 (1562275-256*(32+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0040_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0041.size=min 256 (1562275-256*(32+9))
              have he : min 256 (1562275-256*(32+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0041_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0042.size=min 256 (1562275-256*(32+10))
              have he : min 256 (1562275-256*(32+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0042_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0043.size=min 256 (1562275-256*(32+11))
              have he : min 256 (1562275-256*(32+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0043_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0044.size=min 256 (1562275-256*(32+12))
              have he : min 256 (1562275-256*(32+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0044_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0045.size=min 256 (1562275-256*(32+13))
              have he : min 256 (1562275-256*(32+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0045_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0046.size=min 256 (1562275-256*(32+14))
              have he : min 256 (1562275-256*(32+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0046_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0047.size=min 256 (1562275-256*(32+15))
              have he : min 256 (1562275-256*(32+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0047_size_checked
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
              change rawFrame00Block0048.size=min 256 (1562275-256*(32+16))
              have he : min 256 (1562275-256*(32+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0048_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0049.size=min 256 (1562275-256*(32+17))
              have he : min 256 (1562275-256*(32+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0049_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0050.size=min 256 (1562275-256*(32+18))
              have he : min 256 (1562275-256*(32+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0050_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0051.size=min 256 (1562275-256*(32+19))
              have he : min 256 (1562275-256*(32+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0051_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0052.size=min 256 (1562275-256*(32+20))
              have he : min 256 (1562275-256*(32+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0052_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0053.size=min 256 (1562275-256*(32+21))
              have he : min 256 (1562275-256*(32+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0053_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0054.size=min 256 (1562275-256*(32+22))
              have he : min 256 (1562275-256*(32+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0054_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0055.size=min 256 (1562275-256*(32+23))
              have he : min 256 (1562275-256*(32+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0055_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0056.size=min 256 (1562275-256*(32+24))
              have he : min 256 (1562275-256*(32+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0056_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0057.size=min 256 (1562275-256*(32+25))
              have he : min 256 (1562275-256*(32+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0057_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0058.size=min 256 (1562275-256*(32+26))
              have he : min 256 (1562275-256*(32+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0058_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0059.size=min 256 (1562275-256*(32+27))
              have he : min 256 (1562275-256*(32+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0059_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0060.size=min 256 (1562275-256*(32+28))
              have he : min 256 (1562275-256*(32+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0060_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0061.size=min 256 (1562275-256*(32+29))
              have he : min 256 (1562275-256*(32+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0061_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0062.size=min 256 (1562275-256*(32+30))
              have he : min 256 (1562275-256*(32+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0062_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0063.size=min 256 (1562275-256*(32+31))
              have he : min 256 (1562275-256*(32+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0063_size_checked
  ·
    have he : 1562275≤256*(32+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00001Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00001_boundary (b : Nat) (hb : b<32) (hpos : 0<32+b) (hactive : 256*(32+b)<1562275) :
    ((if b=0 then rawPart00001Previous else rawPart00001Lookup (b-1))[255]!).singletonWord <
      ((rawPart00001Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0031[255]!).singletonWord<(rawFrame00Block0032[0]!).singletonWord
            have hs : rawFrame00Block0031.size=256 := beq_iff_eq.mp rawFrame00Block0031_size_checked
            have hh := of_decide_eq_true rawFrame00Block0032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0032[255]!).singletonWord<(rawFrame00Block0033[0]!).singletonWord
            have hs : rawFrame00Block0032.size=256 := beq_iff_eq.mp rawFrame00Block0032_size_checked
            have hh := of_decide_eq_true rawFrame00Block0033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0033[255]!).singletonWord<(rawFrame00Block0034[0]!).singletonWord
            have hs : rawFrame00Block0033.size=256 := beq_iff_eq.mp rawFrame00Block0033_size_checked
            have hh := of_decide_eq_true rawFrame00Block0034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0034[255]!).singletonWord<(rawFrame00Block0035[0]!).singletonWord
            have hs : rawFrame00Block0034.size=256 := beq_iff_eq.mp rawFrame00Block0034_size_checked
            have hh := of_decide_eq_true rawFrame00Block0035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0035[255]!).singletonWord<(rawFrame00Block0036[0]!).singletonWord
            have hs : rawFrame00Block0035.size=256 := beq_iff_eq.mp rawFrame00Block0035_size_checked
            have hh := of_decide_eq_true rawFrame00Block0036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0036[255]!).singletonWord<(rawFrame00Block0037[0]!).singletonWord
            have hs : rawFrame00Block0036.size=256 := beq_iff_eq.mp rawFrame00Block0036_size_checked
            have hh := of_decide_eq_true rawFrame00Block0037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0037[255]!).singletonWord<(rawFrame00Block0038[0]!).singletonWord
            have hs : rawFrame00Block0037.size=256 := beq_iff_eq.mp rawFrame00Block0037_size_checked
            have hh := of_decide_eq_true rawFrame00Block0038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0038[255]!).singletonWord<(rawFrame00Block0039[0]!).singletonWord
            have hs : rawFrame00Block0038.size=256 := beq_iff_eq.mp rawFrame00Block0038_size_checked
            have hh := of_decide_eq_true rawFrame00Block0039_boundary_checked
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
            change (rawFrame00Block0039[255]!).singletonWord<(rawFrame00Block0040[0]!).singletonWord
            have hs : rawFrame00Block0039.size=256 := beq_iff_eq.mp rawFrame00Block0039_size_checked
            have hh := of_decide_eq_true rawFrame00Block0040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0040[255]!).singletonWord<(rawFrame00Block0041[0]!).singletonWord
            have hs : rawFrame00Block0040.size=256 := beq_iff_eq.mp rawFrame00Block0040_size_checked
            have hh := of_decide_eq_true rawFrame00Block0041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0041[255]!).singletonWord<(rawFrame00Block0042[0]!).singletonWord
            have hs : rawFrame00Block0041.size=256 := beq_iff_eq.mp rawFrame00Block0041_size_checked
            have hh := of_decide_eq_true rawFrame00Block0042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0042[255]!).singletonWord<(rawFrame00Block0043[0]!).singletonWord
            have hs : rawFrame00Block0042.size=256 := beq_iff_eq.mp rawFrame00Block0042_size_checked
            have hh := of_decide_eq_true rawFrame00Block0043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0043[255]!).singletonWord<(rawFrame00Block0044[0]!).singletonWord
            have hs : rawFrame00Block0043.size=256 := beq_iff_eq.mp rawFrame00Block0043_size_checked
            have hh := of_decide_eq_true rawFrame00Block0044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0044[255]!).singletonWord<(rawFrame00Block0045[0]!).singletonWord
            have hs : rawFrame00Block0044.size=256 := beq_iff_eq.mp rawFrame00Block0044_size_checked
            have hh := of_decide_eq_true rawFrame00Block0045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0045[255]!).singletonWord<(rawFrame00Block0046[0]!).singletonWord
            have hs : rawFrame00Block0045.size=256 := beq_iff_eq.mp rawFrame00Block0045_size_checked
            have hh := of_decide_eq_true rawFrame00Block0046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0046[255]!).singletonWord<(rawFrame00Block0047[0]!).singletonWord
            have hs : rawFrame00Block0046.size=256 := beq_iff_eq.mp rawFrame00Block0046_size_checked
            have hh := of_decide_eq_true rawFrame00Block0047_boundary_checked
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
            change (rawFrame00Block0047[255]!).singletonWord<(rawFrame00Block0048[0]!).singletonWord
            have hs : rawFrame00Block0047.size=256 := beq_iff_eq.mp rawFrame00Block0047_size_checked
            have hh := of_decide_eq_true rawFrame00Block0048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0048[255]!).singletonWord<(rawFrame00Block0049[0]!).singletonWord
            have hs : rawFrame00Block0048.size=256 := beq_iff_eq.mp rawFrame00Block0048_size_checked
            have hh := of_decide_eq_true rawFrame00Block0049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0049[255]!).singletonWord<(rawFrame00Block0050[0]!).singletonWord
            have hs : rawFrame00Block0049.size=256 := beq_iff_eq.mp rawFrame00Block0049_size_checked
            have hh := of_decide_eq_true rawFrame00Block0050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0050[255]!).singletonWord<(rawFrame00Block0051[0]!).singletonWord
            have hs : rawFrame00Block0050.size=256 := beq_iff_eq.mp rawFrame00Block0050_size_checked
            have hh := of_decide_eq_true rawFrame00Block0051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0051[255]!).singletonWord<(rawFrame00Block0052[0]!).singletonWord
            have hs : rawFrame00Block0051.size=256 := beq_iff_eq.mp rawFrame00Block0051_size_checked
            have hh := of_decide_eq_true rawFrame00Block0052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0052[255]!).singletonWord<(rawFrame00Block0053[0]!).singletonWord
            have hs : rawFrame00Block0052.size=256 := beq_iff_eq.mp rawFrame00Block0052_size_checked
            have hh := of_decide_eq_true rawFrame00Block0053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0053[255]!).singletonWord<(rawFrame00Block0054[0]!).singletonWord
            have hs : rawFrame00Block0053.size=256 := beq_iff_eq.mp rawFrame00Block0053_size_checked
            have hh := of_decide_eq_true rawFrame00Block0054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0054[255]!).singletonWord<(rawFrame00Block0055[0]!).singletonWord
            have hs : rawFrame00Block0054.size=256 := beq_iff_eq.mp rawFrame00Block0054_size_checked
            have hh := of_decide_eq_true rawFrame00Block0055_boundary_checked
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
            change (rawFrame00Block0055[255]!).singletonWord<(rawFrame00Block0056[0]!).singletonWord
            have hs : rawFrame00Block0055.size=256 := beq_iff_eq.mp rawFrame00Block0055_size_checked
            have hh := of_decide_eq_true rawFrame00Block0056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0056[255]!).singletonWord<(rawFrame00Block0057[0]!).singletonWord
            have hs : rawFrame00Block0056.size=256 := beq_iff_eq.mp rawFrame00Block0056_size_checked
            have hh := of_decide_eq_true rawFrame00Block0057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0057[255]!).singletonWord<(rawFrame00Block0058[0]!).singletonWord
            have hs : rawFrame00Block0057.size=256 := beq_iff_eq.mp rawFrame00Block0057_size_checked
            have hh := of_decide_eq_true rawFrame00Block0058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0058[255]!).singletonWord<(rawFrame00Block0059[0]!).singletonWord
            have hs : rawFrame00Block0058.size=256 := beq_iff_eq.mp rawFrame00Block0058_size_checked
            have hh := of_decide_eq_true rawFrame00Block0059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0059[255]!).singletonWord<(rawFrame00Block0060[0]!).singletonWord
            have hs : rawFrame00Block0059.size=256 := beq_iff_eq.mp rawFrame00Block0059_size_checked
            have hh := of_decide_eq_true rawFrame00Block0060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0060[255]!).singletonWord<(rawFrame00Block0061[0]!).singletonWord
            have hs : rawFrame00Block0060.size=256 := beq_iff_eq.mp rawFrame00Block0060_size_checked
            have hh := of_decide_eq_true rawFrame00Block0061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0061[255]!).singletonWord<(rawFrame00Block0062[0]!).singletonWord
            have hs : rawFrame00Block0061.size=256 := beq_iff_eq.mp rawFrame00Block0061_size_checked
            have hh := of_decide_eq_true rawFrame00Block0062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0062[255]!).singletonWord<(rawFrame00Block0063[0]!).singletonWord
            have hs : rawFrame00Block0062.size=256 := beq_iff_eq.mp rawFrame00Block0062_size_checked
            have hh := of_decide_eq_true rawFrame00Block0063_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00001_checked
#print axioms RawPart00001_size
#print axioms RawPart00001_boundary

end TanukiP62.RawSyndromeCover.CertificateData

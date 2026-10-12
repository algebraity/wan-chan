import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00032Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part032Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part031Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00032_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00032Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1024=true
              exact rawFrame00Block1024_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1025=true
              exact rawFrame00Block1025_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1026=true
              exact rawFrame00Block1026_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1027=true
              exact rawFrame00Block1027_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1028=true
              exact rawFrame00Block1028_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1029=true
              exact rawFrame00Block1029_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1030=true
              exact rawFrame00Block1030_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1031=true
              exact rawFrame00Block1031_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1032=true
              exact rawFrame00Block1032_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1033=true
              exact rawFrame00Block1033_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1034=true
              exact rawFrame00Block1034_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1035=true
              exact rawFrame00Block1035_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1036=true
              exact rawFrame00Block1036_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1037=true
              exact rawFrame00Block1037_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1038=true
              exact rawFrame00Block1038_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1039=true
              exact rawFrame00Block1039_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1040=true
              exact rawFrame00Block1040_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1041=true
              exact rawFrame00Block1041_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1042=true
              exact rawFrame00Block1042_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1043=true
              exact rawFrame00Block1043_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1044=true
              exact rawFrame00Block1044_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1045=true
              exact rawFrame00Block1045_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1046=true
              exact rawFrame00Block1046_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1047=true
              exact rawFrame00Block1047_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1048=true
              exact rawFrame00Block1048_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1049=true
              exact rawFrame00Block1049_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1050=true
              exact rawFrame00Block1050_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1051=true
              exact rawFrame00Block1051_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1052=true
              exact rawFrame00Block1052_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1053=true
              exact rawFrame00Block1053_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1054=true
              exact rawFrame00Block1054_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1055=true
              exact rawFrame00Block1055_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00032Lookup b)=true
    rw [show rawPart00032Lookup b=#[] by simp only [rawPart00032Lookup,if_neg hc]]
    rfl

theorem RawPart00032_size (b : Nat) (hb : b<32) : (rawPart00032Lookup b).size=min 256 (1562275-256*(1024+b)) := by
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
              change rawFrame00Block1024.size=min 256 (1562275-256*(1024+0))
              have he : min 256 (1562275-256*(1024+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1024_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1025.size=min 256 (1562275-256*(1024+1))
              have he : min 256 (1562275-256*(1024+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1025_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1026.size=min 256 (1562275-256*(1024+2))
              have he : min 256 (1562275-256*(1024+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1026_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1027.size=min 256 (1562275-256*(1024+3))
              have he : min 256 (1562275-256*(1024+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1027_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1028.size=min 256 (1562275-256*(1024+4))
              have he : min 256 (1562275-256*(1024+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1028_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1029.size=min 256 (1562275-256*(1024+5))
              have he : min 256 (1562275-256*(1024+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1029_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1030.size=min 256 (1562275-256*(1024+6))
              have he : min 256 (1562275-256*(1024+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1030_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1031.size=min 256 (1562275-256*(1024+7))
              have he : min 256 (1562275-256*(1024+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1031_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1032.size=min 256 (1562275-256*(1024+8))
              have he : min 256 (1562275-256*(1024+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1032_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1033.size=min 256 (1562275-256*(1024+9))
              have he : min 256 (1562275-256*(1024+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1033_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1034.size=min 256 (1562275-256*(1024+10))
              have he : min 256 (1562275-256*(1024+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1034_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1035.size=min 256 (1562275-256*(1024+11))
              have he : min 256 (1562275-256*(1024+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1035_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1036.size=min 256 (1562275-256*(1024+12))
              have he : min 256 (1562275-256*(1024+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1036_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1037.size=min 256 (1562275-256*(1024+13))
              have he : min 256 (1562275-256*(1024+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1037_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1038.size=min 256 (1562275-256*(1024+14))
              have he : min 256 (1562275-256*(1024+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1038_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1039.size=min 256 (1562275-256*(1024+15))
              have he : min 256 (1562275-256*(1024+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1039_size_checked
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
              change rawFrame00Block1040.size=min 256 (1562275-256*(1024+16))
              have he : min 256 (1562275-256*(1024+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1040_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1041.size=min 256 (1562275-256*(1024+17))
              have he : min 256 (1562275-256*(1024+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1041_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1042.size=min 256 (1562275-256*(1024+18))
              have he : min 256 (1562275-256*(1024+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1042_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1043.size=min 256 (1562275-256*(1024+19))
              have he : min 256 (1562275-256*(1024+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1043_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1044.size=min 256 (1562275-256*(1024+20))
              have he : min 256 (1562275-256*(1024+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1044_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1045.size=min 256 (1562275-256*(1024+21))
              have he : min 256 (1562275-256*(1024+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1045_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1046.size=min 256 (1562275-256*(1024+22))
              have he : min 256 (1562275-256*(1024+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1046_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1047.size=min 256 (1562275-256*(1024+23))
              have he : min 256 (1562275-256*(1024+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1047_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1048.size=min 256 (1562275-256*(1024+24))
              have he : min 256 (1562275-256*(1024+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1048_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1049.size=min 256 (1562275-256*(1024+25))
              have he : min 256 (1562275-256*(1024+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1049_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1050.size=min 256 (1562275-256*(1024+26))
              have he : min 256 (1562275-256*(1024+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1050_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1051.size=min 256 (1562275-256*(1024+27))
              have he : min 256 (1562275-256*(1024+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1051_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1052.size=min 256 (1562275-256*(1024+28))
              have he : min 256 (1562275-256*(1024+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1052_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1053.size=min 256 (1562275-256*(1024+29))
              have he : min 256 (1562275-256*(1024+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1053_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1054.size=min 256 (1562275-256*(1024+30))
              have he : min 256 (1562275-256*(1024+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1054_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1055.size=min 256 (1562275-256*(1024+31))
              have he : min 256 (1562275-256*(1024+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1055_size_checked
  ·
    have he : 1562275≤256*(1024+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00032Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00032_boundary (b : Nat) (hb : b<32) (hpos : 0<1024+b) (hactive : 256*(1024+b)<1562275) :
    ((if b=0 then rawPart00032Previous else rawPart00032Lookup (b-1))[255]!).singletonWord <
      ((rawPart00032Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1023[255]!).singletonWord<(rawFrame00Block1024[0]!).singletonWord
            have hs : rawFrame00Block1023.size=256 := beq_iff_eq.mp rawFrame00Block1023_size_checked
            have hh := of_decide_eq_true rawFrame00Block1024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1024[255]!).singletonWord<(rawFrame00Block1025[0]!).singletonWord
            have hs : rawFrame00Block1024.size=256 := beq_iff_eq.mp rawFrame00Block1024_size_checked
            have hh := of_decide_eq_true rawFrame00Block1025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1025[255]!).singletonWord<(rawFrame00Block1026[0]!).singletonWord
            have hs : rawFrame00Block1025.size=256 := beq_iff_eq.mp rawFrame00Block1025_size_checked
            have hh := of_decide_eq_true rawFrame00Block1026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1026[255]!).singletonWord<(rawFrame00Block1027[0]!).singletonWord
            have hs : rawFrame00Block1026.size=256 := beq_iff_eq.mp rawFrame00Block1026_size_checked
            have hh := of_decide_eq_true rawFrame00Block1027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1027[255]!).singletonWord<(rawFrame00Block1028[0]!).singletonWord
            have hs : rawFrame00Block1027.size=256 := beq_iff_eq.mp rawFrame00Block1027_size_checked
            have hh := of_decide_eq_true rawFrame00Block1028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1028[255]!).singletonWord<(rawFrame00Block1029[0]!).singletonWord
            have hs : rawFrame00Block1028.size=256 := beq_iff_eq.mp rawFrame00Block1028_size_checked
            have hh := of_decide_eq_true rawFrame00Block1029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1029[255]!).singletonWord<(rawFrame00Block1030[0]!).singletonWord
            have hs : rawFrame00Block1029.size=256 := beq_iff_eq.mp rawFrame00Block1029_size_checked
            have hh := of_decide_eq_true rawFrame00Block1030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1030[255]!).singletonWord<(rawFrame00Block1031[0]!).singletonWord
            have hs : rawFrame00Block1030.size=256 := beq_iff_eq.mp rawFrame00Block1030_size_checked
            have hh := of_decide_eq_true rawFrame00Block1031_boundary_checked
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
            change (rawFrame00Block1031[255]!).singletonWord<(rawFrame00Block1032[0]!).singletonWord
            have hs : rawFrame00Block1031.size=256 := beq_iff_eq.mp rawFrame00Block1031_size_checked
            have hh := of_decide_eq_true rawFrame00Block1032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1032[255]!).singletonWord<(rawFrame00Block1033[0]!).singletonWord
            have hs : rawFrame00Block1032.size=256 := beq_iff_eq.mp rawFrame00Block1032_size_checked
            have hh := of_decide_eq_true rawFrame00Block1033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1033[255]!).singletonWord<(rawFrame00Block1034[0]!).singletonWord
            have hs : rawFrame00Block1033.size=256 := beq_iff_eq.mp rawFrame00Block1033_size_checked
            have hh := of_decide_eq_true rawFrame00Block1034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1034[255]!).singletonWord<(rawFrame00Block1035[0]!).singletonWord
            have hs : rawFrame00Block1034.size=256 := beq_iff_eq.mp rawFrame00Block1034_size_checked
            have hh := of_decide_eq_true rawFrame00Block1035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1035[255]!).singletonWord<(rawFrame00Block1036[0]!).singletonWord
            have hs : rawFrame00Block1035.size=256 := beq_iff_eq.mp rawFrame00Block1035_size_checked
            have hh := of_decide_eq_true rawFrame00Block1036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1036[255]!).singletonWord<(rawFrame00Block1037[0]!).singletonWord
            have hs : rawFrame00Block1036.size=256 := beq_iff_eq.mp rawFrame00Block1036_size_checked
            have hh := of_decide_eq_true rawFrame00Block1037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1037[255]!).singletonWord<(rawFrame00Block1038[0]!).singletonWord
            have hs : rawFrame00Block1037.size=256 := beq_iff_eq.mp rawFrame00Block1037_size_checked
            have hh := of_decide_eq_true rawFrame00Block1038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1038[255]!).singletonWord<(rawFrame00Block1039[0]!).singletonWord
            have hs : rawFrame00Block1038.size=256 := beq_iff_eq.mp rawFrame00Block1038_size_checked
            have hh := of_decide_eq_true rawFrame00Block1039_boundary_checked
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
            change (rawFrame00Block1039[255]!).singletonWord<(rawFrame00Block1040[0]!).singletonWord
            have hs : rawFrame00Block1039.size=256 := beq_iff_eq.mp rawFrame00Block1039_size_checked
            have hh := of_decide_eq_true rawFrame00Block1040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1040[255]!).singletonWord<(rawFrame00Block1041[0]!).singletonWord
            have hs : rawFrame00Block1040.size=256 := beq_iff_eq.mp rawFrame00Block1040_size_checked
            have hh := of_decide_eq_true rawFrame00Block1041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1041[255]!).singletonWord<(rawFrame00Block1042[0]!).singletonWord
            have hs : rawFrame00Block1041.size=256 := beq_iff_eq.mp rawFrame00Block1041_size_checked
            have hh := of_decide_eq_true rawFrame00Block1042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1042[255]!).singletonWord<(rawFrame00Block1043[0]!).singletonWord
            have hs : rawFrame00Block1042.size=256 := beq_iff_eq.mp rawFrame00Block1042_size_checked
            have hh := of_decide_eq_true rawFrame00Block1043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1043[255]!).singletonWord<(rawFrame00Block1044[0]!).singletonWord
            have hs : rawFrame00Block1043.size=256 := beq_iff_eq.mp rawFrame00Block1043_size_checked
            have hh := of_decide_eq_true rawFrame00Block1044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1044[255]!).singletonWord<(rawFrame00Block1045[0]!).singletonWord
            have hs : rawFrame00Block1044.size=256 := beq_iff_eq.mp rawFrame00Block1044_size_checked
            have hh := of_decide_eq_true rawFrame00Block1045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1045[255]!).singletonWord<(rawFrame00Block1046[0]!).singletonWord
            have hs : rawFrame00Block1045.size=256 := beq_iff_eq.mp rawFrame00Block1045_size_checked
            have hh := of_decide_eq_true rawFrame00Block1046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1046[255]!).singletonWord<(rawFrame00Block1047[0]!).singletonWord
            have hs : rawFrame00Block1046.size=256 := beq_iff_eq.mp rawFrame00Block1046_size_checked
            have hh := of_decide_eq_true rawFrame00Block1047_boundary_checked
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
            change (rawFrame00Block1047[255]!).singletonWord<(rawFrame00Block1048[0]!).singletonWord
            have hs : rawFrame00Block1047.size=256 := beq_iff_eq.mp rawFrame00Block1047_size_checked
            have hh := of_decide_eq_true rawFrame00Block1048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1048[255]!).singletonWord<(rawFrame00Block1049[0]!).singletonWord
            have hs : rawFrame00Block1048.size=256 := beq_iff_eq.mp rawFrame00Block1048_size_checked
            have hh := of_decide_eq_true rawFrame00Block1049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1049[255]!).singletonWord<(rawFrame00Block1050[0]!).singletonWord
            have hs : rawFrame00Block1049.size=256 := beq_iff_eq.mp rawFrame00Block1049_size_checked
            have hh := of_decide_eq_true rawFrame00Block1050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1050[255]!).singletonWord<(rawFrame00Block1051[0]!).singletonWord
            have hs : rawFrame00Block1050.size=256 := beq_iff_eq.mp rawFrame00Block1050_size_checked
            have hh := of_decide_eq_true rawFrame00Block1051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1051[255]!).singletonWord<(rawFrame00Block1052[0]!).singletonWord
            have hs : rawFrame00Block1051.size=256 := beq_iff_eq.mp rawFrame00Block1051_size_checked
            have hh := of_decide_eq_true rawFrame00Block1052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1052[255]!).singletonWord<(rawFrame00Block1053[0]!).singletonWord
            have hs : rawFrame00Block1052.size=256 := beq_iff_eq.mp rawFrame00Block1052_size_checked
            have hh := of_decide_eq_true rawFrame00Block1053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1053[255]!).singletonWord<(rawFrame00Block1054[0]!).singletonWord
            have hs : rawFrame00Block1053.size=256 := beq_iff_eq.mp rawFrame00Block1053_size_checked
            have hh := of_decide_eq_true rawFrame00Block1054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1054[255]!).singletonWord<(rawFrame00Block1055[0]!).singletonWord
            have hs : rawFrame00Block1054.size=256 := beq_iff_eq.mp rawFrame00Block1054_size_checked
            have hh := of_decide_eq_true rawFrame00Block1055_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00032_checked
#print axioms RawPart00032_size
#print axioms RawPart00032_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00034Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part034Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part033Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00034_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00034Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1088=true
              exact rawFrame00Block1088_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1089=true
              exact rawFrame00Block1089_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1090=true
              exact rawFrame00Block1090_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1091=true
              exact rawFrame00Block1091_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1092=true
              exact rawFrame00Block1092_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1093=true
              exact rawFrame00Block1093_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1094=true
              exact rawFrame00Block1094_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1095=true
              exact rawFrame00Block1095_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1096=true
              exact rawFrame00Block1096_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1097=true
              exact rawFrame00Block1097_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1098=true
              exact rawFrame00Block1098_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1099=true
              exact rawFrame00Block1099_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1100=true
              exact rawFrame00Block1100_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1101=true
              exact rawFrame00Block1101_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1102=true
              exact rawFrame00Block1102_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1103=true
              exact rawFrame00Block1103_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1104=true
              exact rawFrame00Block1104_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1105=true
              exact rawFrame00Block1105_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1106=true
              exact rawFrame00Block1106_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1107=true
              exact rawFrame00Block1107_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1108=true
              exact rawFrame00Block1108_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1109=true
              exact rawFrame00Block1109_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1110=true
              exact rawFrame00Block1110_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1111=true
              exact rawFrame00Block1111_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1112=true
              exact rawFrame00Block1112_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1113=true
              exact rawFrame00Block1113_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1114=true
              exact rawFrame00Block1114_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1115=true
              exact rawFrame00Block1115_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1116=true
              exact rawFrame00Block1116_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1117=true
              exact rawFrame00Block1117_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1118=true
              exact rawFrame00Block1118_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1119=true
              exact rawFrame00Block1119_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00034Lookup b)=true
    rw [show rawPart00034Lookup b=#[] by simp only [rawPart00034Lookup,if_neg hc]]
    rfl

theorem RawPart00034_size (b : Nat) (hb : b<32) : (rawPart00034Lookup b).size=min 256 (1562275-256*(1088+b)) := by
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
              change rawFrame00Block1088.size=min 256 (1562275-256*(1088+0))
              have he : min 256 (1562275-256*(1088+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1088_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1089.size=min 256 (1562275-256*(1088+1))
              have he : min 256 (1562275-256*(1088+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1089_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1090.size=min 256 (1562275-256*(1088+2))
              have he : min 256 (1562275-256*(1088+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1090_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1091.size=min 256 (1562275-256*(1088+3))
              have he : min 256 (1562275-256*(1088+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1091_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1092.size=min 256 (1562275-256*(1088+4))
              have he : min 256 (1562275-256*(1088+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1092_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1093.size=min 256 (1562275-256*(1088+5))
              have he : min 256 (1562275-256*(1088+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1093_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1094.size=min 256 (1562275-256*(1088+6))
              have he : min 256 (1562275-256*(1088+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1094_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1095.size=min 256 (1562275-256*(1088+7))
              have he : min 256 (1562275-256*(1088+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1095_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1096.size=min 256 (1562275-256*(1088+8))
              have he : min 256 (1562275-256*(1088+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1096_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1097.size=min 256 (1562275-256*(1088+9))
              have he : min 256 (1562275-256*(1088+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1097_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1098.size=min 256 (1562275-256*(1088+10))
              have he : min 256 (1562275-256*(1088+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1098_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1099.size=min 256 (1562275-256*(1088+11))
              have he : min 256 (1562275-256*(1088+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1099_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1100.size=min 256 (1562275-256*(1088+12))
              have he : min 256 (1562275-256*(1088+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1100_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1101.size=min 256 (1562275-256*(1088+13))
              have he : min 256 (1562275-256*(1088+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1101_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1102.size=min 256 (1562275-256*(1088+14))
              have he : min 256 (1562275-256*(1088+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1102_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1103.size=min 256 (1562275-256*(1088+15))
              have he : min 256 (1562275-256*(1088+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1103_size_checked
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
              change rawFrame00Block1104.size=min 256 (1562275-256*(1088+16))
              have he : min 256 (1562275-256*(1088+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1104_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1105.size=min 256 (1562275-256*(1088+17))
              have he : min 256 (1562275-256*(1088+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1105_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1106.size=min 256 (1562275-256*(1088+18))
              have he : min 256 (1562275-256*(1088+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1106_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1107.size=min 256 (1562275-256*(1088+19))
              have he : min 256 (1562275-256*(1088+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1107_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1108.size=min 256 (1562275-256*(1088+20))
              have he : min 256 (1562275-256*(1088+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1108_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1109.size=min 256 (1562275-256*(1088+21))
              have he : min 256 (1562275-256*(1088+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1109_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1110.size=min 256 (1562275-256*(1088+22))
              have he : min 256 (1562275-256*(1088+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1110_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1111.size=min 256 (1562275-256*(1088+23))
              have he : min 256 (1562275-256*(1088+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1111_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1112.size=min 256 (1562275-256*(1088+24))
              have he : min 256 (1562275-256*(1088+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1112_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1113.size=min 256 (1562275-256*(1088+25))
              have he : min 256 (1562275-256*(1088+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1113_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1114.size=min 256 (1562275-256*(1088+26))
              have he : min 256 (1562275-256*(1088+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1114_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1115.size=min 256 (1562275-256*(1088+27))
              have he : min 256 (1562275-256*(1088+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1115_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1116.size=min 256 (1562275-256*(1088+28))
              have he : min 256 (1562275-256*(1088+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1116_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1117.size=min 256 (1562275-256*(1088+29))
              have he : min 256 (1562275-256*(1088+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1117_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1118.size=min 256 (1562275-256*(1088+30))
              have he : min 256 (1562275-256*(1088+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1118_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1119.size=min 256 (1562275-256*(1088+31))
              have he : min 256 (1562275-256*(1088+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1119_size_checked
  ·
    have he : 1562275≤256*(1088+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00034Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00034_boundary (b : Nat) (hb : b<32) (hpos : 0<1088+b) (hactive : 256*(1088+b)<1562275) :
    ((if b=0 then rawPart00034Previous else rawPart00034Lookup (b-1))[255]!).singletonWord <
      ((rawPart00034Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1087[255]!).singletonWord<(rawFrame00Block1088[0]!).singletonWord
            have hs : rawFrame00Block1087.size=256 := beq_iff_eq.mp rawFrame00Block1087_size_checked
            have hh := of_decide_eq_true rawFrame00Block1088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1088[255]!).singletonWord<(rawFrame00Block1089[0]!).singletonWord
            have hs : rawFrame00Block1088.size=256 := beq_iff_eq.mp rawFrame00Block1088_size_checked
            have hh := of_decide_eq_true rawFrame00Block1089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1089[255]!).singletonWord<(rawFrame00Block1090[0]!).singletonWord
            have hs : rawFrame00Block1089.size=256 := beq_iff_eq.mp rawFrame00Block1089_size_checked
            have hh := of_decide_eq_true rawFrame00Block1090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1090[255]!).singletonWord<(rawFrame00Block1091[0]!).singletonWord
            have hs : rawFrame00Block1090.size=256 := beq_iff_eq.mp rawFrame00Block1090_size_checked
            have hh := of_decide_eq_true rawFrame00Block1091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1091[255]!).singletonWord<(rawFrame00Block1092[0]!).singletonWord
            have hs : rawFrame00Block1091.size=256 := beq_iff_eq.mp rawFrame00Block1091_size_checked
            have hh := of_decide_eq_true rawFrame00Block1092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1092[255]!).singletonWord<(rawFrame00Block1093[0]!).singletonWord
            have hs : rawFrame00Block1092.size=256 := beq_iff_eq.mp rawFrame00Block1092_size_checked
            have hh := of_decide_eq_true rawFrame00Block1093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1093[255]!).singletonWord<(rawFrame00Block1094[0]!).singletonWord
            have hs : rawFrame00Block1093.size=256 := beq_iff_eq.mp rawFrame00Block1093_size_checked
            have hh := of_decide_eq_true rawFrame00Block1094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1094[255]!).singletonWord<(rawFrame00Block1095[0]!).singletonWord
            have hs : rawFrame00Block1094.size=256 := beq_iff_eq.mp rawFrame00Block1094_size_checked
            have hh := of_decide_eq_true rawFrame00Block1095_boundary_checked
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
            change (rawFrame00Block1095[255]!).singletonWord<(rawFrame00Block1096[0]!).singletonWord
            have hs : rawFrame00Block1095.size=256 := beq_iff_eq.mp rawFrame00Block1095_size_checked
            have hh := of_decide_eq_true rawFrame00Block1096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1096[255]!).singletonWord<(rawFrame00Block1097[0]!).singletonWord
            have hs : rawFrame00Block1096.size=256 := beq_iff_eq.mp rawFrame00Block1096_size_checked
            have hh := of_decide_eq_true rawFrame00Block1097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1097[255]!).singletonWord<(rawFrame00Block1098[0]!).singletonWord
            have hs : rawFrame00Block1097.size=256 := beq_iff_eq.mp rawFrame00Block1097_size_checked
            have hh := of_decide_eq_true rawFrame00Block1098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1098[255]!).singletonWord<(rawFrame00Block1099[0]!).singletonWord
            have hs : rawFrame00Block1098.size=256 := beq_iff_eq.mp rawFrame00Block1098_size_checked
            have hh := of_decide_eq_true rawFrame00Block1099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1099[255]!).singletonWord<(rawFrame00Block1100[0]!).singletonWord
            have hs : rawFrame00Block1099.size=256 := beq_iff_eq.mp rawFrame00Block1099_size_checked
            have hh := of_decide_eq_true rawFrame00Block1100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1100[255]!).singletonWord<(rawFrame00Block1101[0]!).singletonWord
            have hs : rawFrame00Block1100.size=256 := beq_iff_eq.mp rawFrame00Block1100_size_checked
            have hh := of_decide_eq_true rawFrame00Block1101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1101[255]!).singletonWord<(rawFrame00Block1102[0]!).singletonWord
            have hs : rawFrame00Block1101.size=256 := beq_iff_eq.mp rawFrame00Block1101_size_checked
            have hh := of_decide_eq_true rawFrame00Block1102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1102[255]!).singletonWord<(rawFrame00Block1103[0]!).singletonWord
            have hs : rawFrame00Block1102.size=256 := beq_iff_eq.mp rawFrame00Block1102_size_checked
            have hh := of_decide_eq_true rawFrame00Block1103_boundary_checked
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
            change (rawFrame00Block1103[255]!).singletonWord<(rawFrame00Block1104[0]!).singletonWord
            have hs : rawFrame00Block1103.size=256 := beq_iff_eq.mp rawFrame00Block1103_size_checked
            have hh := of_decide_eq_true rawFrame00Block1104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1104[255]!).singletonWord<(rawFrame00Block1105[0]!).singletonWord
            have hs : rawFrame00Block1104.size=256 := beq_iff_eq.mp rawFrame00Block1104_size_checked
            have hh := of_decide_eq_true rawFrame00Block1105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1105[255]!).singletonWord<(rawFrame00Block1106[0]!).singletonWord
            have hs : rawFrame00Block1105.size=256 := beq_iff_eq.mp rawFrame00Block1105_size_checked
            have hh := of_decide_eq_true rawFrame00Block1106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1106[255]!).singletonWord<(rawFrame00Block1107[0]!).singletonWord
            have hs : rawFrame00Block1106.size=256 := beq_iff_eq.mp rawFrame00Block1106_size_checked
            have hh := of_decide_eq_true rawFrame00Block1107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1107[255]!).singletonWord<(rawFrame00Block1108[0]!).singletonWord
            have hs : rawFrame00Block1107.size=256 := beq_iff_eq.mp rawFrame00Block1107_size_checked
            have hh := of_decide_eq_true rawFrame00Block1108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1108[255]!).singletonWord<(rawFrame00Block1109[0]!).singletonWord
            have hs : rawFrame00Block1108.size=256 := beq_iff_eq.mp rawFrame00Block1108_size_checked
            have hh := of_decide_eq_true rawFrame00Block1109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1109[255]!).singletonWord<(rawFrame00Block1110[0]!).singletonWord
            have hs : rawFrame00Block1109.size=256 := beq_iff_eq.mp rawFrame00Block1109_size_checked
            have hh := of_decide_eq_true rawFrame00Block1110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1110[255]!).singletonWord<(rawFrame00Block1111[0]!).singletonWord
            have hs : rawFrame00Block1110.size=256 := beq_iff_eq.mp rawFrame00Block1110_size_checked
            have hh := of_decide_eq_true rawFrame00Block1111_boundary_checked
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
            change (rawFrame00Block1111[255]!).singletonWord<(rawFrame00Block1112[0]!).singletonWord
            have hs : rawFrame00Block1111.size=256 := beq_iff_eq.mp rawFrame00Block1111_size_checked
            have hh := of_decide_eq_true rawFrame00Block1112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1112[255]!).singletonWord<(rawFrame00Block1113[0]!).singletonWord
            have hs : rawFrame00Block1112.size=256 := beq_iff_eq.mp rawFrame00Block1112_size_checked
            have hh := of_decide_eq_true rawFrame00Block1113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1113[255]!).singletonWord<(rawFrame00Block1114[0]!).singletonWord
            have hs : rawFrame00Block1113.size=256 := beq_iff_eq.mp rawFrame00Block1113_size_checked
            have hh := of_decide_eq_true rawFrame00Block1114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1114[255]!).singletonWord<(rawFrame00Block1115[0]!).singletonWord
            have hs : rawFrame00Block1114.size=256 := beq_iff_eq.mp rawFrame00Block1114_size_checked
            have hh := of_decide_eq_true rawFrame00Block1115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1115[255]!).singletonWord<(rawFrame00Block1116[0]!).singletonWord
            have hs : rawFrame00Block1115.size=256 := beq_iff_eq.mp rawFrame00Block1115_size_checked
            have hh := of_decide_eq_true rawFrame00Block1116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1116[255]!).singletonWord<(rawFrame00Block1117[0]!).singletonWord
            have hs : rawFrame00Block1116.size=256 := beq_iff_eq.mp rawFrame00Block1116_size_checked
            have hh := of_decide_eq_true rawFrame00Block1117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1117[255]!).singletonWord<(rawFrame00Block1118[0]!).singletonWord
            have hs : rawFrame00Block1117.size=256 := beq_iff_eq.mp rawFrame00Block1117_size_checked
            have hh := of_decide_eq_true rawFrame00Block1118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1118[255]!).singletonWord<(rawFrame00Block1119[0]!).singletonWord
            have hs : rawFrame00Block1118.size=256 := beq_iff_eq.mp rawFrame00Block1118_size_checked
            have hh := of_decide_eq_true rawFrame00Block1119_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00034_checked
#print axioms RawPart00034_size
#print axioms RawPart00034_boundary

end TanukiP62.RawSyndromeCover.CertificateData

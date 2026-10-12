import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00035Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part035Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part034Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00035_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00035Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1120=true
              exact rawFrame00Block1120_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1121=true
              exact rawFrame00Block1121_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1122=true
              exact rawFrame00Block1122_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1123=true
              exact rawFrame00Block1123_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1124=true
              exact rawFrame00Block1124_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1125=true
              exact rawFrame00Block1125_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1126=true
              exact rawFrame00Block1126_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1127=true
              exact rawFrame00Block1127_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1128=true
              exact rawFrame00Block1128_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1129=true
              exact rawFrame00Block1129_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1130=true
              exact rawFrame00Block1130_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1131=true
              exact rawFrame00Block1131_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1132=true
              exact rawFrame00Block1132_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1133=true
              exact rawFrame00Block1133_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1134=true
              exact rawFrame00Block1134_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1135=true
              exact rawFrame00Block1135_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1136=true
              exact rawFrame00Block1136_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1137=true
              exact rawFrame00Block1137_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1138=true
              exact rawFrame00Block1138_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1139=true
              exact rawFrame00Block1139_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1140=true
              exact rawFrame00Block1140_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1141=true
              exact rawFrame00Block1141_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1142=true
              exact rawFrame00Block1142_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1143=true
              exact rawFrame00Block1143_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1144=true
              exact rawFrame00Block1144_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1145=true
              exact rawFrame00Block1145_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1146=true
              exact rawFrame00Block1146_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1147=true
              exact rawFrame00Block1147_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1148=true
              exact rawFrame00Block1148_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1149=true
              exact rawFrame00Block1149_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1150=true
              exact rawFrame00Block1150_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1151=true
              exact rawFrame00Block1151_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00035Lookup b)=true
    rw [show rawPart00035Lookup b=#[] by simp only [rawPart00035Lookup,if_neg hc]]
    rfl

theorem RawPart00035_size (b : Nat) (hb : b<32) : (rawPart00035Lookup b).size=min 256 (1562275-256*(1120+b)) := by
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
              change rawFrame00Block1120.size=min 256 (1562275-256*(1120+0))
              have he : min 256 (1562275-256*(1120+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1120_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1121.size=min 256 (1562275-256*(1120+1))
              have he : min 256 (1562275-256*(1120+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1121_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1122.size=min 256 (1562275-256*(1120+2))
              have he : min 256 (1562275-256*(1120+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1122_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1123.size=min 256 (1562275-256*(1120+3))
              have he : min 256 (1562275-256*(1120+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1123_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1124.size=min 256 (1562275-256*(1120+4))
              have he : min 256 (1562275-256*(1120+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1124_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1125.size=min 256 (1562275-256*(1120+5))
              have he : min 256 (1562275-256*(1120+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1125_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1126.size=min 256 (1562275-256*(1120+6))
              have he : min 256 (1562275-256*(1120+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1126_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1127.size=min 256 (1562275-256*(1120+7))
              have he : min 256 (1562275-256*(1120+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1127_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1128.size=min 256 (1562275-256*(1120+8))
              have he : min 256 (1562275-256*(1120+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1128_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1129.size=min 256 (1562275-256*(1120+9))
              have he : min 256 (1562275-256*(1120+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1129_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1130.size=min 256 (1562275-256*(1120+10))
              have he : min 256 (1562275-256*(1120+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1130_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1131.size=min 256 (1562275-256*(1120+11))
              have he : min 256 (1562275-256*(1120+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1131_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1132.size=min 256 (1562275-256*(1120+12))
              have he : min 256 (1562275-256*(1120+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1132_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1133.size=min 256 (1562275-256*(1120+13))
              have he : min 256 (1562275-256*(1120+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1133_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1134.size=min 256 (1562275-256*(1120+14))
              have he : min 256 (1562275-256*(1120+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1134_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1135.size=min 256 (1562275-256*(1120+15))
              have he : min 256 (1562275-256*(1120+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1135_size_checked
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
              change rawFrame00Block1136.size=min 256 (1562275-256*(1120+16))
              have he : min 256 (1562275-256*(1120+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1136_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1137.size=min 256 (1562275-256*(1120+17))
              have he : min 256 (1562275-256*(1120+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1137_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1138.size=min 256 (1562275-256*(1120+18))
              have he : min 256 (1562275-256*(1120+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1138_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1139.size=min 256 (1562275-256*(1120+19))
              have he : min 256 (1562275-256*(1120+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1139_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1140.size=min 256 (1562275-256*(1120+20))
              have he : min 256 (1562275-256*(1120+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1140_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1141.size=min 256 (1562275-256*(1120+21))
              have he : min 256 (1562275-256*(1120+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1141_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1142.size=min 256 (1562275-256*(1120+22))
              have he : min 256 (1562275-256*(1120+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1142_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1143.size=min 256 (1562275-256*(1120+23))
              have he : min 256 (1562275-256*(1120+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1143_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1144.size=min 256 (1562275-256*(1120+24))
              have he : min 256 (1562275-256*(1120+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1144_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1145.size=min 256 (1562275-256*(1120+25))
              have he : min 256 (1562275-256*(1120+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1145_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1146.size=min 256 (1562275-256*(1120+26))
              have he : min 256 (1562275-256*(1120+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1146_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1147.size=min 256 (1562275-256*(1120+27))
              have he : min 256 (1562275-256*(1120+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1147_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1148.size=min 256 (1562275-256*(1120+28))
              have he : min 256 (1562275-256*(1120+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1148_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1149.size=min 256 (1562275-256*(1120+29))
              have he : min 256 (1562275-256*(1120+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1149_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1150.size=min 256 (1562275-256*(1120+30))
              have he : min 256 (1562275-256*(1120+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1150_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1151.size=min 256 (1562275-256*(1120+31))
              have he : min 256 (1562275-256*(1120+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1151_size_checked
  ·
    have he : 1562275≤256*(1120+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00035Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00035_boundary (b : Nat) (hb : b<32) (hpos : 0<1120+b) (hactive : 256*(1120+b)<1562275) :
    ((if b=0 then rawPart00035Previous else rawPart00035Lookup (b-1))[255]!).singletonWord <
      ((rawPart00035Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1119[255]!).singletonWord<(rawFrame00Block1120[0]!).singletonWord
            have hs : rawFrame00Block1119.size=256 := beq_iff_eq.mp rawFrame00Block1119_size_checked
            have hh := of_decide_eq_true rawFrame00Block1120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1120[255]!).singletonWord<(rawFrame00Block1121[0]!).singletonWord
            have hs : rawFrame00Block1120.size=256 := beq_iff_eq.mp rawFrame00Block1120_size_checked
            have hh := of_decide_eq_true rawFrame00Block1121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1121[255]!).singletonWord<(rawFrame00Block1122[0]!).singletonWord
            have hs : rawFrame00Block1121.size=256 := beq_iff_eq.mp rawFrame00Block1121_size_checked
            have hh := of_decide_eq_true rawFrame00Block1122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1122[255]!).singletonWord<(rawFrame00Block1123[0]!).singletonWord
            have hs : rawFrame00Block1122.size=256 := beq_iff_eq.mp rawFrame00Block1122_size_checked
            have hh := of_decide_eq_true rawFrame00Block1123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1123[255]!).singletonWord<(rawFrame00Block1124[0]!).singletonWord
            have hs : rawFrame00Block1123.size=256 := beq_iff_eq.mp rawFrame00Block1123_size_checked
            have hh := of_decide_eq_true rawFrame00Block1124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1124[255]!).singletonWord<(rawFrame00Block1125[0]!).singletonWord
            have hs : rawFrame00Block1124.size=256 := beq_iff_eq.mp rawFrame00Block1124_size_checked
            have hh := of_decide_eq_true rawFrame00Block1125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1125[255]!).singletonWord<(rawFrame00Block1126[0]!).singletonWord
            have hs : rawFrame00Block1125.size=256 := beq_iff_eq.mp rawFrame00Block1125_size_checked
            have hh := of_decide_eq_true rawFrame00Block1126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1126[255]!).singletonWord<(rawFrame00Block1127[0]!).singletonWord
            have hs : rawFrame00Block1126.size=256 := beq_iff_eq.mp rawFrame00Block1126_size_checked
            have hh := of_decide_eq_true rawFrame00Block1127_boundary_checked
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
            change (rawFrame00Block1127[255]!).singletonWord<(rawFrame00Block1128[0]!).singletonWord
            have hs : rawFrame00Block1127.size=256 := beq_iff_eq.mp rawFrame00Block1127_size_checked
            have hh := of_decide_eq_true rawFrame00Block1128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1128[255]!).singletonWord<(rawFrame00Block1129[0]!).singletonWord
            have hs : rawFrame00Block1128.size=256 := beq_iff_eq.mp rawFrame00Block1128_size_checked
            have hh := of_decide_eq_true rawFrame00Block1129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1129[255]!).singletonWord<(rawFrame00Block1130[0]!).singletonWord
            have hs : rawFrame00Block1129.size=256 := beq_iff_eq.mp rawFrame00Block1129_size_checked
            have hh := of_decide_eq_true rawFrame00Block1130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1130[255]!).singletonWord<(rawFrame00Block1131[0]!).singletonWord
            have hs : rawFrame00Block1130.size=256 := beq_iff_eq.mp rawFrame00Block1130_size_checked
            have hh := of_decide_eq_true rawFrame00Block1131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1131[255]!).singletonWord<(rawFrame00Block1132[0]!).singletonWord
            have hs : rawFrame00Block1131.size=256 := beq_iff_eq.mp rawFrame00Block1131_size_checked
            have hh := of_decide_eq_true rawFrame00Block1132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1132[255]!).singletonWord<(rawFrame00Block1133[0]!).singletonWord
            have hs : rawFrame00Block1132.size=256 := beq_iff_eq.mp rawFrame00Block1132_size_checked
            have hh := of_decide_eq_true rawFrame00Block1133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1133[255]!).singletonWord<(rawFrame00Block1134[0]!).singletonWord
            have hs : rawFrame00Block1133.size=256 := beq_iff_eq.mp rawFrame00Block1133_size_checked
            have hh := of_decide_eq_true rawFrame00Block1134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1134[255]!).singletonWord<(rawFrame00Block1135[0]!).singletonWord
            have hs : rawFrame00Block1134.size=256 := beq_iff_eq.mp rawFrame00Block1134_size_checked
            have hh := of_decide_eq_true rawFrame00Block1135_boundary_checked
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
            change (rawFrame00Block1135[255]!).singletonWord<(rawFrame00Block1136[0]!).singletonWord
            have hs : rawFrame00Block1135.size=256 := beq_iff_eq.mp rawFrame00Block1135_size_checked
            have hh := of_decide_eq_true rawFrame00Block1136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1136[255]!).singletonWord<(rawFrame00Block1137[0]!).singletonWord
            have hs : rawFrame00Block1136.size=256 := beq_iff_eq.mp rawFrame00Block1136_size_checked
            have hh := of_decide_eq_true rawFrame00Block1137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1137[255]!).singletonWord<(rawFrame00Block1138[0]!).singletonWord
            have hs : rawFrame00Block1137.size=256 := beq_iff_eq.mp rawFrame00Block1137_size_checked
            have hh := of_decide_eq_true rawFrame00Block1138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1138[255]!).singletonWord<(rawFrame00Block1139[0]!).singletonWord
            have hs : rawFrame00Block1138.size=256 := beq_iff_eq.mp rawFrame00Block1138_size_checked
            have hh := of_decide_eq_true rawFrame00Block1139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1139[255]!).singletonWord<(rawFrame00Block1140[0]!).singletonWord
            have hs : rawFrame00Block1139.size=256 := beq_iff_eq.mp rawFrame00Block1139_size_checked
            have hh := of_decide_eq_true rawFrame00Block1140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1140[255]!).singletonWord<(rawFrame00Block1141[0]!).singletonWord
            have hs : rawFrame00Block1140.size=256 := beq_iff_eq.mp rawFrame00Block1140_size_checked
            have hh := of_decide_eq_true rawFrame00Block1141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1141[255]!).singletonWord<(rawFrame00Block1142[0]!).singletonWord
            have hs : rawFrame00Block1141.size=256 := beq_iff_eq.mp rawFrame00Block1141_size_checked
            have hh := of_decide_eq_true rawFrame00Block1142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1142[255]!).singletonWord<(rawFrame00Block1143[0]!).singletonWord
            have hs : rawFrame00Block1142.size=256 := beq_iff_eq.mp rawFrame00Block1142_size_checked
            have hh := of_decide_eq_true rawFrame00Block1143_boundary_checked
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
            change (rawFrame00Block1143[255]!).singletonWord<(rawFrame00Block1144[0]!).singletonWord
            have hs : rawFrame00Block1143.size=256 := beq_iff_eq.mp rawFrame00Block1143_size_checked
            have hh := of_decide_eq_true rawFrame00Block1144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1144[255]!).singletonWord<(rawFrame00Block1145[0]!).singletonWord
            have hs : rawFrame00Block1144.size=256 := beq_iff_eq.mp rawFrame00Block1144_size_checked
            have hh := of_decide_eq_true rawFrame00Block1145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1145[255]!).singletonWord<(rawFrame00Block1146[0]!).singletonWord
            have hs : rawFrame00Block1145.size=256 := beq_iff_eq.mp rawFrame00Block1145_size_checked
            have hh := of_decide_eq_true rawFrame00Block1146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1146[255]!).singletonWord<(rawFrame00Block1147[0]!).singletonWord
            have hs : rawFrame00Block1146.size=256 := beq_iff_eq.mp rawFrame00Block1146_size_checked
            have hh := of_decide_eq_true rawFrame00Block1147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1147[255]!).singletonWord<(rawFrame00Block1148[0]!).singletonWord
            have hs : rawFrame00Block1147.size=256 := beq_iff_eq.mp rawFrame00Block1147_size_checked
            have hh := of_decide_eq_true rawFrame00Block1148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1148[255]!).singletonWord<(rawFrame00Block1149[0]!).singletonWord
            have hs : rawFrame00Block1148.size=256 := beq_iff_eq.mp rawFrame00Block1148_size_checked
            have hh := of_decide_eq_true rawFrame00Block1149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1149[255]!).singletonWord<(rawFrame00Block1150[0]!).singletonWord
            have hs : rawFrame00Block1149.size=256 := beq_iff_eq.mp rawFrame00Block1149_size_checked
            have hh := of_decide_eq_true rawFrame00Block1150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1150[255]!).singletonWord<(rawFrame00Block1151[0]!).singletonWord
            have hs : rawFrame00Block1150.size=256 := beq_iff_eq.mp rawFrame00Block1150_size_checked
            have hh := of_decide_eq_true rawFrame00Block1151_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00035_checked
#print axioms RawPart00035_size
#print axioms RawPart00035_boundary

end TanukiP62.RawSyndromeCover.CertificateData

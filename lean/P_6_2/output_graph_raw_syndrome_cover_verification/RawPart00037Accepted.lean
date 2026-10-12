import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00037Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part037Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part036Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00037_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00037Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1184=true
              exact rawFrame00Block1184_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1185=true
              exact rawFrame00Block1185_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1186=true
              exact rawFrame00Block1186_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1187=true
              exact rawFrame00Block1187_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1188=true
              exact rawFrame00Block1188_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1189=true
              exact rawFrame00Block1189_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1190=true
              exact rawFrame00Block1190_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1191=true
              exact rawFrame00Block1191_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1192=true
              exact rawFrame00Block1192_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1193=true
              exact rawFrame00Block1193_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1194=true
              exact rawFrame00Block1194_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1195=true
              exact rawFrame00Block1195_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1196=true
              exact rawFrame00Block1196_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1197=true
              exact rawFrame00Block1197_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1198=true
              exact rawFrame00Block1198_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1199=true
              exact rawFrame00Block1199_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1200=true
              exact rawFrame00Block1200_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1201=true
              exact rawFrame00Block1201_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1202=true
              exact rawFrame00Block1202_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1203=true
              exact rawFrame00Block1203_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1204=true
              exact rawFrame00Block1204_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1205=true
              exact rawFrame00Block1205_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1206=true
              exact rawFrame00Block1206_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1207=true
              exact rawFrame00Block1207_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1208=true
              exact rawFrame00Block1208_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1209=true
              exact rawFrame00Block1209_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1210=true
              exact rawFrame00Block1210_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1211=true
              exact rawFrame00Block1211_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1212=true
              exact rawFrame00Block1212_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1213=true
              exact rawFrame00Block1213_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1214=true
              exact rawFrame00Block1214_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1215=true
              exact rawFrame00Block1215_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00037Lookup b)=true
    rw [show rawPart00037Lookup b=#[] by simp only [rawPart00037Lookup,if_neg hc]]
    rfl

theorem RawPart00037_size (b : Nat) (hb : b<32) : (rawPart00037Lookup b).size=min 256 (1562275-256*(1184+b)) := by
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
              change rawFrame00Block1184.size=min 256 (1562275-256*(1184+0))
              have he : min 256 (1562275-256*(1184+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1184_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1185.size=min 256 (1562275-256*(1184+1))
              have he : min 256 (1562275-256*(1184+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1185_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1186.size=min 256 (1562275-256*(1184+2))
              have he : min 256 (1562275-256*(1184+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1186_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1187.size=min 256 (1562275-256*(1184+3))
              have he : min 256 (1562275-256*(1184+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1187_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1188.size=min 256 (1562275-256*(1184+4))
              have he : min 256 (1562275-256*(1184+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1188_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1189.size=min 256 (1562275-256*(1184+5))
              have he : min 256 (1562275-256*(1184+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1189_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1190.size=min 256 (1562275-256*(1184+6))
              have he : min 256 (1562275-256*(1184+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1190_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1191.size=min 256 (1562275-256*(1184+7))
              have he : min 256 (1562275-256*(1184+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1191_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1192.size=min 256 (1562275-256*(1184+8))
              have he : min 256 (1562275-256*(1184+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1192_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1193.size=min 256 (1562275-256*(1184+9))
              have he : min 256 (1562275-256*(1184+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1193_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1194.size=min 256 (1562275-256*(1184+10))
              have he : min 256 (1562275-256*(1184+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1194_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1195.size=min 256 (1562275-256*(1184+11))
              have he : min 256 (1562275-256*(1184+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1195_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1196.size=min 256 (1562275-256*(1184+12))
              have he : min 256 (1562275-256*(1184+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1196_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1197.size=min 256 (1562275-256*(1184+13))
              have he : min 256 (1562275-256*(1184+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1197_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1198.size=min 256 (1562275-256*(1184+14))
              have he : min 256 (1562275-256*(1184+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1198_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1199.size=min 256 (1562275-256*(1184+15))
              have he : min 256 (1562275-256*(1184+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1199_size_checked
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
              change rawFrame00Block1200.size=min 256 (1562275-256*(1184+16))
              have he : min 256 (1562275-256*(1184+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1200_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1201.size=min 256 (1562275-256*(1184+17))
              have he : min 256 (1562275-256*(1184+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1201_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1202.size=min 256 (1562275-256*(1184+18))
              have he : min 256 (1562275-256*(1184+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1202_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1203.size=min 256 (1562275-256*(1184+19))
              have he : min 256 (1562275-256*(1184+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1203_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1204.size=min 256 (1562275-256*(1184+20))
              have he : min 256 (1562275-256*(1184+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1204_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1205.size=min 256 (1562275-256*(1184+21))
              have he : min 256 (1562275-256*(1184+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1205_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1206.size=min 256 (1562275-256*(1184+22))
              have he : min 256 (1562275-256*(1184+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1206_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1207.size=min 256 (1562275-256*(1184+23))
              have he : min 256 (1562275-256*(1184+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1207_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1208.size=min 256 (1562275-256*(1184+24))
              have he : min 256 (1562275-256*(1184+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1208_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1209.size=min 256 (1562275-256*(1184+25))
              have he : min 256 (1562275-256*(1184+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1209_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1210.size=min 256 (1562275-256*(1184+26))
              have he : min 256 (1562275-256*(1184+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1210_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1211.size=min 256 (1562275-256*(1184+27))
              have he : min 256 (1562275-256*(1184+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1211_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1212.size=min 256 (1562275-256*(1184+28))
              have he : min 256 (1562275-256*(1184+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1212_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1213.size=min 256 (1562275-256*(1184+29))
              have he : min 256 (1562275-256*(1184+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1213_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1214.size=min 256 (1562275-256*(1184+30))
              have he : min 256 (1562275-256*(1184+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1214_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1215.size=min 256 (1562275-256*(1184+31))
              have he : min 256 (1562275-256*(1184+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1215_size_checked
  ·
    have he : 1562275≤256*(1184+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00037Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00037_boundary (b : Nat) (hb : b<32) (hpos : 0<1184+b) (hactive : 256*(1184+b)<1562275) :
    ((if b=0 then rawPart00037Previous else rawPart00037Lookup (b-1))[255]!).singletonWord <
      ((rawPart00037Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1183[255]!).singletonWord<(rawFrame00Block1184[0]!).singletonWord
            have hs : rawFrame00Block1183.size=256 := beq_iff_eq.mp rawFrame00Block1183_size_checked
            have hh := of_decide_eq_true rawFrame00Block1184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1184[255]!).singletonWord<(rawFrame00Block1185[0]!).singletonWord
            have hs : rawFrame00Block1184.size=256 := beq_iff_eq.mp rawFrame00Block1184_size_checked
            have hh := of_decide_eq_true rawFrame00Block1185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1185[255]!).singletonWord<(rawFrame00Block1186[0]!).singletonWord
            have hs : rawFrame00Block1185.size=256 := beq_iff_eq.mp rawFrame00Block1185_size_checked
            have hh := of_decide_eq_true rawFrame00Block1186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1186[255]!).singletonWord<(rawFrame00Block1187[0]!).singletonWord
            have hs : rawFrame00Block1186.size=256 := beq_iff_eq.mp rawFrame00Block1186_size_checked
            have hh := of_decide_eq_true rawFrame00Block1187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1187[255]!).singletonWord<(rawFrame00Block1188[0]!).singletonWord
            have hs : rawFrame00Block1187.size=256 := beq_iff_eq.mp rawFrame00Block1187_size_checked
            have hh := of_decide_eq_true rawFrame00Block1188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1188[255]!).singletonWord<(rawFrame00Block1189[0]!).singletonWord
            have hs : rawFrame00Block1188.size=256 := beq_iff_eq.mp rawFrame00Block1188_size_checked
            have hh := of_decide_eq_true rawFrame00Block1189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1189[255]!).singletonWord<(rawFrame00Block1190[0]!).singletonWord
            have hs : rawFrame00Block1189.size=256 := beq_iff_eq.mp rawFrame00Block1189_size_checked
            have hh := of_decide_eq_true rawFrame00Block1190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1190[255]!).singletonWord<(rawFrame00Block1191[0]!).singletonWord
            have hs : rawFrame00Block1190.size=256 := beq_iff_eq.mp rawFrame00Block1190_size_checked
            have hh := of_decide_eq_true rawFrame00Block1191_boundary_checked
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
            change (rawFrame00Block1191[255]!).singletonWord<(rawFrame00Block1192[0]!).singletonWord
            have hs : rawFrame00Block1191.size=256 := beq_iff_eq.mp rawFrame00Block1191_size_checked
            have hh := of_decide_eq_true rawFrame00Block1192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1192[255]!).singletonWord<(rawFrame00Block1193[0]!).singletonWord
            have hs : rawFrame00Block1192.size=256 := beq_iff_eq.mp rawFrame00Block1192_size_checked
            have hh := of_decide_eq_true rawFrame00Block1193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1193[255]!).singletonWord<(rawFrame00Block1194[0]!).singletonWord
            have hs : rawFrame00Block1193.size=256 := beq_iff_eq.mp rawFrame00Block1193_size_checked
            have hh := of_decide_eq_true rawFrame00Block1194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1194[255]!).singletonWord<(rawFrame00Block1195[0]!).singletonWord
            have hs : rawFrame00Block1194.size=256 := beq_iff_eq.mp rawFrame00Block1194_size_checked
            have hh := of_decide_eq_true rawFrame00Block1195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1195[255]!).singletonWord<(rawFrame00Block1196[0]!).singletonWord
            have hs : rawFrame00Block1195.size=256 := beq_iff_eq.mp rawFrame00Block1195_size_checked
            have hh := of_decide_eq_true rawFrame00Block1196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1196[255]!).singletonWord<(rawFrame00Block1197[0]!).singletonWord
            have hs : rawFrame00Block1196.size=256 := beq_iff_eq.mp rawFrame00Block1196_size_checked
            have hh := of_decide_eq_true rawFrame00Block1197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1197[255]!).singletonWord<(rawFrame00Block1198[0]!).singletonWord
            have hs : rawFrame00Block1197.size=256 := beq_iff_eq.mp rawFrame00Block1197_size_checked
            have hh := of_decide_eq_true rawFrame00Block1198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1198[255]!).singletonWord<(rawFrame00Block1199[0]!).singletonWord
            have hs : rawFrame00Block1198.size=256 := beq_iff_eq.mp rawFrame00Block1198_size_checked
            have hh := of_decide_eq_true rawFrame00Block1199_boundary_checked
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
            change (rawFrame00Block1199[255]!).singletonWord<(rawFrame00Block1200[0]!).singletonWord
            have hs : rawFrame00Block1199.size=256 := beq_iff_eq.mp rawFrame00Block1199_size_checked
            have hh := of_decide_eq_true rawFrame00Block1200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1200[255]!).singletonWord<(rawFrame00Block1201[0]!).singletonWord
            have hs : rawFrame00Block1200.size=256 := beq_iff_eq.mp rawFrame00Block1200_size_checked
            have hh := of_decide_eq_true rawFrame00Block1201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1201[255]!).singletonWord<(rawFrame00Block1202[0]!).singletonWord
            have hs : rawFrame00Block1201.size=256 := beq_iff_eq.mp rawFrame00Block1201_size_checked
            have hh := of_decide_eq_true rawFrame00Block1202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1202[255]!).singletonWord<(rawFrame00Block1203[0]!).singletonWord
            have hs : rawFrame00Block1202.size=256 := beq_iff_eq.mp rawFrame00Block1202_size_checked
            have hh := of_decide_eq_true rawFrame00Block1203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1203[255]!).singletonWord<(rawFrame00Block1204[0]!).singletonWord
            have hs : rawFrame00Block1203.size=256 := beq_iff_eq.mp rawFrame00Block1203_size_checked
            have hh := of_decide_eq_true rawFrame00Block1204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1204[255]!).singletonWord<(rawFrame00Block1205[0]!).singletonWord
            have hs : rawFrame00Block1204.size=256 := beq_iff_eq.mp rawFrame00Block1204_size_checked
            have hh := of_decide_eq_true rawFrame00Block1205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1205[255]!).singletonWord<(rawFrame00Block1206[0]!).singletonWord
            have hs : rawFrame00Block1205.size=256 := beq_iff_eq.mp rawFrame00Block1205_size_checked
            have hh := of_decide_eq_true rawFrame00Block1206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1206[255]!).singletonWord<(rawFrame00Block1207[0]!).singletonWord
            have hs : rawFrame00Block1206.size=256 := beq_iff_eq.mp rawFrame00Block1206_size_checked
            have hh := of_decide_eq_true rawFrame00Block1207_boundary_checked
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
            change (rawFrame00Block1207[255]!).singletonWord<(rawFrame00Block1208[0]!).singletonWord
            have hs : rawFrame00Block1207.size=256 := beq_iff_eq.mp rawFrame00Block1207_size_checked
            have hh := of_decide_eq_true rawFrame00Block1208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1208[255]!).singletonWord<(rawFrame00Block1209[0]!).singletonWord
            have hs : rawFrame00Block1208.size=256 := beq_iff_eq.mp rawFrame00Block1208_size_checked
            have hh := of_decide_eq_true rawFrame00Block1209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1209[255]!).singletonWord<(rawFrame00Block1210[0]!).singletonWord
            have hs : rawFrame00Block1209.size=256 := beq_iff_eq.mp rawFrame00Block1209_size_checked
            have hh := of_decide_eq_true rawFrame00Block1210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1210[255]!).singletonWord<(rawFrame00Block1211[0]!).singletonWord
            have hs : rawFrame00Block1210.size=256 := beq_iff_eq.mp rawFrame00Block1210_size_checked
            have hh := of_decide_eq_true rawFrame00Block1211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1211[255]!).singletonWord<(rawFrame00Block1212[0]!).singletonWord
            have hs : rawFrame00Block1211.size=256 := beq_iff_eq.mp rawFrame00Block1211_size_checked
            have hh := of_decide_eq_true rawFrame00Block1212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1212[255]!).singletonWord<(rawFrame00Block1213[0]!).singletonWord
            have hs : rawFrame00Block1212.size=256 := beq_iff_eq.mp rawFrame00Block1212_size_checked
            have hh := of_decide_eq_true rawFrame00Block1213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1213[255]!).singletonWord<(rawFrame00Block1214[0]!).singletonWord
            have hs : rawFrame00Block1213.size=256 := beq_iff_eq.mp rawFrame00Block1213_size_checked
            have hh := of_decide_eq_true rawFrame00Block1214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1214[255]!).singletonWord<(rawFrame00Block1215[0]!).singletonWord
            have hs : rawFrame00Block1214.size=256 := beq_iff_eq.mp rawFrame00Block1214_size_checked
            have hh := of_decide_eq_true rawFrame00Block1215_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00037_checked
#print axioms RawPart00037_size
#print axioms RawPart00037_boundary

end TanukiP62.RawSyndromeCover.CertificateData

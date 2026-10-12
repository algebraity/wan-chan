import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00039Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part039Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part038Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00039_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00039Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1248=true
              exact rawFrame00Block1248_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1249=true
              exact rawFrame00Block1249_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1250=true
              exact rawFrame00Block1250_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1251=true
              exact rawFrame00Block1251_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1252=true
              exact rawFrame00Block1252_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1253=true
              exact rawFrame00Block1253_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1254=true
              exact rawFrame00Block1254_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1255=true
              exact rawFrame00Block1255_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1256=true
              exact rawFrame00Block1256_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1257=true
              exact rawFrame00Block1257_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1258=true
              exact rawFrame00Block1258_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1259=true
              exact rawFrame00Block1259_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1260=true
              exact rawFrame00Block1260_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1261=true
              exact rawFrame00Block1261_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1262=true
              exact rawFrame00Block1262_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1263=true
              exact rawFrame00Block1263_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1264=true
              exact rawFrame00Block1264_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1265=true
              exact rawFrame00Block1265_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1266=true
              exact rawFrame00Block1266_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1267=true
              exact rawFrame00Block1267_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1268=true
              exact rawFrame00Block1268_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1269=true
              exact rawFrame00Block1269_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1270=true
              exact rawFrame00Block1270_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1271=true
              exact rawFrame00Block1271_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1272=true
              exact rawFrame00Block1272_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1273=true
              exact rawFrame00Block1273_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1274=true
              exact rawFrame00Block1274_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1275=true
              exact rawFrame00Block1275_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1276=true
              exact rawFrame00Block1276_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1277=true
              exact rawFrame00Block1277_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1278=true
              exact rawFrame00Block1278_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1279=true
              exact rawFrame00Block1279_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00039Lookup b)=true
    rw [show rawPart00039Lookup b=#[] by simp only [rawPart00039Lookup,if_neg hc]]
    rfl

theorem RawPart00039_size (b : Nat) (hb : b<32) : (rawPart00039Lookup b).size=min 256 (1562275-256*(1248+b)) := by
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
              change rawFrame00Block1248.size=min 256 (1562275-256*(1248+0))
              have he : min 256 (1562275-256*(1248+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1248_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1249.size=min 256 (1562275-256*(1248+1))
              have he : min 256 (1562275-256*(1248+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1249_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1250.size=min 256 (1562275-256*(1248+2))
              have he : min 256 (1562275-256*(1248+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1250_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1251.size=min 256 (1562275-256*(1248+3))
              have he : min 256 (1562275-256*(1248+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1251_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1252.size=min 256 (1562275-256*(1248+4))
              have he : min 256 (1562275-256*(1248+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1252_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1253.size=min 256 (1562275-256*(1248+5))
              have he : min 256 (1562275-256*(1248+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1253_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1254.size=min 256 (1562275-256*(1248+6))
              have he : min 256 (1562275-256*(1248+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1254_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1255.size=min 256 (1562275-256*(1248+7))
              have he : min 256 (1562275-256*(1248+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1255_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1256.size=min 256 (1562275-256*(1248+8))
              have he : min 256 (1562275-256*(1248+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1256_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1257.size=min 256 (1562275-256*(1248+9))
              have he : min 256 (1562275-256*(1248+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1257_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1258.size=min 256 (1562275-256*(1248+10))
              have he : min 256 (1562275-256*(1248+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1258_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1259.size=min 256 (1562275-256*(1248+11))
              have he : min 256 (1562275-256*(1248+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1259_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1260.size=min 256 (1562275-256*(1248+12))
              have he : min 256 (1562275-256*(1248+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1260_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1261.size=min 256 (1562275-256*(1248+13))
              have he : min 256 (1562275-256*(1248+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1261_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1262.size=min 256 (1562275-256*(1248+14))
              have he : min 256 (1562275-256*(1248+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1262_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1263.size=min 256 (1562275-256*(1248+15))
              have he : min 256 (1562275-256*(1248+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1263_size_checked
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
              change rawFrame00Block1264.size=min 256 (1562275-256*(1248+16))
              have he : min 256 (1562275-256*(1248+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1264_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1265.size=min 256 (1562275-256*(1248+17))
              have he : min 256 (1562275-256*(1248+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1265_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1266.size=min 256 (1562275-256*(1248+18))
              have he : min 256 (1562275-256*(1248+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1266_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1267.size=min 256 (1562275-256*(1248+19))
              have he : min 256 (1562275-256*(1248+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1267_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1268.size=min 256 (1562275-256*(1248+20))
              have he : min 256 (1562275-256*(1248+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1268_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1269.size=min 256 (1562275-256*(1248+21))
              have he : min 256 (1562275-256*(1248+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1269_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1270.size=min 256 (1562275-256*(1248+22))
              have he : min 256 (1562275-256*(1248+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1270_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1271.size=min 256 (1562275-256*(1248+23))
              have he : min 256 (1562275-256*(1248+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1271_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1272.size=min 256 (1562275-256*(1248+24))
              have he : min 256 (1562275-256*(1248+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1272_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1273.size=min 256 (1562275-256*(1248+25))
              have he : min 256 (1562275-256*(1248+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1273_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1274.size=min 256 (1562275-256*(1248+26))
              have he : min 256 (1562275-256*(1248+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1274_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1275.size=min 256 (1562275-256*(1248+27))
              have he : min 256 (1562275-256*(1248+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1275_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1276.size=min 256 (1562275-256*(1248+28))
              have he : min 256 (1562275-256*(1248+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1276_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1277.size=min 256 (1562275-256*(1248+29))
              have he : min 256 (1562275-256*(1248+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1277_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1278.size=min 256 (1562275-256*(1248+30))
              have he : min 256 (1562275-256*(1248+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1278_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1279.size=min 256 (1562275-256*(1248+31))
              have he : min 256 (1562275-256*(1248+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1279_size_checked
  ·
    have he : 1562275≤256*(1248+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00039Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00039_boundary (b : Nat) (hb : b<32) (hpos : 0<1248+b) (hactive : 256*(1248+b)<1562275) :
    ((if b=0 then rawPart00039Previous else rawPart00039Lookup (b-1))[255]!).singletonWord <
      ((rawPart00039Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1247[255]!).singletonWord<(rawFrame00Block1248[0]!).singletonWord
            have hs : rawFrame00Block1247.size=256 := beq_iff_eq.mp rawFrame00Block1247_size_checked
            have hh := of_decide_eq_true rawFrame00Block1248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1248[255]!).singletonWord<(rawFrame00Block1249[0]!).singletonWord
            have hs : rawFrame00Block1248.size=256 := beq_iff_eq.mp rawFrame00Block1248_size_checked
            have hh := of_decide_eq_true rawFrame00Block1249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1249[255]!).singletonWord<(rawFrame00Block1250[0]!).singletonWord
            have hs : rawFrame00Block1249.size=256 := beq_iff_eq.mp rawFrame00Block1249_size_checked
            have hh := of_decide_eq_true rawFrame00Block1250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1250[255]!).singletonWord<(rawFrame00Block1251[0]!).singletonWord
            have hs : rawFrame00Block1250.size=256 := beq_iff_eq.mp rawFrame00Block1250_size_checked
            have hh := of_decide_eq_true rawFrame00Block1251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1251[255]!).singletonWord<(rawFrame00Block1252[0]!).singletonWord
            have hs : rawFrame00Block1251.size=256 := beq_iff_eq.mp rawFrame00Block1251_size_checked
            have hh := of_decide_eq_true rawFrame00Block1252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1252[255]!).singletonWord<(rawFrame00Block1253[0]!).singletonWord
            have hs : rawFrame00Block1252.size=256 := beq_iff_eq.mp rawFrame00Block1252_size_checked
            have hh := of_decide_eq_true rawFrame00Block1253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1253[255]!).singletonWord<(rawFrame00Block1254[0]!).singletonWord
            have hs : rawFrame00Block1253.size=256 := beq_iff_eq.mp rawFrame00Block1253_size_checked
            have hh := of_decide_eq_true rawFrame00Block1254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1254[255]!).singletonWord<(rawFrame00Block1255[0]!).singletonWord
            have hs : rawFrame00Block1254.size=256 := beq_iff_eq.mp rawFrame00Block1254_size_checked
            have hh := of_decide_eq_true rawFrame00Block1255_boundary_checked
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
            change (rawFrame00Block1255[255]!).singletonWord<(rawFrame00Block1256[0]!).singletonWord
            have hs : rawFrame00Block1255.size=256 := beq_iff_eq.mp rawFrame00Block1255_size_checked
            have hh := of_decide_eq_true rawFrame00Block1256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1256[255]!).singletonWord<(rawFrame00Block1257[0]!).singletonWord
            have hs : rawFrame00Block1256.size=256 := beq_iff_eq.mp rawFrame00Block1256_size_checked
            have hh := of_decide_eq_true rawFrame00Block1257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1257[255]!).singletonWord<(rawFrame00Block1258[0]!).singletonWord
            have hs : rawFrame00Block1257.size=256 := beq_iff_eq.mp rawFrame00Block1257_size_checked
            have hh := of_decide_eq_true rawFrame00Block1258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1258[255]!).singletonWord<(rawFrame00Block1259[0]!).singletonWord
            have hs : rawFrame00Block1258.size=256 := beq_iff_eq.mp rawFrame00Block1258_size_checked
            have hh := of_decide_eq_true rawFrame00Block1259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1259[255]!).singletonWord<(rawFrame00Block1260[0]!).singletonWord
            have hs : rawFrame00Block1259.size=256 := beq_iff_eq.mp rawFrame00Block1259_size_checked
            have hh := of_decide_eq_true rawFrame00Block1260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1260[255]!).singletonWord<(rawFrame00Block1261[0]!).singletonWord
            have hs : rawFrame00Block1260.size=256 := beq_iff_eq.mp rawFrame00Block1260_size_checked
            have hh := of_decide_eq_true rawFrame00Block1261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1261[255]!).singletonWord<(rawFrame00Block1262[0]!).singletonWord
            have hs : rawFrame00Block1261.size=256 := beq_iff_eq.mp rawFrame00Block1261_size_checked
            have hh := of_decide_eq_true rawFrame00Block1262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1262[255]!).singletonWord<(rawFrame00Block1263[0]!).singletonWord
            have hs : rawFrame00Block1262.size=256 := beq_iff_eq.mp rawFrame00Block1262_size_checked
            have hh := of_decide_eq_true rawFrame00Block1263_boundary_checked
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
            change (rawFrame00Block1263[255]!).singletonWord<(rawFrame00Block1264[0]!).singletonWord
            have hs : rawFrame00Block1263.size=256 := beq_iff_eq.mp rawFrame00Block1263_size_checked
            have hh := of_decide_eq_true rawFrame00Block1264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1264[255]!).singletonWord<(rawFrame00Block1265[0]!).singletonWord
            have hs : rawFrame00Block1264.size=256 := beq_iff_eq.mp rawFrame00Block1264_size_checked
            have hh := of_decide_eq_true rawFrame00Block1265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1265[255]!).singletonWord<(rawFrame00Block1266[0]!).singletonWord
            have hs : rawFrame00Block1265.size=256 := beq_iff_eq.mp rawFrame00Block1265_size_checked
            have hh := of_decide_eq_true rawFrame00Block1266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1266[255]!).singletonWord<(rawFrame00Block1267[0]!).singletonWord
            have hs : rawFrame00Block1266.size=256 := beq_iff_eq.mp rawFrame00Block1266_size_checked
            have hh := of_decide_eq_true rawFrame00Block1267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1267[255]!).singletonWord<(rawFrame00Block1268[0]!).singletonWord
            have hs : rawFrame00Block1267.size=256 := beq_iff_eq.mp rawFrame00Block1267_size_checked
            have hh := of_decide_eq_true rawFrame00Block1268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1268[255]!).singletonWord<(rawFrame00Block1269[0]!).singletonWord
            have hs : rawFrame00Block1268.size=256 := beq_iff_eq.mp rawFrame00Block1268_size_checked
            have hh := of_decide_eq_true rawFrame00Block1269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1269[255]!).singletonWord<(rawFrame00Block1270[0]!).singletonWord
            have hs : rawFrame00Block1269.size=256 := beq_iff_eq.mp rawFrame00Block1269_size_checked
            have hh := of_decide_eq_true rawFrame00Block1270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1270[255]!).singletonWord<(rawFrame00Block1271[0]!).singletonWord
            have hs : rawFrame00Block1270.size=256 := beq_iff_eq.mp rawFrame00Block1270_size_checked
            have hh := of_decide_eq_true rawFrame00Block1271_boundary_checked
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
            change (rawFrame00Block1271[255]!).singletonWord<(rawFrame00Block1272[0]!).singletonWord
            have hs : rawFrame00Block1271.size=256 := beq_iff_eq.mp rawFrame00Block1271_size_checked
            have hh := of_decide_eq_true rawFrame00Block1272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1272[255]!).singletonWord<(rawFrame00Block1273[0]!).singletonWord
            have hs : rawFrame00Block1272.size=256 := beq_iff_eq.mp rawFrame00Block1272_size_checked
            have hh := of_decide_eq_true rawFrame00Block1273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1273[255]!).singletonWord<(rawFrame00Block1274[0]!).singletonWord
            have hs : rawFrame00Block1273.size=256 := beq_iff_eq.mp rawFrame00Block1273_size_checked
            have hh := of_decide_eq_true rawFrame00Block1274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1274[255]!).singletonWord<(rawFrame00Block1275[0]!).singletonWord
            have hs : rawFrame00Block1274.size=256 := beq_iff_eq.mp rawFrame00Block1274_size_checked
            have hh := of_decide_eq_true rawFrame00Block1275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1275[255]!).singletonWord<(rawFrame00Block1276[0]!).singletonWord
            have hs : rawFrame00Block1275.size=256 := beq_iff_eq.mp rawFrame00Block1275_size_checked
            have hh := of_decide_eq_true rawFrame00Block1276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1276[255]!).singletonWord<(rawFrame00Block1277[0]!).singletonWord
            have hs : rawFrame00Block1276.size=256 := beq_iff_eq.mp rawFrame00Block1276_size_checked
            have hh := of_decide_eq_true rawFrame00Block1277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1277[255]!).singletonWord<(rawFrame00Block1278[0]!).singletonWord
            have hs : rawFrame00Block1277.size=256 := beq_iff_eq.mp rawFrame00Block1277_size_checked
            have hh := of_decide_eq_true rawFrame00Block1278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1278[255]!).singletonWord<(rawFrame00Block1279[0]!).singletonWord
            have hs : rawFrame00Block1278.size=256 := beq_iff_eq.mp rawFrame00Block1278_size_checked
            have hh := of_decide_eq_true rawFrame00Block1279_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00039_checked
#print axioms RawPart00039_size
#print axioms RawPart00039_boundary

end TanukiP62.RawSyndromeCover.CertificateData

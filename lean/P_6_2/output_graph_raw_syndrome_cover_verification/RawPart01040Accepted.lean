import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01040Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part039Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01040_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01040Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1280=true
              exact rawFrame01Block1280_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1281=true
              exact rawFrame01Block1281_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1282=true
              exact rawFrame01Block1282_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1283=true
              exact rawFrame01Block1283_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1284=true
              exact rawFrame01Block1284_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1285=true
              exact rawFrame01Block1285_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1286=true
              exact rawFrame01Block1286_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1287=true
              exact rawFrame01Block1287_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1288=true
              exact rawFrame01Block1288_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1289=true
              exact rawFrame01Block1289_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1290=true
              exact rawFrame01Block1290_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1291=true
              exact rawFrame01Block1291_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1292=true
              exact rawFrame01Block1292_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1293=true
              exact rawFrame01Block1293_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1294=true
              exact rawFrame01Block1294_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1295=true
              exact rawFrame01Block1295_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1296=true
              exact rawFrame01Block1296_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1297=true
              exact rawFrame01Block1297_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1298=true
              exact rawFrame01Block1298_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1299=true
              exact rawFrame01Block1299_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1300=true
              exact rawFrame01Block1300_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1301=true
              exact rawFrame01Block1301_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1302=true
              exact rawFrame01Block1302_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1303=true
              exact rawFrame01Block1303_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1304=true
              exact rawFrame01Block1304_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1305=true
              exact rawFrame01Block1305_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1306=true
              exact rawFrame01Block1306_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1307=true
              exact rawFrame01Block1307_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1308=true
              exact rawFrame01Block1308_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1309=true
              exact rawFrame01Block1309_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1310=true
              exact rawFrame01Block1310_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1311=true
              exact rawFrame01Block1311_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01040Lookup b)=true
    rw [show rawPart01040Lookup b=#[] by simp only [rawPart01040Lookup,if_neg hc]]
    rfl

theorem RawPart01040_size (b : Nat) (hb : b<32) : (rawPart01040Lookup b).size=min 256 (657800-256*(1280+b)) := by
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
              change rawFrame01Block1280.size=min 256 (657800-256*(1280+0))
              have he : min 256 (657800-256*(1280+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1280_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block1281.size=min 256 (657800-256*(1280+1))
              have he : min 256 (657800-256*(1280+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1281_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block1282.size=min 256 (657800-256*(1280+2))
              have he : min 256 (657800-256*(1280+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1282_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block1283.size=min 256 (657800-256*(1280+3))
              have he : min 256 (657800-256*(1280+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1283_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block1284.size=min 256 (657800-256*(1280+4))
              have he : min 256 (657800-256*(1280+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1284_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block1285.size=min 256 (657800-256*(1280+5))
              have he : min 256 (657800-256*(1280+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1285_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block1286.size=min 256 (657800-256*(1280+6))
              have he : min 256 (657800-256*(1280+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1286_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block1287.size=min 256 (657800-256*(1280+7))
              have he : min 256 (657800-256*(1280+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1287_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block1288.size=min 256 (657800-256*(1280+8))
              have he : min 256 (657800-256*(1280+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1288_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block1289.size=min 256 (657800-256*(1280+9))
              have he : min 256 (657800-256*(1280+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1289_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block1290.size=min 256 (657800-256*(1280+10))
              have he : min 256 (657800-256*(1280+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1290_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block1291.size=min 256 (657800-256*(1280+11))
              have he : min 256 (657800-256*(1280+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1291_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block1292.size=min 256 (657800-256*(1280+12))
              have he : min 256 (657800-256*(1280+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1292_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block1293.size=min 256 (657800-256*(1280+13))
              have he : min 256 (657800-256*(1280+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1293_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block1294.size=min 256 (657800-256*(1280+14))
              have he : min 256 (657800-256*(1280+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1294_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block1295.size=min 256 (657800-256*(1280+15))
              have he : min 256 (657800-256*(1280+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1295_size_checked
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
              change rawFrame01Block1296.size=min 256 (657800-256*(1280+16))
              have he : min 256 (657800-256*(1280+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1296_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block1297.size=min 256 (657800-256*(1280+17))
              have he : min 256 (657800-256*(1280+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1297_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block1298.size=min 256 (657800-256*(1280+18))
              have he : min 256 (657800-256*(1280+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1298_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block1299.size=min 256 (657800-256*(1280+19))
              have he : min 256 (657800-256*(1280+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1299_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block1300.size=min 256 (657800-256*(1280+20))
              have he : min 256 (657800-256*(1280+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1300_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block1301.size=min 256 (657800-256*(1280+21))
              have he : min 256 (657800-256*(1280+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1301_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block1302.size=min 256 (657800-256*(1280+22))
              have he : min 256 (657800-256*(1280+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1302_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block1303.size=min 256 (657800-256*(1280+23))
              have he : min 256 (657800-256*(1280+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1303_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block1304.size=min 256 (657800-256*(1280+24))
              have he : min 256 (657800-256*(1280+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1304_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block1305.size=min 256 (657800-256*(1280+25))
              have he : min 256 (657800-256*(1280+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1305_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block1306.size=min 256 (657800-256*(1280+26))
              have he : min 256 (657800-256*(1280+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1306_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block1307.size=min 256 (657800-256*(1280+27))
              have he : min 256 (657800-256*(1280+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1307_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block1308.size=min 256 (657800-256*(1280+28))
              have he : min 256 (657800-256*(1280+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1308_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block1309.size=min 256 (657800-256*(1280+29))
              have he : min 256 (657800-256*(1280+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1309_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block1310.size=min 256 (657800-256*(1280+30))
              have he : min 256 (657800-256*(1280+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1310_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block1311.size=min 256 (657800-256*(1280+31))
              have he : min 256 (657800-256*(1280+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1311_size_checked
  ·
    have he : 657800≤256*(1280+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01040Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01040_boundary (b : Nat) (hb : b<32) (hpos : 0<1280+b) (hactive : 256*(1280+b)<657800) :
    ((if b=0 then rawPart01040Previous else rawPart01040Lookup (b-1))[255]!).singletonWord <
      ((rawPart01040Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block1279[255]!).singletonWord<(rawFrame01Block1280[0]!).singletonWord
            have hs : rawFrame01Block1279.size=256 := beq_iff_eq.mp rawFrame01Block1279_size_checked
            have hh := of_decide_eq_true rawFrame01Block1280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block1280[255]!).singletonWord<(rawFrame01Block1281[0]!).singletonWord
            have hs : rawFrame01Block1280.size=256 := beq_iff_eq.mp rawFrame01Block1280_size_checked
            have hh := of_decide_eq_true rawFrame01Block1281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block1281[255]!).singletonWord<(rawFrame01Block1282[0]!).singletonWord
            have hs : rawFrame01Block1281.size=256 := beq_iff_eq.mp rawFrame01Block1281_size_checked
            have hh := of_decide_eq_true rawFrame01Block1282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block1282[255]!).singletonWord<(rawFrame01Block1283[0]!).singletonWord
            have hs : rawFrame01Block1282.size=256 := beq_iff_eq.mp rawFrame01Block1282_size_checked
            have hh := of_decide_eq_true rawFrame01Block1283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block1283[255]!).singletonWord<(rawFrame01Block1284[0]!).singletonWord
            have hs : rawFrame01Block1283.size=256 := beq_iff_eq.mp rawFrame01Block1283_size_checked
            have hh := of_decide_eq_true rawFrame01Block1284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block1284[255]!).singletonWord<(rawFrame01Block1285[0]!).singletonWord
            have hs : rawFrame01Block1284.size=256 := beq_iff_eq.mp rawFrame01Block1284_size_checked
            have hh := of_decide_eq_true rawFrame01Block1285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block1285[255]!).singletonWord<(rawFrame01Block1286[0]!).singletonWord
            have hs : rawFrame01Block1285.size=256 := beq_iff_eq.mp rawFrame01Block1285_size_checked
            have hh := of_decide_eq_true rawFrame01Block1286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block1286[255]!).singletonWord<(rawFrame01Block1287[0]!).singletonWord
            have hs : rawFrame01Block1286.size=256 := beq_iff_eq.mp rawFrame01Block1286_size_checked
            have hh := of_decide_eq_true rawFrame01Block1287_boundary_checked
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
            change (rawFrame01Block1287[255]!).singletonWord<(rawFrame01Block1288[0]!).singletonWord
            have hs : rawFrame01Block1287.size=256 := beq_iff_eq.mp rawFrame01Block1287_size_checked
            have hh := of_decide_eq_true rawFrame01Block1288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block1288[255]!).singletonWord<(rawFrame01Block1289[0]!).singletonWord
            have hs : rawFrame01Block1288.size=256 := beq_iff_eq.mp rawFrame01Block1288_size_checked
            have hh := of_decide_eq_true rawFrame01Block1289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block1289[255]!).singletonWord<(rawFrame01Block1290[0]!).singletonWord
            have hs : rawFrame01Block1289.size=256 := beq_iff_eq.mp rawFrame01Block1289_size_checked
            have hh := of_decide_eq_true rawFrame01Block1290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block1290[255]!).singletonWord<(rawFrame01Block1291[0]!).singletonWord
            have hs : rawFrame01Block1290.size=256 := beq_iff_eq.mp rawFrame01Block1290_size_checked
            have hh := of_decide_eq_true rawFrame01Block1291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block1291[255]!).singletonWord<(rawFrame01Block1292[0]!).singletonWord
            have hs : rawFrame01Block1291.size=256 := beq_iff_eq.mp rawFrame01Block1291_size_checked
            have hh := of_decide_eq_true rawFrame01Block1292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block1292[255]!).singletonWord<(rawFrame01Block1293[0]!).singletonWord
            have hs : rawFrame01Block1292.size=256 := beq_iff_eq.mp rawFrame01Block1292_size_checked
            have hh := of_decide_eq_true rawFrame01Block1293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block1293[255]!).singletonWord<(rawFrame01Block1294[0]!).singletonWord
            have hs : rawFrame01Block1293.size=256 := beq_iff_eq.mp rawFrame01Block1293_size_checked
            have hh := of_decide_eq_true rawFrame01Block1294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block1294[255]!).singletonWord<(rawFrame01Block1295[0]!).singletonWord
            have hs : rawFrame01Block1294.size=256 := beq_iff_eq.mp rawFrame01Block1294_size_checked
            have hh := of_decide_eq_true rawFrame01Block1295_boundary_checked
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
            change (rawFrame01Block1295[255]!).singletonWord<(rawFrame01Block1296[0]!).singletonWord
            have hs : rawFrame01Block1295.size=256 := beq_iff_eq.mp rawFrame01Block1295_size_checked
            have hh := of_decide_eq_true rawFrame01Block1296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block1296[255]!).singletonWord<(rawFrame01Block1297[0]!).singletonWord
            have hs : rawFrame01Block1296.size=256 := beq_iff_eq.mp rawFrame01Block1296_size_checked
            have hh := of_decide_eq_true rawFrame01Block1297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block1297[255]!).singletonWord<(rawFrame01Block1298[0]!).singletonWord
            have hs : rawFrame01Block1297.size=256 := beq_iff_eq.mp rawFrame01Block1297_size_checked
            have hh := of_decide_eq_true rawFrame01Block1298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block1298[255]!).singletonWord<(rawFrame01Block1299[0]!).singletonWord
            have hs : rawFrame01Block1298.size=256 := beq_iff_eq.mp rawFrame01Block1298_size_checked
            have hh := of_decide_eq_true rawFrame01Block1299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block1299[255]!).singletonWord<(rawFrame01Block1300[0]!).singletonWord
            have hs : rawFrame01Block1299.size=256 := beq_iff_eq.mp rawFrame01Block1299_size_checked
            have hh := of_decide_eq_true rawFrame01Block1300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block1300[255]!).singletonWord<(rawFrame01Block1301[0]!).singletonWord
            have hs : rawFrame01Block1300.size=256 := beq_iff_eq.mp rawFrame01Block1300_size_checked
            have hh := of_decide_eq_true rawFrame01Block1301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block1301[255]!).singletonWord<(rawFrame01Block1302[0]!).singletonWord
            have hs : rawFrame01Block1301.size=256 := beq_iff_eq.mp rawFrame01Block1301_size_checked
            have hh := of_decide_eq_true rawFrame01Block1302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block1302[255]!).singletonWord<(rawFrame01Block1303[0]!).singletonWord
            have hs : rawFrame01Block1302.size=256 := beq_iff_eq.mp rawFrame01Block1302_size_checked
            have hh := of_decide_eq_true rawFrame01Block1303_boundary_checked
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
            change (rawFrame01Block1303[255]!).singletonWord<(rawFrame01Block1304[0]!).singletonWord
            have hs : rawFrame01Block1303.size=256 := beq_iff_eq.mp rawFrame01Block1303_size_checked
            have hh := of_decide_eq_true rawFrame01Block1304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block1304[255]!).singletonWord<(rawFrame01Block1305[0]!).singletonWord
            have hs : rawFrame01Block1304.size=256 := beq_iff_eq.mp rawFrame01Block1304_size_checked
            have hh := of_decide_eq_true rawFrame01Block1305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block1305[255]!).singletonWord<(rawFrame01Block1306[0]!).singletonWord
            have hs : rawFrame01Block1305.size=256 := beq_iff_eq.mp rawFrame01Block1305_size_checked
            have hh := of_decide_eq_true rawFrame01Block1306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block1306[255]!).singletonWord<(rawFrame01Block1307[0]!).singletonWord
            have hs : rawFrame01Block1306.size=256 := beq_iff_eq.mp rawFrame01Block1306_size_checked
            have hh := of_decide_eq_true rawFrame01Block1307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block1307[255]!).singletonWord<(rawFrame01Block1308[0]!).singletonWord
            have hs : rawFrame01Block1307.size=256 := beq_iff_eq.mp rawFrame01Block1307_size_checked
            have hh := of_decide_eq_true rawFrame01Block1308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block1308[255]!).singletonWord<(rawFrame01Block1309[0]!).singletonWord
            have hs : rawFrame01Block1308.size=256 := beq_iff_eq.mp rawFrame01Block1308_size_checked
            have hh := of_decide_eq_true rawFrame01Block1309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block1309[255]!).singletonWord<(rawFrame01Block1310[0]!).singletonWord
            have hs : rawFrame01Block1309.size=256 := beq_iff_eq.mp rawFrame01Block1309_size_checked
            have hh := of_decide_eq_true rawFrame01Block1310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block1310[255]!).singletonWord<(rawFrame01Block1311[0]!).singletonWord
            have hs : rawFrame01Block1310.size=256 := beq_iff_eq.mp rawFrame01Block1310_size_checked
            have hh := of_decide_eq_true rawFrame01Block1311_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01040_checked
#print axioms RawPart01040_size
#print axioms RawPart01040_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00038Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part038Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part037Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00038_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00038Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1216=true
              exact rawFrame00Block1216_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1217=true
              exact rawFrame00Block1217_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1218=true
              exact rawFrame00Block1218_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1219=true
              exact rawFrame00Block1219_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1220=true
              exact rawFrame00Block1220_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1221=true
              exact rawFrame00Block1221_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1222=true
              exact rawFrame00Block1222_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1223=true
              exact rawFrame00Block1223_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1224=true
              exact rawFrame00Block1224_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1225=true
              exact rawFrame00Block1225_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1226=true
              exact rawFrame00Block1226_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1227=true
              exact rawFrame00Block1227_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1228=true
              exact rawFrame00Block1228_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1229=true
              exact rawFrame00Block1229_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1230=true
              exact rawFrame00Block1230_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1231=true
              exact rawFrame00Block1231_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1232=true
              exact rawFrame00Block1232_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1233=true
              exact rawFrame00Block1233_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1234=true
              exact rawFrame00Block1234_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1235=true
              exact rawFrame00Block1235_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1236=true
              exact rawFrame00Block1236_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1237=true
              exact rawFrame00Block1237_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1238=true
              exact rawFrame00Block1238_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1239=true
              exact rawFrame00Block1239_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1240=true
              exact rawFrame00Block1240_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1241=true
              exact rawFrame00Block1241_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1242=true
              exact rawFrame00Block1242_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1243=true
              exact rawFrame00Block1243_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1244=true
              exact rawFrame00Block1244_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1245=true
              exact rawFrame00Block1245_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1246=true
              exact rawFrame00Block1246_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1247=true
              exact rawFrame00Block1247_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00038Lookup b)=true
    rw [show rawPart00038Lookup b=#[] by simp only [rawPart00038Lookup,if_neg hc]]
    rfl

theorem RawPart00038_size (b : Nat) (hb : b<32) : (rawPart00038Lookup b).size=min 256 (1562275-256*(1216+b)) := by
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
              change rawFrame00Block1216.size=min 256 (1562275-256*(1216+0))
              have he : min 256 (1562275-256*(1216+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1216_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1217.size=min 256 (1562275-256*(1216+1))
              have he : min 256 (1562275-256*(1216+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1217_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1218.size=min 256 (1562275-256*(1216+2))
              have he : min 256 (1562275-256*(1216+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1218_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1219.size=min 256 (1562275-256*(1216+3))
              have he : min 256 (1562275-256*(1216+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1219_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1220.size=min 256 (1562275-256*(1216+4))
              have he : min 256 (1562275-256*(1216+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1220_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1221.size=min 256 (1562275-256*(1216+5))
              have he : min 256 (1562275-256*(1216+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1221_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1222.size=min 256 (1562275-256*(1216+6))
              have he : min 256 (1562275-256*(1216+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1222_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1223.size=min 256 (1562275-256*(1216+7))
              have he : min 256 (1562275-256*(1216+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1223_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1224.size=min 256 (1562275-256*(1216+8))
              have he : min 256 (1562275-256*(1216+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1224_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1225.size=min 256 (1562275-256*(1216+9))
              have he : min 256 (1562275-256*(1216+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1225_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1226.size=min 256 (1562275-256*(1216+10))
              have he : min 256 (1562275-256*(1216+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1226_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1227.size=min 256 (1562275-256*(1216+11))
              have he : min 256 (1562275-256*(1216+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1227_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1228.size=min 256 (1562275-256*(1216+12))
              have he : min 256 (1562275-256*(1216+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1228_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1229.size=min 256 (1562275-256*(1216+13))
              have he : min 256 (1562275-256*(1216+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1229_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1230.size=min 256 (1562275-256*(1216+14))
              have he : min 256 (1562275-256*(1216+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1230_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1231.size=min 256 (1562275-256*(1216+15))
              have he : min 256 (1562275-256*(1216+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1231_size_checked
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
              change rawFrame00Block1232.size=min 256 (1562275-256*(1216+16))
              have he : min 256 (1562275-256*(1216+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1232_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1233.size=min 256 (1562275-256*(1216+17))
              have he : min 256 (1562275-256*(1216+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1233_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1234.size=min 256 (1562275-256*(1216+18))
              have he : min 256 (1562275-256*(1216+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1234_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1235.size=min 256 (1562275-256*(1216+19))
              have he : min 256 (1562275-256*(1216+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1235_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1236.size=min 256 (1562275-256*(1216+20))
              have he : min 256 (1562275-256*(1216+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1236_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1237.size=min 256 (1562275-256*(1216+21))
              have he : min 256 (1562275-256*(1216+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1237_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1238.size=min 256 (1562275-256*(1216+22))
              have he : min 256 (1562275-256*(1216+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1238_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1239.size=min 256 (1562275-256*(1216+23))
              have he : min 256 (1562275-256*(1216+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1239_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1240.size=min 256 (1562275-256*(1216+24))
              have he : min 256 (1562275-256*(1216+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1240_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1241.size=min 256 (1562275-256*(1216+25))
              have he : min 256 (1562275-256*(1216+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1241_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1242.size=min 256 (1562275-256*(1216+26))
              have he : min 256 (1562275-256*(1216+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1242_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1243.size=min 256 (1562275-256*(1216+27))
              have he : min 256 (1562275-256*(1216+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1243_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1244.size=min 256 (1562275-256*(1216+28))
              have he : min 256 (1562275-256*(1216+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1244_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1245.size=min 256 (1562275-256*(1216+29))
              have he : min 256 (1562275-256*(1216+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1245_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1246.size=min 256 (1562275-256*(1216+30))
              have he : min 256 (1562275-256*(1216+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1246_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1247.size=min 256 (1562275-256*(1216+31))
              have he : min 256 (1562275-256*(1216+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1247_size_checked
  ·
    have he : 1562275≤256*(1216+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00038Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00038_boundary (b : Nat) (hb : b<32) (hpos : 0<1216+b) (hactive : 256*(1216+b)<1562275) :
    ((if b=0 then rawPart00038Previous else rawPart00038Lookup (b-1))[255]!).singletonWord <
      ((rawPart00038Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1215[255]!).singletonWord<(rawFrame00Block1216[0]!).singletonWord
            have hs : rawFrame00Block1215.size=256 := beq_iff_eq.mp rawFrame00Block1215_size_checked
            have hh := of_decide_eq_true rawFrame00Block1216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1216[255]!).singletonWord<(rawFrame00Block1217[0]!).singletonWord
            have hs : rawFrame00Block1216.size=256 := beq_iff_eq.mp rawFrame00Block1216_size_checked
            have hh := of_decide_eq_true rawFrame00Block1217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1217[255]!).singletonWord<(rawFrame00Block1218[0]!).singletonWord
            have hs : rawFrame00Block1217.size=256 := beq_iff_eq.mp rawFrame00Block1217_size_checked
            have hh := of_decide_eq_true rawFrame00Block1218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1218[255]!).singletonWord<(rawFrame00Block1219[0]!).singletonWord
            have hs : rawFrame00Block1218.size=256 := beq_iff_eq.mp rawFrame00Block1218_size_checked
            have hh := of_decide_eq_true rawFrame00Block1219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1219[255]!).singletonWord<(rawFrame00Block1220[0]!).singletonWord
            have hs : rawFrame00Block1219.size=256 := beq_iff_eq.mp rawFrame00Block1219_size_checked
            have hh := of_decide_eq_true rawFrame00Block1220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1220[255]!).singletonWord<(rawFrame00Block1221[0]!).singletonWord
            have hs : rawFrame00Block1220.size=256 := beq_iff_eq.mp rawFrame00Block1220_size_checked
            have hh := of_decide_eq_true rawFrame00Block1221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1221[255]!).singletonWord<(rawFrame00Block1222[0]!).singletonWord
            have hs : rawFrame00Block1221.size=256 := beq_iff_eq.mp rawFrame00Block1221_size_checked
            have hh := of_decide_eq_true rawFrame00Block1222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1222[255]!).singletonWord<(rawFrame00Block1223[0]!).singletonWord
            have hs : rawFrame00Block1222.size=256 := beq_iff_eq.mp rawFrame00Block1222_size_checked
            have hh := of_decide_eq_true rawFrame00Block1223_boundary_checked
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
            change (rawFrame00Block1223[255]!).singletonWord<(rawFrame00Block1224[0]!).singletonWord
            have hs : rawFrame00Block1223.size=256 := beq_iff_eq.mp rawFrame00Block1223_size_checked
            have hh := of_decide_eq_true rawFrame00Block1224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1224[255]!).singletonWord<(rawFrame00Block1225[0]!).singletonWord
            have hs : rawFrame00Block1224.size=256 := beq_iff_eq.mp rawFrame00Block1224_size_checked
            have hh := of_decide_eq_true rawFrame00Block1225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1225[255]!).singletonWord<(rawFrame00Block1226[0]!).singletonWord
            have hs : rawFrame00Block1225.size=256 := beq_iff_eq.mp rawFrame00Block1225_size_checked
            have hh := of_decide_eq_true rawFrame00Block1226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1226[255]!).singletonWord<(rawFrame00Block1227[0]!).singletonWord
            have hs : rawFrame00Block1226.size=256 := beq_iff_eq.mp rawFrame00Block1226_size_checked
            have hh := of_decide_eq_true rawFrame00Block1227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1227[255]!).singletonWord<(rawFrame00Block1228[0]!).singletonWord
            have hs : rawFrame00Block1227.size=256 := beq_iff_eq.mp rawFrame00Block1227_size_checked
            have hh := of_decide_eq_true rawFrame00Block1228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1228[255]!).singletonWord<(rawFrame00Block1229[0]!).singletonWord
            have hs : rawFrame00Block1228.size=256 := beq_iff_eq.mp rawFrame00Block1228_size_checked
            have hh := of_decide_eq_true rawFrame00Block1229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1229[255]!).singletonWord<(rawFrame00Block1230[0]!).singletonWord
            have hs : rawFrame00Block1229.size=256 := beq_iff_eq.mp rawFrame00Block1229_size_checked
            have hh := of_decide_eq_true rawFrame00Block1230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1230[255]!).singletonWord<(rawFrame00Block1231[0]!).singletonWord
            have hs : rawFrame00Block1230.size=256 := beq_iff_eq.mp rawFrame00Block1230_size_checked
            have hh := of_decide_eq_true rawFrame00Block1231_boundary_checked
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
            change (rawFrame00Block1231[255]!).singletonWord<(rawFrame00Block1232[0]!).singletonWord
            have hs : rawFrame00Block1231.size=256 := beq_iff_eq.mp rawFrame00Block1231_size_checked
            have hh := of_decide_eq_true rawFrame00Block1232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1232[255]!).singletonWord<(rawFrame00Block1233[0]!).singletonWord
            have hs : rawFrame00Block1232.size=256 := beq_iff_eq.mp rawFrame00Block1232_size_checked
            have hh := of_decide_eq_true rawFrame00Block1233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1233[255]!).singletonWord<(rawFrame00Block1234[0]!).singletonWord
            have hs : rawFrame00Block1233.size=256 := beq_iff_eq.mp rawFrame00Block1233_size_checked
            have hh := of_decide_eq_true rawFrame00Block1234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1234[255]!).singletonWord<(rawFrame00Block1235[0]!).singletonWord
            have hs : rawFrame00Block1234.size=256 := beq_iff_eq.mp rawFrame00Block1234_size_checked
            have hh := of_decide_eq_true rawFrame00Block1235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1235[255]!).singletonWord<(rawFrame00Block1236[0]!).singletonWord
            have hs : rawFrame00Block1235.size=256 := beq_iff_eq.mp rawFrame00Block1235_size_checked
            have hh := of_decide_eq_true rawFrame00Block1236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1236[255]!).singletonWord<(rawFrame00Block1237[0]!).singletonWord
            have hs : rawFrame00Block1236.size=256 := beq_iff_eq.mp rawFrame00Block1236_size_checked
            have hh := of_decide_eq_true rawFrame00Block1237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1237[255]!).singletonWord<(rawFrame00Block1238[0]!).singletonWord
            have hs : rawFrame00Block1237.size=256 := beq_iff_eq.mp rawFrame00Block1237_size_checked
            have hh := of_decide_eq_true rawFrame00Block1238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1238[255]!).singletonWord<(rawFrame00Block1239[0]!).singletonWord
            have hs : rawFrame00Block1238.size=256 := beq_iff_eq.mp rawFrame00Block1238_size_checked
            have hh := of_decide_eq_true rawFrame00Block1239_boundary_checked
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
            change (rawFrame00Block1239[255]!).singletonWord<(rawFrame00Block1240[0]!).singletonWord
            have hs : rawFrame00Block1239.size=256 := beq_iff_eq.mp rawFrame00Block1239_size_checked
            have hh := of_decide_eq_true rawFrame00Block1240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1240[255]!).singletonWord<(rawFrame00Block1241[0]!).singletonWord
            have hs : rawFrame00Block1240.size=256 := beq_iff_eq.mp rawFrame00Block1240_size_checked
            have hh := of_decide_eq_true rawFrame00Block1241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1241[255]!).singletonWord<(rawFrame00Block1242[0]!).singletonWord
            have hs : rawFrame00Block1241.size=256 := beq_iff_eq.mp rawFrame00Block1241_size_checked
            have hh := of_decide_eq_true rawFrame00Block1242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1242[255]!).singletonWord<(rawFrame00Block1243[0]!).singletonWord
            have hs : rawFrame00Block1242.size=256 := beq_iff_eq.mp rawFrame00Block1242_size_checked
            have hh := of_decide_eq_true rawFrame00Block1243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1243[255]!).singletonWord<(rawFrame00Block1244[0]!).singletonWord
            have hs : rawFrame00Block1243.size=256 := beq_iff_eq.mp rawFrame00Block1243_size_checked
            have hh := of_decide_eq_true rawFrame00Block1244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1244[255]!).singletonWord<(rawFrame00Block1245[0]!).singletonWord
            have hs : rawFrame00Block1244.size=256 := beq_iff_eq.mp rawFrame00Block1244_size_checked
            have hh := of_decide_eq_true rawFrame00Block1245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1245[255]!).singletonWord<(rawFrame00Block1246[0]!).singletonWord
            have hs : rawFrame00Block1245.size=256 := beq_iff_eq.mp rawFrame00Block1245_size_checked
            have hh := of_decide_eq_true rawFrame00Block1246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1246[255]!).singletonWord<(rawFrame00Block1247[0]!).singletonWord
            have hs : rawFrame00Block1246.size=256 := beq_iff_eq.mp rawFrame00Block1246_size_checked
            have hh := of_decide_eq_true rawFrame00Block1247_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00038_checked
#print axioms RawPart00038_size
#print axioms RawPart00038_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00044Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part044Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part043Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00044_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00044Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1408=true
              exact rawFrame00Block1408_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1409=true
              exact rawFrame00Block1409_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1410=true
              exact rawFrame00Block1410_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1411=true
              exact rawFrame00Block1411_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1412=true
              exact rawFrame00Block1412_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1413=true
              exact rawFrame00Block1413_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1414=true
              exact rawFrame00Block1414_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1415=true
              exact rawFrame00Block1415_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1416=true
              exact rawFrame00Block1416_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1417=true
              exact rawFrame00Block1417_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1418=true
              exact rawFrame00Block1418_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1419=true
              exact rawFrame00Block1419_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1420=true
              exact rawFrame00Block1420_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1421=true
              exact rawFrame00Block1421_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1422=true
              exact rawFrame00Block1422_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1423=true
              exact rawFrame00Block1423_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1424=true
              exact rawFrame00Block1424_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1425=true
              exact rawFrame00Block1425_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1426=true
              exact rawFrame00Block1426_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1427=true
              exact rawFrame00Block1427_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1428=true
              exact rawFrame00Block1428_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1429=true
              exact rawFrame00Block1429_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1430=true
              exact rawFrame00Block1430_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1431=true
              exact rawFrame00Block1431_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1432=true
              exact rawFrame00Block1432_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1433=true
              exact rawFrame00Block1433_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1434=true
              exact rawFrame00Block1434_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1435=true
              exact rawFrame00Block1435_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1436=true
              exact rawFrame00Block1436_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1437=true
              exact rawFrame00Block1437_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1438=true
              exact rawFrame00Block1438_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1439=true
              exact rawFrame00Block1439_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00044Lookup b)=true
    rw [show rawPart00044Lookup b=#[] by simp only [rawPart00044Lookup,if_neg hc]]
    rfl

theorem RawPart00044_size (b : Nat) (hb : b<32) : (rawPart00044Lookup b).size=min 256 (1562275-256*(1408+b)) := by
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
              change rawFrame00Block1408.size=min 256 (1562275-256*(1408+0))
              have he : min 256 (1562275-256*(1408+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1408_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1409.size=min 256 (1562275-256*(1408+1))
              have he : min 256 (1562275-256*(1408+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1409_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1410.size=min 256 (1562275-256*(1408+2))
              have he : min 256 (1562275-256*(1408+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1410_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1411.size=min 256 (1562275-256*(1408+3))
              have he : min 256 (1562275-256*(1408+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1411_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1412.size=min 256 (1562275-256*(1408+4))
              have he : min 256 (1562275-256*(1408+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1412_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1413.size=min 256 (1562275-256*(1408+5))
              have he : min 256 (1562275-256*(1408+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1413_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1414.size=min 256 (1562275-256*(1408+6))
              have he : min 256 (1562275-256*(1408+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1414_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1415.size=min 256 (1562275-256*(1408+7))
              have he : min 256 (1562275-256*(1408+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1415_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1416.size=min 256 (1562275-256*(1408+8))
              have he : min 256 (1562275-256*(1408+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1416_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1417.size=min 256 (1562275-256*(1408+9))
              have he : min 256 (1562275-256*(1408+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1417_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1418.size=min 256 (1562275-256*(1408+10))
              have he : min 256 (1562275-256*(1408+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1418_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1419.size=min 256 (1562275-256*(1408+11))
              have he : min 256 (1562275-256*(1408+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1419_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1420.size=min 256 (1562275-256*(1408+12))
              have he : min 256 (1562275-256*(1408+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1420_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1421.size=min 256 (1562275-256*(1408+13))
              have he : min 256 (1562275-256*(1408+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1421_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1422.size=min 256 (1562275-256*(1408+14))
              have he : min 256 (1562275-256*(1408+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1422_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1423.size=min 256 (1562275-256*(1408+15))
              have he : min 256 (1562275-256*(1408+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1423_size_checked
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
              change rawFrame00Block1424.size=min 256 (1562275-256*(1408+16))
              have he : min 256 (1562275-256*(1408+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1424_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1425.size=min 256 (1562275-256*(1408+17))
              have he : min 256 (1562275-256*(1408+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1425_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1426.size=min 256 (1562275-256*(1408+18))
              have he : min 256 (1562275-256*(1408+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1426_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1427.size=min 256 (1562275-256*(1408+19))
              have he : min 256 (1562275-256*(1408+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1427_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1428.size=min 256 (1562275-256*(1408+20))
              have he : min 256 (1562275-256*(1408+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1428_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1429.size=min 256 (1562275-256*(1408+21))
              have he : min 256 (1562275-256*(1408+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1429_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1430.size=min 256 (1562275-256*(1408+22))
              have he : min 256 (1562275-256*(1408+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1430_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1431.size=min 256 (1562275-256*(1408+23))
              have he : min 256 (1562275-256*(1408+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1431_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1432.size=min 256 (1562275-256*(1408+24))
              have he : min 256 (1562275-256*(1408+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1432_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1433.size=min 256 (1562275-256*(1408+25))
              have he : min 256 (1562275-256*(1408+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1433_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1434.size=min 256 (1562275-256*(1408+26))
              have he : min 256 (1562275-256*(1408+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1434_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1435.size=min 256 (1562275-256*(1408+27))
              have he : min 256 (1562275-256*(1408+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1435_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1436.size=min 256 (1562275-256*(1408+28))
              have he : min 256 (1562275-256*(1408+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1436_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1437.size=min 256 (1562275-256*(1408+29))
              have he : min 256 (1562275-256*(1408+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1437_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1438.size=min 256 (1562275-256*(1408+30))
              have he : min 256 (1562275-256*(1408+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1438_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1439.size=min 256 (1562275-256*(1408+31))
              have he : min 256 (1562275-256*(1408+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1439_size_checked
  ·
    have he : 1562275≤256*(1408+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00044Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00044_boundary (b : Nat) (hb : b<32) (hpos : 0<1408+b) (hactive : 256*(1408+b)<1562275) :
    ((if b=0 then rawPart00044Previous else rawPart00044Lookup (b-1))[255]!).singletonWord <
      ((rawPart00044Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1407[255]!).singletonWord<(rawFrame00Block1408[0]!).singletonWord
            have hs : rawFrame00Block1407.size=256 := beq_iff_eq.mp rawFrame00Block1407_size_checked
            have hh := of_decide_eq_true rawFrame00Block1408_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1408[255]!).singletonWord<(rawFrame00Block1409[0]!).singletonWord
            have hs : rawFrame00Block1408.size=256 := beq_iff_eq.mp rawFrame00Block1408_size_checked
            have hh := of_decide_eq_true rawFrame00Block1409_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1409[255]!).singletonWord<(rawFrame00Block1410[0]!).singletonWord
            have hs : rawFrame00Block1409.size=256 := beq_iff_eq.mp rawFrame00Block1409_size_checked
            have hh := of_decide_eq_true rawFrame00Block1410_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1410[255]!).singletonWord<(rawFrame00Block1411[0]!).singletonWord
            have hs : rawFrame00Block1410.size=256 := beq_iff_eq.mp rawFrame00Block1410_size_checked
            have hh := of_decide_eq_true rawFrame00Block1411_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1411[255]!).singletonWord<(rawFrame00Block1412[0]!).singletonWord
            have hs : rawFrame00Block1411.size=256 := beq_iff_eq.mp rawFrame00Block1411_size_checked
            have hh := of_decide_eq_true rawFrame00Block1412_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1412[255]!).singletonWord<(rawFrame00Block1413[0]!).singletonWord
            have hs : rawFrame00Block1412.size=256 := beq_iff_eq.mp rawFrame00Block1412_size_checked
            have hh := of_decide_eq_true rawFrame00Block1413_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1413[255]!).singletonWord<(rawFrame00Block1414[0]!).singletonWord
            have hs : rawFrame00Block1413.size=256 := beq_iff_eq.mp rawFrame00Block1413_size_checked
            have hh := of_decide_eq_true rawFrame00Block1414_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1414[255]!).singletonWord<(rawFrame00Block1415[0]!).singletonWord
            have hs : rawFrame00Block1414.size=256 := beq_iff_eq.mp rawFrame00Block1414_size_checked
            have hh := of_decide_eq_true rawFrame00Block1415_boundary_checked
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
            change (rawFrame00Block1415[255]!).singletonWord<(rawFrame00Block1416[0]!).singletonWord
            have hs : rawFrame00Block1415.size=256 := beq_iff_eq.mp rawFrame00Block1415_size_checked
            have hh := of_decide_eq_true rawFrame00Block1416_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1416[255]!).singletonWord<(rawFrame00Block1417[0]!).singletonWord
            have hs : rawFrame00Block1416.size=256 := beq_iff_eq.mp rawFrame00Block1416_size_checked
            have hh := of_decide_eq_true rawFrame00Block1417_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1417[255]!).singletonWord<(rawFrame00Block1418[0]!).singletonWord
            have hs : rawFrame00Block1417.size=256 := beq_iff_eq.mp rawFrame00Block1417_size_checked
            have hh := of_decide_eq_true rawFrame00Block1418_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1418[255]!).singletonWord<(rawFrame00Block1419[0]!).singletonWord
            have hs : rawFrame00Block1418.size=256 := beq_iff_eq.mp rawFrame00Block1418_size_checked
            have hh := of_decide_eq_true rawFrame00Block1419_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1419[255]!).singletonWord<(rawFrame00Block1420[0]!).singletonWord
            have hs : rawFrame00Block1419.size=256 := beq_iff_eq.mp rawFrame00Block1419_size_checked
            have hh := of_decide_eq_true rawFrame00Block1420_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1420[255]!).singletonWord<(rawFrame00Block1421[0]!).singletonWord
            have hs : rawFrame00Block1420.size=256 := beq_iff_eq.mp rawFrame00Block1420_size_checked
            have hh := of_decide_eq_true rawFrame00Block1421_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1421[255]!).singletonWord<(rawFrame00Block1422[0]!).singletonWord
            have hs : rawFrame00Block1421.size=256 := beq_iff_eq.mp rawFrame00Block1421_size_checked
            have hh := of_decide_eq_true rawFrame00Block1422_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1422[255]!).singletonWord<(rawFrame00Block1423[0]!).singletonWord
            have hs : rawFrame00Block1422.size=256 := beq_iff_eq.mp rawFrame00Block1422_size_checked
            have hh := of_decide_eq_true rawFrame00Block1423_boundary_checked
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
            change (rawFrame00Block1423[255]!).singletonWord<(rawFrame00Block1424[0]!).singletonWord
            have hs : rawFrame00Block1423.size=256 := beq_iff_eq.mp rawFrame00Block1423_size_checked
            have hh := of_decide_eq_true rawFrame00Block1424_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1424[255]!).singletonWord<(rawFrame00Block1425[0]!).singletonWord
            have hs : rawFrame00Block1424.size=256 := beq_iff_eq.mp rawFrame00Block1424_size_checked
            have hh := of_decide_eq_true rawFrame00Block1425_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1425[255]!).singletonWord<(rawFrame00Block1426[0]!).singletonWord
            have hs : rawFrame00Block1425.size=256 := beq_iff_eq.mp rawFrame00Block1425_size_checked
            have hh := of_decide_eq_true rawFrame00Block1426_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1426[255]!).singletonWord<(rawFrame00Block1427[0]!).singletonWord
            have hs : rawFrame00Block1426.size=256 := beq_iff_eq.mp rawFrame00Block1426_size_checked
            have hh := of_decide_eq_true rawFrame00Block1427_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1427[255]!).singletonWord<(rawFrame00Block1428[0]!).singletonWord
            have hs : rawFrame00Block1427.size=256 := beq_iff_eq.mp rawFrame00Block1427_size_checked
            have hh := of_decide_eq_true rawFrame00Block1428_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1428[255]!).singletonWord<(rawFrame00Block1429[0]!).singletonWord
            have hs : rawFrame00Block1428.size=256 := beq_iff_eq.mp rawFrame00Block1428_size_checked
            have hh := of_decide_eq_true rawFrame00Block1429_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1429[255]!).singletonWord<(rawFrame00Block1430[0]!).singletonWord
            have hs : rawFrame00Block1429.size=256 := beq_iff_eq.mp rawFrame00Block1429_size_checked
            have hh := of_decide_eq_true rawFrame00Block1430_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1430[255]!).singletonWord<(rawFrame00Block1431[0]!).singletonWord
            have hs : rawFrame00Block1430.size=256 := beq_iff_eq.mp rawFrame00Block1430_size_checked
            have hh := of_decide_eq_true rawFrame00Block1431_boundary_checked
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
            change (rawFrame00Block1431[255]!).singletonWord<(rawFrame00Block1432[0]!).singletonWord
            have hs : rawFrame00Block1431.size=256 := beq_iff_eq.mp rawFrame00Block1431_size_checked
            have hh := of_decide_eq_true rawFrame00Block1432_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1432[255]!).singletonWord<(rawFrame00Block1433[0]!).singletonWord
            have hs : rawFrame00Block1432.size=256 := beq_iff_eq.mp rawFrame00Block1432_size_checked
            have hh := of_decide_eq_true rawFrame00Block1433_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1433[255]!).singletonWord<(rawFrame00Block1434[0]!).singletonWord
            have hs : rawFrame00Block1433.size=256 := beq_iff_eq.mp rawFrame00Block1433_size_checked
            have hh := of_decide_eq_true rawFrame00Block1434_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1434[255]!).singletonWord<(rawFrame00Block1435[0]!).singletonWord
            have hs : rawFrame00Block1434.size=256 := beq_iff_eq.mp rawFrame00Block1434_size_checked
            have hh := of_decide_eq_true rawFrame00Block1435_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1435[255]!).singletonWord<(rawFrame00Block1436[0]!).singletonWord
            have hs : rawFrame00Block1435.size=256 := beq_iff_eq.mp rawFrame00Block1435_size_checked
            have hh := of_decide_eq_true rawFrame00Block1436_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1436[255]!).singletonWord<(rawFrame00Block1437[0]!).singletonWord
            have hs : rawFrame00Block1436.size=256 := beq_iff_eq.mp rawFrame00Block1436_size_checked
            have hh := of_decide_eq_true rawFrame00Block1437_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1437[255]!).singletonWord<(rawFrame00Block1438[0]!).singletonWord
            have hs : rawFrame00Block1437.size=256 := beq_iff_eq.mp rawFrame00Block1437_size_checked
            have hh := of_decide_eq_true rawFrame00Block1438_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1438[255]!).singletonWord<(rawFrame00Block1439[0]!).singletonWord
            have hs : rawFrame00Block1438.size=256 := beq_iff_eq.mp rawFrame00Block1438_size_checked
            have hh := of_decide_eq_true rawFrame00Block1439_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00044_checked
#print axioms RawPart00044_size
#print axioms RawPart00044_boundary

end TanukiP62.RawSyndromeCover.CertificateData

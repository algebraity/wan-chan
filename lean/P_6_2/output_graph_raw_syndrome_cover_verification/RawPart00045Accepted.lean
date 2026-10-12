import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00045Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part045Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part044Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00045_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00045Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1440=true
              exact rawFrame00Block1440_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1441=true
              exact rawFrame00Block1441_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1442=true
              exact rawFrame00Block1442_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1443=true
              exact rawFrame00Block1443_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1444=true
              exact rawFrame00Block1444_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1445=true
              exact rawFrame00Block1445_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1446=true
              exact rawFrame00Block1446_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1447=true
              exact rawFrame00Block1447_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1448=true
              exact rawFrame00Block1448_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1449=true
              exact rawFrame00Block1449_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1450=true
              exact rawFrame00Block1450_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1451=true
              exact rawFrame00Block1451_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1452=true
              exact rawFrame00Block1452_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1453=true
              exact rawFrame00Block1453_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1454=true
              exact rawFrame00Block1454_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1455=true
              exact rawFrame00Block1455_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1456=true
              exact rawFrame00Block1456_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1457=true
              exact rawFrame00Block1457_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1458=true
              exact rawFrame00Block1458_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1459=true
              exact rawFrame00Block1459_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1460=true
              exact rawFrame00Block1460_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1461=true
              exact rawFrame00Block1461_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1462=true
              exact rawFrame00Block1462_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1463=true
              exact rawFrame00Block1463_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1464=true
              exact rawFrame00Block1464_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1465=true
              exact rawFrame00Block1465_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1466=true
              exact rawFrame00Block1466_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1467=true
              exact rawFrame00Block1467_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1468=true
              exact rawFrame00Block1468_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1469=true
              exact rawFrame00Block1469_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1470=true
              exact rawFrame00Block1470_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1471=true
              exact rawFrame00Block1471_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00045Lookup b)=true
    rw [show rawPart00045Lookup b=#[] by simp only [rawPart00045Lookup,if_neg hc]]
    rfl

theorem RawPart00045_size (b : Nat) (hb : b<32) : (rawPart00045Lookup b).size=min 256 (1562275-256*(1440+b)) := by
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
              change rawFrame00Block1440.size=min 256 (1562275-256*(1440+0))
              have he : min 256 (1562275-256*(1440+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1440_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1441.size=min 256 (1562275-256*(1440+1))
              have he : min 256 (1562275-256*(1440+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1441_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1442.size=min 256 (1562275-256*(1440+2))
              have he : min 256 (1562275-256*(1440+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1442_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1443.size=min 256 (1562275-256*(1440+3))
              have he : min 256 (1562275-256*(1440+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1443_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1444.size=min 256 (1562275-256*(1440+4))
              have he : min 256 (1562275-256*(1440+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1444_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1445.size=min 256 (1562275-256*(1440+5))
              have he : min 256 (1562275-256*(1440+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1445_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1446.size=min 256 (1562275-256*(1440+6))
              have he : min 256 (1562275-256*(1440+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1446_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1447.size=min 256 (1562275-256*(1440+7))
              have he : min 256 (1562275-256*(1440+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1447_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1448.size=min 256 (1562275-256*(1440+8))
              have he : min 256 (1562275-256*(1440+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1448_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1449.size=min 256 (1562275-256*(1440+9))
              have he : min 256 (1562275-256*(1440+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1449_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1450.size=min 256 (1562275-256*(1440+10))
              have he : min 256 (1562275-256*(1440+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1450_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1451.size=min 256 (1562275-256*(1440+11))
              have he : min 256 (1562275-256*(1440+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1451_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1452.size=min 256 (1562275-256*(1440+12))
              have he : min 256 (1562275-256*(1440+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1452_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1453.size=min 256 (1562275-256*(1440+13))
              have he : min 256 (1562275-256*(1440+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1453_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1454.size=min 256 (1562275-256*(1440+14))
              have he : min 256 (1562275-256*(1440+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1454_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1455.size=min 256 (1562275-256*(1440+15))
              have he : min 256 (1562275-256*(1440+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1455_size_checked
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
              change rawFrame00Block1456.size=min 256 (1562275-256*(1440+16))
              have he : min 256 (1562275-256*(1440+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1456_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1457.size=min 256 (1562275-256*(1440+17))
              have he : min 256 (1562275-256*(1440+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1457_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1458.size=min 256 (1562275-256*(1440+18))
              have he : min 256 (1562275-256*(1440+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1458_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1459.size=min 256 (1562275-256*(1440+19))
              have he : min 256 (1562275-256*(1440+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1459_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1460.size=min 256 (1562275-256*(1440+20))
              have he : min 256 (1562275-256*(1440+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1460_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1461.size=min 256 (1562275-256*(1440+21))
              have he : min 256 (1562275-256*(1440+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1461_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1462.size=min 256 (1562275-256*(1440+22))
              have he : min 256 (1562275-256*(1440+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1462_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1463.size=min 256 (1562275-256*(1440+23))
              have he : min 256 (1562275-256*(1440+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1463_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1464.size=min 256 (1562275-256*(1440+24))
              have he : min 256 (1562275-256*(1440+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1464_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1465.size=min 256 (1562275-256*(1440+25))
              have he : min 256 (1562275-256*(1440+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1465_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1466.size=min 256 (1562275-256*(1440+26))
              have he : min 256 (1562275-256*(1440+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1466_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1467.size=min 256 (1562275-256*(1440+27))
              have he : min 256 (1562275-256*(1440+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1467_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1468.size=min 256 (1562275-256*(1440+28))
              have he : min 256 (1562275-256*(1440+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1468_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1469.size=min 256 (1562275-256*(1440+29))
              have he : min 256 (1562275-256*(1440+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1469_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1470.size=min 256 (1562275-256*(1440+30))
              have he : min 256 (1562275-256*(1440+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1470_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1471.size=min 256 (1562275-256*(1440+31))
              have he : min 256 (1562275-256*(1440+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1471_size_checked
  ·
    have he : 1562275≤256*(1440+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00045Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00045_boundary (b : Nat) (hb : b<32) (hpos : 0<1440+b) (hactive : 256*(1440+b)<1562275) :
    ((if b=0 then rawPart00045Previous else rawPart00045Lookup (b-1))[255]!).singletonWord <
      ((rawPart00045Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1439[255]!).singletonWord<(rawFrame00Block1440[0]!).singletonWord
            have hs : rawFrame00Block1439.size=256 := beq_iff_eq.mp rawFrame00Block1439_size_checked
            have hh := of_decide_eq_true rawFrame00Block1440_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1440[255]!).singletonWord<(rawFrame00Block1441[0]!).singletonWord
            have hs : rawFrame00Block1440.size=256 := beq_iff_eq.mp rawFrame00Block1440_size_checked
            have hh := of_decide_eq_true rawFrame00Block1441_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1441[255]!).singletonWord<(rawFrame00Block1442[0]!).singletonWord
            have hs : rawFrame00Block1441.size=256 := beq_iff_eq.mp rawFrame00Block1441_size_checked
            have hh := of_decide_eq_true rawFrame00Block1442_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1442[255]!).singletonWord<(rawFrame00Block1443[0]!).singletonWord
            have hs : rawFrame00Block1442.size=256 := beq_iff_eq.mp rawFrame00Block1442_size_checked
            have hh := of_decide_eq_true rawFrame00Block1443_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1443[255]!).singletonWord<(rawFrame00Block1444[0]!).singletonWord
            have hs : rawFrame00Block1443.size=256 := beq_iff_eq.mp rawFrame00Block1443_size_checked
            have hh := of_decide_eq_true rawFrame00Block1444_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1444[255]!).singletonWord<(rawFrame00Block1445[0]!).singletonWord
            have hs : rawFrame00Block1444.size=256 := beq_iff_eq.mp rawFrame00Block1444_size_checked
            have hh := of_decide_eq_true rawFrame00Block1445_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1445[255]!).singletonWord<(rawFrame00Block1446[0]!).singletonWord
            have hs : rawFrame00Block1445.size=256 := beq_iff_eq.mp rawFrame00Block1445_size_checked
            have hh := of_decide_eq_true rawFrame00Block1446_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1446[255]!).singletonWord<(rawFrame00Block1447[0]!).singletonWord
            have hs : rawFrame00Block1446.size=256 := beq_iff_eq.mp rawFrame00Block1446_size_checked
            have hh := of_decide_eq_true rawFrame00Block1447_boundary_checked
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
            change (rawFrame00Block1447[255]!).singletonWord<(rawFrame00Block1448[0]!).singletonWord
            have hs : rawFrame00Block1447.size=256 := beq_iff_eq.mp rawFrame00Block1447_size_checked
            have hh := of_decide_eq_true rawFrame00Block1448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1448[255]!).singletonWord<(rawFrame00Block1449[0]!).singletonWord
            have hs : rawFrame00Block1448.size=256 := beq_iff_eq.mp rawFrame00Block1448_size_checked
            have hh := of_decide_eq_true rawFrame00Block1449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1449[255]!).singletonWord<(rawFrame00Block1450[0]!).singletonWord
            have hs : rawFrame00Block1449.size=256 := beq_iff_eq.mp rawFrame00Block1449_size_checked
            have hh := of_decide_eq_true rawFrame00Block1450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1450[255]!).singletonWord<(rawFrame00Block1451[0]!).singletonWord
            have hs : rawFrame00Block1450.size=256 := beq_iff_eq.mp rawFrame00Block1450_size_checked
            have hh := of_decide_eq_true rawFrame00Block1451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1451[255]!).singletonWord<(rawFrame00Block1452[0]!).singletonWord
            have hs : rawFrame00Block1451.size=256 := beq_iff_eq.mp rawFrame00Block1451_size_checked
            have hh := of_decide_eq_true rawFrame00Block1452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1452[255]!).singletonWord<(rawFrame00Block1453[0]!).singletonWord
            have hs : rawFrame00Block1452.size=256 := beq_iff_eq.mp rawFrame00Block1452_size_checked
            have hh := of_decide_eq_true rawFrame00Block1453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1453[255]!).singletonWord<(rawFrame00Block1454[0]!).singletonWord
            have hs : rawFrame00Block1453.size=256 := beq_iff_eq.mp rawFrame00Block1453_size_checked
            have hh := of_decide_eq_true rawFrame00Block1454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1454[255]!).singletonWord<(rawFrame00Block1455[0]!).singletonWord
            have hs : rawFrame00Block1454.size=256 := beq_iff_eq.mp rawFrame00Block1454_size_checked
            have hh := of_decide_eq_true rawFrame00Block1455_boundary_checked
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
            change (rawFrame00Block1455[255]!).singletonWord<(rawFrame00Block1456[0]!).singletonWord
            have hs : rawFrame00Block1455.size=256 := beq_iff_eq.mp rawFrame00Block1455_size_checked
            have hh := of_decide_eq_true rawFrame00Block1456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1456[255]!).singletonWord<(rawFrame00Block1457[0]!).singletonWord
            have hs : rawFrame00Block1456.size=256 := beq_iff_eq.mp rawFrame00Block1456_size_checked
            have hh := of_decide_eq_true rawFrame00Block1457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1457[255]!).singletonWord<(rawFrame00Block1458[0]!).singletonWord
            have hs : rawFrame00Block1457.size=256 := beq_iff_eq.mp rawFrame00Block1457_size_checked
            have hh := of_decide_eq_true rawFrame00Block1458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1458[255]!).singletonWord<(rawFrame00Block1459[0]!).singletonWord
            have hs : rawFrame00Block1458.size=256 := beq_iff_eq.mp rawFrame00Block1458_size_checked
            have hh := of_decide_eq_true rawFrame00Block1459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1459[255]!).singletonWord<(rawFrame00Block1460[0]!).singletonWord
            have hs : rawFrame00Block1459.size=256 := beq_iff_eq.mp rawFrame00Block1459_size_checked
            have hh := of_decide_eq_true rawFrame00Block1460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1460[255]!).singletonWord<(rawFrame00Block1461[0]!).singletonWord
            have hs : rawFrame00Block1460.size=256 := beq_iff_eq.mp rawFrame00Block1460_size_checked
            have hh := of_decide_eq_true rawFrame00Block1461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1461[255]!).singletonWord<(rawFrame00Block1462[0]!).singletonWord
            have hs : rawFrame00Block1461.size=256 := beq_iff_eq.mp rawFrame00Block1461_size_checked
            have hh := of_decide_eq_true rawFrame00Block1462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1462[255]!).singletonWord<(rawFrame00Block1463[0]!).singletonWord
            have hs : rawFrame00Block1462.size=256 := beq_iff_eq.mp rawFrame00Block1462_size_checked
            have hh := of_decide_eq_true rawFrame00Block1463_boundary_checked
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
            change (rawFrame00Block1463[255]!).singletonWord<(rawFrame00Block1464[0]!).singletonWord
            have hs : rawFrame00Block1463.size=256 := beq_iff_eq.mp rawFrame00Block1463_size_checked
            have hh := of_decide_eq_true rawFrame00Block1464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1464[255]!).singletonWord<(rawFrame00Block1465[0]!).singletonWord
            have hs : rawFrame00Block1464.size=256 := beq_iff_eq.mp rawFrame00Block1464_size_checked
            have hh := of_decide_eq_true rawFrame00Block1465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1465[255]!).singletonWord<(rawFrame00Block1466[0]!).singletonWord
            have hs : rawFrame00Block1465.size=256 := beq_iff_eq.mp rawFrame00Block1465_size_checked
            have hh := of_decide_eq_true rawFrame00Block1466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1466[255]!).singletonWord<(rawFrame00Block1467[0]!).singletonWord
            have hs : rawFrame00Block1466.size=256 := beq_iff_eq.mp rawFrame00Block1466_size_checked
            have hh := of_decide_eq_true rawFrame00Block1467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1467[255]!).singletonWord<(rawFrame00Block1468[0]!).singletonWord
            have hs : rawFrame00Block1467.size=256 := beq_iff_eq.mp rawFrame00Block1467_size_checked
            have hh := of_decide_eq_true rawFrame00Block1468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1468[255]!).singletonWord<(rawFrame00Block1469[0]!).singletonWord
            have hs : rawFrame00Block1468.size=256 := beq_iff_eq.mp rawFrame00Block1468_size_checked
            have hh := of_decide_eq_true rawFrame00Block1469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1469[255]!).singletonWord<(rawFrame00Block1470[0]!).singletonWord
            have hs : rawFrame00Block1469.size=256 := beq_iff_eq.mp rawFrame00Block1469_size_checked
            have hh := of_decide_eq_true rawFrame00Block1470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1470[255]!).singletonWord<(rawFrame00Block1471[0]!).singletonWord
            have hs : rawFrame00Block1470.size=256 := beq_iff_eq.mp rawFrame00Block1470_size_checked
            have hh := of_decide_eq_true rawFrame00Block1471_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00045_checked
#print axioms RawPart00045_size
#print axioms RawPart00045_boundary

end TanukiP62.RawSyndromeCover.CertificateData

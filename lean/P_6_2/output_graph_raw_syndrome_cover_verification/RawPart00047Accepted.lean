import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00047Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part047Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part046Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00047_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00047Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1504=true
              exact rawFrame00Block1504_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1505=true
              exact rawFrame00Block1505_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1506=true
              exact rawFrame00Block1506_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1507=true
              exact rawFrame00Block1507_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1508=true
              exact rawFrame00Block1508_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1509=true
              exact rawFrame00Block1509_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1510=true
              exact rawFrame00Block1510_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1511=true
              exact rawFrame00Block1511_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1512=true
              exact rawFrame00Block1512_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1513=true
              exact rawFrame00Block1513_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1514=true
              exact rawFrame00Block1514_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1515=true
              exact rawFrame00Block1515_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1516=true
              exact rawFrame00Block1516_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1517=true
              exact rawFrame00Block1517_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1518=true
              exact rawFrame00Block1518_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1519=true
              exact rawFrame00Block1519_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1520=true
              exact rawFrame00Block1520_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1521=true
              exact rawFrame00Block1521_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1522=true
              exact rawFrame00Block1522_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1523=true
              exact rawFrame00Block1523_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1524=true
              exact rawFrame00Block1524_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1525=true
              exact rawFrame00Block1525_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1526=true
              exact rawFrame00Block1526_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1527=true
              exact rawFrame00Block1527_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1528=true
              exact rawFrame00Block1528_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1529=true
              exact rawFrame00Block1529_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1530=true
              exact rawFrame00Block1530_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1531=true
              exact rawFrame00Block1531_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1532=true
              exact rawFrame00Block1532_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1533=true
              exact rawFrame00Block1533_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1534=true
              exact rawFrame00Block1534_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1535=true
              exact rawFrame00Block1535_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00047Lookup b)=true
    rw [show rawPart00047Lookup b=#[] by simp only [rawPart00047Lookup,if_neg hc]]
    rfl

theorem RawPart00047_size (b : Nat) (hb : b<32) : (rawPart00047Lookup b).size=min 256 (1562275-256*(1504+b)) := by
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
              change rawFrame00Block1504.size=min 256 (1562275-256*(1504+0))
              have he : min 256 (1562275-256*(1504+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1504_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1505.size=min 256 (1562275-256*(1504+1))
              have he : min 256 (1562275-256*(1504+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1505_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1506.size=min 256 (1562275-256*(1504+2))
              have he : min 256 (1562275-256*(1504+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1506_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1507.size=min 256 (1562275-256*(1504+3))
              have he : min 256 (1562275-256*(1504+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1507_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1508.size=min 256 (1562275-256*(1504+4))
              have he : min 256 (1562275-256*(1504+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1508_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1509.size=min 256 (1562275-256*(1504+5))
              have he : min 256 (1562275-256*(1504+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1509_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1510.size=min 256 (1562275-256*(1504+6))
              have he : min 256 (1562275-256*(1504+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1510_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1511.size=min 256 (1562275-256*(1504+7))
              have he : min 256 (1562275-256*(1504+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1511_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1512.size=min 256 (1562275-256*(1504+8))
              have he : min 256 (1562275-256*(1504+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1512_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1513.size=min 256 (1562275-256*(1504+9))
              have he : min 256 (1562275-256*(1504+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1513_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1514.size=min 256 (1562275-256*(1504+10))
              have he : min 256 (1562275-256*(1504+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1514_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1515.size=min 256 (1562275-256*(1504+11))
              have he : min 256 (1562275-256*(1504+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1515_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1516.size=min 256 (1562275-256*(1504+12))
              have he : min 256 (1562275-256*(1504+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1516_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1517.size=min 256 (1562275-256*(1504+13))
              have he : min 256 (1562275-256*(1504+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1517_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1518.size=min 256 (1562275-256*(1504+14))
              have he : min 256 (1562275-256*(1504+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1518_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1519.size=min 256 (1562275-256*(1504+15))
              have he : min 256 (1562275-256*(1504+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1519_size_checked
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
              change rawFrame00Block1520.size=min 256 (1562275-256*(1504+16))
              have he : min 256 (1562275-256*(1504+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1520_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1521.size=min 256 (1562275-256*(1504+17))
              have he : min 256 (1562275-256*(1504+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1521_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1522.size=min 256 (1562275-256*(1504+18))
              have he : min 256 (1562275-256*(1504+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1522_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1523.size=min 256 (1562275-256*(1504+19))
              have he : min 256 (1562275-256*(1504+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1523_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1524.size=min 256 (1562275-256*(1504+20))
              have he : min 256 (1562275-256*(1504+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1524_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1525.size=min 256 (1562275-256*(1504+21))
              have he : min 256 (1562275-256*(1504+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1525_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1526.size=min 256 (1562275-256*(1504+22))
              have he : min 256 (1562275-256*(1504+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1526_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1527.size=min 256 (1562275-256*(1504+23))
              have he : min 256 (1562275-256*(1504+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1527_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1528.size=min 256 (1562275-256*(1504+24))
              have he : min 256 (1562275-256*(1504+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1528_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1529.size=min 256 (1562275-256*(1504+25))
              have he : min 256 (1562275-256*(1504+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1529_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1530.size=min 256 (1562275-256*(1504+26))
              have he : min 256 (1562275-256*(1504+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1530_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1531.size=min 256 (1562275-256*(1504+27))
              have he : min 256 (1562275-256*(1504+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1531_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1532.size=min 256 (1562275-256*(1504+28))
              have he : min 256 (1562275-256*(1504+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1532_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1533.size=min 256 (1562275-256*(1504+29))
              have he : min 256 (1562275-256*(1504+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1533_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1534.size=min 256 (1562275-256*(1504+30))
              have he : min 256 (1562275-256*(1504+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1534_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1535.size=min 256 (1562275-256*(1504+31))
              have he : min 256 (1562275-256*(1504+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1535_size_checked
  ·
    have he : 1562275≤256*(1504+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00047Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00047_boundary (b : Nat) (hb : b<32) (hpos : 0<1504+b) (hactive : 256*(1504+b)<1562275) :
    ((if b=0 then rawPart00047Previous else rawPart00047Lookup (b-1))[255]!).singletonWord <
      ((rawPart00047Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1503[255]!).singletonWord<(rawFrame00Block1504[0]!).singletonWord
            have hs : rawFrame00Block1503.size=256 := beq_iff_eq.mp rawFrame00Block1503_size_checked
            have hh := of_decide_eq_true rawFrame00Block1504_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1504[255]!).singletonWord<(rawFrame00Block1505[0]!).singletonWord
            have hs : rawFrame00Block1504.size=256 := beq_iff_eq.mp rawFrame00Block1504_size_checked
            have hh := of_decide_eq_true rawFrame00Block1505_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1505[255]!).singletonWord<(rawFrame00Block1506[0]!).singletonWord
            have hs : rawFrame00Block1505.size=256 := beq_iff_eq.mp rawFrame00Block1505_size_checked
            have hh := of_decide_eq_true rawFrame00Block1506_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1506[255]!).singletonWord<(rawFrame00Block1507[0]!).singletonWord
            have hs : rawFrame00Block1506.size=256 := beq_iff_eq.mp rawFrame00Block1506_size_checked
            have hh := of_decide_eq_true rawFrame00Block1507_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1507[255]!).singletonWord<(rawFrame00Block1508[0]!).singletonWord
            have hs : rawFrame00Block1507.size=256 := beq_iff_eq.mp rawFrame00Block1507_size_checked
            have hh := of_decide_eq_true rawFrame00Block1508_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1508[255]!).singletonWord<(rawFrame00Block1509[0]!).singletonWord
            have hs : rawFrame00Block1508.size=256 := beq_iff_eq.mp rawFrame00Block1508_size_checked
            have hh := of_decide_eq_true rawFrame00Block1509_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1509[255]!).singletonWord<(rawFrame00Block1510[0]!).singletonWord
            have hs : rawFrame00Block1509.size=256 := beq_iff_eq.mp rawFrame00Block1509_size_checked
            have hh := of_decide_eq_true rawFrame00Block1510_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1510[255]!).singletonWord<(rawFrame00Block1511[0]!).singletonWord
            have hs : rawFrame00Block1510.size=256 := beq_iff_eq.mp rawFrame00Block1510_size_checked
            have hh := of_decide_eq_true rawFrame00Block1511_boundary_checked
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
            change (rawFrame00Block1511[255]!).singletonWord<(rawFrame00Block1512[0]!).singletonWord
            have hs : rawFrame00Block1511.size=256 := beq_iff_eq.mp rawFrame00Block1511_size_checked
            have hh := of_decide_eq_true rawFrame00Block1512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1512[255]!).singletonWord<(rawFrame00Block1513[0]!).singletonWord
            have hs : rawFrame00Block1512.size=256 := beq_iff_eq.mp rawFrame00Block1512_size_checked
            have hh := of_decide_eq_true rawFrame00Block1513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1513[255]!).singletonWord<(rawFrame00Block1514[0]!).singletonWord
            have hs : rawFrame00Block1513.size=256 := beq_iff_eq.mp rawFrame00Block1513_size_checked
            have hh := of_decide_eq_true rawFrame00Block1514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1514[255]!).singletonWord<(rawFrame00Block1515[0]!).singletonWord
            have hs : rawFrame00Block1514.size=256 := beq_iff_eq.mp rawFrame00Block1514_size_checked
            have hh := of_decide_eq_true rawFrame00Block1515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1515[255]!).singletonWord<(rawFrame00Block1516[0]!).singletonWord
            have hs : rawFrame00Block1515.size=256 := beq_iff_eq.mp rawFrame00Block1515_size_checked
            have hh := of_decide_eq_true rawFrame00Block1516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1516[255]!).singletonWord<(rawFrame00Block1517[0]!).singletonWord
            have hs : rawFrame00Block1516.size=256 := beq_iff_eq.mp rawFrame00Block1516_size_checked
            have hh := of_decide_eq_true rawFrame00Block1517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1517[255]!).singletonWord<(rawFrame00Block1518[0]!).singletonWord
            have hs : rawFrame00Block1517.size=256 := beq_iff_eq.mp rawFrame00Block1517_size_checked
            have hh := of_decide_eq_true rawFrame00Block1518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1518[255]!).singletonWord<(rawFrame00Block1519[0]!).singletonWord
            have hs : rawFrame00Block1518.size=256 := beq_iff_eq.mp rawFrame00Block1518_size_checked
            have hh := of_decide_eq_true rawFrame00Block1519_boundary_checked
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
            change (rawFrame00Block1519[255]!).singletonWord<(rawFrame00Block1520[0]!).singletonWord
            have hs : rawFrame00Block1519.size=256 := beq_iff_eq.mp rawFrame00Block1519_size_checked
            have hh := of_decide_eq_true rawFrame00Block1520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1520[255]!).singletonWord<(rawFrame00Block1521[0]!).singletonWord
            have hs : rawFrame00Block1520.size=256 := beq_iff_eq.mp rawFrame00Block1520_size_checked
            have hh := of_decide_eq_true rawFrame00Block1521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1521[255]!).singletonWord<(rawFrame00Block1522[0]!).singletonWord
            have hs : rawFrame00Block1521.size=256 := beq_iff_eq.mp rawFrame00Block1521_size_checked
            have hh := of_decide_eq_true rawFrame00Block1522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1522[255]!).singletonWord<(rawFrame00Block1523[0]!).singletonWord
            have hs : rawFrame00Block1522.size=256 := beq_iff_eq.mp rawFrame00Block1522_size_checked
            have hh := of_decide_eq_true rawFrame00Block1523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1523[255]!).singletonWord<(rawFrame00Block1524[0]!).singletonWord
            have hs : rawFrame00Block1523.size=256 := beq_iff_eq.mp rawFrame00Block1523_size_checked
            have hh := of_decide_eq_true rawFrame00Block1524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1524[255]!).singletonWord<(rawFrame00Block1525[0]!).singletonWord
            have hs : rawFrame00Block1524.size=256 := beq_iff_eq.mp rawFrame00Block1524_size_checked
            have hh := of_decide_eq_true rawFrame00Block1525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1525[255]!).singletonWord<(rawFrame00Block1526[0]!).singletonWord
            have hs : rawFrame00Block1525.size=256 := beq_iff_eq.mp rawFrame00Block1525_size_checked
            have hh := of_decide_eq_true rawFrame00Block1526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1526[255]!).singletonWord<(rawFrame00Block1527[0]!).singletonWord
            have hs : rawFrame00Block1526.size=256 := beq_iff_eq.mp rawFrame00Block1526_size_checked
            have hh := of_decide_eq_true rawFrame00Block1527_boundary_checked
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
            change (rawFrame00Block1527[255]!).singletonWord<(rawFrame00Block1528[0]!).singletonWord
            have hs : rawFrame00Block1527.size=256 := beq_iff_eq.mp rawFrame00Block1527_size_checked
            have hh := of_decide_eq_true rawFrame00Block1528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1528[255]!).singletonWord<(rawFrame00Block1529[0]!).singletonWord
            have hs : rawFrame00Block1528.size=256 := beq_iff_eq.mp rawFrame00Block1528_size_checked
            have hh := of_decide_eq_true rawFrame00Block1529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1529[255]!).singletonWord<(rawFrame00Block1530[0]!).singletonWord
            have hs : rawFrame00Block1529.size=256 := beq_iff_eq.mp rawFrame00Block1529_size_checked
            have hh := of_decide_eq_true rawFrame00Block1530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1530[255]!).singletonWord<(rawFrame00Block1531[0]!).singletonWord
            have hs : rawFrame00Block1530.size=256 := beq_iff_eq.mp rawFrame00Block1530_size_checked
            have hh := of_decide_eq_true rawFrame00Block1531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1531[255]!).singletonWord<(rawFrame00Block1532[0]!).singletonWord
            have hs : rawFrame00Block1531.size=256 := beq_iff_eq.mp rawFrame00Block1531_size_checked
            have hh := of_decide_eq_true rawFrame00Block1532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1532[255]!).singletonWord<(rawFrame00Block1533[0]!).singletonWord
            have hs : rawFrame00Block1532.size=256 := beq_iff_eq.mp rawFrame00Block1532_size_checked
            have hh := of_decide_eq_true rawFrame00Block1533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1533[255]!).singletonWord<(rawFrame00Block1534[0]!).singletonWord
            have hs : rawFrame00Block1533.size=256 := beq_iff_eq.mp rawFrame00Block1533_size_checked
            have hh := of_decide_eq_true rawFrame00Block1534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1534[255]!).singletonWord<(rawFrame00Block1535[0]!).singletonWord
            have hs : rawFrame00Block1534.size=256 := beq_iff_eq.mp rawFrame00Block1534_size_checked
            have hh := of_decide_eq_true rawFrame00Block1535_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00047_checked
#print axioms RawPart00047_size
#print axioms RawPart00047_boundary

end TanukiP62.RawSyndromeCover.CertificateData

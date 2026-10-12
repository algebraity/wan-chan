import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00046Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part046Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part045Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00046_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00046Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1472=true
              exact rawFrame00Block1472_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1473=true
              exact rawFrame00Block1473_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1474=true
              exact rawFrame00Block1474_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1475=true
              exact rawFrame00Block1475_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1476=true
              exact rawFrame00Block1476_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1477=true
              exact rawFrame00Block1477_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1478=true
              exact rawFrame00Block1478_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1479=true
              exact rawFrame00Block1479_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1480=true
              exact rawFrame00Block1480_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1481=true
              exact rawFrame00Block1481_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1482=true
              exact rawFrame00Block1482_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1483=true
              exact rawFrame00Block1483_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1484=true
              exact rawFrame00Block1484_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1485=true
              exact rawFrame00Block1485_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1486=true
              exact rawFrame00Block1486_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1487=true
              exact rawFrame00Block1487_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1488=true
              exact rawFrame00Block1488_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1489=true
              exact rawFrame00Block1489_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1490=true
              exact rawFrame00Block1490_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1491=true
              exact rawFrame00Block1491_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1492=true
              exact rawFrame00Block1492_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1493=true
              exact rawFrame00Block1493_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1494=true
              exact rawFrame00Block1494_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1495=true
              exact rawFrame00Block1495_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1496=true
              exact rawFrame00Block1496_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1497=true
              exact rawFrame00Block1497_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1498=true
              exact rawFrame00Block1498_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1499=true
              exact rawFrame00Block1499_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1500=true
              exact rawFrame00Block1500_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1501=true
              exact rawFrame00Block1501_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1502=true
              exact rawFrame00Block1502_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1503=true
              exact rawFrame00Block1503_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00046Lookup b)=true
    rw [show rawPart00046Lookup b=#[] by simp only [rawPart00046Lookup,if_neg hc]]
    rfl

theorem RawPart00046_size (b : Nat) (hb : b<32) : (rawPart00046Lookup b).size=min 256 (1562275-256*(1472+b)) := by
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
              change rawFrame00Block1472.size=min 256 (1562275-256*(1472+0))
              have he : min 256 (1562275-256*(1472+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1472_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1473.size=min 256 (1562275-256*(1472+1))
              have he : min 256 (1562275-256*(1472+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1473_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1474.size=min 256 (1562275-256*(1472+2))
              have he : min 256 (1562275-256*(1472+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1474_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1475.size=min 256 (1562275-256*(1472+3))
              have he : min 256 (1562275-256*(1472+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1475_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1476.size=min 256 (1562275-256*(1472+4))
              have he : min 256 (1562275-256*(1472+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1476_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1477.size=min 256 (1562275-256*(1472+5))
              have he : min 256 (1562275-256*(1472+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1477_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1478.size=min 256 (1562275-256*(1472+6))
              have he : min 256 (1562275-256*(1472+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1478_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1479.size=min 256 (1562275-256*(1472+7))
              have he : min 256 (1562275-256*(1472+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1479_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1480.size=min 256 (1562275-256*(1472+8))
              have he : min 256 (1562275-256*(1472+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1480_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1481.size=min 256 (1562275-256*(1472+9))
              have he : min 256 (1562275-256*(1472+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1481_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1482.size=min 256 (1562275-256*(1472+10))
              have he : min 256 (1562275-256*(1472+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1482_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1483.size=min 256 (1562275-256*(1472+11))
              have he : min 256 (1562275-256*(1472+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1483_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1484.size=min 256 (1562275-256*(1472+12))
              have he : min 256 (1562275-256*(1472+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1484_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1485.size=min 256 (1562275-256*(1472+13))
              have he : min 256 (1562275-256*(1472+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1485_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1486.size=min 256 (1562275-256*(1472+14))
              have he : min 256 (1562275-256*(1472+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1486_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1487.size=min 256 (1562275-256*(1472+15))
              have he : min 256 (1562275-256*(1472+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1487_size_checked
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
              change rawFrame00Block1488.size=min 256 (1562275-256*(1472+16))
              have he : min 256 (1562275-256*(1472+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1488_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1489.size=min 256 (1562275-256*(1472+17))
              have he : min 256 (1562275-256*(1472+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1489_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1490.size=min 256 (1562275-256*(1472+18))
              have he : min 256 (1562275-256*(1472+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1490_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1491.size=min 256 (1562275-256*(1472+19))
              have he : min 256 (1562275-256*(1472+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1491_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1492.size=min 256 (1562275-256*(1472+20))
              have he : min 256 (1562275-256*(1472+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1492_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1493.size=min 256 (1562275-256*(1472+21))
              have he : min 256 (1562275-256*(1472+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1493_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1494.size=min 256 (1562275-256*(1472+22))
              have he : min 256 (1562275-256*(1472+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1494_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1495.size=min 256 (1562275-256*(1472+23))
              have he : min 256 (1562275-256*(1472+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1495_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1496.size=min 256 (1562275-256*(1472+24))
              have he : min 256 (1562275-256*(1472+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1496_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1497.size=min 256 (1562275-256*(1472+25))
              have he : min 256 (1562275-256*(1472+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1497_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1498.size=min 256 (1562275-256*(1472+26))
              have he : min 256 (1562275-256*(1472+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1498_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1499.size=min 256 (1562275-256*(1472+27))
              have he : min 256 (1562275-256*(1472+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1499_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1500.size=min 256 (1562275-256*(1472+28))
              have he : min 256 (1562275-256*(1472+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1500_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1501.size=min 256 (1562275-256*(1472+29))
              have he : min 256 (1562275-256*(1472+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1501_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1502.size=min 256 (1562275-256*(1472+30))
              have he : min 256 (1562275-256*(1472+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1502_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1503.size=min 256 (1562275-256*(1472+31))
              have he : min 256 (1562275-256*(1472+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1503_size_checked
  ·
    have he : 1562275≤256*(1472+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00046Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00046_boundary (b : Nat) (hb : b<32) (hpos : 0<1472+b) (hactive : 256*(1472+b)<1562275) :
    ((if b=0 then rawPart00046Previous else rawPart00046Lookup (b-1))[255]!).singletonWord <
      ((rawPart00046Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1471[255]!).singletonWord<(rawFrame00Block1472[0]!).singletonWord
            have hs : rawFrame00Block1471.size=256 := beq_iff_eq.mp rawFrame00Block1471_size_checked
            have hh := of_decide_eq_true rawFrame00Block1472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1472[255]!).singletonWord<(rawFrame00Block1473[0]!).singletonWord
            have hs : rawFrame00Block1472.size=256 := beq_iff_eq.mp rawFrame00Block1472_size_checked
            have hh := of_decide_eq_true rawFrame00Block1473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1473[255]!).singletonWord<(rawFrame00Block1474[0]!).singletonWord
            have hs : rawFrame00Block1473.size=256 := beq_iff_eq.mp rawFrame00Block1473_size_checked
            have hh := of_decide_eq_true rawFrame00Block1474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1474[255]!).singletonWord<(rawFrame00Block1475[0]!).singletonWord
            have hs : rawFrame00Block1474.size=256 := beq_iff_eq.mp rawFrame00Block1474_size_checked
            have hh := of_decide_eq_true rawFrame00Block1475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1475[255]!).singletonWord<(rawFrame00Block1476[0]!).singletonWord
            have hs : rawFrame00Block1475.size=256 := beq_iff_eq.mp rawFrame00Block1475_size_checked
            have hh := of_decide_eq_true rawFrame00Block1476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1476[255]!).singletonWord<(rawFrame00Block1477[0]!).singletonWord
            have hs : rawFrame00Block1476.size=256 := beq_iff_eq.mp rawFrame00Block1476_size_checked
            have hh := of_decide_eq_true rawFrame00Block1477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1477[255]!).singletonWord<(rawFrame00Block1478[0]!).singletonWord
            have hs : rawFrame00Block1477.size=256 := beq_iff_eq.mp rawFrame00Block1477_size_checked
            have hh := of_decide_eq_true rawFrame00Block1478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1478[255]!).singletonWord<(rawFrame00Block1479[0]!).singletonWord
            have hs : rawFrame00Block1478.size=256 := beq_iff_eq.mp rawFrame00Block1478_size_checked
            have hh := of_decide_eq_true rawFrame00Block1479_boundary_checked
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
            change (rawFrame00Block1479[255]!).singletonWord<(rawFrame00Block1480[0]!).singletonWord
            have hs : rawFrame00Block1479.size=256 := beq_iff_eq.mp rawFrame00Block1479_size_checked
            have hh := of_decide_eq_true rawFrame00Block1480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1480[255]!).singletonWord<(rawFrame00Block1481[0]!).singletonWord
            have hs : rawFrame00Block1480.size=256 := beq_iff_eq.mp rawFrame00Block1480_size_checked
            have hh := of_decide_eq_true rawFrame00Block1481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1481[255]!).singletonWord<(rawFrame00Block1482[0]!).singletonWord
            have hs : rawFrame00Block1481.size=256 := beq_iff_eq.mp rawFrame00Block1481_size_checked
            have hh := of_decide_eq_true rawFrame00Block1482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1482[255]!).singletonWord<(rawFrame00Block1483[0]!).singletonWord
            have hs : rawFrame00Block1482.size=256 := beq_iff_eq.mp rawFrame00Block1482_size_checked
            have hh := of_decide_eq_true rawFrame00Block1483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1483[255]!).singletonWord<(rawFrame00Block1484[0]!).singletonWord
            have hs : rawFrame00Block1483.size=256 := beq_iff_eq.mp rawFrame00Block1483_size_checked
            have hh := of_decide_eq_true rawFrame00Block1484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1484[255]!).singletonWord<(rawFrame00Block1485[0]!).singletonWord
            have hs : rawFrame00Block1484.size=256 := beq_iff_eq.mp rawFrame00Block1484_size_checked
            have hh := of_decide_eq_true rawFrame00Block1485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1485[255]!).singletonWord<(rawFrame00Block1486[0]!).singletonWord
            have hs : rawFrame00Block1485.size=256 := beq_iff_eq.mp rawFrame00Block1485_size_checked
            have hh := of_decide_eq_true rawFrame00Block1486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1486[255]!).singletonWord<(rawFrame00Block1487[0]!).singletonWord
            have hs : rawFrame00Block1486.size=256 := beq_iff_eq.mp rawFrame00Block1486_size_checked
            have hh := of_decide_eq_true rawFrame00Block1487_boundary_checked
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
            change (rawFrame00Block1487[255]!).singletonWord<(rawFrame00Block1488[0]!).singletonWord
            have hs : rawFrame00Block1487.size=256 := beq_iff_eq.mp rawFrame00Block1487_size_checked
            have hh := of_decide_eq_true rawFrame00Block1488_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1488[255]!).singletonWord<(rawFrame00Block1489[0]!).singletonWord
            have hs : rawFrame00Block1488.size=256 := beq_iff_eq.mp rawFrame00Block1488_size_checked
            have hh := of_decide_eq_true rawFrame00Block1489_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1489[255]!).singletonWord<(rawFrame00Block1490[0]!).singletonWord
            have hs : rawFrame00Block1489.size=256 := beq_iff_eq.mp rawFrame00Block1489_size_checked
            have hh := of_decide_eq_true rawFrame00Block1490_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1490[255]!).singletonWord<(rawFrame00Block1491[0]!).singletonWord
            have hs : rawFrame00Block1490.size=256 := beq_iff_eq.mp rawFrame00Block1490_size_checked
            have hh := of_decide_eq_true rawFrame00Block1491_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1491[255]!).singletonWord<(rawFrame00Block1492[0]!).singletonWord
            have hs : rawFrame00Block1491.size=256 := beq_iff_eq.mp rawFrame00Block1491_size_checked
            have hh := of_decide_eq_true rawFrame00Block1492_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1492[255]!).singletonWord<(rawFrame00Block1493[0]!).singletonWord
            have hs : rawFrame00Block1492.size=256 := beq_iff_eq.mp rawFrame00Block1492_size_checked
            have hh := of_decide_eq_true rawFrame00Block1493_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1493[255]!).singletonWord<(rawFrame00Block1494[0]!).singletonWord
            have hs : rawFrame00Block1493.size=256 := beq_iff_eq.mp rawFrame00Block1493_size_checked
            have hh := of_decide_eq_true rawFrame00Block1494_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1494[255]!).singletonWord<(rawFrame00Block1495[0]!).singletonWord
            have hs : rawFrame00Block1494.size=256 := beq_iff_eq.mp rawFrame00Block1494_size_checked
            have hh := of_decide_eq_true rawFrame00Block1495_boundary_checked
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
            change (rawFrame00Block1495[255]!).singletonWord<(rawFrame00Block1496[0]!).singletonWord
            have hs : rawFrame00Block1495.size=256 := beq_iff_eq.mp rawFrame00Block1495_size_checked
            have hh := of_decide_eq_true rawFrame00Block1496_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1496[255]!).singletonWord<(rawFrame00Block1497[0]!).singletonWord
            have hs : rawFrame00Block1496.size=256 := beq_iff_eq.mp rawFrame00Block1496_size_checked
            have hh := of_decide_eq_true rawFrame00Block1497_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1497[255]!).singletonWord<(rawFrame00Block1498[0]!).singletonWord
            have hs : rawFrame00Block1497.size=256 := beq_iff_eq.mp rawFrame00Block1497_size_checked
            have hh := of_decide_eq_true rawFrame00Block1498_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1498[255]!).singletonWord<(rawFrame00Block1499[0]!).singletonWord
            have hs : rawFrame00Block1498.size=256 := beq_iff_eq.mp rawFrame00Block1498_size_checked
            have hh := of_decide_eq_true rawFrame00Block1499_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1499[255]!).singletonWord<(rawFrame00Block1500[0]!).singletonWord
            have hs : rawFrame00Block1499.size=256 := beq_iff_eq.mp rawFrame00Block1499_size_checked
            have hh := of_decide_eq_true rawFrame00Block1500_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1500[255]!).singletonWord<(rawFrame00Block1501[0]!).singletonWord
            have hs : rawFrame00Block1500.size=256 := beq_iff_eq.mp rawFrame00Block1500_size_checked
            have hh := of_decide_eq_true rawFrame00Block1501_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1501[255]!).singletonWord<(rawFrame00Block1502[0]!).singletonWord
            have hs : rawFrame00Block1501.size=256 := beq_iff_eq.mp rawFrame00Block1501_size_checked
            have hh := of_decide_eq_true rawFrame00Block1502_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1502[255]!).singletonWord<(rawFrame00Block1503[0]!).singletonWord
            have hs : rawFrame00Block1502.size=256 := beq_iff_eq.mp rawFrame00Block1502_size_checked
            have hh := of_decide_eq_true rawFrame00Block1503_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00046_checked
#print axioms RawPart00046_size
#print axioms RawPart00046_boundary

end TanukiP62.RawSyndromeCover.CertificateData

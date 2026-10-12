import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00049Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part049Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part048Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00049_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00049Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1568=true
              exact rawFrame00Block1568_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1569=true
              exact rawFrame00Block1569_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1570=true
              exact rawFrame00Block1570_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1571=true
              exact rawFrame00Block1571_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1572=true
              exact rawFrame00Block1572_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1573=true
              exact rawFrame00Block1573_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1574=true
              exact rawFrame00Block1574_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1575=true
              exact rawFrame00Block1575_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1576=true
              exact rawFrame00Block1576_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1577=true
              exact rawFrame00Block1577_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1578=true
              exact rawFrame00Block1578_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1579=true
              exact rawFrame00Block1579_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1580=true
              exact rawFrame00Block1580_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1581=true
              exact rawFrame00Block1581_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1582=true
              exact rawFrame00Block1582_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1583=true
              exact rawFrame00Block1583_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1584=true
              exact rawFrame00Block1584_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1585=true
              exact rawFrame00Block1585_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1586=true
              exact rawFrame00Block1586_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1587=true
              exact rawFrame00Block1587_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1588=true
              exact rawFrame00Block1588_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1589=true
              exact rawFrame00Block1589_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1590=true
              exact rawFrame00Block1590_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1591=true
              exact rawFrame00Block1591_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1592=true
              exact rawFrame00Block1592_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1593=true
              exact rawFrame00Block1593_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1594=true
              exact rawFrame00Block1594_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1595=true
              exact rawFrame00Block1595_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1596=true
              exact rawFrame00Block1596_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1597=true
              exact rawFrame00Block1597_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1598=true
              exact rawFrame00Block1598_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1599=true
              exact rawFrame00Block1599_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00049Lookup b)=true
    rw [show rawPart00049Lookup b=#[] by simp only [rawPart00049Lookup,if_neg hc]]
    rfl

theorem RawPart00049_size (b : Nat) (hb : b<32) : (rawPart00049Lookup b).size=min 256 (1562275-256*(1568+b)) := by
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
              change rawFrame00Block1568.size=min 256 (1562275-256*(1568+0))
              have he : min 256 (1562275-256*(1568+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1568_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1569.size=min 256 (1562275-256*(1568+1))
              have he : min 256 (1562275-256*(1568+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1569_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1570.size=min 256 (1562275-256*(1568+2))
              have he : min 256 (1562275-256*(1568+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1570_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1571.size=min 256 (1562275-256*(1568+3))
              have he : min 256 (1562275-256*(1568+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1571_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1572.size=min 256 (1562275-256*(1568+4))
              have he : min 256 (1562275-256*(1568+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1572_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1573.size=min 256 (1562275-256*(1568+5))
              have he : min 256 (1562275-256*(1568+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1573_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1574.size=min 256 (1562275-256*(1568+6))
              have he : min 256 (1562275-256*(1568+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1574_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1575.size=min 256 (1562275-256*(1568+7))
              have he : min 256 (1562275-256*(1568+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1575_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1576.size=min 256 (1562275-256*(1568+8))
              have he : min 256 (1562275-256*(1568+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1576_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1577.size=min 256 (1562275-256*(1568+9))
              have he : min 256 (1562275-256*(1568+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1577_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1578.size=min 256 (1562275-256*(1568+10))
              have he : min 256 (1562275-256*(1568+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1578_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1579.size=min 256 (1562275-256*(1568+11))
              have he : min 256 (1562275-256*(1568+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1579_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1580.size=min 256 (1562275-256*(1568+12))
              have he : min 256 (1562275-256*(1568+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1580_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1581.size=min 256 (1562275-256*(1568+13))
              have he : min 256 (1562275-256*(1568+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1581_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1582.size=min 256 (1562275-256*(1568+14))
              have he : min 256 (1562275-256*(1568+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1582_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1583.size=min 256 (1562275-256*(1568+15))
              have he : min 256 (1562275-256*(1568+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1583_size_checked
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
              change rawFrame00Block1584.size=min 256 (1562275-256*(1568+16))
              have he : min 256 (1562275-256*(1568+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1584_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1585.size=min 256 (1562275-256*(1568+17))
              have he : min 256 (1562275-256*(1568+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1585_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1586.size=min 256 (1562275-256*(1568+18))
              have he : min 256 (1562275-256*(1568+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1586_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1587.size=min 256 (1562275-256*(1568+19))
              have he : min 256 (1562275-256*(1568+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1587_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1588.size=min 256 (1562275-256*(1568+20))
              have he : min 256 (1562275-256*(1568+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1588_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1589.size=min 256 (1562275-256*(1568+21))
              have he : min 256 (1562275-256*(1568+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1589_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1590.size=min 256 (1562275-256*(1568+22))
              have he : min 256 (1562275-256*(1568+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1590_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1591.size=min 256 (1562275-256*(1568+23))
              have he : min 256 (1562275-256*(1568+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1591_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1592.size=min 256 (1562275-256*(1568+24))
              have he : min 256 (1562275-256*(1568+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1592_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1593.size=min 256 (1562275-256*(1568+25))
              have he : min 256 (1562275-256*(1568+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1593_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1594.size=min 256 (1562275-256*(1568+26))
              have he : min 256 (1562275-256*(1568+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1594_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1595.size=min 256 (1562275-256*(1568+27))
              have he : min 256 (1562275-256*(1568+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1595_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1596.size=min 256 (1562275-256*(1568+28))
              have he : min 256 (1562275-256*(1568+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1596_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1597.size=min 256 (1562275-256*(1568+29))
              have he : min 256 (1562275-256*(1568+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1597_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1598.size=min 256 (1562275-256*(1568+30))
              have he : min 256 (1562275-256*(1568+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1598_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1599.size=min 256 (1562275-256*(1568+31))
              have he : min 256 (1562275-256*(1568+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1599_size_checked
  ·
    have he : 1562275≤256*(1568+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00049Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00049_boundary (b : Nat) (hb : b<32) (hpos : 0<1568+b) (hactive : 256*(1568+b)<1562275) :
    ((if b=0 then rawPart00049Previous else rawPart00049Lookup (b-1))[255]!).singletonWord <
      ((rawPart00049Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1567[255]!).singletonWord<(rawFrame00Block1568[0]!).singletonWord
            have hs : rawFrame00Block1567.size=256 := beq_iff_eq.mp rawFrame00Block1567_size_checked
            have hh := of_decide_eq_true rawFrame00Block1568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1568[255]!).singletonWord<(rawFrame00Block1569[0]!).singletonWord
            have hs : rawFrame00Block1568.size=256 := beq_iff_eq.mp rawFrame00Block1568_size_checked
            have hh := of_decide_eq_true rawFrame00Block1569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1569[255]!).singletonWord<(rawFrame00Block1570[0]!).singletonWord
            have hs : rawFrame00Block1569.size=256 := beq_iff_eq.mp rawFrame00Block1569_size_checked
            have hh := of_decide_eq_true rawFrame00Block1570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1570[255]!).singletonWord<(rawFrame00Block1571[0]!).singletonWord
            have hs : rawFrame00Block1570.size=256 := beq_iff_eq.mp rawFrame00Block1570_size_checked
            have hh := of_decide_eq_true rawFrame00Block1571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1571[255]!).singletonWord<(rawFrame00Block1572[0]!).singletonWord
            have hs : rawFrame00Block1571.size=256 := beq_iff_eq.mp rawFrame00Block1571_size_checked
            have hh := of_decide_eq_true rawFrame00Block1572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1572[255]!).singletonWord<(rawFrame00Block1573[0]!).singletonWord
            have hs : rawFrame00Block1572.size=256 := beq_iff_eq.mp rawFrame00Block1572_size_checked
            have hh := of_decide_eq_true rawFrame00Block1573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1573[255]!).singletonWord<(rawFrame00Block1574[0]!).singletonWord
            have hs : rawFrame00Block1573.size=256 := beq_iff_eq.mp rawFrame00Block1573_size_checked
            have hh := of_decide_eq_true rawFrame00Block1574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1574[255]!).singletonWord<(rawFrame00Block1575[0]!).singletonWord
            have hs : rawFrame00Block1574.size=256 := beq_iff_eq.mp rawFrame00Block1574_size_checked
            have hh := of_decide_eq_true rawFrame00Block1575_boundary_checked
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
            change (rawFrame00Block1575[255]!).singletonWord<(rawFrame00Block1576[0]!).singletonWord
            have hs : rawFrame00Block1575.size=256 := beq_iff_eq.mp rawFrame00Block1575_size_checked
            have hh := of_decide_eq_true rawFrame00Block1576_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1576[255]!).singletonWord<(rawFrame00Block1577[0]!).singletonWord
            have hs : rawFrame00Block1576.size=256 := beq_iff_eq.mp rawFrame00Block1576_size_checked
            have hh := of_decide_eq_true rawFrame00Block1577_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1577[255]!).singletonWord<(rawFrame00Block1578[0]!).singletonWord
            have hs : rawFrame00Block1577.size=256 := beq_iff_eq.mp rawFrame00Block1577_size_checked
            have hh := of_decide_eq_true rawFrame00Block1578_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1578[255]!).singletonWord<(rawFrame00Block1579[0]!).singletonWord
            have hs : rawFrame00Block1578.size=256 := beq_iff_eq.mp rawFrame00Block1578_size_checked
            have hh := of_decide_eq_true rawFrame00Block1579_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1579[255]!).singletonWord<(rawFrame00Block1580[0]!).singletonWord
            have hs : rawFrame00Block1579.size=256 := beq_iff_eq.mp rawFrame00Block1579_size_checked
            have hh := of_decide_eq_true rawFrame00Block1580_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1580[255]!).singletonWord<(rawFrame00Block1581[0]!).singletonWord
            have hs : rawFrame00Block1580.size=256 := beq_iff_eq.mp rawFrame00Block1580_size_checked
            have hh := of_decide_eq_true rawFrame00Block1581_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1581[255]!).singletonWord<(rawFrame00Block1582[0]!).singletonWord
            have hs : rawFrame00Block1581.size=256 := beq_iff_eq.mp rawFrame00Block1581_size_checked
            have hh := of_decide_eq_true rawFrame00Block1582_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1582[255]!).singletonWord<(rawFrame00Block1583[0]!).singletonWord
            have hs : rawFrame00Block1582.size=256 := beq_iff_eq.mp rawFrame00Block1582_size_checked
            have hh := of_decide_eq_true rawFrame00Block1583_boundary_checked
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
            change (rawFrame00Block1583[255]!).singletonWord<(rawFrame00Block1584[0]!).singletonWord
            have hs : rawFrame00Block1583.size=256 := beq_iff_eq.mp rawFrame00Block1583_size_checked
            have hh := of_decide_eq_true rawFrame00Block1584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1584[255]!).singletonWord<(rawFrame00Block1585[0]!).singletonWord
            have hs : rawFrame00Block1584.size=256 := beq_iff_eq.mp rawFrame00Block1584_size_checked
            have hh := of_decide_eq_true rawFrame00Block1585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1585[255]!).singletonWord<(rawFrame00Block1586[0]!).singletonWord
            have hs : rawFrame00Block1585.size=256 := beq_iff_eq.mp rawFrame00Block1585_size_checked
            have hh := of_decide_eq_true rawFrame00Block1586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1586[255]!).singletonWord<(rawFrame00Block1587[0]!).singletonWord
            have hs : rawFrame00Block1586.size=256 := beq_iff_eq.mp rawFrame00Block1586_size_checked
            have hh := of_decide_eq_true rawFrame00Block1587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1587[255]!).singletonWord<(rawFrame00Block1588[0]!).singletonWord
            have hs : rawFrame00Block1587.size=256 := beq_iff_eq.mp rawFrame00Block1587_size_checked
            have hh := of_decide_eq_true rawFrame00Block1588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1588[255]!).singletonWord<(rawFrame00Block1589[0]!).singletonWord
            have hs : rawFrame00Block1588.size=256 := beq_iff_eq.mp rawFrame00Block1588_size_checked
            have hh := of_decide_eq_true rawFrame00Block1589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1589[255]!).singletonWord<(rawFrame00Block1590[0]!).singletonWord
            have hs : rawFrame00Block1589.size=256 := beq_iff_eq.mp rawFrame00Block1589_size_checked
            have hh := of_decide_eq_true rawFrame00Block1590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1590[255]!).singletonWord<(rawFrame00Block1591[0]!).singletonWord
            have hs : rawFrame00Block1590.size=256 := beq_iff_eq.mp rawFrame00Block1590_size_checked
            have hh := of_decide_eq_true rawFrame00Block1591_boundary_checked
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
            change (rawFrame00Block1591[255]!).singletonWord<(rawFrame00Block1592[0]!).singletonWord
            have hs : rawFrame00Block1591.size=256 := beq_iff_eq.mp rawFrame00Block1591_size_checked
            have hh := of_decide_eq_true rawFrame00Block1592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1592[255]!).singletonWord<(rawFrame00Block1593[0]!).singletonWord
            have hs : rawFrame00Block1592.size=256 := beq_iff_eq.mp rawFrame00Block1592_size_checked
            have hh := of_decide_eq_true rawFrame00Block1593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1593[255]!).singletonWord<(rawFrame00Block1594[0]!).singletonWord
            have hs : rawFrame00Block1593.size=256 := beq_iff_eq.mp rawFrame00Block1593_size_checked
            have hh := of_decide_eq_true rawFrame00Block1594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1594[255]!).singletonWord<(rawFrame00Block1595[0]!).singletonWord
            have hs : rawFrame00Block1594.size=256 := beq_iff_eq.mp rawFrame00Block1594_size_checked
            have hh := of_decide_eq_true rawFrame00Block1595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1595[255]!).singletonWord<(rawFrame00Block1596[0]!).singletonWord
            have hs : rawFrame00Block1595.size=256 := beq_iff_eq.mp rawFrame00Block1595_size_checked
            have hh := of_decide_eq_true rawFrame00Block1596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1596[255]!).singletonWord<(rawFrame00Block1597[0]!).singletonWord
            have hs : rawFrame00Block1596.size=256 := beq_iff_eq.mp rawFrame00Block1596_size_checked
            have hh := of_decide_eq_true rawFrame00Block1597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1597[255]!).singletonWord<(rawFrame00Block1598[0]!).singletonWord
            have hs : rawFrame00Block1597.size=256 := beq_iff_eq.mp rawFrame00Block1597_size_checked
            have hh := of_decide_eq_true rawFrame00Block1598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1598[255]!).singletonWord<(rawFrame00Block1599[0]!).singletonWord
            have hs : rawFrame00Block1598.size=256 := beq_iff_eq.mp rawFrame00Block1598_size_checked
            have hh := of_decide_eq_true rawFrame00Block1599_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00049_checked
#print axioms RawPart00049_size
#print axioms RawPart00049_boundary

end TanukiP62.RawSyndromeCover.CertificateData

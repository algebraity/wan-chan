import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00048Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part048Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part047Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00048_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00048Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1536=true
              exact rawFrame00Block1536_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1537=true
              exact rawFrame00Block1537_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1538=true
              exact rawFrame00Block1538_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1539=true
              exact rawFrame00Block1539_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1540=true
              exact rawFrame00Block1540_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1541=true
              exact rawFrame00Block1541_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1542=true
              exact rawFrame00Block1542_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1543=true
              exact rawFrame00Block1543_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1544=true
              exact rawFrame00Block1544_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1545=true
              exact rawFrame00Block1545_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1546=true
              exact rawFrame00Block1546_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1547=true
              exact rawFrame00Block1547_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1548=true
              exact rawFrame00Block1548_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1549=true
              exact rawFrame00Block1549_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1550=true
              exact rawFrame00Block1550_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1551=true
              exact rawFrame00Block1551_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1552=true
              exact rawFrame00Block1552_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1553=true
              exact rawFrame00Block1553_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1554=true
              exact rawFrame00Block1554_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1555=true
              exact rawFrame00Block1555_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1556=true
              exact rawFrame00Block1556_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1557=true
              exact rawFrame00Block1557_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1558=true
              exact rawFrame00Block1558_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1559=true
              exact rawFrame00Block1559_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1560=true
              exact rawFrame00Block1560_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1561=true
              exact rawFrame00Block1561_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1562=true
              exact rawFrame00Block1562_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1563=true
              exact rawFrame00Block1563_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1564=true
              exact rawFrame00Block1564_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1565=true
              exact rawFrame00Block1565_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1566=true
              exact rawFrame00Block1566_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1567=true
              exact rawFrame00Block1567_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00048Lookup b)=true
    rw [show rawPart00048Lookup b=#[] by simp only [rawPart00048Lookup,if_neg hc]]
    rfl

theorem RawPart00048_size (b : Nat) (hb : b<32) : (rawPart00048Lookup b).size=min 256 (1562275-256*(1536+b)) := by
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
              change rawFrame00Block1536.size=min 256 (1562275-256*(1536+0))
              have he : min 256 (1562275-256*(1536+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1536_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1537.size=min 256 (1562275-256*(1536+1))
              have he : min 256 (1562275-256*(1536+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1537_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1538.size=min 256 (1562275-256*(1536+2))
              have he : min 256 (1562275-256*(1536+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1538_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1539.size=min 256 (1562275-256*(1536+3))
              have he : min 256 (1562275-256*(1536+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1539_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1540.size=min 256 (1562275-256*(1536+4))
              have he : min 256 (1562275-256*(1536+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1540_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1541.size=min 256 (1562275-256*(1536+5))
              have he : min 256 (1562275-256*(1536+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1541_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1542.size=min 256 (1562275-256*(1536+6))
              have he : min 256 (1562275-256*(1536+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1542_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1543.size=min 256 (1562275-256*(1536+7))
              have he : min 256 (1562275-256*(1536+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1543_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1544.size=min 256 (1562275-256*(1536+8))
              have he : min 256 (1562275-256*(1536+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1544_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1545.size=min 256 (1562275-256*(1536+9))
              have he : min 256 (1562275-256*(1536+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1545_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1546.size=min 256 (1562275-256*(1536+10))
              have he : min 256 (1562275-256*(1536+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1546_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1547.size=min 256 (1562275-256*(1536+11))
              have he : min 256 (1562275-256*(1536+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1547_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1548.size=min 256 (1562275-256*(1536+12))
              have he : min 256 (1562275-256*(1536+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1548_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1549.size=min 256 (1562275-256*(1536+13))
              have he : min 256 (1562275-256*(1536+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1549_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1550.size=min 256 (1562275-256*(1536+14))
              have he : min 256 (1562275-256*(1536+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1550_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1551.size=min 256 (1562275-256*(1536+15))
              have he : min 256 (1562275-256*(1536+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1551_size_checked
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
              change rawFrame00Block1552.size=min 256 (1562275-256*(1536+16))
              have he : min 256 (1562275-256*(1536+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1552_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1553.size=min 256 (1562275-256*(1536+17))
              have he : min 256 (1562275-256*(1536+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1553_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1554.size=min 256 (1562275-256*(1536+18))
              have he : min 256 (1562275-256*(1536+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1554_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1555.size=min 256 (1562275-256*(1536+19))
              have he : min 256 (1562275-256*(1536+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1555_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1556.size=min 256 (1562275-256*(1536+20))
              have he : min 256 (1562275-256*(1536+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1556_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1557.size=min 256 (1562275-256*(1536+21))
              have he : min 256 (1562275-256*(1536+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1557_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1558.size=min 256 (1562275-256*(1536+22))
              have he : min 256 (1562275-256*(1536+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1558_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1559.size=min 256 (1562275-256*(1536+23))
              have he : min 256 (1562275-256*(1536+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1559_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1560.size=min 256 (1562275-256*(1536+24))
              have he : min 256 (1562275-256*(1536+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1560_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1561.size=min 256 (1562275-256*(1536+25))
              have he : min 256 (1562275-256*(1536+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1561_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1562.size=min 256 (1562275-256*(1536+26))
              have he : min 256 (1562275-256*(1536+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1562_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1563.size=min 256 (1562275-256*(1536+27))
              have he : min 256 (1562275-256*(1536+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1563_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1564.size=min 256 (1562275-256*(1536+28))
              have he : min 256 (1562275-256*(1536+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1564_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1565.size=min 256 (1562275-256*(1536+29))
              have he : min 256 (1562275-256*(1536+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1565_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1566.size=min 256 (1562275-256*(1536+30))
              have he : min 256 (1562275-256*(1536+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1566_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1567.size=min 256 (1562275-256*(1536+31))
              have he : min 256 (1562275-256*(1536+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1567_size_checked
  ·
    have he : 1562275≤256*(1536+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00048Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00048_boundary (b : Nat) (hb : b<32) (hpos : 0<1536+b) (hactive : 256*(1536+b)<1562275) :
    ((if b=0 then rawPart00048Previous else rawPart00048Lookup (b-1))[255]!).singletonWord <
      ((rawPart00048Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1535[255]!).singletonWord<(rawFrame00Block1536[0]!).singletonWord
            have hs : rawFrame00Block1535.size=256 := beq_iff_eq.mp rawFrame00Block1535_size_checked
            have hh := of_decide_eq_true rawFrame00Block1536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1536[255]!).singletonWord<(rawFrame00Block1537[0]!).singletonWord
            have hs : rawFrame00Block1536.size=256 := beq_iff_eq.mp rawFrame00Block1536_size_checked
            have hh := of_decide_eq_true rawFrame00Block1537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1537[255]!).singletonWord<(rawFrame00Block1538[0]!).singletonWord
            have hs : rawFrame00Block1537.size=256 := beq_iff_eq.mp rawFrame00Block1537_size_checked
            have hh := of_decide_eq_true rawFrame00Block1538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1538[255]!).singletonWord<(rawFrame00Block1539[0]!).singletonWord
            have hs : rawFrame00Block1538.size=256 := beq_iff_eq.mp rawFrame00Block1538_size_checked
            have hh := of_decide_eq_true rawFrame00Block1539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1539[255]!).singletonWord<(rawFrame00Block1540[0]!).singletonWord
            have hs : rawFrame00Block1539.size=256 := beq_iff_eq.mp rawFrame00Block1539_size_checked
            have hh := of_decide_eq_true rawFrame00Block1540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1540[255]!).singletonWord<(rawFrame00Block1541[0]!).singletonWord
            have hs : rawFrame00Block1540.size=256 := beq_iff_eq.mp rawFrame00Block1540_size_checked
            have hh := of_decide_eq_true rawFrame00Block1541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1541[255]!).singletonWord<(rawFrame00Block1542[0]!).singletonWord
            have hs : rawFrame00Block1541.size=256 := beq_iff_eq.mp rawFrame00Block1541_size_checked
            have hh := of_decide_eq_true rawFrame00Block1542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1542[255]!).singletonWord<(rawFrame00Block1543[0]!).singletonWord
            have hs : rawFrame00Block1542.size=256 := beq_iff_eq.mp rawFrame00Block1542_size_checked
            have hh := of_decide_eq_true rawFrame00Block1543_boundary_checked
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
            change (rawFrame00Block1543[255]!).singletonWord<(rawFrame00Block1544[0]!).singletonWord
            have hs : rawFrame00Block1543.size=256 := beq_iff_eq.mp rawFrame00Block1543_size_checked
            have hh := of_decide_eq_true rawFrame00Block1544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1544[255]!).singletonWord<(rawFrame00Block1545[0]!).singletonWord
            have hs : rawFrame00Block1544.size=256 := beq_iff_eq.mp rawFrame00Block1544_size_checked
            have hh := of_decide_eq_true rawFrame00Block1545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1545[255]!).singletonWord<(rawFrame00Block1546[0]!).singletonWord
            have hs : rawFrame00Block1545.size=256 := beq_iff_eq.mp rawFrame00Block1545_size_checked
            have hh := of_decide_eq_true rawFrame00Block1546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1546[255]!).singletonWord<(rawFrame00Block1547[0]!).singletonWord
            have hs : rawFrame00Block1546.size=256 := beq_iff_eq.mp rawFrame00Block1546_size_checked
            have hh := of_decide_eq_true rawFrame00Block1547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1547[255]!).singletonWord<(rawFrame00Block1548[0]!).singletonWord
            have hs : rawFrame00Block1547.size=256 := beq_iff_eq.mp rawFrame00Block1547_size_checked
            have hh := of_decide_eq_true rawFrame00Block1548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1548[255]!).singletonWord<(rawFrame00Block1549[0]!).singletonWord
            have hs : rawFrame00Block1548.size=256 := beq_iff_eq.mp rawFrame00Block1548_size_checked
            have hh := of_decide_eq_true rawFrame00Block1549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1549[255]!).singletonWord<(rawFrame00Block1550[0]!).singletonWord
            have hs : rawFrame00Block1549.size=256 := beq_iff_eq.mp rawFrame00Block1549_size_checked
            have hh := of_decide_eq_true rawFrame00Block1550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1550[255]!).singletonWord<(rawFrame00Block1551[0]!).singletonWord
            have hs : rawFrame00Block1550.size=256 := beq_iff_eq.mp rawFrame00Block1550_size_checked
            have hh := of_decide_eq_true rawFrame00Block1551_boundary_checked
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
            change (rawFrame00Block1551[255]!).singletonWord<(rawFrame00Block1552[0]!).singletonWord
            have hs : rawFrame00Block1551.size=256 := beq_iff_eq.mp rawFrame00Block1551_size_checked
            have hh := of_decide_eq_true rawFrame00Block1552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1552[255]!).singletonWord<(rawFrame00Block1553[0]!).singletonWord
            have hs : rawFrame00Block1552.size=256 := beq_iff_eq.mp rawFrame00Block1552_size_checked
            have hh := of_decide_eq_true rawFrame00Block1553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1553[255]!).singletonWord<(rawFrame00Block1554[0]!).singletonWord
            have hs : rawFrame00Block1553.size=256 := beq_iff_eq.mp rawFrame00Block1553_size_checked
            have hh := of_decide_eq_true rawFrame00Block1554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1554[255]!).singletonWord<(rawFrame00Block1555[0]!).singletonWord
            have hs : rawFrame00Block1554.size=256 := beq_iff_eq.mp rawFrame00Block1554_size_checked
            have hh := of_decide_eq_true rawFrame00Block1555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1555[255]!).singletonWord<(rawFrame00Block1556[0]!).singletonWord
            have hs : rawFrame00Block1555.size=256 := beq_iff_eq.mp rawFrame00Block1555_size_checked
            have hh := of_decide_eq_true rawFrame00Block1556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1556[255]!).singletonWord<(rawFrame00Block1557[0]!).singletonWord
            have hs : rawFrame00Block1556.size=256 := beq_iff_eq.mp rawFrame00Block1556_size_checked
            have hh := of_decide_eq_true rawFrame00Block1557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1557[255]!).singletonWord<(rawFrame00Block1558[0]!).singletonWord
            have hs : rawFrame00Block1557.size=256 := beq_iff_eq.mp rawFrame00Block1557_size_checked
            have hh := of_decide_eq_true rawFrame00Block1558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1558[255]!).singletonWord<(rawFrame00Block1559[0]!).singletonWord
            have hs : rawFrame00Block1558.size=256 := beq_iff_eq.mp rawFrame00Block1558_size_checked
            have hh := of_decide_eq_true rawFrame00Block1559_boundary_checked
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
            change (rawFrame00Block1559[255]!).singletonWord<(rawFrame00Block1560[0]!).singletonWord
            have hs : rawFrame00Block1559.size=256 := beq_iff_eq.mp rawFrame00Block1559_size_checked
            have hh := of_decide_eq_true rawFrame00Block1560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1560[255]!).singletonWord<(rawFrame00Block1561[0]!).singletonWord
            have hs : rawFrame00Block1560.size=256 := beq_iff_eq.mp rawFrame00Block1560_size_checked
            have hh := of_decide_eq_true rawFrame00Block1561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1561[255]!).singletonWord<(rawFrame00Block1562[0]!).singletonWord
            have hs : rawFrame00Block1561.size=256 := beq_iff_eq.mp rawFrame00Block1561_size_checked
            have hh := of_decide_eq_true rawFrame00Block1562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1562[255]!).singletonWord<(rawFrame00Block1563[0]!).singletonWord
            have hs : rawFrame00Block1562.size=256 := beq_iff_eq.mp rawFrame00Block1562_size_checked
            have hh := of_decide_eq_true rawFrame00Block1563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1563[255]!).singletonWord<(rawFrame00Block1564[0]!).singletonWord
            have hs : rawFrame00Block1563.size=256 := beq_iff_eq.mp rawFrame00Block1563_size_checked
            have hh := of_decide_eq_true rawFrame00Block1564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1564[255]!).singletonWord<(rawFrame00Block1565[0]!).singletonWord
            have hs : rawFrame00Block1564.size=256 := beq_iff_eq.mp rawFrame00Block1564_size_checked
            have hh := of_decide_eq_true rawFrame00Block1565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1565[255]!).singletonWord<(rawFrame00Block1566[0]!).singletonWord
            have hs : rawFrame00Block1565.size=256 := beq_iff_eq.mp rawFrame00Block1565_size_checked
            have hh := of_decide_eq_true rawFrame00Block1566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1566[255]!).singletonWord<(rawFrame00Block1567[0]!).singletonWord
            have hs : rawFrame00Block1566.size=256 := beq_iff_eq.mp rawFrame00Block1566_size_checked
            have hh := of_decide_eq_true rawFrame00Block1567_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00048_checked
#print axioms RawPart00048_size
#print axioms RawPart00048_boundary

end TanukiP62.RawSyndromeCover.CertificateData

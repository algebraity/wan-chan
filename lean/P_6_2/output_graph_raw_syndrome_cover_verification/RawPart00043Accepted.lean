import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00043Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part043Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part042Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00043_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00043Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1376=true
              exact rawFrame00Block1376_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1377=true
              exact rawFrame00Block1377_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1378=true
              exact rawFrame00Block1378_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1379=true
              exact rawFrame00Block1379_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1380=true
              exact rawFrame00Block1380_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1381=true
              exact rawFrame00Block1381_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1382=true
              exact rawFrame00Block1382_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1383=true
              exact rawFrame00Block1383_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1384=true
              exact rawFrame00Block1384_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1385=true
              exact rawFrame00Block1385_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1386=true
              exact rawFrame00Block1386_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1387=true
              exact rawFrame00Block1387_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1388=true
              exact rawFrame00Block1388_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1389=true
              exact rawFrame00Block1389_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1390=true
              exact rawFrame00Block1390_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1391=true
              exact rawFrame00Block1391_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1392=true
              exact rawFrame00Block1392_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1393=true
              exact rawFrame00Block1393_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1394=true
              exact rawFrame00Block1394_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1395=true
              exact rawFrame00Block1395_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1396=true
              exact rawFrame00Block1396_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1397=true
              exact rawFrame00Block1397_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1398=true
              exact rawFrame00Block1398_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1399=true
              exact rawFrame00Block1399_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1400=true
              exact rawFrame00Block1400_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1401=true
              exact rawFrame00Block1401_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1402=true
              exact rawFrame00Block1402_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1403=true
              exact rawFrame00Block1403_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1404=true
              exact rawFrame00Block1404_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1405=true
              exact rawFrame00Block1405_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1406=true
              exact rawFrame00Block1406_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1407=true
              exact rawFrame00Block1407_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00043Lookup b)=true
    rw [show rawPart00043Lookup b=#[] by simp only [rawPart00043Lookup,if_neg hc]]
    rfl

theorem RawPart00043_size (b : Nat) (hb : b<32) : (rawPart00043Lookup b).size=min 256 (1562275-256*(1376+b)) := by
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
              change rawFrame00Block1376.size=min 256 (1562275-256*(1376+0))
              have he : min 256 (1562275-256*(1376+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1376_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1377.size=min 256 (1562275-256*(1376+1))
              have he : min 256 (1562275-256*(1376+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1377_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1378.size=min 256 (1562275-256*(1376+2))
              have he : min 256 (1562275-256*(1376+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1378_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1379.size=min 256 (1562275-256*(1376+3))
              have he : min 256 (1562275-256*(1376+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1379_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1380.size=min 256 (1562275-256*(1376+4))
              have he : min 256 (1562275-256*(1376+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1380_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1381.size=min 256 (1562275-256*(1376+5))
              have he : min 256 (1562275-256*(1376+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1381_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1382.size=min 256 (1562275-256*(1376+6))
              have he : min 256 (1562275-256*(1376+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1382_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1383.size=min 256 (1562275-256*(1376+7))
              have he : min 256 (1562275-256*(1376+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1383_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1384.size=min 256 (1562275-256*(1376+8))
              have he : min 256 (1562275-256*(1376+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1384_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1385.size=min 256 (1562275-256*(1376+9))
              have he : min 256 (1562275-256*(1376+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1385_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1386.size=min 256 (1562275-256*(1376+10))
              have he : min 256 (1562275-256*(1376+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1386_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1387.size=min 256 (1562275-256*(1376+11))
              have he : min 256 (1562275-256*(1376+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1387_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1388.size=min 256 (1562275-256*(1376+12))
              have he : min 256 (1562275-256*(1376+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1388_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1389.size=min 256 (1562275-256*(1376+13))
              have he : min 256 (1562275-256*(1376+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1389_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1390.size=min 256 (1562275-256*(1376+14))
              have he : min 256 (1562275-256*(1376+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1390_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1391.size=min 256 (1562275-256*(1376+15))
              have he : min 256 (1562275-256*(1376+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1391_size_checked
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
              change rawFrame00Block1392.size=min 256 (1562275-256*(1376+16))
              have he : min 256 (1562275-256*(1376+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1392_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1393.size=min 256 (1562275-256*(1376+17))
              have he : min 256 (1562275-256*(1376+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1393_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1394.size=min 256 (1562275-256*(1376+18))
              have he : min 256 (1562275-256*(1376+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1394_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1395.size=min 256 (1562275-256*(1376+19))
              have he : min 256 (1562275-256*(1376+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1395_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1396.size=min 256 (1562275-256*(1376+20))
              have he : min 256 (1562275-256*(1376+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1396_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1397.size=min 256 (1562275-256*(1376+21))
              have he : min 256 (1562275-256*(1376+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1397_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1398.size=min 256 (1562275-256*(1376+22))
              have he : min 256 (1562275-256*(1376+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1398_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1399.size=min 256 (1562275-256*(1376+23))
              have he : min 256 (1562275-256*(1376+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1399_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1400.size=min 256 (1562275-256*(1376+24))
              have he : min 256 (1562275-256*(1376+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1400_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1401.size=min 256 (1562275-256*(1376+25))
              have he : min 256 (1562275-256*(1376+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1401_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1402.size=min 256 (1562275-256*(1376+26))
              have he : min 256 (1562275-256*(1376+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1402_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1403.size=min 256 (1562275-256*(1376+27))
              have he : min 256 (1562275-256*(1376+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1403_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1404.size=min 256 (1562275-256*(1376+28))
              have he : min 256 (1562275-256*(1376+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1404_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1405.size=min 256 (1562275-256*(1376+29))
              have he : min 256 (1562275-256*(1376+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1405_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1406.size=min 256 (1562275-256*(1376+30))
              have he : min 256 (1562275-256*(1376+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1406_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1407.size=min 256 (1562275-256*(1376+31))
              have he : min 256 (1562275-256*(1376+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1407_size_checked
  ·
    have he : 1562275≤256*(1376+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00043Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00043_boundary (b : Nat) (hb : b<32) (hpos : 0<1376+b) (hactive : 256*(1376+b)<1562275) :
    ((if b=0 then rawPart00043Previous else rawPart00043Lookup (b-1))[255]!).singletonWord <
      ((rawPart00043Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1375[255]!).singletonWord<(rawFrame00Block1376[0]!).singletonWord
            have hs : rawFrame00Block1375.size=256 := beq_iff_eq.mp rawFrame00Block1375_size_checked
            have hh := of_decide_eq_true rawFrame00Block1376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1376[255]!).singletonWord<(rawFrame00Block1377[0]!).singletonWord
            have hs : rawFrame00Block1376.size=256 := beq_iff_eq.mp rawFrame00Block1376_size_checked
            have hh := of_decide_eq_true rawFrame00Block1377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1377[255]!).singletonWord<(rawFrame00Block1378[0]!).singletonWord
            have hs : rawFrame00Block1377.size=256 := beq_iff_eq.mp rawFrame00Block1377_size_checked
            have hh := of_decide_eq_true rawFrame00Block1378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1378[255]!).singletonWord<(rawFrame00Block1379[0]!).singletonWord
            have hs : rawFrame00Block1378.size=256 := beq_iff_eq.mp rawFrame00Block1378_size_checked
            have hh := of_decide_eq_true rawFrame00Block1379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1379[255]!).singletonWord<(rawFrame00Block1380[0]!).singletonWord
            have hs : rawFrame00Block1379.size=256 := beq_iff_eq.mp rawFrame00Block1379_size_checked
            have hh := of_decide_eq_true rawFrame00Block1380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1380[255]!).singletonWord<(rawFrame00Block1381[0]!).singletonWord
            have hs : rawFrame00Block1380.size=256 := beq_iff_eq.mp rawFrame00Block1380_size_checked
            have hh := of_decide_eq_true rawFrame00Block1381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1381[255]!).singletonWord<(rawFrame00Block1382[0]!).singletonWord
            have hs : rawFrame00Block1381.size=256 := beq_iff_eq.mp rawFrame00Block1381_size_checked
            have hh := of_decide_eq_true rawFrame00Block1382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1382[255]!).singletonWord<(rawFrame00Block1383[0]!).singletonWord
            have hs : rawFrame00Block1382.size=256 := beq_iff_eq.mp rawFrame00Block1382_size_checked
            have hh := of_decide_eq_true rawFrame00Block1383_boundary_checked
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
            change (rawFrame00Block1383[255]!).singletonWord<(rawFrame00Block1384[0]!).singletonWord
            have hs : rawFrame00Block1383.size=256 := beq_iff_eq.mp rawFrame00Block1383_size_checked
            have hh := of_decide_eq_true rawFrame00Block1384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1384[255]!).singletonWord<(rawFrame00Block1385[0]!).singletonWord
            have hs : rawFrame00Block1384.size=256 := beq_iff_eq.mp rawFrame00Block1384_size_checked
            have hh := of_decide_eq_true rawFrame00Block1385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1385[255]!).singletonWord<(rawFrame00Block1386[0]!).singletonWord
            have hs : rawFrame00Block1385.size=256 := beq_iff_eq.mp rawFrame00Block1385_size_checked
            have hh := of_decide_eq_true rawFrame00Block1386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1386[255]!).singletonWord<(rawFrame00Block1387[0]!).singletonWord
            have hs : rawFrame00Block1386.size=256 := beq_iff_eq.mp rawFrame00Block1386_size_checked
            have hh := of_decide_eq_true rawFrame00Block1387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1387[255]!).singletonWord<(rawFrame00Block1388[0]!).singletonWord
            have hs : rawFrame00Block1387.size=256 := beq_iff_eq.mp rawFrame00Block1387_size_checked
            have hh := of_decide_eq_true rawFrame00Block1388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1388[255]!).singletonWord<(rawFrame00Block1389[0]!).singletonWord
            have hs : rawFrame00Block1388.size=256 := beq_iff_eq.mp rawFrame00Block1388_size_checked
            have hh := of_decide_eq_true rawFrame00Block1389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1389[255]!).singletonWord<(rawFrame00Block1390[0]!).singletonWord
            have hs : rawFrame00Block1389.size=256 := beq_iff_eq.mp rawFrame00Block1389_size_checked
            have hh := of_decide_eq_true rawFrame00Block1390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1390[255]!).singletonWord<(rawFrame00Block1391[0]!).singletonWord
            have hs : rawFrame00Block1390.size=256 := beq_iff_eq.mp rawFrame00Block1390_size_checked
            have hh := of_decide_eq_true rawFrame00Block1391_boundary_checked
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
            change (rawFrame00Block1391[255]!).singletonWord<(rawFrame00Block1392[0]!).singletonWord
            have hs : rawFrame00Block1391.size=256 := beq_iff_eq.mp rawFrame00Block1391_size_checked
            have hh := of_decide_eq_true rawFrame00Block1392_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1392[255]!).singletonWord<(rawFrame00Block1393[0]!).singletonWord
            have hs : rawFrame00Block1392.size=256 := beq_iff_eq.mp rawFrame00Block1392_size_checked
            have hh := of_decide_eq_true rawFrame00Block1393_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1393[255]!).singletonWord<(rawFrame00Block1394[0]!).singletonWord
            have hs : rawFrame00Block1393.size=256 := beq_iff_eq.mp rawFrame00Block1393_size_checked
            have hh := of_decide_eq_true rawFrame00Block1394_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1394[255]!).singletonWord<(rawFrame00Block1395[0]!).singletonWord
            have hs : rawFrame00Block1394.size=256 := beq_iff_eq.mp rawFrame00Block1394_size_checked
            have hh := of_decide_eq_true rawFrame00Block1395_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1395[255]!).singletonWord<(rawFrame00Block1396[0]!).singletonWord
            have hs : rawFrame00Block1395.size=256 := beq_iff_eq.mp rawFrame00Block1395_size_checked
            have hh := of_decide_eq_true rawFrame00Block1396_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1396[255]!).singletonWord<(rawFrame00Block1397[0]!).singletonWord
            have hs : rawFrame00Block1396.size=256 := beq_iff_eq.mp rawFrame00Block1396_size_checked
            have hh := of_decide_eq_true rawFrame00Block1397_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1397[255]!).singletonWord<(rawFrame00Block1398[0]!).singletonWord
            have hs : rawFrame00Block1397.size=256 := beq_iff_eq.mp rawFrame00Block1397_size_checked
            have hh := of_decide_eq_true rawFrame00Block1398_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1398[255]!).singletonWord<(rawFrame00Block1399[0]!).singletonWord
            have hs : rawFrame00Block1398.size=256 := beq_iff_eq.mp rawFrame00Block1398_size_checked
            have hh := of_decide_eq_true rawFrame00Block1399_boundary_checked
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
            change (rawFrame00Block1399[255]!).singletonWord<(rawFrame00Block1400[0]!).singletonWord
            have hs : rawFrame00Block1399.size=256 := beq_iff_eq.mp rawFrame00Block1399_size_checked
            have hh := of_decide_eq_true rawFrame00Block1400_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1400[255]!).singletonWord<(rawFrame00Block1401[0]!).singletonWord
            have hs : rawFrame00Block1400.size=256 := beq_iff_eq.mp rawFrame00Block1400_size_checked
            have hh := of_decide_eq_true rawFrame00Block1401_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1401[255]!).singletonWord<(rawFrame00Block1402[0]!).singletonWord
            have hs : rawFrame00Block1401.size=256 := beq_iff_eq.mp rawFrame00Block1401_size_checked
            have hh := of_decide_eq_true rawFrame00Block1402_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1402[255]!).singletonWord<(rawFrame00Block1403[0]!).singletonWord
            have hs : rawFrame00Block1402.size=256 := beq_iff_eq.mp rawFrame00Block1402_size_checked
            have hh := of_decide_eq_true rawFrame00Block1403_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1403[255]!).singletonWord<(rawFrame00Block1404[0]!).singletonWord
            have hs : rawFrame00Block1403.size=256 := beq_iff_eq.mp rawFrame00Block1403_size_checked
            have hh := of_decide_eq_true rawFrame00Block1404_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1404[255]!).singletonWord<(rawFrame00Block1405[0]!).singletonWord
            have hs : rawFrame00Block1404.size=256 := beq_iff_eq.mp rawFrame00Block1404_size_checked
            have hh := of_decide_eq_true rawFrame00Block1405_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1405[255]!).singletonWord<(rawFrame00Block1406[0]!).singletonWord
            have hs : rawFrame00Block1405.size=256 := beq_iff_eq.mp rawFrame00Block1405_size_checked
            have hh := of_decide_eq_true rawFrame00Block1406_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1406[255]!).singletonWord<(rawFrame00Block1407[0]!).singletonWord
            have hs : rawFrame00Block1406.size=256 := beq_iff_eq.mp rawFrame00Block1406_size_checked
            have hh := of_decide_eq_true rawFrame00Block1407_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00043_checked
#print axioms RawPart00043_size
#print axioms RawPart00043_boundary

end TanukiP62.RawSyndromeCover.CertificateData

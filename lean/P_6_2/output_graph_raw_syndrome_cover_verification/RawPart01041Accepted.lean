import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart01041Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part041Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame01Part040Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart01041_checked (b : Nat) : blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01041Lookup b)=true := by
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1312=true
              exact rawFrame01Block1312_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1313=true
              exact rawFrame01Block1313_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1314=true
              exact rawFrame01Block1314_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1315=true
              exact rawFrame01Block1315_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1316=true
              exact rawFrame01Block1316_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1317=true
              exact rawFrame01Block1317_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1318=true
              exact rawFrame01Block1318_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1319=true
              exact rawFrame01Block1319_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1320=true
              exact rawFrame01Block1320_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1321=true
              exact rawFrame01Block1321_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1322=true
              exact rawFrame01Block1322_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1323=true
              exact rawFrame01Block1323_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1324=true
              exact rawFrame01Block1324_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1325=true
              exact rawFrame01Block1325_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1326=true
              exact rawFrame01Block1326_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1327=true
              exact rawFrame01Block1327_checked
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
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1328=true
              exact rawFrame01Block1328_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1329=true
              exact rawFrame01Block1329_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1330=true
              exact rawFrame01Block1330_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1331=true
              exact rawFrame01Block1331_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1332=true
              exact rawFrame01Block1332_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1333=true
              exact rawFrame01Block1333_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1334=true
              exact rawFrame01Block1334_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1335=true
              exact rawFrame01Block1335_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1336=true
              exact rawFrame01Block1336_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1337=true
              exact rawFrame01Block1337_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1338=true
              exact rawFrame01Block1338_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1339=true
              exact rawFrame01Block1339_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1340=true
              exact rawFrame01Block1340_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1341=true
              exact rawFrame01Block1341_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1342=true
              exact rawFrame01Block1342_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) rawFrame01Block1343=true
              exact rawFrame01Block1343_checked
  ·
    change blockCheck (getRawFrame 1) targetLengths[1]! (getNormalizedTarget 1) (rawPart01041Lookup b)=true
    rw [show rawPart01041Lookup b=#[] by simp only [rawPart01041Lookup,if_neg hc]]
    rfl

theorem RawPart01041_size (b : Nat) (hb : b<32) : (rawPart01041Lookup b).size=min 256 (657800-256*(1312+b)) := by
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
              change rawFrame01Block1312.size=min 256 (657800-256*(1312+0))
              have he : min 256 (657800-256*(1312+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1312_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame01Block1313.size=min 256 (657800-256*(1312+1))
              have he : min 256 (657800-256*(1312+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1313_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame01Block1314.size=min 256 (657800-256*(1312+2))
              have he : min 256 (657800-256*(1312+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1314_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame01Block1315.size=min 256 (657800-256*(1312+3))
              have he : min 256 (657800-256*(1312+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1315_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame01Block1316.size=min 256 (657800-256*(1312+4))
              have he : min 256 (657800-256*(1312+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1316_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame01Block1317.size=min 256 (657800-256*(1312+5))
              have he : min 256 (657800-256*(1312+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1317_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame01Block1318.size=min 256 (657800-256*(1312+6))
              have he : min 256 (657800-256*(1312+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1318_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame01Block1319.size=min 256 (657800-256*(1312+7))
              have he : min 256 (657800-256*(1312+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1319_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame01Block1320.size=min 256 (657800-256*(1312+8))
              have he : min 256 (657800-256*(1312+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1320_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame01Block1321.size=min 256 (657800-256*(1312+9))
              have he : min 256 (657800-256*(1312+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1321_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame01Block1322.size=min 256 (657800-256*(1312+10))
              have he : min 256 (657800-256*(1312+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1322_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame01Block1323.size=min 256 (657800-256*(1312+11))
              have he : min 256 (657800-256*(1312+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1323_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame01Block1324.size=min 256 (657800-256*(1312+12))
              have he : min 256 (657800-256*(1312+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1324_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame01Block1325.size=min 256 (657800-256*(1312+13))
              have he : min 256 (657800-256*(1312+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1325_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame01Block1326.size=min 256 (657800-256*(1312+14))
              have he : min 256 (657800-256*(1312+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1326_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame01Block1327.size=min 256 (657800-256*(1312+15))
              have he : min 256 (657800-256*(1312+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1327_size_checked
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
              change rawFrame01Block1328.size=min 256 (657800-256*(1312+16))
              have he : min 256 (657800-256*(1312+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1328_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame01Block1329.size=min 256 (657800-256*(1312+17))
              have he : min 256 (657800-256*(1312+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1329_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame01Block1330.size=min 256 (657800-256*(1312+18))
              have he : min 256 (657800-256*(1312+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1330_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame01Block1331.size=min 256 (657800-256*(1312+19))
              have he : min 256 (657800-256*(1312+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1331_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame01Block1332.size=min 256 (657800-256*(1312+20))
              have he : min 256 (657800-256*(1312+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1332_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame01Block1333.size=min 256 (657800-256*(1312+21))
              have he : min 256 (657800-256*(1312+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1333_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame01Block1334.size=min 256 (657800-256*(1312+22))
              have he : min 256 (657800-256*(1312+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1334_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame01Block1335.size=min 256 (657800-256*(1312+23))
              have he : min 256 (657800-256*(1312+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1335_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame01Block1336.size=min 256 (657800-256*(1312+24))
              have he : min 256 (657800-256*(1312+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1336_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame01Block1337.size=min 256 (657800-256*(1312+25))
              have he : min 256 (657800-256*(1312+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1337_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame01Block1338.size=min 256 (657800-256*(1312+26))
              have he : min 256 (657800-256*(1312+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1338_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame01Block1339.size=min 256 (657800-256*(1312+27))
              have he : min 256 (657800-256*(1312+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1339_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame01Block1340.size=min 256 (657800-256*(1312+28))
              have he : min 256 (657800-256*(1312+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1340_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame01Block1341.size=min 256 (657800-256*(1312+29))
              have he : min 256 (657800-256*(1312+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1341_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame01Block1342.size=min 256 (657800-256*(1312+30))
              have he : min 256 (657800-256*(1312+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1342_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame01Block1343.size=min 256 (657800-256*(1312+31))
              have he : min 256 (657800-256*(1312+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame01Block1343_size_checked
  ·
    have he : 657800≤256*(1312+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart01041Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart01041_boundary (b : Nat) (hb : b<32) (hpos : 0<1312+b) (hactive : 256*(1312+b)<657800) :
    ((if b=0 then rawPart01041Previous else rawPart01041Lookup (b-1))[255]!).singletonWord <
      ((rawPart01041Lookup b)[0]!).singletonWord := by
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
            change (rawFrame01Block1311[255]!).singletonWord<(rawFrame01Block1312[0]!).singletonWord
            have hs : rawFrame01Block1311.size=256 := beq_iff_eq.mp rawFrame01Block1311_size_checked
            have hh := of_decide_eq_true rawFrame01Block1312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame01Block1312[255]!).singletonWord<(rawFrame01Block1313[0]!).singletonWord
            have hs : rawFrame01Block1312.size=256 := beq_iff_eq.mp rawFrame01Block1312_size_checked
            have hh := of_decide_eq_true rawFrame01Block1313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame01Block1313[255]!).singletonWord<(rawFrame01Block1314[0]!).singletonWord
            have hs : rawFrame01Block1313.size=256 := beq_iff_eq.mp rawFrame01Block1313_size_checked
            have hh := of_decide_eq_true rawFrame01Block1314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame01Block1314[255]!).singletonWord<(rawFrame01Block1315[0]!).singletonWord
            have hs : rawFrame01Block1314.size=256 := beq_iff_eq.mp rawFrame01Block1314_size_checked
            have hh := of_decide_eq_true rawFrame01Block1315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame01Block1315[255]!).singletonWord<(rawFrame01Block1316[0]!).singletonWord
            have hs : rawFrame01Block1315.size=256 := beq_iff_eq.mp rawFrame01Block1315_size_checked
            have hh := of_decide_eq_true rawFrame01Block1316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame01Block1316[255]!).singletonWord<(rawFrame01Block1317[0]!).singletonWord
            have hs : rawFrame01Block1316.size=256 := beq_iff_eq.mp rawFrame01Block1316_size_checked
            have hh := of_decide_eq_true rawFrame01Block1317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame01Block1317[255]!).singletonWord<(rawFrame01Block1318[0]!).singletonWord
            have hs : rawFrame01Block1317.size=256 := beq_iff_eq.mp rawFrame01Block1317_size_checked
            have hh := of_decide_eq_true rawFrame01Block1318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame01Block1318[255]!).singletonWord<(rawFrame01Block1319[0]!).singletonWord
            have hs : rawFrame01Block1318.size=256 := beq_iff_eq.mp rawFrame01Block1318_size_checked
            have hh := of_decide_eq_true rawFrame01Block1319_boundary_checked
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
            change (rawFrame01Block1319[255]!).singletonWord<(rawFrame01Block1320[0]!).singletonWord
            have hs : rawFrame01Block1319.size=256 := beq_iff_eq.mp rawFrame01Block1319_size_checked
            have hh := of_decide_eq_true rawFrame01Block1320_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame01Block1320[255]!).singletonWord<(rawFrame01Block1321[0]!).singletonWord
            have hs : rawFrame01Block1320.size=256 := beq_iff_eq.mp rawFrame01Block1320_size_checked
            have hh := of_decide_eq_true rawFrame01Block1321_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame01Block1321[255]!).singletonWord<(rawFrame01Block1322[0]!).singletonWord
            have hs : rawFrame01Block1321.size=256 := beq_iff_eq.mp rawFrame01Block1321_size_checked
            have hh := of_decide_eq_true rawFrame01Block1322_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame01Block1322[255]!).singletonWord<(rawFrame01Block1323[0]!).singletonWord
            have hs : rawFrame01Block1322.size=256 := beq_iff_eq.mp rawFrame01Block1322_size_checked
            have hh := of_decide_eq_true rawFrame01Block1323_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame01Block1323[255]!).singletonWord<(rawFrame01Block1324[0]!).singletonWord
            have hs : rawFrame01Block1323.size=256 := beq_iff_eq.mp rawFrame01Block1323_size_checked
            have hh := of_decide_eq_true rawFrame01Block1324_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame01Block1324[255]!).singletonWord<(rawFrame01Block1325[0]!).singletonWord
            have hs : rawFrame01Block1324.size=256 := beq_iff_eq.mp rawFrame01Block1324_size_checked
            have hh := of_decide_eq_true rawFrame01Block1325_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame01Block1325[255]!).singletonWord<(rawFrame01Block1326[0]!).singletonWord
            have hs : rawFrame01Block1325.size=256 := beq_iff_eq.mp rawFrame01Block1325_size_checked
            have hh := of_decide_eq_true rawFrame01Block1326_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame01Block1326[255]!).singletonWord<(rawFrame01Block1327[0]!).singletonWord
            have hs : rawFrame01Block1326.size=256 := beq_iff_eq.mp rawFrame01Block1326_size_checked
            have hh := of_decide_eq_true rawFrame01Block1327_boundary_checked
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
            change (rawFrame01Block1327[255]!).singletonWord<(rawFrame01Block1328[0]!).singletonWord
            have hs : rawFrame01Block1327.size=256 := beq_iff_eq.mp rawFrame01Block1327_size_checked
            have hh := of_decide_eq_true rawFrame01Block1328_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame01Block1328[255]!).singletonWord<(rawFrame01Block1329[0]!).singletonWord
            have hs : rawFrame01Block1328.size=256 := beq_iff_eq.mp rawFrame01Block1328_size_checked
            have hh := of_decide_eq_true rawFrame01Block1329_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame01Block1329[255]!).singletonWord<(rawFrame01Block1330[0]!).singletonWord
            have hs : rawFrame01Block1329.size=256 := beq_iff_eq.mp rawFrame01Block1329_size_checked
            have hh := of_decide_eq_true rawFrame01Block1330_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame01Block1330[255]!).singletonWord<(rawFrame01Block1331[0]!).singletonWord
            have hs : rawFrame01Block1330.size=256 := beq_iff_eq.mp rawFrame01Block1330_size_checked
            have hh := of_decide_eq_true rawFrame01Block1331_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame01Block1331[255]!).singletonWord<(rawFrame01Block1332[0]!).singletonWord
            have hs : rawFrame01Block1331.size=256 := beq_iff_eq.mp rawFrame01Block1331_size_checked
            have hh := of_decide_eq_true rawFrame01Block1332_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame01Block1332[255]!).singletonWord<(rawFrame01Block1333[0]!).singletonWord
            have hs : rawFrame01Block1332.size=256 := beq_iff_eq.mp rawFrame01Block1332_size_checked
            have hh := of_decide_eq_true rawFrame01Block1333_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame01Block1333[255]!).singletonWord<(rawFrame01Block1334[0]!).singletonWord
            have hs : rawFrame01Block1333.size=256 := beq_iff_eq.mp rawFrame01Block1333_size_checked
            have hh := of_decide_eq_true rawFrame01Block1334_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame01Block1334[255]!).singletonWord<(rawFrame01Block1335[0]!).singletonWord
            have hs : rawFrame01Block1334.size=256 := beq_iff_eq.mp rawFrame01Block1334_size_checked
            have hh := of_decide_eq_true rawFrame01Block1335_boundary_checked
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
            change (rawFrame01Block1335[255]!).singletonWord<(rawFrame01Block1336[0]!).singletonWord
            have hs : rawFrame01Block1335.size=256 := beq_iff_eq.mp rawFrame01Block1335_size_checked
            have hh := of_decide_eq_true rawFrame01Block1336_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame01Block1336[255]!).singletonWord<(rawFrame01Block1337[0]!).singletonWord
            have hs : rawFrame01Block1336.size=256 := beq_iff_eq.mp rawFrame01Block1336_size_checked
            have hh := of_decide_eq_true rawFrame01Block1337_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame01Block1337[255]!).singletonWord<(rawFrame01Block1338[0]!).singletonWord
            have hs : rawFrame01Block1337.size=256 := beq_iff_eq.mp rawFrame01Block1337_size_checked
            have hh := of_decide_eq_true rawFrame01Block1338_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame01Block1338[255]!).singletonWord<(rawFrame01Block1339[0]!).singletonWord
            have hs : rawFrame01Block1338.size=256 := beq_iff_eq.mp rawFrame01Block1338_size_checked
            have hh := of_decide_eq_true rawFrame01Block1339_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame01Block1339[255]!).singletonWord<(rawFrame01Block1340[0]!).singletonWord
            have hs : rawFrame01Block1339.size=256 := beq_iff_eq.mp rawFrame01Block1339_size_checked
            have hh := of_decide_eq_true rawFrame01Block1340_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame01Block1340[255]!).singletonWord<(rawFrame01Block1341[0]!).singletonWord
            have hs : rawFrame01Block1340.size=256 := beq_iff_eq.mp rawFrame01Block1340_size_checked
            have hh := of_decide_eq_true rawFrame01Block1341_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame01Block1341[255]!).singletonWord<(rawFrame01Block1342[0]!).singletonWord
            have hs : rawFrame01Block1341.size=256 := beq_iff_eq.mp rawFrame01Block1341_size_checked
            have hh := of_decide_eq_true rawFrame01Block1342_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame01Block1342[255]!).singletonWord<(rawFrame01Block1343[0]!).singletonWord
            have hs : rawFrame01Block1342.size=256 := beq_iff_eq.mp rawFrame01Block1342_size_checked
            have hh := of_decide_eq_true rawFrame01Block1343_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart01041_checked
#print axioms RawPart01041_size
#print axioms RawPart01041_boundary

end TanukiP62.RawSyndromeCover.CertificateData

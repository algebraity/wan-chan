import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00042Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part042Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part041Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00042_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00042Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1344=true
              exact rawFrame00Block1344_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1345=true
              exact rawFrame00Block1345_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1346=true
              exact rawFrame00Block1346_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1347=true
              exact rawFrame00Block1347_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1348=true
              exact rawFrame00Block1348_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1349=true
              exact rawFrame00Block1349_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1350=true
              exact rawFrame00Block1350_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1351=true
              exact rawFrame00Block1351_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1352=true
              exact rawFrame00Block1352_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1353=true
              exact rawFrame00Block1353_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1354=true
              exact rawFrame00Block1354_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1355=true
              exact rawFrame00Block1355_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1356=true
              exact rawFrame00Block1356_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1357=true
              exact rawFrame00Block1357_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1358=true
              exact rawFrame00Block1358_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1359=true
              exact rawFrame00Block1359_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1360=true
              exact rawFrame00Block1360_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1361=true
              exact rawFrame00Block1361_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1362=true
              exact rawFrame00Block1362_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1363=true
              exact rawFrame00Block1363_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1364=true
              exact rawFrame00Block1364_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1365=true
              exact rawFrame00Block1365_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1366=true
              exact rawFrame00Block1366_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1367=true
              exact rawFrame00Block1367_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1368=true
              exact rawFrame00Block1368_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1369=true
              exact rawFrame00Block1369_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1370=true
              exact rawFrame00Block1370_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1371=true
              exact rawFrame00Block1371_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1372=true
              exact rawFrame00Block1372_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1373=true
              exact rawFrame00Block1373_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1374=true
              exact rawFrame00Block1374_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1375=true
              exact rawFrame00Block1375_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00042Lookup b)=true
    rw [show rawPart00042Lookup b=#[] by simp only [rawPart00042Lookup,if_neg hc]]
    rfl

theorem RawPart00042_size (b : Nat) (hb : b<32) : (rawPart00042Lookup b).size=min 256 (1562275-256*(1344+b)) := by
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
              change rawFrame00Block1344.size=min 256 (1562275-256*(1344+0))
              have he : min 256 (1562275-256*(1344+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1344_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block1345.size=min 256 (1562275-256*(1344+1))
              have he : min 256 (1562275-256*(1344+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1345_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block1346.size=min 256 (1562275-256*(1344+2))
              have he : min 256 (1562275-256*(1344+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1346_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block1347.size=min 256 (1562275-256*(1344+3))
              have he : min 256 (1562275-256*(1344+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1347_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block1348.size=min 256 (1562275-256*(1344+4))
              have he : min 256 (1562275-256*(1344+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1348_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block1349.size=min 256 (1562275-256*(1344+5))
              have he : min 256 (1562275-256*(1344+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1349_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block1350.size=min 256 (1562275-256*(1344+6))
              have he : min 256 (1562275-256*(1344+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1350_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block1351.size=min 256 (1562275-256*(1344+7))
              have he : min 256 (1562275-256*(1344+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1351_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1352.size=min 256 (1562275-256*(1344+8))
              have he : min 256 (1562275-256*(1344+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1352_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1353.size=min 256 (1562275-256*(1344+9))
              have he : min 256 (1562275-256*(1344+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1353_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1354.size=min 256 (1562275-256*(1344+10))
              have he : min 256 (1562275-256*(1344+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1354_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1355.size=min 256 (1562275-256*(1344+11))
              have he : min 256 (1562275-256*(1344+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1355_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1356.size=min 256 (1562275-256*(1344+12))
              have he : min 256 (1562275-256*(1344+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1356_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1357.size=min 256 (1562275-256*(1344+13))
              have he : min 256 (1562275-256*(1344+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1357_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1358.size=min 256 (1562275-256*(1344+14))
              have he : min 256 (1562275-256*(1344+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1358_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1359.size=min 256 (1562275-256*(1344+15))
              have he : min 256 (1562275-256*(1344+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1359_size_checked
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
              change rawFrame00Block1360.size=min 256 (1562275-256*(1344+16))
              have he : min 256 (1562275-256*(1344+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1360_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1361.size=min 256 (1562275-256*(1344+17))
              have he : min 256 (1562275-256*(1344+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1361_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1362.size=min 256 (1562275-256*(1344+18))
              have he : min 256 (1562275-256*(1344+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1362_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1363.size=min 256 (1562275-256*(1344+19))
              have he : min 256 (1562275-256*(1344+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1363_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1364.size=min 256 (1562275-256*(1344+20))
              have he : min 256 (1562275-256*(1344+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1364_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1365.size=min 256 (1562275-256*(1344+21))
              have he : min 256 (1562275-256*(1344+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1365_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1366.size=min 256 (1562275-256*(1344+22))
              have he : min 256 (1562275-256*(1344+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1366_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1367.size=min 256 (1562275-256*(1344+23))
              have he : min 256 (1562275-256*(1344+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1367_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1368.size=min 256 (1562275-256*(1344+24))
              have he : min 256 (1562275-256*(1344+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1368_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1369.size=min 256 (1562275-256*(1344+25))
              have he : min 256 (1562275-256*(1344+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1369_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1370.size=min 256 (1562275-256*(1344+26))
              have he : min 256 (1562275-256*(1344+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1370_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1371.size=min 256 (1562275-256*(1344+27))
              have he : min 256 (1562275-256*(1344+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1371_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1372.size=min 256 (1562275-256*(1344+28))
              have he : min 256 (1562275-256*(1344+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1372_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1373.size=min 256 (1562275-256*(1344+29))
              have he : min 256 (1562275-256*(1344+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1373_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1374.size=min 256 (1562275-256*(1344+30))
              have he : min 256 (1562275-256*(1344+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1374_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1375.size=min 256 (1562275-256*(1344+31))
              have he : min 256 (1562275-256*(1344+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1375_size_checked
  ·
    have he : 1562275≤256*(1344+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00042Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00042_boundary (b : Nat) (hb : b<32) (hpos : 0<1344+b) (hactive : 256*(1344+b)<1562275) :
    ((if b=0 then rawPart00042Previous else rawPart00042Lookup (b-1))[255]!).singletonWord <
      ((rawPart00042Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block1343[255]!).singletonWord<(rawFrame00Block1344[0]!).singletonWord
            have hs : rawFrame00Block1343.size=256 := beq_iff_eq.mp rawFrame00Block1343_size_checked
            have hh := of_decide_eq_true rawFrame00Block1344_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block1344[255]!).singletonWord<(rawFrame00Block1345[0]!).singletonWord
            have hs : rawFrame00Block1344.size=256 := beq_iff_eq.mp rawFrame00Block1344_size_checked
            have hh := of_decide_eq_true rawFrame00Block1345_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block1345[255]!).singletonWord<(rawFrame00Block1346[0]!).singletonWord
            have hs : rawFrame00Block1345.size=256 := beq_iff_eq.mp rawFrame00Block1345_size_checked
            have hh := of_decide_eq_true rawFrame00Block1346_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block1346[255]!).singletonWord<(rawFrame00Block1347[0]!).singletonWord
            have hs : rawFrame00Block1346.size=256 := beq_iff_eq.mp rawFrame00Block1346_size_checked
            have hh := of_decide_eq_true rawFrame00Block1347_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block1347[255]!).singletonWord<(rawFrame00Block1348[0]!).singletonWord
            have hs : rawFrame00Block1347.size=256 := beq_iff_eq.mp rawFrame00Block1347_size_checked
            have hh := of_decide_eq_true rawFrame00Block1348_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block1348[255]!).singletonWord<(rawFrame00Block1349[0]!).singletonWord
            have hs : rawFrame00Block1348.size=256 := beq_iff_eq.mp rawFrame00Block1348_size_checked
            have hh := of_decide_eq_true rawFrame00Block1349_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block1349[255]!).singletonWord<(rawFrame00Block1350[0]!).singletonWord
            have hs : rawFrame00Block1349.size=256 := beq_iff_eq.mp rawFrame00Block1349_size_checked
            have hh := of_decide_eq_true rawFrame00Block1350_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block1350[255]!).singletonWord<(rawFrame00Block1351[0]!).singletonWord
            have hs : rawFrame00Block1350.size=256 := beq_iff_eq.mp rawFrame00Block1350_size_checked
            have hh := of_decide_eq_true rawFrame00Block1351_boundary_checked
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
            change (rawFrame00Block1351[255]!).singletonWord<(rawFrame00Block1352[0]!).singletonWord
            have hs : rawFrame00Block1351.size=256 := beq_iff_eq.mp rawFrame00Block1351_size_checked
            have hh := of_decide_eq_true rawFrame00Block1352_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1352[255]!).singletonWord<(rawFrame00Block1353[0]!).singletonWord
            have hs : rawFrame00Block1352.size=256 := beq_iff_eq.mp rawFrame00Block1352_size_checked
            have hh := of_decide_eq_true rawFrame00Block1353_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1353[255]!).singletonWord<(rawFrame00Block1354[0]!).singletonWord
            have hs : rawFrame00Block1353.size=256 := beq_iff_eq.mp rawFrame00Block1353_size_checked
            have hh := of_decide_eq_true rawFrame00Block1354_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1354[255]!).singletonWord<(rawFrame00Block1355[0]!).singletonWord
            have hs : rawFrame00Block1354.size=256 := beq_iff_eq.mp rawFrame00Block1354_size_checked
            have hh := of_decide_eq_true rawFrame00Block1355_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1355[255]!).singletonWord<(rawFrame00Block1356[0]!).singletonWord
            have hs : rawFrame00Block1355.size=256 := beq_iff_eq.mp rawFrame00Block1355_size_checked
            have hh := of_decide_eq_true rawFrame00Block1356_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1356[255]!).singletonWord<(rawFrame00Block1357[0]!).singletonWord
            have hs : rawFrame00Block1356.size=256 := beq_iff_eq.mp rawFrame00Block1356_size_checked
            have hh := of_decide_eq_true rawFrame00Block1357_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1357[255]!).singletonWord<(rawFrame00Block1358[0]!).singletonWord
            have hs : rawFrame00Block1357.size=256 := beq_iff_eq.mp rawFrame00Block1357_size_checked
            have hh := of_decide_eq_true rawFrame00Block1358_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1358[255]!).singletonWord<(rawFrame00Block1359[0]!).singletonWord
            have hs : rawFrame00Block1358.size=256 := beq_iff_eq.mp rawFrame00Block1358_size_checked
            have hh := of_decide_eq_true rawFrame00Block1359_boundary_checked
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
            change (rawFrame00Block1359[255]!).singletonWord<(rawFrame00Block1360[0]!).singletonWord
            have hs : rawFrame00Block1359.size=256 := beq_iff_eq.mp rawFrame00Block1359_size_checked
            have hh := of_decide_eq_true rawFrame00Block1360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1360[255]!).singletonWord<(rawFrame00Block1361[0]!).singletonWord
            have hs : rawFrame00Block1360.size=256 := beq_iff_eq.mp rawFrame00Block1360_size_checked
            have hh := of_decide_eq_true rawFrame00Block1361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1361[255]!).singletonWord<(rawFrame00Block1362[0]!).singletonWord
            have hs : rawFrame00Block1361.size=256 := beq_iff_eq.mp rawFrame00Block1361_size_checked
            have hh := of_decide_eq_true rawFrame00Block1362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1362[255]!).singletonWord<(rawFrame00Block1363[0]!).singletonWord
            have hs : rawFrame00Block1362.size=256 := beq_iff_eq.mp rawFrame00Block1362_size_checked
            have hh := of_decide_eq_true rawFrame00Block1363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1363[255]!).singletonWord<(rawFrame00Block1364[0]!).singletonWord
            have hs : rawFrame00Block1363.size=256 := beq_iff_eq.mp rawFrame00Block1363_size_checked
            have hh := of_decide_eq_true rawFrame00Block1364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1364[255]!).singletonWord<(rawFrame00Block1365[0]!).singletonWord
            have hs : rawFrame00Block1364.size=256 := beq_iff_eq.mp rawFrame00Block1364_size_checked
            have hh := of_decide_eq_true rawFrame00Block1365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1365[255]!).singletonWord<(rawFrame00Block1366[0]!).singletonWord
            have hs : rawFrame00Block1365.size=256 := beq_iff_eq.mp rawFrame00Block1365_size_checked
            have hh := of_decide_eq_true rawFrame00Block1366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1366[255]!).singletonWord<(rawFrame00Block1367[0]!).singletonWord
            have hs : rawFrame00Block1366.size=256 := beq_iff_eq.mp rawFrame00Block1366_size_checked
            have hh := of_decide_eq_true rawFrame00Block1367_boundary_checked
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
            change (rawFrame00Block1367[255]!).singletonWord<(rawFrame00Block1368[0]!).singletonWord
            have hs : rawFrame00Block1367.size=256 := beq_iff_eq.mp rawFrame00Block1367_size_checked
            have hh := of_decide_eq_true rawFrame00Block1368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1368[255]!).singletonWord<(rawFrame00Block1369[0]!).singletonWord
            have hs : rawFrame00Block1368.size=256 := beq_iff_eq.mp rawFrame00Block1368_size_checked
            have hh := of_decide_eq_true rawFrame00Block1369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1369[255]!).singletonWord<(rawFrame00Block1370[0]!).singletonWord
            have hs : rawFrame00Block1369.size=256 := beq_iff_eq.mp rawFrame00Block1369_size_checked
            have hh := of_decide_eq_true rawFrame00Block1370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1370[255]!).singletonWord<(rawFrame00Block1371[0]!).singletonWord
            have hs : rawFrame00Block1370.size=256 := beq_iff_eq.mp rawFrame00Block1370_size_checked
            have hh := of_decide_eq_true rawFrame00Block1371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1371[255]!).singletonWord<(rawFrame00Block1372[0]!).singletonWord
            have hs : rawFrame00Block1371.size=256 := beq_iff_eq.mp rawFrame00Block1371_size_checked
            have hh := of_decide_eq_true rawFrame00Block1372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1372[255]!).singletonWord<(rawFrame00Block1373[0]!).singletonWord
            have hs : rawFrame00Block1372.size=256 := beq_iff_eq.mp rawFrame00Block1372_size_checked
            have hh := of_decide_eq_true rawFrame00Block1373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1373[255]!).singletonWord<(rawFrame00Block1374[0]!).singletonWord
            have hs : rawFrame00Block1373.size=256 := beq_iff_eq.mp rawFrame00Block1373_size_checked
            have hh := of_decide_eq_true rawFrame00Block1374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1374[255]!).singletonWord<(rawFrame00Block1375[0]!).singletonWord
            have hs : rawFrame00Block1374.size=256 := beq_iff_eq.mp rawFrame00Block1374_size_checked
            have hh := of_decide_eq_true rawFrame00Block1375_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00042_checked
#print axioms RawPart00042_size
#print axioms RawPart00042_boundary

end TanukiP62.RawSyndromeCover.CertificateData

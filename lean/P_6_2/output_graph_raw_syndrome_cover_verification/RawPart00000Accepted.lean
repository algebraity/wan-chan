import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00000_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00000Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0000=true
              exact rawFrame00Block0000_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0001=true
              exact rawFrame00Block0001_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0002=true
              exact rawFrame00Block0002_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0003=true
              exact rawFrame00Block0003_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0004=true
              exact rawFrame00Block0004_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0005=true
              exact rawFrame00Block0005_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0006=true
              exact rawFrame00Block0006_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0007=true
              exact rawFrame00Block0007_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0008=true
              exact rawFrame00Block0008_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0009=true
              exact rawFrame00Block0009_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0010=true
              exact rawFrame00Block0010_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0011=true
              exact rawFrame00Block0011_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0012=true
              exact rawFrame00Block0012_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0013=true
              exact rawFrame00Block0013_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0014=true
              exact rawFrame00Block0014_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0015=true
              exact rawFrame00Block0015_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0016=true
              exact rawFrame00Block0016_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0017=true
              exact rawFrame00Block0017_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0018=true
              exact rawFrame00Block0018_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0019=true
              exact rawFrame00Block0019_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0020=true
              exact rawFrame00Block0020_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0021=true
              exact rawFrame00Block0021_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0022=true
              exact rawFrame00Block0022_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0023=true
              exact rawFrame00Block0023_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0024=true
              exact rawFrame00Block0024_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0025=true
              exact rawFrame00Block0025_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0026=true
              exact rawFrame00Block0026_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0027=true
              exact rawFrame00Block0027_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0028=true
              exact rawFrame00Block0028_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0029=true
              exact rawFrame00Block0029_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0030=true
              exact rawFrame00Block0030_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0031=true
              exact rawFrame00Block0031_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00000Lookup b)=true
    rw [show rawPart00000Lookup b=#[] by simp only [rawPart00000Lookup,if_neg hc]]
    rfl

theorem RawPart00000_size (b : Nat) (hb : b<32) : (rawPart00000Lookup b).size=min 256 (1562275-256*(0+b)) := by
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
              change rawFrame00Block0000.size=min 256 (1562275-256*(0+0))
              have he : min 256 (1562275-256*(0+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0000_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0001.size=min 256 (1562275-256*(0+1))
              have he : min 256 (1562275-256*(0+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0001_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0002.size=min 256 (1562275-256*(0+2))
              have he : min 256 (1562275-256*(0+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0002_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0003.size=min 256 (1562275-256*(0+3))
              have he : min 256 (1562275-256*(0+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0003_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0004.size=min 256 (1562275-256*(0+4))
              have he : min 256 (1562275-256*(0+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0004_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0005.size=min 256 (1562275-256*(0+5))
              have he : min 256 (1562275-256*(0+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0005_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0006.size=min 256 (1562275-256*(0+6))
              have he : min 256 (1562275-256*(0+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0006_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0007.size=min 256 (1562275-256*(0+7))
              have he : min 256 (1562275-256*(0+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0007_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0008.size=min 256 (1562275-256*(0+8))
              have he : min 256 (1562275-256*(0+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0008_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0009.size=min 256 (1562275-256*(0+9))
              have he : min 256 (1562275-256*(0+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0009_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0010.size=min 256 (1562275-256*(0+10))
              have he : min 256 (1562275-256*(0+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0010_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0011.size=min 256 (1562275-256*(0+11))
              have he : min 256 (1562275-256*(0+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0011_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0012.size=min 256 (1562275-256*(0+12))
              have he : min 256 (1562275-256*(0+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0012_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0013.size=min 256 (1562275-256*(0+13))
              have he : min 256 (1562275-256*(0+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0013_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0014.size=min 256 (1562275-256*(0+14))
              have he : min 256 (1562275-256*(0+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0014_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0015.size=min 256 (1562275-256*(0+15))
              have he : min 256 (1562275-256*(0+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0015_size_checked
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
              change rawFrame00Block0016.size=min 256 (1562275-256*(0+16))
              have he : min 256 (1562275-256*(0+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0016_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0017.size=min 256 (1562275-256*(0+17))
              have he : min 256 (1562275-256*(0+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0017_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0018.size=min 256 (1562275-256*(0+18))
              have he : min 256 (1562275-256*(0+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0018_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0019.size=min 256 (1562275-256*(0+19))
              have he : min 256 (1562275-256*(0+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0019_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0020.size=min 256 (1562275-256*(0+20))
              have he : min 256 (1562275-256*(0+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0020_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0021.size=min 256 (1562275-256*(0+21))
              have he : min 256 (1562275-256*(0+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0021_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0022.size=min 256 (1562275-256*(0+22))
              have he : min 256 (1562275-256*(0+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0022_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0023.size=min 256 (1562275-256*(0+23))
              have he : min 256 (1562275-256*(0+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0023_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0024.size=min 256 (1562275-256*(0+24))
              have he : min 256 (1562275-256*(0+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0024_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0025.size=min 256 (1562275-256*(0+25))
              have he : min 256 (1562275-256*(0+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0025_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0026.size=min 256 (1562275-256*(0+26))
              have he : min 256 (1562275-256*(0+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0026_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0027.size=min 256 (1562275-256*(0+27))
              have he : min 256 (1562275-256*(0+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0027_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0028.size=min 256 (1562275-256*(0+28))
              have he : min 256 (1562275-256*(0+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0028_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0029.size=min 256 (1562275-256*(0+29))
              have he : min 256 (1562275-256*(0+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0029_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0030.size=min 256 (1562275-256*(0+30))
              have he : min 256 (1562275-256*(0+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0030_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0031.size=min 256 (1562275-256*(0+31))
              have he : min 256 (1562275-256*(0+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0031_size_checked
  ·
    have he : 1562275≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<1562275) :
    ((if b=0 then rawPart00000Previous else rawPart00000Lookup (b-1))[255]!).singletonWord <
      ((rawPart00000Lookup b)[0]!).singletonWord := by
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
            omega
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0000[255]!).singletonWord<(rawFrame00Block0001[0]!).singletonWord
            have hs : rawFrame00Block0000.size=256 := beq_iff_eq.mp rawFrame00Block0000_size_checked
            have hh := of_decide_eq_true rawFrame00Block0001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0001[255]!).singletonWord<(rawFrame00Block0002[0]!).singletonWord
            have hs : rawFrame00Block0001.size=256 := beq_iff_eq.mp rawFrame00Block0001_size_checked
            have hh := of_decide_eq_true rawFrame00Block0002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0002[255]!).singletonWord<(rawFrame00Block0003[0]!).singletonWord
            have hs : rawFrame00Block0002.size=256 := beq_iff_eq.mp rawFrame00Block0002_size_checked
            have hh := of_decide_eq_true rawFrame00Block0003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0003[255]!).singletonWord<(rawFrame00Block0004[0]!).singletonWord
            have hs : rawFrame00Block0003.size=256 := beq_iff_eq.mp rawFrame00Block0003_size_checked
            have hh := of_decide_eq_true rawFrame00Block0004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0004[255]!).singletonWord<(rawFrame00Block0005[0]!).singletonWord
            have hs : rawFrame00Block0004.size=256 := beq_iff_eq.mp rawFrame00Block0004_size_checked
            have hh := of_decide_eq_true rawFrame00Block0005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0005[255]!).singletonWord<(rawFrame00Block0006[0]!).singletonWord
            have hs : rawFrame00Block0005.size=256 := beq_iff_eq.mp rawFrame00Block0005_size_checked
            have hh := of_decide_eq_true rawFrame00Block0006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0006[255]!).singletonWord<(rawFrame00Block0007[0]!).singletonWord
            have hs : rawFrame00Block0006.size=256 := beq_iff_eq.mp rawFrame00Block0006_size_checked
            have hh := of_decide_eq_true rawFrame00Block0007_boundary_checked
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
            change (rawFrame00Block0007[255]!).singletonWord<(rawFrame00Block0008[0]!).singletonWord
            have hs : rawFrame00Block0007.size=256 := beq_iff_eq.mp rawFrame00Block0007_size_checked
            have hh := of_decide_eq_true rawFrame00Block0008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0008[255]!).singletonWord<(rawFrame00Block0009[0]!).singletonWord
            have hs : rawFrame00Block0008.size=256 := beq_iff_eq.mp rawFrame00Block0008_size_checked
            have hh := of_decide_eq_true rawFrame00Block0009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0009[255]!).singletonWord<(rawFrame00Block0010[0]!).singletonWord
            have hs : rawFrame00Block0009.size=256 := beq_iff_eq.mp rawFrame00Block0009_size_checked
            have hh := of_decide_eq_true rawFrame00Block0010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0010[255]!).singletonWord<(rawFrame00Block0011[0]!).singletonWord
            have hs : rawFrame00Block0010.size=256 := beq_iff_eq.mp rawFrame00Block0010_size_checked
            have hh := of_decide_eq_true rawFrame00Block0011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0011[255]!).singletonWord<(rawFrame00Block0012[0]!).singletonWord
            have hs : rawFrame00Block0011.size=256 := beq_iff_eq.mp rawFrame00Block0011_size_checked
            have hh := of_decide_eq_true rawFrame00Block0012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0012[255]!).singletonWord<(rawFrame00Block0013[0]!).singletonWord
            have hs : rawFrame00Block0012.size=256 := beq_iff_eq.mp rawFrame00Block0012_size_checked
            have hh := of_decide_eq_true rawFrame00Block0013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0013[255]!).singletonWord<(rawFrame00Block0014[0]!).singletonWord
            have hs : rawFrame00Block0013.size=256 := beq_iff_eq.mp rawFrame00Block0013_size_checked
            have hh := of_decide_eq_true rawFrame00Block0014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0014[255]!).singletonWord<(rawFrame00Block0015[0]!).singletonWord
            have hs : rawFrame00Block0014.size=256 := beq_iff_eq.mp rawFrame00Block0014_size_checked
            have hh := of_decide_eq_true rawFrame00Block0015_boundary_checked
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
            change (rawFrame00Block0015[255]!).singletonWord<(rawFrame00Block0016[0]!).singletonWord
            have hs : rawFrame00Block0015.size=256 := beq_iff_eq.mp rawFrame00Block0015_size_checked
            have hh := of_decide_eq_true rawFrame00Block0016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0016[255]!).singletonWord<(rawFrame00Block0017[0]!).singletonWord
            have hs : rawFrame00Block0016.size=256 := beq_iff_eq.mp rawFrame00Block0016_size_checked
            have hh := of_decide_eq_true rawFrame00Block0017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0017[255]!).singletonWord<(rawFrame00Block0018[0]!).singletonWord
            have hs : rawFrame00Block0017.size=256 := beq_iff_eq.mp rawFrame00Block0017_size_checked
            have hh := of_decide_eq_true rawFrame00Block0018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0018[255]!).singletonWord<(rawFrame00Block0019[0]!).singletonWord
            have hs : rawFrame00Block0018.size=256 := beq_iff_eq.mp rawFrame00Block0018_size_checked
            have hh := of_decide_eq_true rawFrame00Block0019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0019[255]!).singletonWord<(rawFrame00Block0020[0]!).singletonWord
            have hs : rawFrame00Block0019.size=256 := beq_iff_eq.mp rawFrame00Block0019_size_checked
            have hh := of_decide_eq_true rawFrame00Block0020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0020[255]!).singletonWord<(rawFrame00Block0021[0]!).singletonWord
            have hs : rawFrame00Block0020.size=256 := beq_iff_eq.mp rawFrame00Block0020_size_checked
            have hh := of_decide_eq_true rawFrame00Block0021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0021[255]!).singletonWord<(rawFrame00Block0022[0]!).singletonWord
            have hs : rawFrame00Block0021.size=256 := beq_iff_eq.mp rawFrame00Block0021_size_checked
            have hh := of_decide_eq_true rawFrame00Block0022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0022[255]!).singletonWord<(rawFrame00Block0023[0]!).singletonWord
            have hs : rawFrame00Block0022.size=256 := beq_iff_eq.mp rawFrame00Block0022_size_checked
            have hh := of_decide_eq_true rawFrame00Block0023_boundary_checked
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
            change (rawFrame00Block0023[255]!).singletonWord<(rawFrame00Block0024[0]!).singletonWord
            have hs : rawFrame00Block0023.size=256 := beq_iff_eq.mp rawFrame00Block0023_size_checked
            have hh := of_decide_eq_true rawFrame00Block0024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0024[255]!).singletonWord<(rawFrame00Block0025[0]!).singletonWord
            have hs : rawFrame00Block0024.size=256 := beq_iff_eq.mp rawFrame00Block0024_size_checked
            have hh := of_decide_eq_true rawFrame00Block0025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0025[255]!).singletonWord<(rawFrame00Block0026[0]!).singletonWord
            have hs : rawFrame00Block0025.size=256 := beq_iff_eq.mp rawFrame00Block0025_size_checked
            have hh := of_decide_eq_true rawFrame00Block0026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0026[255]!).singletonWord<(rawFrame00Block0027[0]!).singletonWord
            have hs : rawFrame00Block0026.size=256 := beq_iff_eq.mp rawFrame00Block0026_size_checked
            have hh := of_decide_eq_true rawFrame00Block0027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0027[255]!).singletonWord<(rawFrame00Block0028[0]!).singletonWord
            have hs : rawFrame00Block0027.size=256 := beq_iff_eq.mp rawFrame00Block0027_size_checked
            have hh := of_decide_eq_true rawFrame00Block0028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0028[255]!).singletonWord<(rawFrame00Block0029[0]!).singletonWord
            have hs : rawFrame00Block0028.size=256 := beq_iff_eq.mp rawFrame00Block0028_size_checked
            have hh := of_decide_eq_true rawFrame00Block0029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0029[255]!).singletonWord<(rawFrame00Block0030[0]!).singletonWord
            have hs : rawFrame00Block0029.size=256 := beq_iff_eq.mp rawFrame00Block0029_size_checked
            have hh := of_decide_eq_true rawFrame00Block0030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0030[255]!).singletonWord<(rawFrame00Block0031[0]!).singletonWord
            have hs : rawFrame00Block0030.size=256 := beq_iff_eq.mp rawFrame00Block0030_size_checked
            have hh := of_decide_eq_true rawFrame00Block0031_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00000_checked
#print axioms RawPart00000_size
#print axioms RawPart00000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

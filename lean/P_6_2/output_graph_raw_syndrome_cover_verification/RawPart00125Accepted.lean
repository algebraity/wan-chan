import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00125Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part124Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00125_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00125Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4000=true
              exact rawFrame00Block4000_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4001=true
              exact rawFrame00Block4001_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4002=true
              exact rawFrame00Block4002_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4003=true
              exact rawFrame00Block4003_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4004=true
              exact rawFrame00Block4004_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4005=true
              exact rawFrame00Block4005_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4006=true
              exact rawFrame00Block4006_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4007=true
              exact rawFrame00Block4007_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4008=true
              exact rawFrame00Block4008_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4009=true
              exact rawFrame00Block4009_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4010=true
              exact rawFrame00Block4010_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4011=true
              exact rawFrame00Block4011_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4012=true
              exact rawFrame00Block4012_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4013=true
              exact rawFrame00Block4013_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4014=true
              exact rawFrame00Block4014_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4015=true
              exact rawFrame00Block4015_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4016=true
              exact rawFrame00Block4016_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4017=true
              exact rawFrame00Block4017_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4018=true
              exact rawFrame00Block4018_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4019=true
              exact rawFrame00Block4019_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4020=true
              exact rawFrame00Block4020_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4021=true
              exact rawFrame00Block4021_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4022=true
              exact rawFrame00Block4022_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4023=true
              exact rawFrame00Block4023_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4024=true
              exact rawFrame00Block4024_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4025=true
              exact rawFrame00Block4025_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4026=true
              exact rawFrame00Block4026_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4027=true
              exact rawFrame00Block4027_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4028=true
              exact rawFrame00Block4028_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4029=true
              exact rawFrame00Block4029_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4030=true
              exact rawFrame00Block4030_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4031=true
              exact rawFrame00Block4031_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00125Lookup b)=true
    rw [show rawPart00125Lookup b=#[] by simp only [rawPart00125Lookup,if_neg hc]]
    rfl

theorem RawPart00125_size (b : Nat) (hb : b<32) : (rawPart00125Lookup b).size=min 256 (1562275-256*(4000+b)) := by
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
              change rawFrame00Block4000.size=min 256 (1562275-256*(4000+0))
              have he : min 256 (1562275-256*(4000+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4000_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4001.size=min 256 (1562275-256*(4000+1))
              have he : min 256 (1562275-256*(4000+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4001_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4002.size=min 256 (1562275-256*(4000+2))
              have he : min 256 (1562275-256*(4000+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4002_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4003.size=min 256 (1562275-256*(4000+3))
              have he : min 256 (1562275-256*(4000+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4003_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4004.size=min 256 (1562275-256*(4000+4))
              have he : min 256 (1562275-256*(4000+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4004_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4005.size=min 256 (1562275-256*(4000+5))
              have he : min 256 (1562275-256*(4000+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4005_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4006.size=min 256 (1562275-256*(4000+6))
              have he : min 256 (1562275-256*(4000+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4006_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4007.size=min 256 (1562275-256*(4000+7))
              have he : min 256 (1562275-256*(4000+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4007_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4008.size=min 256 (1562275-256*(4000+8))
              have he : min 256 (1562275-256*(4000+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4008_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4009.size=min 256 (1562275-256*(4000+9))
              have he : min 256 (1562275-256*(4000+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4009_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4010.size=min 256 (1562275-256*(4000+10))
              have he : min 256 (1562275-256*(4000+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4010_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4011.size=min 256 (1562275-256*(4000+11))
              have he : min 256 (1562275-256*(4000+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4011_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4012.size=min 256 (1562275-256*(4000+12))
              have he : min 256 (1562275-256*(4000+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4012_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4013.size=min 256 (1562275-256*(4000+13))
              have he : min 256 (1562275-256*(4000+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4013_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4014.size=min 256 (1562275-256*(4000+14))
              have he : min 256 (1562275-256*(4000+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4014_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4015.size=min 256 (1562275-256*(4000+15))
              have he : min 256 (1562275-256*(4000+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4015_size_checked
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
              change rawFrame00Block4016.size=min 256 (1562275-256*(4000+16))
              have he : min 256 (1562275-256*(4000+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4016_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4017.size=min 256 (1562275-256*(4000+17))
              have he : min 256 (1562275-256*(4000+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4017_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4018.size=min 256 (1562275-256*(4000+18))
              have he : min 256 (1562275-256*(4000+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4018_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4019.size=min 256 (1562275-256*(4000+19))
              have he : min 256 (1562275-256*(4000+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4019_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4020.size=min 256 (1562275-256*(4000+20))
              have he : min 256 (1562275-256*(4000+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4020_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4021.size=min 256 (1562275-256*(4000+21))
              have he : min 256 (1562275-256*(4000+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4021_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4022.size=min 256 (1562275-256*(4000+22))
              have he : min 256 (1562275-256*(4000+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4022_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4023.size=min 256 (1562275-256*(4000+23))
              have he : min 256 (1562275-256*(4000+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4023_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4024.size=min 256 (1562275-256*(4000+24))
              have he : min 256 (1562275-256*(4000+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4024_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4025.size=min 256 (1562275-256*(4000+25))
              have he : min 256 (1562275-256*(4000+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4025_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4026.size=min 256 (1562275-256*(4000+26))
              have he : min 256 (1562275-256*(4000+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4026_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4027.size=min 256 (1562275-256*(4000+27))
              have he : min 256 (1562275-256*(4000+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4027_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4028.size=min 256 (1562275-256*(4000+28))
              have he : min 256 (1562275-256*(4000+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4028_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4029.size=min 256 (1562275-256*(4000+29))
              have he : min 256 (1562275-256*(4000+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4029_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4030.size=min 256 (1562275-256*(4000+30))
              have he : min 256 (1562275-256*(4000+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4030_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4031.size=min 256 (1562275-256*(4000+31))
              have he : min 256 (1562275-256*(4000+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4031_size_checked
  ·
    have he : 1562275≤256*(4000+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00125Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00125_boundary (b : Nat) (hb : b<32) (hpos : 0<4000+b) (hactive : 256*(4000+b)<1562275) :
    ((if b=0 then rawPart00125Previous else rawPart00125Lookup (b-1))[255]!).singletonWord <
      ((rawPart00125Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3999[255]!).singletonWord<(rawFrame00Block4000[0]!).singletonWord
            have hs : rawFrame00Block3999.size=256 := beq_iff_eq.mp rawFrame00Block3999_size_checked
            have hh := of_decide_eq_true rawFrame00Block4000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4000[255]!).singletonWord<(rawFrame00Block4001[0]!).singletonWord
            have hs : rawFrame00Block4000.size=256 := beq_iff_eq.mp rawFrame00Block4000_size_checked
            have hh := of_decide_eq_true rawFrame00Block4001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4001[255]!).singletonWord<(rawFrame00Block4002[0]!).singletonWord
            have hs : rawFrame00Block4001.size=256 := beq_iff_eq.mp rawFrame00Block4001_size_checked
            have hh := of_decide_eq_true rawFrame00Block4002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4002[255]!).singletonWord<(rawFrame00Block4003[0]!).singletonWord
            have hs : rawFrame00Block4002.size=256 := beq_iff_eq.mp rawFrame00Block4002_size_checked
            have hh := of_decide_eq_true rawFrame00Block4003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4003[255]!).singletonWord<(rawFrame00Block4004[0]!).singletonWord
            have hs : rawFrame00Block4003.size=256 := beq_iff_eq.mp rawFrame00Block4003_size_checked
            have hh := of_decide_eq_true rawFrame00Block4004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4004[255]!).singletonWord<(rawFrame00Block4005[0]!).singletonWord
            have hs : rawFrame00Block4004.size=256 := beq_iff_eq.mp rawFrame00Block4004_size_checked
            have hh := of_decide_eq_true rawFrame00Block4005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4005[255]!).singletonWord<(rawFrame00Block4006[0]!).singletonWord
            have hs : rawFrame00Block4005.size=256 := beq_iff_eq.mp rawFrame00Block4005_size_checked
            have hh := of_decide_eq_true rawFrame00Block4006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4006[255]!).singletonWord<(rawFrame00Block4007[0]!).singletonWord
            have hs : rawFrame00Block4006.size=256 := beq_iff_eq.mp rawFrame00Block4006_size_checked
            have hh := of_decide_eq_true rawFrame00Block4007_boundary_checked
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
            change (rawFrame00Block4007[255]!).singletonWord<(rawFrame00Block4008[0]!).singletonWord
            have hs : rawFrame00Block4007.size=256 := beq_iff_eq.mp rawFrame00Block4007_size_checked
            have hh := of_decide_eq_true rawFrame00Block4008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4008[255]!).singletonWord<(rawFrame00Block4009[0]!).singletonWord
            have hs : rawFrame00Block4008.size=256 := beq_iff_eq.mp rawFrame00Block4008_size_checked
            have hh := of_decide_eq_true rawFrame00Block4009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4009[255]!).singletonWord<(rawFrame00Block4010[0]!).singletonWord
            have hs : rawFrame00Block4009.size=256 := beq_iff_eq.mp rawFrame00Block4009_size_checked
            have hh := of_decide_eq_true rawFrame00Block4010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4010[255]!).singletonWord<(rawFrame00Block4011[0]!).singletonWord
            have hs : rawFrame00Block4010.size=256 := beq_iff_eq.mp rawFrame00Block4010_size_checked
            have hh := of_decide_eq_true rawFrame00Block4011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4011[255]!).singletonWord<(rawFrame00Block4012[0]!).singletonWord
            have hs : rawFrame00Block4011.size=256 := beq_iff_eq.mp rawFrame00Block4011_size_checked
            have hh := of_decide_eq_true rawFrame00Block4012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4012[255]!).singletonWord<(rawFrame00Block4013[0]!).singletonWord
            have hs : rawFrame00Block4012.size=256 := beq_iff_eq.mp rawFrame00Block4012_size_checked
            have hh := of_decide_eq_true rawFrame00Block4013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4013[255]!).singletonWord<(rawFrame00Block4014[0]!).singletonWord
            have hs : rawFrame00Block4013.size=256 := beq_iff_eq.mp rawFrame00Block4013_size_checked
            have hh := of_decide_eq_true rawFrame00Block4014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4014[255]!).singletonWord<(rawFrame00Block4015[0]!).singletonWord
            have hs : rawFrame00Block4014.size=256 := beq_iff_eq.mp rawFrame00Block4014_size_checked
            have hh := of_decide_eq_true rawFrame00Block4015_boundary_checked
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
            change (rawFrame00Block4015[255]!).singletonWord<(rawFrame00Block4016[0]!).singletonWord
            have hs : rawFrame00Block4015.size=256 := beq_iff_eq.mp rawFrame00Block4015_size_checked
            have hh := of_decide_eq_true rawFrame00Block4016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4016[255]!).singletonWord<(rawFrame00Block4017[0]!).singletonWord
            have hs : rawFrame00Block4016.size=256 := beq_iff_eq.mp rawFrame00Block4016_size_checked
            have hh := of_decide_eq_true rawFrame00Block4017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4017[255]!).singletonWord<(rawFrame00Block4018[0]!).singletonWord
            have hs : rawFrame00Block4017.size=256 := beq_iff_eq.mp rawFrame00Block4017_size_checked
            have hh := of_decide_eq_true rawFrame00Block4018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4018[255]!).singletonWord<(rawFrame00Block4019[0]!).singletonWord
            have hs : rawFrame00Block4018.size=256 := beq_iff_eq.mp rawFrame00Block4018_size_checked
            have hh := of_decide_eq_true rawFrame00Block4019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4019[255]!).singletonWord<(rawFrame00Block4020[0]!).singletonWord
            have hs : rawFrame00Block4019.size=256 := beq_iff_eq.mp rawFrame00Block4019_size_checked
            have hh := of_decide_eq_true rawFrame00Block4020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4020[255]!).singletonWord<(rawFrame00Block4021[0]!).singletonWord
            have hs : rawFrame00Block4020.size=256 := beq_iff_eq.mp rawFrame00Block4020_size_checked
            have hh := of_decide_eq_true rawFrame00Block4021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4021[255]!).singletonWord<(rawFrame00Block4022[0]!).singletonWord
            have hs : rawFrame00Block4021.size=256 := beq_iff_eq.mp rawFrame00Block4021_size_checked
            have hh := of_decide_eq_true rawFrame00Block4022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4022[255]!).singletonWord<(rawFrame00Block4023[0]!).singletonWord
            have hs : rawFrame00Block4022.size=256 := beq_iff_eq.mp rawFrame00Block4022_size_checked
            have hh := of_decide_eq_true rawFrame00Block4023_boundary_checked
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
            change (rawFrame00Block4023[255]!).singletonWord<(rawFrame00Block4024[0]!).singletonWord
            have hs : rawFrame00Block4023.size=256 := beq_iff_eq.mp rawFrame00Block4023_size_checked
            have hh := of_decide_eq_true rawFrame00Block4024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4024[255]!).singletonWord<(rawFrame00Block4025[0]!).singletonWord
            have hs : rawFrame00Block4024.size=256 := beq_iff_eq.mp rawFrame00Block4024_size_checked
            have hh := of_decide_eq_true rawFrame00Block4025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4025[255]!).singletonWord<(rawFrame00Block4026[0]!).singletonWord
            have hs : rawFrame00Block4025.size=256 := beq_iff_eq.mp rawFrame00Block4025_size_checked
            have hh := of_decide_eq_true rawFrame00Block4026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4026[255]!).singletonWord<(rawFrame00Block4027[0]!).singletonWord
            have hs : rawFrame00Block4026.size=256 := beq_iff_eq.mp rawFrame00Block4026_size_checked
            have hh := of_decide_eq_true rawFrame00Block4027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4027[255]!).singletonWord<(rawFrame00Block4028[0]!).singletonWord
            have hs : rawFrame00Block4027.size=256 := beq_iff_eq.mp rawFrame00Block4027_size_checked
            have hh := of_decide_eq_true rawFrame00Block4028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4028[255]!).singletonWord<(rawFrame00Block4029[0]!).singletonWord
            have hs : rawFrame00Block4028.size=256 := beq_iff_eq.mp rawFrame00Block4028_size_checked
            have hh := of_decide_eq_true rawFrame00Block4029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4029[255]!).singletonWord<(rawFrame00Block4030[0]!).singletonWord
            have hs : rawFrame00Block4029.size=256 := beq_iff_eq.mp rawFrame00Block4029_size_checked
            have hh := of_decide_eq_true rawFrame00Block4030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4030[255]!).singletonWord<(rawFrame00Block4031[0]!).singletonWord
            have hs : rawFrame00Block4030.size=256 := beq_iff_eq.mp rawFrame00Block4030_size_checked
            have hh := of_decide_eq_true rawFrame00Block4031_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00125_checked
#print axioms RawPart00125_size
#print axioms RawPart00125_boundary

end TanukiP62.RawSyndromeCover.CertificateData

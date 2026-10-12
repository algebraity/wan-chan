import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00031Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part031Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part030Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00031_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00031Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0992=true
              exact rawFrame00Block0992_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0993=true
              exact rawFrame00Block0993_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0994=true
              exact rawFrame00Block0994_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0995=true
              exact rawFrame00Block0995_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0996=true
              exact rawFrame00Block0996_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0997=true
              exact rawFrame00Block0997_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0998=true
              exact rawFrame00Block0998_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0999=true
              exact rawFrame00Block0999_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1000=true
              exact rawFrame00Block1000_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1001=true
              exact rawFrame00Block1001_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1002=true
              exact rawFrame00Block1002_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1003=true
              exact rawFrame00Block1003_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1004=true
              exact rawFrame00Block1004_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1005=true
              exact rawFrame00Block1005_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1006=true
              exact rawFrame00Block1006_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1007=true
              exact rawFrame00Block1007_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1008=true
              exact rawFrame00Block1008_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1009=true
              exact rawFrame00Block1009_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1010=true
              exact rawFrame00Block1010_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1011=true
              exact rawFrame00Block1011_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1012=true
              exact rawFrame00Block1012_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1013=true
              exact rawFrame00Block1013_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1014=true
              exact rawFrame00Block1014_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1015=true
              exact rawFrame00Block1015_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1016=true
              exact rawFrame00Block1016_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1017=true
              exact rawFrame00Block1017_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1018=true
              exact rawFrame00Block1018_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1019=true
              exact rawFrame00Block1019_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1020=true
              exact rawFrame00Block1020_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1021=true
              exact rawFrame00Block1021_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1022=true
              exact rawFrame00Block1022_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block1023=true
              exact rawFrame00Block1023_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00031Lookup b)=true
    rw [show rawPart00031Lookup b=#[] by simp only [rawPart00031Lookup,if_neg hc]]
    rfl

theorem RawPart00031_size (b : Nat) (hb : b<32) : (rawPart00031Lookup b).size=min 256 (1562275-256*(992+b)) := by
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
              change rawFrame00Block0992.size=min 256 (1562275-256*(992+0))
              have he : min 256 (1562275-256*(992+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0992_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0993.size=min 256 (1562275-256*(992+1))
              have he : min 256 (1562275-256*(992+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0993_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0994.size=min 256 (1562275-256*(992+2))
              have he : min 256 (1562275-256*(992+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0994_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0995.size=min 256 (1562275-256*(992+3))
              have he : min 256 (1562275-256*(992+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0995_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0996.size=min 256 (1562275-256*(992+4))
              have he : min 256 (1562275-256*(992+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0996_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0997.size=min 256 (1562275-256*(992+5))
              have he : min 256 (1562275-256*(992+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0997_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0998.size=min 256 (1562275-256*(992+6))
              have he : min 256 (1562275-256*(992+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0998_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0999.size=min 256 (1562275-256*(992+7))
              have he : min 256 (1562275-256*(992+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0999_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block1000.size=min 256 (1562275-256*(992+8))
              have he : min 256 (1562275-256*(992+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1000_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block1001.size=min 256 (1562275-256*(992+9))
              have he : min 256 (1562275-256*(992+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1001_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block1002.size=min 256 (1562275-256*(992+10))
              have he : min 256 (1562275-256*(992+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1002_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block1003.size=min 256 (1562275-256*(992+11))
              have he : min 256 (1562275-256*(992+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1003_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block1004.size=min 256 (1562275-256*(992+12))
              have he : min 256 (1562275-256*(992+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1004_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block1005.size=min 256 (1562275-256*(992+13))
              have he : min 256 (1562275-256*(992+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1005_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block1006.size=min 256 (1562275-256*(992+14))
              have he : min 256 (1562275-256*(992+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1006_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block1007.size=min 256 (1562275-256*(992+15))
              have he : min 256 (1562275-256*(992+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1007_size_checked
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
              change rawFrame00Block1008.size=min 256 (1562275-256*(992+16))
              have he : min 256 (1562275-256*(992+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1008_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block1009.size=min 256 (1562275-256*(992+17))
              have he : min 256 (1562275-256*(992+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1009_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block1010.size=min 256 (1562275-256*(992+18))
              have he : min 256 (1562275-256*(992+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1010_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block1011.size=min 256 (1562275-256*(992+19))
              have he : min 256 (1562275-256*(992+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1011_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block1012.size=min 256 (1562275-256*(992+20))
              have he : min 256 (1562275-256*(992+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1012_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block1013.size=min 256 (1562275-256*(992+21))
              have he : min 256 (1562275-256*(992+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1013_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block1014.size=min 256 (1562275-256*(992+22))
              have he : min 256 (1562275-256*(992+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1014_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block1015.size=min 256 (1562275-256*(992+23))
              have he : min 256 (1562275-256*(992+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1015_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block1016.size=min 256 (1562275-256*(992+24))
              have he : min 256 (1562275-256*(992+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1016_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block1017.size=min 256 (1562275-256*(992+25))
              have he : min 256 (1562275-256*(992+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1017_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block1018.size=min 256 (1562275-256*(992+26))
              have he : min 256 (1562275-256*(992+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1018_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block1019.size=min 256 (1562275-256*(992+27))
              have he : min 256 (1562275-256*(992+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1019_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block1020.size=min 256 (1562275-256*(992+28))
              have he : min 256 (1562275-256*(992+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1020_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block1021.size=min 256 (1562275-256*(992+29))
              have he : min 256 (1562275-256*(992+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1021_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block1022.size=min 256 (1562275-256*(992+30))
              have he : min 256 (1562275-256*(992+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1022_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block1023.size=min 256 (1562275-256*(992+31))
              have he : min 256 (1562275-256*(992+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block1023_size_checked
  ·
    have he : 1562275≤256*(992+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00031Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00031_boundary (b : Nat) (hb : b<32) (hpos : 0<992+b) (hactive : 256*(992+b)<1562275) :
    ((if b=0 then rawPart00031Previous else rawPart00031Lookup (b-1))[255]!).singletonWord <
      ((rawPart00031Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0991[255]!).singletonWord<(rawFrame00Block0992[0]!).singletonWord
            have hs : rawFrame00Block0991.size=256 := beq_iff_eq.mp rawFrame00Block0991_size_checked
            have hh := of_decide_eq_true rawFrame00Block0992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0992[255]!).singletonWord<(rawFrame00Block0993[0]!).singletonWord
            have hs : rawFrame00Block0992.size=256 := beq_iff_eq.mp rawFrame00Block0992_size_checked
            have hh := of_decide_eq_true rawFrame00Block0993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0993[255]!).singletonWord<(rawFrame00Block0994[0]!).singletonWord
            have hs : rawFrame00Block0993.size=256 := beq_iff_eq.mp rawFrame00Block0993_size_checked
            have hh := of_decide_eq_true rawFrame00Block0994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0994[255]!).singletonWord<(rawFrame00Block0995[0]!).singletonWord
            have hs : rawFrame00Block0994.size=256 := beq_iff_eq.mp rawFrame00Block0994_size_checked
            have hh := of_decide_eq_true rawFrame00Block0995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0995[255]!).singletonWord<(rawFrame00Block0996[0]!).singletonWord
            have hs : rawFrame00Block0995.size=256 := beq_iff_eq.mp rawFrame00Block0995_size_checked
            have hh := of_decide_eq_true rawFrame00Block0996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0996[255]!).singletonWord<(rawFrame00Block0997[0]!).singletonWord
            have hs : rawFrame00Block0996.size=256 := beq_iff_eq.mp rawFrame00Block0996_size_checked
            have hh := of_decide_eq_true rawFrame00Block0997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0997[255]!).singletonWord<(rawFrame00Block0998[0]!).singletonWord
            have hs : rawFrame00Block0997.size=256 := beq_iff_eq.mp rawFrame00Block0997_size_checked
            have hh := of_decide_eq_true rawFrame00Block0998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0998[255]!).singletonWord<(rawFrame00Block0999[0]!).singletonWord
            have hs : rawFrame00Block0998.size=256 := beq_iff_eq.mp rawFrame00Block0998_size_checked
            have hh := of_decide_eq_true rawFrame00Block0999_boundary_checked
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
            change (rawFrame00Block0999[255]!).singletonWord<(rawFrame00Block1000[0]!).singletonWord
            have hs : rawFrame00Block0999.size=256 := beq_iff_eq.mp rawFrame00Block0999_size_checked
            have hh := of_decide_eq_true rawFrame00Block1000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block1000[255]!).singletonWord<(rawFrame00Block1001[0]!).singletonWord
            have hs : rawFrame00Block1000.size=256 := beq_iff_eq.mp rawFrame00Block1000_size_checked
            have hh := of_decide_eq_true rawFrame00Block1001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block1001[255]!).singletonWord<(rawFrame00Block1002[0]!).singletonWord
            have hs : rawFrame00Block1001.size=256 := beq_iff_eq.mp rawFrame00Block1001_size_checked
            have hh := of_decide_eq_true rawFrame00Block1002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block1002[255]!).singletonWord<(rawFrame00Block1003[0]!).singletonWord
            have hs : rawFrame00Block1002.size=256 := beq_iff_eq.mp rawFrame00Block1002_size_checked
            have hh := of_decide_eq_true rawFrame00Block1003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block1003[255]!).singletonWord<(rawFrame00Block1004[0]!).singletonWord
            have hs : rawFrame00Block1003.size=256 := beq_iff_eq.mp rawFrame00Block1003_size_checked
            have hh := of_decide_eq_true rawFrame00Block1004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block1004[255]!).singletonWord<(rawFrame00Block1005[0]!).singletonWord
            have hs : rawFrame00Block1004.size=256 := beq_iff_eq.mp rawFrame00Block1004_size_checked
            have hh := of_decide_eq_true rawFrame00Block1005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block1005[255]!).singletonWord<(rawFrame00Block1006[0]!).singletonWord
            have hs : rawFrame00Block1005.size=256 := beq_iff_eq.mp rawFrame00Block1005_size_checked
            have hh := of_decide_eq_true rawFrame00Block1006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block1006[255]!).singletonWord<(rawFrame00Block1007[0]!).singletonWord
            have hs : rawFrame00Block1006.size=256 := beq_iff_eq.mp rawFrame00Block1006_size_checked
            have hh := of_decide_eq_true rawFrame00Block1007_boundary_checked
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
            change (rawFrame00Block1007[255]!).singletonWord<(rawFrame00Block1008[0]!).singletonWord
            have hs : rawFrame00Block1007.size=256 := beq_iff_eq.mp rawFrame00Block1007_size_checked
            have hh := of_decide_eq_true rawFrame00Block1008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block1008[255]!).singletonWord<(rawFrame00Block1009[0]!).singletonWord
            have hs : rawFrame00Block1008.size=256 := beq_iff_eq.mp rawFrame00Block1008_size_checked
            have hh := of_decide_eq_true rawFrame00Block1009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block1009[255]!).singletonWord<(rawFrame00Block1010[0]!).singletonWord
            have hs : rawFrame00Block1009.size=256 := beq_iff_eq.mp rawFrame00Block1009_size_checked
            have hh := of_decide_eq_true rawFrame00Block1010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block1010[255]!).singletonWord<(rawFrame00Block1011[0]!).singletonWord
            have hs : rawFrame00Block1010.size=256 := beq_iff_eq.mp rawFrame00Block1010_size_checked
            have hh := of_decide_eq_true rawFrame00Block1011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block1011[255]!).singletonWord<(rawFrame00Block1012[0]!).singletonWord
            have hs : rawFrame00Block1011.size=256 := beq_iff_eq.mp rawFrame00Block1011_size_checked
            have hh := of_decide_eq_true rawFrame00Block1012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block1012[255]!).singletonWord<(rawFrame00Block1013[0]!).singletonWord
            have hs : rawFrame00Block1012.size=256 := beq_iff_eq.mp rawFrame00Block1012_size_checked
            have hh := of_decide_eq_true rawFrame00Block1013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block1013[255]!).singletonWord<(rawFrame00Block1014[0]!).singletonWord
            have hs : rawFrame00Block1013.size=256 := beq_iff_eq.mp rawFrame00Block1013_size_checked
            have hh := of_decide_eq_true rawFrame00Block1014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block1014[255]!).singletonWord<(rawFrame00Block1015[0]!).singletonWord
            have hs : rawFrame00Block1014.size=256 := beq_iff_eq.mp rawFrame00Block1014_size_checked
            have hh := of_decide_eq_true rawFrame00Block1015_boundary_checked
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
            change (rawFrame00Block1015[255]!).singletonWord<(rawFrame00Block1016[0]!).singletonWord
            have hs : rawFrame00Block1015.size=256 := beq_iff_eq.mp rawFrame00Block1015_size_checked
            have hh := of_decide_eq_true rawFrame00Block1016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block1016[255]!).singletonWord<(rawFrame00Block1017[0]!).singletonWord
            have hs : rawFrame00Block1016.size=256 := beq_iff_eq.mp rawFrame00Block1016_size_checked
            have hh := of_decide_eq_true rawFrame00Block1017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block1017[255]!).singletonWord<(rawFrame00Block1018[0]!).singletonWord
            have hs : rawFrame00Block1017.size=256 := beq_iff_eq.mp rawFrame00Block1017_size_checked
            have hh := of_decide_eq_true rawFrame00Block1018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block1018[255]!).singletonWord<(rawFrame00Block1019[0]!).singletonWord
            have hs : rawFrame00Block1018.size=256 := beq_iff_eq.mp rawFrame00Block1018_size_checked
            have hh := of_decide_eq_true rawFrame00Block1019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block1019[255]!).singletonWord<(rawFrame00Block1020[0]!).singletonWord
            have hs : rawFrame00Block1019.size=256 := beq_iff_eq.mp rawFrame00Block1019_size_checked
            have hh := of_decide_eq_true rawFrame00Block1020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block1020[255]!).singletonWord<(rawFrame00Block1021[0]!).singletonWord
            have hs : rawFrame00Block1020.size=256 := beq_iff_eq.mp rawFrame00Block1020_size_checked
            have hh := of_decide_eq_true rawFrame00Block1021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block1021[255]!).singletonWord<(rawFrame00Block1022[0]!).singletonWord
            have hs : rawFrame00Block1021.size=256 := beq_iff_eq.mp rawFrame00Block1021_size_checked
            have hh := of_decide_eq_true rawFrame00Block1022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block1022[255]!).singletonWord<(rawFrame00Block1023[0]!).singletonWord
            have hs : rawFrame00Block1022.size=256 := beq_iff_eq.mp rawFrame00Block1022_size_checked
            have hh := of_decide_eq_true rawFrame00Block1023_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00031_checked
#print axioms RawPart00031_size
#print axioms RawPart00031_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00156Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part156Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part155Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00156_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00156Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4992=true
              exact rawFrame00Block4992_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4993=true
              exact rawFrame00Block4993_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4994=true
              exact rawFrame00Block4994_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4995=true
              exact rawFrame00Block4995_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4996=true
              exact rawFrame00Block4996_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4997=true
              exact rawFrame00Block4997_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4998=true
              exact rawFrame00Block4998_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4999=true
              exact rawFrame00Block4999_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5000=true
              exact rawFrame00Block5000_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5001=true
              exact rawFrame00Block5001_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5002=true
              exact rawFrame00Block5002_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5003=true
              exact rawFrame00Block5003_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5004=true
              exact rawFrame00Block5004_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5005=true
              exact rawFrame00Block5005_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5006=true
              exact rawFrame00Block5006_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5007=true
              exact rawFrame00Block5007_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5008=true
              exact rawFrame00Block5008_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5009=true
              exact rawFrame00Block5009_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5010=true
              exact rawFrame00Block5010_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5011=true
              exact rawFrame00Block5011_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5012=true
              exact rawFrame00Block5012_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5013=true
              exact rawFrame00Block5013_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5014=true
              exact rawFrame00Block5014_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5015=true
              exact rawFrame00Block5015_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5016=true
              exact rawFrame00Block5016_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5017=true
              exact rawFrame00Block5017_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5018=true
              exact rawFrame00Block5018_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5019=true
              exact rawFrame00Block5019_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5020=true
              exact rawFrame00Block5020_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5021=true
              exact rawFrame00Block5021_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5022=true
              exact rawFrame00Block5022_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5023=true
              exact rawFrame00Block5023_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00156Lookup b)=true
    rw [show rawPart00156Lookup b=#[] by simp only [rawPart00156Lookup,if_neg hc]]
    rfl

theorem RawPart00156_size (b : Nat) (hb : b<32) : (rawPart00156Lookup b).size=min 256 (1562275-256*(4992+b)) := by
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
              change rawFrame00Block4992.size=min 256 (1562275-256*(4992+0))
              have he : min 256 (1562275-256*(4992+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4992_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4993.size=min 256 (1562275-256*(4992+1))
              have he : min 256 (1562275-256*(4992+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4993_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4994.size=min 256 (1562275-256*(4992+2))
              have he : min 256 (1562275-256*(4992+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4994_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4995.size=min 256 (1562275-256*(4992+3))
              have he : min 256 (1562275-256*(4992+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4995_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4996.size=min 256 (1562275-256*(4992+4))
              have he : min 256 (1562275-256*(4992+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4996_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4997.size=min 256 (1562275-256*(4992+5))
              have he : min 256 (1562275-256*(4992+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4997_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4998.size=min 256 (1562275-256*(4992+6))
              have he : min 256 (1562275-256*(4992+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4998_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4999.size=min 256 (1562275-256*(4992+7))
              have he : min 256 (1562275-256*(4992+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4999_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5000.size=min 256 (1562275-256*(4992+8))
              have he : min 256 (1562275-256*(4992+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5000_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5001.size=min 256 (1562275-256*(4992+9))
              have he : min 256 (1562275-256*(4992+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5001_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5002.size=min 256 (1562275-256*(4992+10))
              have he : min 256 (1562275-256*(4992+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5002_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5003.size=min 256 (1562275-256*(4992+11))
              have he : min 256 (1562275-256*(4992+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5003_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5004.size=min 256 (1562275-256*(4992+12))
              have he : min 256 (1562275-256*(4992+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5004_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5005.size=min 256 (1562275-256*(4992+13))
              have he : min 256 (1562275-256*(4992+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5005_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5006.size=min 256 (1562275-256*(4992+14))
              have he : min 256 (1562275-256*(4992+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5006_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5007.size=min 256 (1562275-256*(4992+15))
              have he : min 256 (1562275-256*(4992+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5007_size_checked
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
              change rawFrame00Block5008.size=min 256 (1562275-256*(4992+16))
              have he : min 256 (1562275-256*(4992+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5008_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5009.size=min 256 (1562275-256*(4992+17))
              have he : min 256 (1562275-256*(4992+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5009_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5010.size=min 256 (1562275-256*(4992+18))
              have he : min 256 (1562275-256*(4992+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5010_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5011.size=min 256 (1562275-256*(4992+19))
              have he : min 256 (1562275-256*(4992+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5011_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5012.size=min 256 (1562275-256*(4992+20))
              have he : min 256 (1562275-256*(4992+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5012_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5013.size=min 256 (1562275-256*(4992+21))
              have he : min 256 (1562275-256*(4992+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5013_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5014.size=min 256 (1562275-256*(4992+22))
              have he : min 256 (1562275-256*(4992+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5014_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5015.size=min 256 (1562275-256*(4992+23))
              have he : min 256 (1562275-256*(4992+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5015_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5016.size=min 256 (1562275-256*(4992+24))
              have he : min 256 (1562275-256*(4992+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5016_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5017.size=min 256 (1562275-256*(4992+25))
              have he : min 256 (1562275-256*(4992+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5017_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5018.size=min 256 (1562275-256*(4992+26))
              have he : min 256 (1562275-256*(4992+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5018_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5019.size=min 256 (1562275-256*(4992+27))
              have he : min 256 (1562275-256*(4992+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5019_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5020.size=min 256 (1562275-256*(4992+28))
              have he : min 256 (1562275-256*(4992+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5020_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5021.size=min 256 (1562275-256*(4992+29))
              have he : min 256 (1562275-256*(4992+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5021_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5022.size=min 256 (1562275-256*(4992+30))
              have he : min 256 (1562275-256*(4992+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5022_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5023.size=min 256 (1562275-256*(4992+31))
              have he : min 256 (1562275-256*(4992+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5023_size_checked
  ·
    have he : 1562275≤256*(4992+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00156Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00156_boundary (b : Nat) (hb : b<32) (hpos : 0<4992+b) (hactive : 256*(4992+b)<1562275) :
    ((if b=0 then rawPart00156Previous else rawPart00156Lookup (b-1))[255]!).singletonWord <
      ((rawPart00156Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4991[255]!).singletonWord<(rawFrame00Block4992[0]!).singletonWord
            have hs : rawFrame00Block4991.size=256 := beq_iff_eq.mp rawFrame00Block4991_size_checked
            have hh := of_decide_eq_true rawFrame00Block4992_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4992[255]!).singletonWord<(rawFrame00Block4993[0]!).singletonWord
            have hs : rawFrame00Block4992.size=256 := beq_iff_eq.mp rawFrame00Block4992_size_checked
            have hh := of_decide_eq_true rawFrame00Block4993_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4993[255]!).singletonWord<(rawFrame00Block4994[0]!).singletonWord
            have hs : rawFrame00Block4993.size=256 := beq_iff_eq.mp rawFrame00Block4993_size_checked
            have hh := of_decide_eq_true rawFrame00Block4994_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4994[255]!).singletonWord<(rawFrame00Block4995[0]!).singletonWord
            have hs : rawFrame00Block4994.size=256 := beq_iff_eq.mp rawFrame00Block4994_size_checked
            have hh := of_decide_eq_true rawFrame00Block4995_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4995[255]!).singletonWord<(rawFrame00Block4996[0]!).singletonWord
            have hs : rawFrame00Block4995.size=256 := beq_iff_eq.mp rawFrame00Block4995_size_checked
            have hh := of_decide_eq_true rawFrame00Block4996_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4996[255]!).singletonWord<(rawFrame00Block4997[0]!).singletonWord
            have hs : rawFrame00Block4996.size=256 := beq_iff_eq.mp rawFrame00Block4996_size_checked
            have hh := of_decide_eq_true rawFrame00Block4997_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4997[255]!).singletonWord<(rawFrame00Block4998[0]!).singletonWord
            have hs : rawFrame00Block4997.size=256 := beq_iff_eq.mp rawFrame00Block4997_size_checked
            have hh := of_decide_eq_true rawFrame00Block4998_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4998[255]!).singletonWord<(rawFrame00Block4999[0]!).singletonWord
            have hs : rawFrame00Block4998.size=256 := beq_iff_eq.mp rawFrame00Block4998_size_checked
            have hh := of_decide_eq_true rawFrame00Block4999_boundary_checked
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
            change (rawFrame00Block4999[255]!).singletonWord<(rawFrame00Block5000[0]!).singletonWord
            have hs : rawFrame00Block4999.size=256 := beq_iff_eq.mp rawFrame00Block4999_size_checked
            have hh := of_decide_eq_true rawFrame00Block5000_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5000[255]!).singletonWord<(rawFrame00Block5001[0]!).singletonWord
            have hs : rawFrame00Block5000.size=256 := beq_iff_eq.mp rawFrame00Block5000_size_checked
            have hh := of_decide_eq_true rawFrame00Block5001_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5001[255]!).singletonWord<(rawFrame00Block5002[0]!).singletonWord
            have hs : rawFrame00Block5001.size=256 := beq_iff_eq.mp rawFrame00Block5001_size_checked
            have hh := of_decide_eq_true rawFrame00Block5002_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5002[255]!).singletonWord<(rawFrame00Block5003[0]!).singletonWord
            have hs : rawFrame00Block5002.size=256 := beq_iff_eq.mp rawFrame00Block5002_size_checked
            have hh := of_decide_eq_true rawFrame00Block5003_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5003[255]!).singletonWord<(rawFrame00Block5004[0]!).singletonWord
            have hs : rawFrame00Block5003.size=256 := beq_iff_eq.mp rawFrame00Block5003_size_checked
            have hh := of_decide_eq_true rawFrame00Block5004_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5004[255]!).singletonWord<(rawFrame00Block5005[0]!).singletonWord
            have hs : rawFrame00Block5004.size=256 := beq_iff_eq.mp rawFrame00Block5004_size_checked
            have hh := of_decide_eq_true rawFrame00Block5005_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5005[255]!).singletonWord<(rawFrame00Block5006[0]!).singletonWord
            have hs : rawFrame00Block5005.size=256 := beq_iff_eq.mp rawFrame00Block5005_size_checked
            have hh := of_decide_eq_true rawFrame00Block5006_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5006[255]!).singletonWord<(rawFrame00Block5007[0]!).singletonWord
            have hs : rawFrame00Block5006.size=256 := beq_iff_eq.mp rawFrame00Block5006_size_checked
            have hh := of_decide_eq_true rawFrame00Block5007_boundary_checked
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
            change (rawFrame00Block5007[255]!).singletonWord<(rawFrame00Block5008[0]!).singletonWord
            have hs : rawFrame00Block5007.size=256 := beq_iff_eq.mp rawFrame00Block5007_size_checked
            have hh := of_decide_eq_true rawFrame00Block5008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5008[255]!).singletonWord<(rawFrame00Block5009[0]!).singletonWord
            have hs : rawFrame00Block5008.size=256 := beq_iff_eq.mp rawFrame00Block5008_size_checked
            have hh := of_decide_eq_true rawFrame00Block5009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5009[255]!).singletonWord<(rawFrame00Block5010[0]!).singletonWord
            have hs : rawFrame00Block5009.size=256 := beq_iff_eq.mp rawFrame00Block5009_size_checked
            have hh := of_decide_eq_true rawFrame00Block5010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5010[255]!).singletonWord<(rawFrame00Block5011[0]!).singletonWord
            have hs : rawFrame00Block5010.size=256 := beq_iff_eq.mp rawFrame00Block5010_size_checked
            have hh := of_decide_eq_true rawFrame00Block5011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5011[255]!).singletonWord<(rawFrame00Block5012[0]!).singletonWord
            have hs : rawFrame00Block5011.size=256 := beq_iff_eq.mp rawFrame00Block5011_size_checked
            have hh := of_decide_eq_true rawFrame00Block5012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5012[255]!).singletonWord<(rawFrame00Block5013[0]!).singletonWord
            have hs : rawFrame00Block5012.size=256 := beq_iff_eq.mp rawFrame00Block5012_size_checked
            have hh := of_decide_eq_true rawFrame00Block5013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5013[255]!).singletonWord<(rawFrame00Block5014[0]!).singletonWord
            have hs : rawFrame00Block5013.size=256 := beq_iff_eq.mp rawFrame00Block5013_size_checked
            have hh := of_decide_eq_true rawFrame00Block5014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5014[255]!).singletonWord<(rawFrame00Block5015[0]!).singletonWord
            have hs : rawFrame00Block5014.size=256 := beq_iff_eq.mp rawFrame00Block5014_size_checked
            have hh := of_decide_eq_true rawFrame00Block5015_boundary_checked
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
            change (rawFrame00Block5015[255]!).singletonWord<(rawFrame00Block5016[0]!).singletonWord
            have hs : rawFrame00Block5015.size=256 := beq_iff_eq.mp rawFrame00Block5015_size_checked
            have hh := of_decide_eq_true rawFrame00Block5016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5016[255]!).singletonWord<(rawFrame00Block5017[0]!).singletonWord
            have hs : rawFrame00Block5016.size=256 := beq_iff_eq.mp rawFrame00Block5016_size_checked
            have hh := of_decide_eq_true rawFrame00Block5017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5017[255]!).singletonWord<(rawFrame00Block5018[0]!).singletonWord
            have hs : rawFrame00Block5017.size=256 := beq_iff_eq.mp rawFrame00Block5017_size_checked
            have hh := of_decide_eq_true rawFrame00Block5018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5018[255]!).singletonWord<(rawFrame00Block5019[0]!).singletonWord
            have hs : rawFrame00Block5018.size=256 := beq_iff_eq.mp rawFrame00Block5018_size_checked
            have hh := of_decide_eq_true rawFrame00Block5019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5019[255]!).singletonWord<(rawFrame00Block5020[0]!).singletonWord
            have hs : rawFrame00Block5019.size=256 := beq_iff_eq.mp rawFrame00Block5019_size_checked
            have hh := of_decide_eq_true rawFrame00Block5020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5020[255]!).singletonWord<(rawFrame00Block5021[0]!).singletonWord
            have hs : rawFrame00Block5020.size=256 := beq_iff_eq.mp rawFrame00Block5020_size_checked
            have hh := of_decide_eq_true rawFrame00Block5021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5021[255]!).singletonWord<(rawFrame00Block5022[0]!).singletonWord
            have hs : rawFrame00Block5021.size=256 := beq_iff_eq.mp rawFrame00Block5021_size_checked
            have hh := of_decide_eq_true rawFrame00Block5022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5022[255]!).singletonWord<(rawFrame00Block5023[0]!).singletonWord
            have hs : rawFrame00Block5022.size=256 := beq_iff_eq.mp rawFrame00Block5022_size_checked
            have hh := of_decide_eq_true rawFrame00Block5023_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00156_checked
#print axioms RawPart00156_size
#print axioms RawPart00156_boundary

end TanukiP62.RawSyndromeCover.CertificateData

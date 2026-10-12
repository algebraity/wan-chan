import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00094Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part094Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part093Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00094_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00094Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3008=true
              exact rawFrame00Block3008_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3009=true
              exact rawFrame00Block3009_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3010=true
              exact rawFrame00Block3010_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3011=true
              exact rawFrame00Block3011_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3012=true
              exact rawFrame00Block3012_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3013=true
              exact rawFrame00Block3013_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3014=true
              exact rawFrame00Block3014_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3015=true
              exact rawFrame00Block3015_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3016=true
              exact rawFrame00Block3016_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3017=true
              exact rawFrame00Block3017_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3018=true
              exact rawFrame00Block3018_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3019=true
              exact rawFrame00Block3019_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3020=true
              exact rawFrame00Block3020_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3021=true
              exact rawFrame00Block3021_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3022=true
              exact rawFrame00Block3022_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3023=true
              exact rawFrame00Block3023_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3024=true
              exact rawFrame00Block3024_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3025=true
              exact rawFrame00Block3025_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3026=true
              exact rawFrame00Block3026_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3027=true
              exact rawFrame00Block3027_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3028=true
              exact rawFrame00Block3028_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3029=true
              exact rawFrame00Block3029_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3030=true
              exact rawFrame00Block3030_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3031=true
              exact rawFrame00Block3031_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3032=true
              exact rawFrame00Block3032_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3033=true
              exact rawFrame00Block3033_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3034=true
              exact rawFrame00Block3034_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3035=true
              exact rawFrame00Block3035_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3036=true
              exact rawFrame00Block3036_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3037=true
              exact rawFrame00Block3037_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3038=true
              exact rawFrame00Block3038_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3039=true
              exact rawFrame00Block3039_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00094Lookup b)=true
    rw [show rawPart00094Lookup b=#[] by simp only [rawPart00094Lookup,if_neg hc]]
    rfl

theorem RawPart00094_size (b : Nat) (hb : b<32) : (rawPart00094Lookup b).size=min 256 (1562275-256*(3008+b)) := by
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
              change rawFrame00Block3008.size=min 256 (1562275-256*(3008+0))
              have he : min 256 (1562275-256*(3008+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3008_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3009.size=min 256 (1562275-256*(3008+1))
              have he : min 256 (1562275-256*(3008+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3009_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3010.size=min 256 (1562275-256*(3008+2))
              have he : min 256 (1562275-256*(3008+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3010_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3011.size=min 256 (1562275-256*(3008+3))
              have he : min 256 (1562275-256*(3008+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3011_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3012.size=min 256 (1562275-256*(3008+4))
              have he : min 256 (1562275-256*(3008+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3012_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3013.size=min 256 (1562275-256*(3008+5))
              have he : min 256 (1562275-256*(3008+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3013_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3014.size=min 256 (1562275-256*(3008+6))
              have he : min 256 (1562275-256*(3008+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3014_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3015.size=min 256 (1562275-256*(3008+7))
              have he : min 256 (1562275-256*(3008+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3015_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3016.size=min 256 (1562275-256*(3008+8))
              have he : min 256 (1562275-256*(3008+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3016_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3017.size=min 256 (1562275-256*(3008+9))
              have he : min 256 (1562275-256*(3008+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3017_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3018.size=min 256 (1562275-256*(3008+10))
              have he : min 256 (1562275-256*(3008+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3018_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3019.size=min 256 (1562275-256*(3008+11))
              have he : min 256 (1562275-256*(3008+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3019_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3020.size=min 256 (1562275-256*(3008+12))
              have he : min 256 (1562275-256*(3008+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3020_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3021.size=min 256 (1562275-256*(3008+13))
              have he : min 256 (1562275-256*(3008+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3021_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3022.size=min 256 (1562275-256*(3008+14))
              have he : min 256 (1562275-256*(3008+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3022_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3023.size=min 256 (1562275-256*(3008+15))
              have he : min 256 (1562275-256*(3008+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3023_size_checked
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
              change rawFrame00Block3024.size=min 256 (1562275-256*(3008+16))
              have he : min 256 (1562275-256*(3008+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3024_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3025.size=min 256 (1562275-256*(3008+17))
              have he : min 256 (1562275-256*(3008+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3025_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3026.size=min 256 (1562275-256*(3008+18))
              have he : min 256 (1562275-256*(3008+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3026_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3027.size=min 256 (1562275-256*(3008+19))
              have he : min 256 (1562275-256*(3008+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3027_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3028.size=min 256 (1562275-256*(3008+20))
              have he : min 256 (1562275-256*(3008+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3028_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3029.size=min 256 (1562275-256*(3008+21))
              have he : min 256 (1562275-256*(3008+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3029_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3030.size=min 256 (1562275-256*(3008+22))
              have he : min 256 (1562275-256*(3008+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3030_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3031.size=min 256 (1562275-256*(3008+23))
              have he : min 256 (1562275-256*(3008+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3031_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3032.size=min 256 (1562275-256*(3008+24))
              have he : min 256 (1562275-256*(3008+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3032_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3033.size=min 256 (1562275-256*(3008+25))
              have he : min 256 (1562275-256*(3008+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3033_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3034.size=min 256 (1562275-256*(3008+26))
              have he : min 256 (1562275-256*(3008+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3034_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3035.size=min 256 (1562275-256*(3008+27))
              have he : min 256 (1562275-256*(3008+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3035_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3036.size=min 256 (1562275-256*(3008+28))
              have he : min 256 (1562275-256*(3008+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3036_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3037.size=min 256 (1562275-256*(3008+29))
              have he : min 256 (1562275-256*(3008+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3037_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3038.size=min 256 (1562275-256*(3008+30))
              have he : min 256 (1562275-256*(3008+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3038_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3039.size=min 256 (1562275-256*(3008+31))
              have he : min 256 (1562275-256*(3008+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3039_size_checked
  ·
    have he : 1562275≤256*(3008+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00094Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00094_boundary (b : Nat) (hb : b<32) (hpos : 0<3008+b) (hactive : 256*(3008+b)<1562275) :
    ((if b=0 then rawPart00094Previous else rawPart00094Lookup (b-1))[255]!).singletonWord <
      ((rawPart00094Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3007[255]!).singletonWord<(rawFrame00Block3008[0]!).singletonWord
            have hs : rawFrame00Block3007.size=256 := beq_iff_eq.mp rawFrame00Block3007_size_checked
            have hh := of_decide_eq_true rawFrame00Block3008_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3008[255]!).singletonWord<(rawFrame00Block3009[0]!).singletonWord
            have hs : rawFrame00Block3008.size=256 := beq_iff_eq.mp rawFrame00Block3008_size_checked
            have hh := of_decide_eq_true rawFrame00Block3009_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3009[255]!).singletonWord<(rawFrame00Block3010[0]!).singletonWord
            have hs : rawFrame00Block3009.size=256 := beq_iff_eq.mp rawFrame00Block3009_size_checked
            have hh := of_decide_eq_true rawFrame00Block3010_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3010[255]!).singletonWord<(rawFrame00Block3011[0]!).singletonWord
            have hs : rawFrame00Block3010.size=256 := beq_iff_eq.mp rawFrame00Block3010_size_checked
            have hh := of_decide_eq_true rawFrame00Block3011_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3011[255]!).singletonWord<(rawFrame00Block3012[0]!).singletonWord
            have hs : rawFrame00Block3011.size=256 := beq_iff_eq.mp rawFrame00Block3011_size_checked
            have hh := of_decide_eq_true rawFrame00Block3012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3012[255]!).singletonWord<(rawFrame00Block3013[0]!).singletonWord
            have hs : rawFrame00Block3012.size=256 := beq_iff_eq.mp rawFrame00Block3012_size_checked
            have hh := of_decide_eq_true rawFrame00Block3013_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3013[255]!).singletonWord<(rawFrame00Block3014[0]!).singletonWord
            have hs : rawFrame00Block3013.size=256 := beq_iff_eq.mp rawFrame00Block3013_size_checked
            have hh := of_decide_eq_true rawFrame00Block3014_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3014[255]!).singletonWord<(rawFrame00Block3015[0]!).singletonWord
            have hs : rawFrame00Block3014.size=256 := beq_iff_eq.mp rawFrame00Block3014_size_checked
            have hh := of_decide_eq_true rawFrame00Block3015_boundary_checked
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
            change (rawFrame00Block3015[255]!).singletonWord<(rawFrame00Block3016[0]!).singletonWord
            have hs : rawFrame00Block3015.size=256 := beq_iff_eq.mp rawFrame00Block3015_size_checked
            have hh := of_decide_eq_true rawFrame00Block3016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3016[255]!).singletonWord<(rawFrame00Block3017[0]!).singletonWord
            have hs : rawFrame00Block3016.size=256 := beq_iff_eq.mp rawFrame00Block3016_size_checked
            have hh := of_decide_eq_true rawFrame00Block3017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3017[255]!).singletonWord<(rawFrame00Block3018[0]!).singletonWord
            have hs : rawFrame00Block3017.size=256 := beq_iff_eq.mp rawFrame00Block3017_size_checked
            have hh := of_decide_eq_true rawFrame00Block3018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3018[255]!).singletonWord<(rawFrame00Block3019[0]!).singletonWord
            have hs : rawFrame00Block3018.size=256 := beq_iff_eq.mp rawFrame00Block3018_size_checked
            have hh := of_decide_eq_true rawFrame00Block3019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3019[255]!).singletonWord<(rawFrame00Block3020[0]!).singletonWord
            have hs : rawFrame00Block3019.size=256 := beq_iff_eq.mp rawFrame00Block3019_size_checked
            have hh := of_decide_eq_true rawFrame00Block3020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3020[255]!).singletonWord<(rawFrame00Block3021[0]!).singletonWord
            have hs : rawFrame00Block3020.size=256 := beq_iff_eq.mp rawFrame00Block3020_size_checked
            have hh := of_decide_eq_true rawFrame00Block3021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3021[255]!).singletonWord<(rawFrame00Block3022[0]!).singletonWord
            have hs : rawFrame00Block3021.size=256 := beq_iff_eq.mp rawFrame00Block3021_size_checked
            have hh := of_decide_eq_true rawFrame00Block3022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3022[255]!).singletonWord<(rawFrame00Block3023[0]!).singletonWord
            have hs : rawFrame00Block3022.size=256 := beq_iff_eq.mp rawFrame00Block3022_size_checked
            have hh := of_decide_eq_true rawFrame00Block3023_boundary_checked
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
            change (rawFrame00Block3023[255]!).singletonWord<(rawFrame00Block3024[0]!).singletonWord
            have hs : rawFrame00Block3023.size=256 := beq_iff_eq.mp rawFrame00Block3023_size_checked
            have hh := of_decide_eq_true rawFrame00Block3024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3024[255]!).singletonWord<(rawFrame00Block3025[0]!).singletonWord
            have hs : rawFrame00Block3024.size=256 := beq_iff_eq.mp rawFrame00Block3024_size_checked
            have hh := of_decide_eq_true rawFrame00Block3025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3025[255]!).singletonWord<(rawFrame00Block3026[0]!).singletonWord
            have hs : rawFrame00Block3025.size=256 := beq_iff_eq.mp rawFrame00Block3025_size_checked
            have hh := of_decide_eq_true rawFrame00Block3026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3026[255]!).singletonWord<(rawFrame00Block3027[0]!).singletonWord
            have hs : rawFrame00Block3026.size=256 := beq_iff_eq.mp rawFrame00Block3026_size_checked
            have hh := of_decide_eq_true rawFrame00Block3027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3027[255]!).singletonWord<(rawFrame00Block3028[0]!).singletonWord
            have hs : rawFrame00Block3027.size=256 := beq_iff_eq.mp rawFrame00Block3027_size_checked
            have hh := of_decide_eq_true rawFrame00Block3028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3028[255]!).singletonWord<(rawFrame00Block3029[0]!).singletonWord
            have hs : rawFrame00Block3028.size=256 := beq_iff_eq.mp rawFrame00Block3028_size_checked
            have hh := of_decide_eq_true rawFrame00Block3029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3029[255]!).singletonWord<(rawFrame00Block3030[0]!).singletonWord
            have hs : rawFrame00Block3029.size=256 := beq_iff_eq.mp rawFrame00Block3029_size_checked
            have hh := of_decide_eq_true rawFrame00Block3030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3030[255]!).singletonWord<(rawFrame00Block3031[0]!).singletonWord
            have hs : rawFrame00Block3030.size=256 := beq_iff_eq.mp rawFrame00Block3030_size_checked
            have hh := of_decide_eq_true rawFrame00Block3031_boundary_checked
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
            change (rawFrame00Block3031[255]!).singletonWord<(rawFrame00Block3032[0]!).singletonWord
            have hs : rawFrame00Block3031.size=256 := beq_iff_eq.mp rawFrame00Block3031_size_checked
            have hh := of_decide_eq_true rawFrame00Block3032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3032[255]!).singletonWord<(rawFrame00Block3033[0]!).singletonWord
            have hs : rawFrame00Block3032.size=256 := beq_iff_eq.mp rawFrame00Block3032_size_checked
            have hh := of_decide_eq_true rawFrame00Block3033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3033[255]!).singletonWord<(rawFrame00Block3034[0]!).singletonWord
            have hs : rawFrame00Block3033.size=256 := beq_iff_eq.mp rawFrame00Block3033_size_checked
            have hh := of_decide_eq_true rawFrame00Block3034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3034[255]!).singletonWord<(rawFrame00Block3035[0]!).singletonWord
            have hs : rawFrame00Block3034.size=256 := beq_iff_eq.mp rawFrame00Block3034_size_checked
            have hh := of_decide_eq_true rawFrame00Block3035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3035[255]!).singletonWord<(rawFrame00Block3036[0]!).singletonWord
            have hs : rawFrame00Block3035.size=256 := beq_iff_eq.mp rawFrame00Block3035_size_checked
            have hh := of_decide_eq_true rawFrame00Block3036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3036[255]!).singletonWord<(rawFrame00Block3037[0]!).singletonWord
            have hs : rawFrame00Block3036.size=256 := beq_iff_eq.mp rawFrame00Block3036_size_checked
            have hh := of_decide_eq_true rawFrame00Block3037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3037[255]!).singletonWord<(rawFrame00Block3038[0]!).singletonWord
            have hs : rawFrame00Block3037.size=256 := beq_iff_eq.mp rawFrame00Block3037_size_checked
            have hh := of_decide_eq_true rawFrame00Block3038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3038[255]!).singletonWord<(rawFrame00Block3039[0]!).singletonWord
            have hs : rawFrame00Block3038.size=256 := beq_iff_eq.mp rawFrame00Block3038_size_checked
            have hh := of_decide_eq_true rawFrame00Block3039_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00094_checked
#print axioms RawPart00094_size
#print axioms RawPart00094_boundary

end TanukiP62.RawSyndromeCover.CertificateData

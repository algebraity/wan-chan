import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00028Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part028Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part027Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00028_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00028Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0896=true
              exact rawFrame00Block0896_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0897=true
              exact rawFrame00Block0897_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0898=true
              exact rawFrame00Block0898_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0899=true
              exact rawFrame00Block0899_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0900=true
              exact rawFrame00Block0900_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0901=true
              exact rawFrame00Block0901_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0902=true
              exact rawFrame00Block0902_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0903=true
              exact rawFrame00Block0903_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0904=true
              exact rawFrame00Block0904_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0905=true
              exact rawFrame00Block0905_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0906=true
              exact rawFrame00Block0906_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0907=true
              exact rawFrame00Block0907_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0908=true
              exact rawFrame00Block0908_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0909=true
              exact rawFrame00Block0909_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0910=true
              exact rawFrame00Block0910_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0911=true
              exact rawFrame00Block0911_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0912=true
              exact rawFrame00Block0912_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0913=true
              exact rawFrame00Block0913_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0914=true
              exact rawFrame00Block0914_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0915=true
              exact rawFrame00Block0915_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0916=true
              exact rawFrame00Block0916_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0917=true
              exact rawFrame00Block0917_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0918=true
              exact rawFrame00Block0918_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0919=true
              exact rawFrame00Block0919_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0920=true
              exact rawFrame00Block0920_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0921=true
              exact rawFrame00Block0921_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0922=true
              exact rawFrame00Block0922_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0923=true
              exact rawFrame00Block0923_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0924=true
              exact rawFrame00Block0924_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0925=true
              exact rawFrame00Block0925_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0926=true
              exact rawFrame00Block0926_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0927=true
              exact rawFrame00Block0927_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00028Lookup b)=true
    rw [show rawPart00028Lookup b=#[] by simp only [rawPart00028Lookup,if_neg hc]]
    rfl

theorem RawPart00028_size (b : Nat) (hb : b<32) : (rawPart00028Lookup b).size=min 256 (1562275-256*(896+b)) := by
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
              change rawFrame00Block0896.size=min 256 (1562275-256*(896+0))
              have he : min 256 (1562275-256*(896+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0896_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0897.size=min 256 (1562275-256*(896+1))
              have he : min 256 (1562275-256*(896+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0897_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0898.size=min 256 (1562275-256*(896+2))
              have he : min 256 (1562275-256*(896+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0898_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0899.size=min 256 (1562275-256*(896+3))
              have he : min 256 (1562275-256*(896+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0899_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0900.size=min 256 (1562275-256*(896+4))
              have he : min 256 (1562275-256*(896+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0900_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0901.size=min 256 (1562275-256*(896+5))
              have he : min 256 (1562275-256*(896+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0901_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0902.size=min 256 (1562275-256*(896+6))
              have he : min 256 (1562275-256*(896+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0902_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0903.size=min 256 (1562275-256*(896+7))
              have he : min 256 (1562275-256*(896+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0903_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0904.size=min 256 (1562275-256*(896+8))
              have he : min 256 (1562275-256*(896+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0904_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0905.size=min 256 (1562275-256*(896+9))
              have he : min 256 (1562275-256*(896+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0905_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0906.size=min 256 (1562275-256*(896+10))
              have he : min 256 (1562275-256*(896+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0906_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0907.size=min 256 (1562275-256*(896+11))
              have he : min 256 (1562275-256*(896+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0907_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0908.size=min 256 (1562275-256*(896+12))
              have he : min 256 (1562275-256*(896+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0908_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0909.size=min 256 (1562275-256*(896+13))
              have he : min 256 (1562275-256*(896+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0909_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0910.size=min 256 (1562275-256*(896+14))
              have he : min 256 (1562275-256*(896+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0910_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0911.size=min 256 (1562275-256*(896+15))
              have he : min 256 (1562275-256*(896+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0911_size_checked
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
              change rawFrame00Block0912.size=min 256 (1562275-256*(896+16))
              have he : min 256 (1562275-256*(896+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0912_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0913.size=min 256 (1562275-256*(896+17))
              have he : min 256 (1562275-256*(896+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0913_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0914.size=min 256 (1562275-256*(896+18))
              have he : min 256 (1562275-256*(896+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0914_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0915.size=min 256 (1562275-256*(896+19))
              have he : min 256 (1562275-256*(896+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0915_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0916.size=min 256 (1562275-256*(896+20))
              have he : min 256 (1562275-256*(896+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0916_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0917.size=min 256 (1562275-256*(896+21))
              have he : min 256 (1562275-256*(896+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0917_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0918.size=min 256 (1562275-256*(896+22))
              have he : min 256 (1562275-256*(896+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0918_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0919.size=min 256 (1562275-256*(896+23))
              have he : min 256 (1562275-256*(896+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0919_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0920.size=min 256 (1562275-256*(896+24))
              have he : min 256 (1562275-256*(896+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0920_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0921.size=min 256 (1562275-256*(896+25))
              have he : min 256 (1562275-256*(896+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0921_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0922.size=min 256 (1562275-256*(896+26))
              have he : min 256 (1562275-256*(896+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0922_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0923.size=min 256 (1562275-256*(896+27))
              have he : min 256 (1562275-256*(896+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0923_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0924.size=min 256 (1562275-256*(896+28))
              have he : min 256 (1562275-256*(896+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0924_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0925.size=min 256 (1562275-256*(896+29))
              have he : min 256 (1562275-256*(896+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0925_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0926.size=min 256 (1562275-256*(896+30))
              have he : min 256 (1562275-256*(896+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0926_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0927.size=min 256 (1562275-256*(896+31))
              have he : min 256 (1562275-256*(896+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0927_size_checked
  ·
    have he : 1562275≤256*(896+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00028Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00028_boundary (b : Nat) (hb : b<32) (hpos : 0<896+b) (hactive : 256*(896+b)<1562275) :
    ((if b=0 then rawPart00028Previous else rawPart00028Lookup (b-1))[255]!).singletonWord <
      ((rawPart00028Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0895[255]!).singletonWord<(rawFrame00Block0896[0]!).singletonWord
            have hs : rawFrame00Block0895.size=256 := beq_iff_eq.mp rawFrame00Block0895_size_checked
            have hh := of_decide_eq_true rawFrame00Block0896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0896[255]!).singletonWord<(rawFrame00Block0897[0]!).singletonWord
            have hs : rawFrame00Block0896.size=256 := beq_iff_eq.mp rawFrame00Block0896_size_checked
            have hh := of_decide_eq_true rawFrame00Block0897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0897[255]!).singletonWord<(rawFrame00Block0898[0]!).singletonWord
            have hs : rawFrame00Block0897.size=256 := beq_iff_eq.mp rawFrame00Block0897_size_checked
            have hh := of_decide_eq_true rawFrame00Block0898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0898[255]!).singletonWord<(rawFrame00Block0899[0]!).singletonWord
            have hs : rawFrame00Block0898.size=256 := beq_iff_eq.mp rawFrame00Block0898_size_checked
            have hh := of_decide_eq_true rawFrame00Block0899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0899[255]!).singletonWord<(rawFrame00Block0900[0]!).singletonWord
            have hs : rawFrame00Block0899.size=256 := beq_iff_eq.mp rawFrame00Block0899_size_checked
            have hh := of_decide_eq_true rawFrame00Block0900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0900[255]!).singletonWord<(rawFrame00Block0901[0]!).singletonWord
            have hs : rawFrame00Block0900.size=256 := beq_iff_eq.mp rawFrame00Block0900_size_checked
            have hh := of_decide_eq_true rawFrame00Block0901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0901[255]!).singletonWord<(rawFrame00Block0902[0]!).singletonWord
            have hs : rawFrame00Block0901.size=256 := beq_iff_eq.mp rawFrame00Block0901_size_checked
            have hh := of_decide_eq_true rawFrame00Block0902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0902[255]!).singletonWord<(rawFrame00Block0903[0]!).singletonWord
            have hs : rawFrame00Block0902.size=256 := beq_iff_eq.mp rawFrame00Block0902_size_checked
            have hh := of_decide_eq_true rawFrame00Block0903_boundary_checked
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
            change (rawFrame00Block0903[255]!).singletonWord<(rawFrame00Block0904[0]!).singletonWord
            have hs : rawFrame00Block0903.size=256 := beq_iff_eq.mp rawFrame00Block0903_size_checked
            have hh := of_decide_eq_true rawFrame00Block0904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0904[255]!).singletonWord<(rawFrame00Block0905[0]!).singletonWord
            have hs : rawFrame00Block0904.size=256 := beq_iff_eq.mp rawFrame00Block0904_size_checked
            have hh := of_decide_eq_true rawFrame00Block0905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0905[255]!).singletonWord<(rawFrame00Block0906[0]!).singletonWord
            have hs : rawFrame00Block0905.size=256 := beq_iff_eq.mp rawFrame00Block0905_size_checked
            have hh := of_decide_eq_true rawFrame00Block0906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0906[255]!).singletonWord<(rawFrame00Block0907[0]!).singletonWord
            have hs : rawFrame00Block0906.size=256 := beq_iff_eq.mp rawFrame00Block0906_size_checked
            have hh := of_decide_eq_true rawFrame00Block0907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0907[255]!).singletonWord<(rawFrame00Block0908[0]!).singletonWord
            have hs : rawFrame00Block0907.size=256 := beq_iff_eq.mp rawFrame00Block0907_size_checked
            have hh := of_decide_eq_true rawFrame00Block0908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0908[255]!).singletonWord<(rawFrame00Block0909[0]!).singletonWord
            have hs : rawFrame00Block0908.size=256 := beq_iff_eq.mp rawFrame00Block0908_size_checked
            have hh := of_decide_eq_true rawFrame00Block0909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0909[255]!).singletonWord<(rawFrame00Block0910[0]!).singletonWord
            have hs : rawFrame00Block0909.size=256 := beq_iff_eq.mp rawFrame00Block0909_size_checked
            have hh := of_decide_eq_true rawFrame00Block0910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0910[255]!).singletonWord<(rawFrame00Block0911[0]!).singletonWord
            have hs : rawFrame00Block0910.size=256 := beq_iff_eq.mp rawFrame00Block0910_size_checked
            have hh := of_decide_eq_true rawFrame00Block0911_boundary_checked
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
            change (rawFrame00Block0911[255]!).singletonWord<(rawFrame00Block0912[0]!).singletonWord
            have hs : rawFrame00Block0911.size=256 := beq_iff_eq.mp rawFrame00Block0911_size_checked
            have hh := of_decide_eq_true rawFrame00Block0912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0912[255]!).singletonWord<(rawFrame00Block0913[0]!).singletonWord
            have hs : rawFrame00Block0912.size=256 := beq_iff_eq.mp rawFrame00Block0912_size_checked
            have hh := of_decide_eq_true rawFrame00Block0913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0913[255]!).singletonWord<(rawFrame00Block0914[0]!).singletonWord
            have hs : rawFrame00Block0913.size=256 := beq_iff_eq.mp rawFrame00Block0913_size_checked
            have hh := of_decide_eq_true rawFrame00Block0914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0914[255]!).singletonWord<(rawFrame00Block0915[0]!).singletonWord
            have hs : rawFrame00Block0914.size=256 := beq_iff_eq.mp rawFrame00Block0914_size_checked
            have hh := of_decide_eq_true rawFrame00Block0915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0915[255]!).singletonWord<(rawFrame00Block0916[0]!).singletonWord
            have hs : rawFrame00Block0915.size=256 := beq_iff_eq.mp rawFrame00Block0915_size_checked
            have hh := of_decide_eq_true rawFrame00Block0916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0916[255]!).singletonWord<(rawFrame00Block0917[0]!).singletonWord
            have hs : rawFrame00Block0916.size=256 := beq_iff_eq.mp rawFrame00Block0916_size_checked
            have hh := of_decide_eq_true rawFrame00Block0917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0917[255]!).singletonWord<(rawFrame00Block0918[0]!).singletonWord
            have hs : rawFrame00Block0917.size=256 := beq_iff_eq.mp rawFrame00Block0917_size_checked
            have hh := of_decide_eq_true rawFrame00Block0918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0918[255]!).singletonWord<(rawFrame00Block0919[0]!).singletonWord
            have hs : rawFrame00Block0918.size=256 := beq_iff_eq.mp rawFrame00Block0918_size_checked
            have hh := of_decide_eq_true rawFrame00Block0919_boundary_checked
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
            change (rawFrame00Block0919[255]!).singletonWord<(rawFrame00Block0920[0]!).singletonWord
            have hs : rawFrame00Block0919.size=256 := beq_iff_eq.mp rawFrame00Block0919_size_checked
            have hh := of_decide_eq_true rawFrame00Block0920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0920[255]!).singletonWord<(rawFrame00Block0921[0]!).singletonWord
            have hs : rawFrame00Block0920.size=256 := beq_iff_eq.mp rawFrame00Block0920_size_checked
            have hh := of_decide_eq_true rawFrame00Block0921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0921[255]!).singletonWord<(rawFrame00Block0922[0]!).singletonWord
            have hs : rawFrame00Block0921.size=256 := beq_iff_eq.mp rawFrame00Block0921_size_checked
            have hh := of_decide_eq_true rawFrame00Block0922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0922[255]!).singletonWord<(rawFrame00Block0923[0]!).singletonWord
            have hs : rawFrame00Block0922.size=256 := beq_iff_eq.mp rawFrame00Block0922_size_checked
            have hh := of_decide_eq_true rawFrame00Block0923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0923[255]!).singletonWord<(rawFrame00Block0924[0]!).singletonWord
            have hs : rawFrame00Block0923.size=256 := beq_iff_eq.mp rawFrame00Block0923_size_checked
            have hh := of_decide_eq_true rawFrame00Block0924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0924[255]!).singletonWord<(rawFrame00Block0925[0]!).singletonWord
            have hs : rawFrame00Block0924.size=256 := beq_iff_eq.mp rawFrame00Block0924_size_checked
            have hh := of_decide_eq_true rawFrame00Block0925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0925[255]!).singletonWord<(rawFrame00Block0926[0]!).singletonWord
            have hs : rawFrame00Block0925.size=256 := beq_iff_eq.mp rawFrame00Block0925_size_checked
            have hh := of_decide_eq_true rawFrame00Block0926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0926[255]!).singletonWord<(rawFrame00Block0927[0]!).singletonWord
            have hs : rawFrame00Block0926.size=256 := beq_iff_eq.mp rawFrame00Block0926_size_checked
            have hh := of_decide_eq_true rawFrame00Block0927_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00028_checked
#print axioms RawPart00028_size
#print axioms RawPart00028_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00184Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part183Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00184_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00184Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5888=true
              exact rawFrame00Block5888_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5889=true
              exact rawFrame00Block5889_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5890=true
              exact rawFrame00Block5890_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5891=true
              exact rawFrame00Block5891_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5892=true
              exact rawFrame00Block5892_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5893=true
              exact rawFrame00Block5893_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5894=true
              exact rawFrame00Block5894_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5895=true
              exact rawFrame00Block5895_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5896=true
              exact rawFrame00Block5896_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5897=true
              exact rawFrame00Block5897_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5898=true
              exact rawFrame00Block5898_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5899=true
              exact rawFrame00Block5899_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5900=true
              exact rawFrame00Block5900_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5901=true
              exact rawFrame00Block5901_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5902=true
              exact rawFrame00Block5902_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5903=true
              exact rawFrame00Block5903_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5904=true
              exact rawFrame00Block5904_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5905=true
              exact rawFrame00Block5905_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5906=true
              exact rawFrame00Block5906_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5907=true
              exact rawFrame00Block5907_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5908=true
              exact rawFrame00Block5908_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5909=true
              exact rawFrame00Block5909_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5910=true
              exact rawFrame00Block5910_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5911=true
              exact rawFrame00Block5911_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5912=true
              exact rawFrame00Block5912_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5913=true
              exact rawFrame00Block5913_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5914=true
              exact rawFrame00Block5914_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5915=true
              exact rawFrame00Block5915_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5916=true
              exact rawFrame00Block5916_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5917=true
              exact rawFrame00Block5917_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5918=true
              exact rawFrame00Block5918_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5919=true
              exact rawFrame00Block5919_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00184Lookup b)=true
    rw [show rawPart00184Lookup b=#[] by simp only [rawPart00184Lookup,if_neg hc]]
    rfl

theorem RawPart00184_size (b : Nat) (hb : b<32) : (rawPart00184Lookup b).size=min 256 (1562275-256*(5888+b)) := by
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
              change rawFrame00Block5888.size=min 256 (1562275-256*(5888+0))
              have he : min 256 (1562275-256*(5888+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5888_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5889.size=min 256 (1562275-256*(5888+1))
              have he : min 256 (1562275-256*(5888+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5889_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5890.size=min 256 (1562275-256*(5888+2))
              have he : min 256 (1562275-256*(5888+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5890_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5891.size=min 256 (1562275-256*(5888+3))
              have he : min 256 (1562275-256*(5888+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5891_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5892.size=min 256 (1562275-256*(5888+4))
              have he : min 256 (1562275-256*(5888+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5892_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5893.size=min 256 (1562275-256*(5888+5))
              have he : min 256 (1562275-256*(5888+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5893_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5894.size=min 256 (1562275-256*(5888+6))
              have he : min 256 (1562275-256*(5888+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5894_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5895.size=min 256 (1562275-256*(5888+7))
              have he : min 256 (1562275-256*(5888+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5895_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5896.size=min 256 (1562275-256*(5888+8))
              have he : min 256 (1562275-256*(5888+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5896_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5897.size=min 256 (1562275-256*(5888+9))
              have he : min 256 (1562275-256*(5888+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5897_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5898.size=min 256 (1562275-256*(5888+10))
              have he : min 256 (1562275-256*(5888+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5898_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5899.size=min 256 (1562275-256*(5888+11))
              have he : min 256 (1562275-256*(5888+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5899_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5900.size=min 256 (1562275-256*(5888+12))
              have he : min 256 (1562275-256*(5888+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5900_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5901.size=min 256 (1562275-256*(5888+13))
              have he : min 256 (1562275-256*(5888+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5901_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5902.size=min 256 (1562275-256*(5888+14))
              have he : min 256 (1562275-256*(5888+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5902_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5903.size=min 256 (1562275-256*(5888+15))
              have he : min 256 (1562275-256*(5888+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5903_size_checked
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
              change rawFrame00Block5904.size=min 256 (1562275-256*(5888+16))
              have he : min 256 (1562275-256*(5888+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5904_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5905.size=min 256 (1562275-256*(5888+17))
              have he : min 256 (1562275-256*(5888+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5905_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5906.size=min 256 (1562275-256*(5888+18))
              have he : min 256 (1562275-256*(5888+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5906_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5907.size=min 256 (1562275-256*(5888+19))
              have he : min 256 (1562275-256*(5888+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5907_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5908.size=min 256 (1562275-256*(5888+20))
              have he : min 256 (1562275-256*(5888+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5908_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5909.size=min 256 (1562275-256*(5888+21))
              have he : min 256 (1562275-256*(5888+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5909_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5910.size=min 256 (1562275-256*(5888+22))
              have he : min 256 (1562275-256*(5888+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5910_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5911.size=min 256 (1562275-256*(5888+23))
              have he : min 256 (1562275-256*(5888+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5911_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5912.size=min 256 (1562275-256*(5888+24))
              have he : min 256 (1562275-256*(5888+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5912_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5913.size=min 256 (1562275-256*(5888+25))
              have he : min 256 (1562275-256*(5888+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5913_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5914.size=min 256 (1562275-256*(5888+26))
              have he : min 256 (1562275-256*(5888+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5914_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5915.size=min 256 (1562275-256*(5888+27))
              have he : min 256 (1562275-256*(5888+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5915_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5916.size=min 256 (1562275-256*(5888+28))
              have he : min 256 (1562275-256*(5888+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5916_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5917.size=min 256 (1562275-256*(5888+29))
              have he : min 256 (1562275-256*(5888+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5917_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5918.size=min 256 (1562275-256*(5888+30))
              have he : min 256 (1562275-256*(5888+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5918_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5919.size=min 256 (1562275-256*(5888+31))
              have he : min 256 (1562275-256*(5888+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5919_size_checked
  ·
    have he : 1562275≤256*(5888+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00184Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00184_boundary (b : Nat) (hb : b<32) (hpos : 0<5888+b) (hactive : 256*(5888+b)<1562275) :
    ((if b=0 then rawPart00184Previous else rawPart00184Lookup (b-1))[255]!).singletonWord <
      ((rawPart00184Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5887[255]!).singletonWord<(rawFrame00Block5888[0]!).singletonWord
            have hs : rawFrame00Block5887.size=256 := beq_iff_eq.mp rawFrame00Block5887_size_checked
            have hh := of_decide_eq_true rawFrame00Block5888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5888[255]!).singletonWord<(rawFrame00Block5889[0]!).singletonWord
            have hs : rawFrame00Block5888.size=256 := beq_iff_eq.mp rawFrame00Block5888_size_checked
            have hh := of_decide_eq_true rawFrame00Block5889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5889[255]!).singletonWord<(rawFrame00Block5890[0]!).singletonWord
            have hs : rawFrame00Block5889.size=256 := beq_iff_eq.mp rawFrame00Block5889_size_checked
            have hh := of_decide_eq_true rawFrame00Block5890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5890[255]!).singletonWord<(rawFrame00Block5891[0]!).singletonWord
            have hs : rawFrame00Block5890.size=256 := beq_iff_eq.mp rawFrame00Block5890_size_checked
            have hh := of_decide_eq_true rawFrame00Block5891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5891[255]!).singletonWord<(rawFrame00Block5892[0]!).singletonWord
            have hs : rawFrame00Block5891.size=256 := beq_iff_eq.mp rawFrame00Block5891_size_checked
            have hh := of_decide_eq_true rawFrame00Block5892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5892[255]!).singletonWord<(rawFrame00Block5893[0]!).singletonWord
            have hs : rawFrame00Block5892.size=256 := beq_iff_eq.mp rawFrame00Block5892_size_checked
            have hh := of_decide_eq_true rawFrame00Block5893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5893[255]!).singletonWord<(rawFrame00Block5894[0]!).singletonWord
            have hs : rawFrame00Block5893.size=256 := beq_iff_eq.mp rawFrame00Block5893_size_checked
            have hh := of_decide_eq_true rawFrame00Block5894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5894[255]!).singletonWord<(rawFrame00Block5895[0]!).singletonWord
            have hs : rawFrame00Block5894.size=256 := beq_iff_eq.mp rawFrame00Block5894_size_checked
            have hh := of_decide_eq_true rawFrame00Block5895_boundary_checked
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
            change (rawFrame00Block5895[255]!).singletonWord<(rawFrame00Block5896[0]!).singletonWord
            have hs : rawFrame00Block5895.size=256 := beq_iff_eq.mp rawFrame00Block5895_size_checked
            have hh := of_decide_eq_true rawFrame00Block5896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5896[255]!).singletonWord<(rawFrame00Block5897[0]!).singletonWord
            have hs : rawFrame00Block5896.size=256 := beq_iff_eq.mp rawFrame00Block5896_size_checked
            have hh := of_decide_eq_true rawFrame00Block5897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5897[255]!).singletonWord<(rawFrame00Block5898[0]!).singletonWord
            have hs : rawFrame00Block5897.size=256 := beq_iff_eq.mp rawFrame00Block5897_size_checked
            have hh := of_decide_eq_true rawFrame00Block5898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5898[255]!).singletonWord<(rawFrame00Block5899[0]!).singletonWord
            have hs : rawFrame00Block5898.size=256 := beq_iff_eq.mp rawFrame00Block5898_size_checked
            have hh := of_decide_eq_true rawFrame00Block5899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5899[255]!).singletonWord<(rawFrame00Block5900[0]!).singletonWord
            have hs : rawFrame00Block5899.size=256 := beq_iff_eq.mp rawFrame00Block5899_size_checked
            have hh := of_decide_eq_true rawFrame00Block5900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5900[255]!).singletonWord<(rawFrame00Block5901[0]!).singletonWord
            have hs : rawFrame00Block5900.size=256 := beq_iff_eq.mp rawFrame00Block5900_size_checked
            have hh := of_decide_eq_true rawFrame00Block5901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5901[255]!).singletonWord<(rawFrame00Block5902[0]!).singletonWord
            have hs : rawFrame00Block5901.size=256 := beq_iff_eq.mp rawFrame00Block5901_size_checked
            have hh := of_decide_eq_true rawFrame00Block5902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5902[255]!).singletonWord<(rawFrame00Block5903[0]!).singletonWord
            have hs : rawFrame00Block5902.size=256 := beq_iff_eq.mp rawFrame00Block5902_size_checked
            have hh := of_decide_eq_true rawFrame00Block5903_boundary_checked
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
            change (rawFrame00Block5903[255]!).singletonWord<(rawFrame00Block5904[0]!).singletonWord
            have hs : rawFrame00Block5903.size=256 := beq_iff_eq.mp rawFrame00Block5903_size_checked
            have hh := of_decide_eq_true rawFrame00Block5904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5904[255]!).singletonWord<(rawFrame00Block5905[0]!).singletonWord
            have hs : rawFrame00Block5904.size=256 := beq_iff_eq.mp rawFrame00Block5904_size_checked
            have hh := of_decide_eq_true rawFrame00Block5905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5905[255]!).singletonWord<(rawFrame00Block5906[0]!).singletonWord
            have hs : rawFrame00Block5905.size=256 := beq_iff_eq.mp rawFrame00Block5905_size_checked
            have hh := of_decide_eq_true rawFrame00Block5906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5906[255]!).singletonWord<(rawFrame00Block5907[0]!).singletonWord
            have hs : rawFrame00Block5906.size=256 := beq_iff_eq.mp rawFrame00Block5906_size_checked
            have hh := of_decide_eq_true rawFrame00Block5907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5907[255]!).singletonWord<(rawFrame00Block5908[0]!).singletonWord
            have hs : rawFrame00Block5907.size=256 := beq_iff_eq.mp rawFrame00Block5907_size_checked
            have hh := of_decide_eq_true rawFrame00Block5908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5908[255]!).singletonWord<(rawFrame00Block5909[0]!).singletonWord
            have hs : rawFrame00Block5908.size=256 := beq_iff_eq.mp rawFrame00Block5908_size_checked
            have hh := of_decide_eq_true rawFrame00Block5909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5909[255]!).singletonWord<(rawFrame00Block5910[0]!).singletonWord
            have hs : rawFrame00Block5909.size=256 := beq_iff_eq.mp rawFrame00Block5909_size_checked
            have hh := of_decide_eq_true rawFrame00Block5910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5910[255]!).singletonWord<(rawFrame00Block5911[0]!).singletonWord
            have hs : rawFrame00Block5910.size=256 := beq_iff_eq.mp rawFrame00Block5910_size_checked
            have hh := of_decide_eq_true rawFrame00Block5911_boundary_checked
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
            change (rawFrame00Block5911[255]!).singletonWord<(rawFrame00Block5912[0]!).singletonWord
            have hs : rawFrame00Block5911.size=256 := beq_iff_eq.mp rawFrame00Block5911_size_checked
            have hh := of_decide_eq_true rawFrame00Block5912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5912[255]!).singletonWord<(rawFrame00Block5913[0]!).singletonWord
            have hs : rawFrame00Block5912.size=256 := beq_iff_eq.mp rawFrame00Block5912_size_checked
            have hh := of_decide_eq_true rawFrame00Block5913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5913[255]!).singletonWord<(rawFrame00Block5914[0]!).singletonWord
            have hs : rawFrame00Block5913.size=256 := beq_iff_eq.mp rawFrame00Block5913_size_checked
            have hh := of_decide_eq_true rawFrame00Block5914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5914[255]!).singletonWord<(rawFrame00Block5915[0]!).singletonWord
            have hs : rawFrame00Block5914.size=256 := beq_iff_eq.mp rawFrame00Block5914_size_checked
            have hh := of_decide_eq_true rawFrame00Block5915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5915[255]!).singletonWord<(rawFrame00Block5916[0]!).singletonWord
            have hs : rawFrame00Block5915.size=256 := beq_iff_eq.mp rawFrame00Block5915_size_checked
            have hh := of_decide_eq_true rawFrame00Block5916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5916[255]!).singletonWord<(rawFrame00Block5917[0]!).singletonWord
            have hs : rawFrame00Block5916.size=256 := beq_iff_eq.mp rawFrame00Block5916_size_checked
            have hh := of_decide_eq_true rawFrame00Block5917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5917[255]!).singletonWord<(rawFrame00Block5918[0]!).singletonWord
            have hs : rawFrame00Block5917.size=256 := beq_iff_eq.mp rawFrame00Block5917_size_checked
            have hh := of_decide_eq_true rawFrame00Block5918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5918[255]!).singletonWord<(rawFrame00Block5919[0]!).singletonWord
            have hs : rawFrame00Block5918.size=256 := beq_iff_eq.mp rawFrame00Block5918_size_checked
            have hh := of_decide_eq_true rawFrame00Block5919_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00184_checked
#print axioms RawPart00184_size
#print axioms RawPart00184_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00153Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part152Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00153_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00153Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4896=true
              exact rawFrame00Block4896_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4897=true
              exact rawFrame00Block4897_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4898=true
              exact rawFrame00Block4898_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4899=true
              exact rawFrame00Block4899_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4900=true
              exact rawFrame00Block4900_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4901=true
              exact rawFrame00Block4901_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4902=true
              exact rawFrame00Block4902_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4903=true
              exact rawFrame00Block4903_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4904=true
              exact rawFrame00Block4904_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4905=true
              exact rawFrame00Block4905_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4906=true
              exact rawFrame00Block4906_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4907=true
              exact rawFrame00Block4907_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4908=true
              exact rawFrame00Block4908_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4909=true
              exact rawFrame00Block4909_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4910=true
              exact rawFrame00Block4910_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4911=true
              exact rawFrame00Block4911_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4912=true
              exact rawFrame00Block4912_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4913=true
              exact rawFrame00Block4913_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4914=true
              exact rawFrame00Block4914_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4915=true
              exact rawFrame00Block4915_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4916=true
              exact rawFrame00Block4916_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4917=true
              exact rawFrame00Block4917_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4918=true
              exact rawFrame00Block4918_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4919=true
              exact rawFrame00Block4919_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4920=true
              exact rawFrame00Block4920_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4921=true
              exact rawFrame00Block4921_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4922=true
              exact rawFrame00Block4922_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4923=true
              exact rawFrame00Block4923_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4924=true
              exact rawFrame00Block4924_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4925=true
              exact rawFrame00Block4925_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4926=true
              exact rawFrame00Block4926_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4927=true
              exact rawFrame00Block4927_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00153Lookup b)=true
    rw [show rawPart00153Lookup b=#[] by simp only [rawPart00153Lookup,if_neg hc]]
    rfl

theorem RawPart00153_size (b : Nat) (hb : b<32) : (rawPart00153Lookup b).size=min 256 (1562275-256*(4896+b)) := by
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
              change rawFrame00Block4896.size=min 256 (1562275-256*(4896+0))
              have he : min 256 (1562275-256*(4896+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4896_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4897.size=min 256 (1562275-256*(4896+1))
              have he : min 256 (1562275-256*(4896+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4897_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4898.size=min 256 (1562275-256*(4896+2))
              have he : min 256 (1562275-256*(4896+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4898_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4899.size=min 256 (1562275-256*(4896+3))
              have he : min 256 (1562275-256*(4896+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4899_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4900.size=min 256 (1562275-256*(4896+4))
              have he : min 256 (1562275-256*(4896+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4900_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4901.size=min 256 (1562275-256*(4896+5))
              have he : min 256 (1562275-256*(4896+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4901_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4902.size=min 256 (1562275-256*(4896+6))
              have he : min 256 (1562275-256*(4896+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4902_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4903.size=min 256 (1562275-256*(4896+7))
              have he : min 256 (1562275-256*(4896+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4903_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4904.size=min 256 (1562275-256*(4896+8))
              have he : min 256 (1562275-256*(4896+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4904_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4905.size=min 256 (1562275-256*(4896+9))
              have he : min 256 (1562275-256*(4896+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4905_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4906.size=min 256 (1562275-256*(4896+10))
              have he : min 256 (1562275-256*(4896+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4906_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4907.size=min 256 (1562275-256*(4896+11))
              have he : min 256 (1562275-256*(4896+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4907_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4908.size=min 256 (1562275-256*(4896+12))
              have he : min 256 (1562275-256*(4896+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4908_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4909.size=min 256 (1562275-256*(4896+13))
              have he : min 256 (1562275-256*(4896+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4909_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4910.size=min 256 (1562275-256*(4896+14))
              have he : min 256 (1562275-256*(4896+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4910_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4911.size=min 256 (1562275-256*(4896+15))
              have he : min 256 (1562275-256*(4896+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4911_size_checked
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
              change rawFrame00Block4912.size=min 256 (1562275-256*(4896+16))
              have he : min 256 (1562275-256*(4896+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4912_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4913.size=min 256 (1562275-256*(4896+17))
              have he : min 256 (1562275-256*(4896+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4913_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4914.size=min 256 (1562275-256*(4896+18))
              have he : min 256 (1562275-256*(4896+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4914_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4915.size=min 256 (1562275-256*(4896+19))
              have he : min 256 (1562275-256*(4896+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4915_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4916.size=min 256 (1562275-256*(4896+20))
              have he : min 256 (1562275-256*(4896+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4916_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4917.size=min 256 (1562275-256*(4896+21))
              have he : min 256 (1562275-256*(4896+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4917_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4918.size=min 256 (1562275-256*(4896+22))
              have he : min 256 (1562275-256*(4896+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4918_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4919.size=min 256 (1562275-256*(4896+23))
              have he : min 256 (1562275-256*(4896+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4919_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4920.size=min 256 (1562275-256*(4896+24))
              have he : min 256 (1562275-256*(4896+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4920_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4921.size=min 256 (1562275-256*(4896+25))
              have he : min 256 (1562275-256*(4896+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4921_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4922.size=min 256 (1562275-256*(4896+26))
              have he : min 256 (1562275-256*(4896+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4922_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4923.size=min 256 (1562275-256*(4896+27))
              have he : min 256 (1562275-256*(4896+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4923_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4924.size=min 256 (1562275-256*(4896+28))
              have he : min 256 (1562275-256*(4896+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4924_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4925.size=min 256 (1562275-256*(4896+29))
              have he : min 256 (1562275-256*(4896+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4925_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4926.size=min 256 (1562275-256*(4896+30))
              have he : min 256 (1562275-256*(4896+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4926_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4927.size=min 256 (1562275-256*(4896+31))
              have he : min 256 (1562275-256*(4896+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4927_size_checked
  ·
    have he : 1562275≤256*(4896+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00153Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00153_boundary (b : Nat) (hb : b<32) (hpos : 0<4896+b) (hactive : 256*(4896+b)<1562275) :
    ((if b=0 then rawPart00153Previous else rawPart00153Lookup (b-1))[255]!).singletonWord <
      ((rawPart00153Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4895[255]!).singletonWord<(rawFrame00Block4896[0]!).singletonWord
            have hs : rawFrame00Block4895.size=256 := beq_iff_eq.mp rawFrame00Block4895_size_checked
            have hh := of_decide_eq_true rawFrame00Block4896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4896[255]!).singletonWord<(rawFrame00Block4897[0]!).singletonWord
            have hs : rawFrame00Block4896.size=256 := beq_iff_eq.mp rawFrame00Block4896_size_checked
            have hh := of_decide_eq_true rawFrame00Block4897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4897[255]!).singletonWord<(rawFrame00Block4898[0]!).singletonWord
            have hs : rawFrame00Block4897.size=256 := beq_iff_eq.mp rawFrame00Block4897_size_checked
            have hh := of_decide_eq_true rawFrame00Block4898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4898[255]!).singletonWord<(rawFrame00Block4899[0]!).singletonWord
            have hs : rawFrame00Block4898.size=256 := beq_iff_eq.mp rawFrame00Block4898_size_checked
            have hh := of_decide_eq_true rawFrame00Block4899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4899[255]!).singletonWord<(rawFrame00Block4900[0]!).singletonWord
            have hs : rawFrame00Block4899.size=256 := beq_iff_eq.mp rawFrame00Block4899_size_checked
            have hh := of_decide_eq_true rawFrame00Block4900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4900[255]!).singletonWord<(rawFrame00Block4901[0]!).singletonWord
            have hs : rawFrame00Block4900.size=256 := beq_iff_eq.mp rawFrame00Block4900_size_checked
            have hh := of_decide_eq_true rawFrame00Block4901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4901[255]!).singletonWord<(rawFrame00Block4902[0]!).singletonWord
            have hs : rawFrame00Block4901.size=256 := beq_iff_eq.mp rawFrame00Block4901_size_checked
            have hh := of_decide_eq_true rawFrame00Block4902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4902[255]!).singletonWord<(rawFrame00Block4903[0]!).singletonWord
            have hs : rawFrame00Block4902.size=256 := beq_iff_eq.mp rawFrame00Block4902_size_checked
            have hh := of_decide_eq_true rawFrame00Block4903_boundary_checked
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
            change (rawFrame00Block4903[255]!).singletonWord<(rawFrame00Block4904[0]!).singletonWord
            have hs : rawFrame00Block4903.size=256 := beq_iff_eq.mp rawFrame00Block4903_size_checked
            have hh := of_decide_eq_true rawFrame00Block4904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4904[255]!).singletonWord<(rawFrame00Block4905[0]!).singletonWord
            have hs : rawFrame00Block4904.size=256 := beq_iff_eq.mp rawFrame00Block4904_size_checked
            have hh := of_decide_eq_true rawFrame00Block4905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4905[255]!).singletonWord<(rawFrame00Block4906[0]!).singletonWord
            have hs : rawFrame00Block4905.size=256 := beq_iff_eq.mp rawFrame00Block4905_size_checked
            have hh := of_decide_eq_true rawFrame00Block4906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4906[255]!).singletonWord<(rawFrame00Block4907[0]!).singletonWord
            have hs : rawFrame00Block4906.size=256 := beq_iff_eq.mp rawFrame00Block4906_size_checked
            have hh := of_decide_eq_true rawFrame00Block4907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4907[255]!).singletonWord<(rawFrame00Block4908[0]!).singletonWord
            have hs : rawFrame00Block4907.size=256 := beq_iff_eq.mp rawFrame00Block4907_size_checked
            have hh := of_decide_eq_true rawFrame00Block4908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4908[255]!).singletonWord<(rawFrame00Block4909[0]!).singletonWord
            have hs : rawFrame00Block4908.size=256 := beq_iff_eq.mp rawFrame00Block4908_size_checked
            have hh := of_decide_eq_true rawFrame00Block4909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4909[255]!).singletonWord<(rawFrame00Block4910[0]!).singletonWord
            have hs : rawFrame00Block4909.size=256 := beq_iff_eq.mp rawFrame00Block4909_size_checked
            have hh := of_decide_eq_true rawFrame00Block4910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4910[255]!).singletonWord<(rawFrame00Block4911[0]!).singletonWord
            have hs : rawFrame00Block4910.size=256 := beq_iff_eq.mp rawFrame00Block4910_size_checked
            have hh := of_decide_eq_true rawFrame00Block4911_boundary_checked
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
            change (rawFrame00Block4911[255]!).singletonWord<(rawFrame00Block4912[0]!).singletonWord
            have hs : rawFrame00Block4911.size=256 := beq_iff_eq.mp rawFrame00Block4911_size_checked
            have hh := of_decide_eq_true rawFrame00Block4912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4912[255]!).singletonWord<(rawFrame00Block4913[0]!).singletonWord
            have hs : rawFrame00Block4912.size=256 := beq_iff_eq.mp rawFrame00Block4912_size_checked
            have hh := of_decide_eq_true rawFrame00Block4913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4913[255]!).singletonWord<(rawFrame00Block4914[0]!).singletonWord
            have hs : rawFrame00Block4913.size=256 := beq_iff_eq.mp rawFrame00Block4913_size_checked
            have hh := of_decide_eq_true rawFrame00Block4914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4914[255]!).singletonWord<(rawFrame00Block4915[0]!).singletonWord
            have hs : rawFrame00Block4914.size=256 := beq_iff_eq.mp rawFrame00Block4914_size_checked
            have hh := of_decide_eq_true rawFrame00Block4915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4915[255]!).singletonWord<(rawFrame00Block4916[0]!).singletonWord
            have hs : rawFrame00Block4915.size=256 := beq_iff_eq.mp rawFrame00Block4915_size_checked
            have hh := of_decide_eq_true rawFrame00Block4916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4916[255]!).singletonWord<(rawFrame00Block4917[0]!).singletonWord
            have hs : rawFrame00Block4916.size=256 := beq_iff_eq.mp rawFrame00Block4916_size_checked
            have hh := of_decide_eq_true rawFrame00Block4917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4917[255]!).singletonWord<(rawFrame00Block4918[0]!).singletonWord
            have hs : rawFrame00Block4917.size=256 := beq_iff_eq.mp rawFrame00Block4917_size_checked
            have hh := of_decide_eq_true rawFrame00Block4918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4918[255]!).singletonWord<(rawFrame00Block4919[0]!).singletonWord
            have hs : rawFrame00Block4918.size=256 := beq_iff_eq.mp rawFrame00Block4918_size_checked
            have hh := of_decide_eq_true rawFrame00Block4919_boundary_checked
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
            change (rawFrame00Block4919[255]!).singletonWord<(rawFrame00Block4920[0]!).singletonWord
            have hs : rawFrame00Block4919.size=256 := beq_iff_eq.mp rawFrame00Block4919_size_checked
            have hh := of_decide_eq_true rawFrame00Block4920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4920[255]!).singletonWord<(rawFrame00Block4921[0]!).singletonWord
            have hs : rawFrame00Block4920.size=256 := beq_iff_eq.mp rawFrame00Block4920_size_checked
            have hh := of_decide_eq_true rawFrame00Block4921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4921[255]!).singletonWord<(rawFrame00Block4922[0]!).singletonWord
            have hs : rawFrame00Block4921.size=256 := beq_iff_eq.mp rawFrame00Block4921_size_checked
            have hh := of_decide_eq_true rawFrame00Block4922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4922[255]!).singletonWord<(rawFrame00Block4923[0]!).singletonWord
            have hs : rawFrame00Block4922.size=256 := beq_iff_eq.mp rawFrame00Block4922_size_checked
            have hh := of_decide_eq_true rawFrame00Block4923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4923[255]!).singletonWord<(rawFrame00Block4924[0]!).singletonWord
            have hs : rawFrame00Block4923.size=256 := beq_iff_eq.mp rawFrame00Block4923_size_checked
            have hh := of_decide_eq_true rawFrame00Block4924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4924[255]!).singletonWord<(rawFrame00Block4925[0]!).singletonWord
            have hs : rawFrame00Block4924.size=256 := beq_iff_eq.mp rawFrame00Block4924_size_checked
            have hh := of_decide_eq_true rawFrame00Block4925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4925[255]!).singletonWord<(rawFrame00Block4926[0]!).singletonWord
            have hs : rawFrame00Block4925.size=256 := beq_iff_eq.mp rawFrame00Block4925_size_checked
            have hh := of_decide_eq_true rawFrame00Block4926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4926[255]!).singletonWord<(rawFrame00Block4927[0]!).singletonWord
            have hs : rawFrame00Block4926.size=256 := beq_iff_eq.mp rawFrame00Block4926_size_checked
            have hh := of_decide_eq_true rawFrame00Block4927_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00153_checked
#print axioms RawPart00153_size
#print axioms RawPart00153_boundary

end TanukiP62.RawSyndromeCover.CertificateData

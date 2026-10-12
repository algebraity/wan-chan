import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00162Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part162Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part161Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00162_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00162Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5184=true
              exact rawFrame00Block5184_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5185=true
              exact rawFrame00Block5185_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5186=true
              exact rawFrame00Block5186_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5187=true
              exact rawFrame00Block5187_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5188=true
              exact rawFrame00Block5188_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5189=true
              exact rawFrame00Block5189_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5190=true
              exact rawFrame00Block5190_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5191=true
              exact rawFrame00Block5191_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5192=true
              exact rawFrame00Block5192_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5193=true
              exact rawFrame00Block5193_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5194=true
              exact rawFrame00Block5194_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5195=true
              exact rawFrame00Block5195_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5196=true
              exact rawFrame00Block5196_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5197=true
              exact rawFrame00Block5197_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5198=true
              exact rawFrame00Block5198_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5199=true
              exact rawFrame00Block5199_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5200=true
              exact rawFrame00Block5200_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5201=true
              exact rawFrame00Block5201_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5202=true
              exact rawFrame00Block5202_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5203=true
              exact rawFrame00Block5203_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5204=true
              exact rawFrame00Block5204_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5205=true
              exact rawFrame00Block5205_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5206=true
              exact rawFrame00Block5206_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5207=true
              exact rawFrame00Block5207_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5208=true
              exact rawFrame00Block5208_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5209=true
              exact rawFrame00Block5209_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5210=true
              exact rawFrame00Block5210_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5211=true
              exact rawFrame00Block5211_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5212=true
              exact rawFrame00Block5212_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5213=true
              exact rawFrame00Block5213_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5214=true
              exact rawFrame00Block5214_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5215=true
              exact rawFrame00Block5215_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00162Lookup b)=true
    rw [show rawPart00162Lookup b=#[] by simp only [rawPart00162Lookup,if_neg hc]]
    rfl

theorem RawPart00162_size (b : Nat) (hb : b<32) : (rawPart00162Lookup b).size=min 256 (1562275-256*(5184+b)) := by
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
              change rawFrame00Block5184.size=min 256 (1562275-256*(5184+0))
              have he : min 256 (1562275-256*(5184+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5184_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5185.size=min 256 (1562275-256*(5184+1))
              have he : min 256 (1562275-256*(5184+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5185_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5186.size=min 256 (1562275-256*(5184+2))
              have he : min 256 (1562275-256*(5184+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5186_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5187.size=min 256 (1562275-256*(5184+3))
              have he : min 256 (1562275-256*(5184+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5187_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5188.size=min 256 (1562275-256*(5184+4))
              have he : min 256 (1562275-256*(5184+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5188_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5189.size=min 256 (1562275-256*(5184+5))
              have he : min 256 (1562275-256*(5184+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5189_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5190.size=min 256 (1562275-256*(5184+6))
              have he : min 256 (1562275-256*(5184+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5190_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5191.size=min 256 (1562275-256*(5184+7))
              have he : min 256 (1562275-256*(5184+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5191_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5192.size=min 256 (1562275-256*(5184+8))
              have he : min 256 (1562275-256*(5184+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5192_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5193.size=min 256 (1562275-256*(5184+9))
              have he : min 256 (1562275-256*(5184+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5193_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5194.size=min 256 (1562275-256*(5184+10))
              have he : min 256 (1562275-256*(5184+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5194_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5195.size=min 256 (1562275-256*(5184+11))
              have he : min 256 (1562275-256*(5184+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5195_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5196.size=min 256 (1562275-256*(5184+12))
              have he : min 256 (1562275-256*(5184+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5196_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5197.size=min 256 (1562275-256*(5184+13))
              have he : min 256 (1562275-256*(5184+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5197_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5198.size=min 256 (1562275-256*(5184+14))
              have he : min 256 (1562275-256*(5184+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5198_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5199.size=min 256 (1562275-256*(5184+15))
              have he : min 256 (1562275-256*(5184+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5199_size_checked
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
              change rawFrame00Block5200.size=min 256 (1562275-256*(5184+16))
              have he : min 256 (1562275-256*(5184+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5200_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5201.size=min 256 (1562275-256*(5184+17))
              have he : min 256 (1562275-256*(5184+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5201_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5202.size=min 256 (1562275-256*(5184+18))
              have he : min 256 (1562275-256*(5184+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5202_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5203.size=min 256 (1562275-256*(5184+19))
              have he : min 256 (1562275-256*(5184+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5203_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5204.size=min 256 (1562275-256*(5184+20))
              have he : min 256 (1562275-256*(5184+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5204_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5205.size=min 256 (1562275-256*(5184+21))
              have he : min 256 (1562275-256*(5184+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5205_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5206.size=min 256 (1562275-256*(5184+22))
              have he : min 256 (1562275-256*(5184+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5206_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5207.size=min 256 (1562275-256*(5184+23))
              have he : min 256 (1562275-256*(5184+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5207_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5208.size=min 256 (1562275-256*(5184+24))
              have he : min 256 (1562275-256*(5184+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5208_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5209.size=min 256 (1562275-256*(5184+25))
              have he : min 256 (1562275-256*(5184+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5209_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5210.size=min 256 (1562275-256*(5184+26))
              have he : min 256 (1562275-256*(5184+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5210_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5211.size=min 256 (1562275-256*(5184+27))
              have he : min 256 (1562275-256*(5184+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5211_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5212.size=min 256 (1562275-256*(5184+28))
              have he : min 256 (1562275-256*(5184+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5212_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5213.size=min 256 (1562275-256*(5184+29))
              have he : min 256 (1562275-256*(5184+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5213_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5214.size=min 256 (1562275-256*(5184+30))
              have he : min 256 (1562275-256*(5184+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5214_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5215.size=min 256 (1562275-256*(5184+31))
              have he : min 256 (1562275-256*(5184+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5215_size_checked
  ·
    have he : 1562275≤256*(5184+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00162Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00162_boundary (b : Nat) (hb : b<32) (hpos : 0<5184+b) (hactive : 256*(5184+b)<1562275) :
    ((if b=0 then rawPart00162Previous else rawPart00162Lookup (b-1))[255]!).singletonWord <
      ((rawPart00162Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5183[255]!).singletonWord<(rawFrame00Block5184[0]!).singletonWord
            have hs : rawFrame00Block5183.size=256 := beq_iff_eq.mp rawFrame00Block5183_size_checked
            have hh := of_decide_eq_true rawFrame00Block5184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5184[255]!).singletonWord<(rawFrame00Block5185[0]!).singletonWord
            have hs : rawFrame00Block5184.size=256 := beq_iff_eq.mp rawFrame00Block5184_size_checked
            have hh := of_decide_eq_true rawFrame00Block5185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5185[255]!).singletonWord<(rawFrame00Block5186[0]!).singletonWord
            have hs : rawFrame00Block5185.size=256 := beq_iff_eq.mp rawFrame00Block5185_size_checked
            have hh := of_decide_eq_true rawFrame00Block5186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5186[255]!).singletonWord<(rawFrame00Block5187[0]!).singletonWord
            have hs : rawFrame00Block5186.size=256 := beq_iff_eq.mp rawFrame00Block5186_size_checked
            have hh := of_decide_eq_true rawFrame00Block5187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5187[255]!).singletonWord<(rawFrame00Block5188[0]!).singletonWord
            have hs : rawFrame00Block5187.size=256 := beq_iff_eq.mp rawFrame00Block5187_size_checked
            have hh := of_decide_eq_true rawFrame00Block5188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5188[255]!).singletonWord<(rawFrame00Block5189[0]!).singletonWord
            have hs : rawFrame00Block5188.size=256 := beq_iff_eq.mp rawFrame00Block5188_size_checked
            have hh := of_decide_eq_true rawFrame00Block5189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5189[255]!).singletonWord<(rawFrame00Block5190[0]!).singletonWord
            have hs : rawFrame00Block5189.size=256 := beq_iff_eq.mp rawFrame00Block5189_size_checked
            have hh := of_decide_eq_true rawFrame00Block5190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5190[255]!).singletonWord<(rawFrame00Block5191[0]!).singletonWord
            have hs : rawFrame00Block5190.size=256 := beq_iff_eq.mp rawFrame00Block5190_size_checked
            have hh := of_decide_eq_true rawFrame00Block5191_boundary_checked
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
            change (rawFrame00Block5191[255]!).singletonWord<(rawFrame00Block5192[0]!).singletonWord
            have hs : rawFrame00Block5191.size=256 := beq_iff_eq.mp rawFrame00Block5191_size_checked
            have hh := of_decide_eq_true rawFrame00Block5192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5192[255]!).singletonWord<(rawFrame00Block5193[0]!).singletonWord
            have hs : rawFrame00Block5192.size=256 := beq_iff_eq.mp rawFrame00Block5192_size_checked
            have hh := of_decide_eq_true rawFrame00Block5193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5193[255]!).singletonWord<(rawFrame00Block5194[0]!).singletonWord
            have hs : rawFrame00Block5193.size=256 := beq_iff_eq.mp rawFrame00Block5193_size_checked
            have hh := of_decide_eq_true rawFrame00Block5194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5194[255]!).singletonWord<(rawFrame00Block5195[0]!).singletonWord
            have hs : rawFrame00Block5194.size=256 := beq_iff_eq.mp rawFrame00Block5194_size_checked
            have hh := of_decide_eq_true rawFrame00Block5195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5195[255]!).singletonWord<(rawFrame00Block5196[0]!).singletonWord
            have hs : rawFrame00Block5195.size=256 := beq_iff_eq.mp rawFrame00Block5195_size_checked
            have hh := of_decide_eq_true rawFrame00Block5196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5196[255]!).singletonWord<(rawFrame00Block5197[0]!).singletonWord
            have hs : rawFrame00Block5196.size=256 := beq_iff_eq.mp rawFrame00Block5196_size_checked
            have hh := of_decide_eq_true rawFrame00Block5197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5197[255]!).singletonWord<(rawFrame00Block5198[0]!).singletonWord
            have hs : rawFrame00Block5197.size=256 := beq_iff_eq.mp rawFrame00Block5197_size_checked
            have hh := of_decide_eq_true rawFrame00Block5198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5198[255]!).singletonWord<(rawFrame00Block5199[0]!).singletonWord
            have hs : rawFrame00Block5198.size=256 := beq_iff_eq.mp rawFrame00Block5198_size_checked
            have hh := of_decide_eq_true rawFrame00Block5199_boundary_checked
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
            change (rawFrame00Block5199[255]!).singletonWord<(rawFrame00Block5200[0]!).singletonWord
            have hs : rawFrame00Block5199.size=256 := beq_iff_eq.mp rawFrame00Block5199_size_checked
            have hh := of_decide_eq_true rawFrame00Block5200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5200[255]!).singletonWord<(rawFrame00Block5201[0]!).singletonWord
            have hs : rawFrame00Block5200.size=256 := beq_iff_eq.mp rawFrame00Block5200_size_checked
            have hh := of_decide_eq_true rawFrame00Block5201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5201[255]!).singletonWord<(rawFrame00Block5202[0]!).singletonWord
            have hs : rawFrame00Block5201.size=256 := beq_iff_eq.mp rawFrame00Block5201_size_checked
            have hh := of_decide_eq_true rawFrame00Block5202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5202[255]!).singletonWord<(rawFrame00Block5203[0]!).singletonWord
            have hs : rawFrame00Block5202.size=256 := beq_iff_eq.mp rawFrame00Block5202_size_checked
            have hh := of_decide_eq_true rawFrame00Block5203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5203[255]!).singletonWord<(rawFrame00Block5204[0]!).singletonWord
            have hs : rawFrame00Block5203.size=256 := beq_iff_eq.mp rawFrame00Block5203_size_checked
            have hh := of_decide_eq_true rawFrame00Block5204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5204[255]!).singletonWord<(rawFrame00Block5205[0]!).singletonWord
            have hs : rawFrame00Block5204.size=256 := beq_iff_eq.mp rawFrame00Block5204_size_checked
            have hh := of_decide_eq_true rawFrame00Block5205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5205[255]!).singletonWord<(rawFrame00Block5206[0]!).singletonWord
            have hs : rawFrame00Block5205.size=256 := beq_iff_eq.mp rawFrame00Block5205_size_checked
            have hh := of_decide_eq_true rawFrame00Block5206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5206[255]!).singletonWord<(rawFrame00Block5207[0]!).singletonWord
            have hs : rawFrame00Block5206.size=256 := beq_iff_eq.mp rawFrame00Block5206_size_checked
            have hh := of_decide_eq_true rawFrame00Block5207_boundary_checked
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
            change (rawFrame00Block5207[255]!).singletonWord<(rawFrame00Block5208[0]!).singletonWord
            have hs : rawFrame00Block5207.size=256 := beq_iff_eq.mp rawFrame00Block5207_size_checked
            have hh := of_decide_eq_true rawFrame00Block5208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5208[255]!).singletonWord<(rawFrame00Block5209[0]!).singletonWord
            have hs : rawFrame00Block5208.size=256 := beq_iff_eq.mp rawFrame00Block5208_size_checked
            have hh := of_decide_eq_true rawFrame00Block5209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5209[255]!).singletonWord<(rawFrame00Block5210[0]!).singletonWord
            have hs : rawFrame00Block5209.size=256 := beq_iff_eq.mp rawFrame00Block5209_size_checked
            have hh := of_decide_eq_true rawFrame00Block5210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5210[255]!).singletonWord<(rawFrame00Block5211[0]!).singletonWord
            have hs : rawFrame00Block5210.size=256 := beq_iff_eq.mp rawFrame00Block5210_size_checked
            have hh := of_decide_eq_true rawFrame00Block5211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5211[255]!).singletonWord<(rawFrame00Block5212[0]!).singletonWord
            have hs : rawFrame00Block5211.size=256 := beq_iff_eq.mp rawFrame00Block5211_size_checked
            have hh := of_decide_eq_true rawFrame00Block5212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5212[255]!).singletonWord<(rawFrame00Block5213[0]!).singletonWord
            have hs : rawFrame00Block5212.size=256 := beq_iff_eq.mp rawFrame00Block5212_size_checked
            have hh := of_decide_eq_true rawFrame00Block5213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5213[255]!).singletonWord<(rawFrame00Block5214[0]!).singletonWord
            have hs : rawFrame00Block5213.size=256 := beq_iff_eq.mp rawFrame00Block5213_size_checked
            have hh := of_decide_eq_true rawFrame00Block5214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5214[255]!).singletonWord<(rawFrame00Block5215[0]!).singletonWord
            have hs : rawFrame00Block5214.size=256 := beq_iff_eq.mp rawFrame00Block5214_size_checked
            have hh := of_decide_eq_true rawFrame00Block5215_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00162_checked
#print axioms RawPart00162_size
#print axioms RawPart00162_boundary

end TanukiP62.RawSyndromeCover.CertificateData

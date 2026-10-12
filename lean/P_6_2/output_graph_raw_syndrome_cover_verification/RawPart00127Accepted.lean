import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00127Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00127_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00127Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4064=true
              exact rawFrame00Block4064_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4065=true
              exact rawFrame00Block4065_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4066=true
              exact rawFrame00Block4066_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4067=true
              exact rawFrame00Block4067_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4068=true
              exact rawFrame00Block4068_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4069=true
              exact rawFrame00Block4069_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4070=true
              exact rawFrame00Block4070_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4071=true
              exact rawFrame00Block4071_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4072=true
              exact rawFrame00Block4072_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4073=true
              exact rawFrame00Block4073_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4074=true
              exact rawFrame00Block4074_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4075=true
              exact rawFrame00Block4075_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4076=true
              exact rawFrame00Block4076_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4077=true
              exact rawFrame00Block4077_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4078=true
              exact rawFrame00Block4078_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4079=true
              exact rawFrame00Block4079_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4080=true
              exact rawFrame00Block4080_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4081=true
              exact rawFrame00Block4081_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4082=true
              exact rawFrame00Block4082_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4083=true
              exact rawFrame00Block4083_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4084=true
              exact rawFrame00Block4084_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4085=true
              exact rawFrame00Block4085_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4086=true
              exact rawFrame00Block4086_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4087=true
              exact rawFrame00Block4087_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4088=true
              exact rawFrame00Block4088_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4089=true
              exact rawFrame00Block4089_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4090=true
              exact rawFrame00Block4090_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4091=true
              exact rawFrame00Block4091_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4092=true
              exact rawFrame00Block4092_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4093=true
              exact rawFrame00Block4093_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4094=true
              exact rawFrame00Block4094_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4095=true
              exact rawFrame00Block4095_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00127Lookup b)=true
    rw [show rawPart00127Lookup b=#[] by simp only [rawPart00127Lookup,if_neg hc]]
    rfl

theorem RawPart00127_size (b : Nat) (hb : b<32) : (rawPart00127Lookup b).size=min 256 (1562275-256*(4064+b)) := by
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
              change rawFrame00Block4064.size=min 256 (1562275-256*(4064+0))
              have he : min 256 (1562275-256*(4064+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4064_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4065.size=min 256 (1562275-256*(4064+1))
              have he : min 256 (1562275-256*(4064+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4065_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4066.size=min 256 (1562275-256*(4064+2))
              have he : min 256 (1562275-256*(4064+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4066_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4067.size=min 256 (1562275-256*(4064+3))
              have he : min 256 (1562275-256*(4064+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4067_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4068.size=min 256 (1562275-256*(4064+4))
              have he : min 256 (1562275-256*(4064+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4068_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4069.size=min 256 (1562275-256*(4064+5))
              have he : min 256 (1562275-256*(4064+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4069_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4070.size=min 256 (1562275-256*(4064+6))
              have he : min 256 (1562275-256*(4064+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4070_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4071.size=min 256 (1562275-256*(4064+7))
              have he : min 256 (1562275-256*(4064+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4071_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4072.size=min 256 (1562275-256*(4064+8))
              have he : min 256 (1562275-256*(4064+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4072_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4073.size=min 256 (1562275-256*(4064+9))
              have he : min 256 (1562275-256*(4064+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4073_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4074.size=min 256 (1562275-256*(4064+10))
              have he : min 256 (1562275-256*(4064+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4074_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4075.size=min 256 (1562275-256*(4064+11))
              have he : min 256 (1562275-256*(4064+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4075_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4076.size=min 256 (1562275-256*(4064+12))
              have he : min 256 (1562275-256*(4064+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4076_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4077.size=min 256 (1562275-256*(4064+13))
              have he : min 256 (1562275-256*(4064+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4077_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4078.size=min 256 (1562275-256*(4064+14))
              have he : min 256 (1562275-256*(4064+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4078_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4079.size=min 256 (1562275-256*(4064+15))
              have he : min 256 (1562275-256*(4064+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4079_size_checked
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
              change rawFrame00Block4080.size=min 256 (1562275-256*(4064+16))
              have he : min 256 (1562275-256*(4064+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4080_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4081.size=min 256 (1562275-256*(4064+17))
              have he : min 256 (1562275-256*(4064+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4081_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4082.size=min 256 (1562275-256*(4064+18))
              have he : min 256 (1562275-256*(4064+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4082_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4083.size=min 256 (1562275-256*(4064+19))
              have he : min 256 (1562275-256*(4064+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4083_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4084.size=min 256 (1562275-256*(4064+20))
              have he : min 256 (1562275-256*(4064+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4084_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4085.size=min 256 (1562275-256*(4064+21))
              have he : min 256 (1562275-256*(4064+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4085_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4086.size=min 256 (1562275-256*(4064+22))
              have he : min 256 (1562275-256*(4064+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4086_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4087.size=min 256 (1562275-256*(4064+23))
              have he : min 256 (1562275-256*(4064+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4087_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4088.size=min 256 (1562275-256*(4064+24))
              have he : min 256 (1562275-256*(4064+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4088_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4089.size=min 256 (1562275-256*(4064+25))
              have he : min 256 (1562275-256*(4064+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4089_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4090.size=min 256 (1562275-256*(4064+26))
              have he : min 256 (1562275-256*(4064+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4090_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4091.size=min 256 (1562275-256*(4064+27))
              have he : min 256 (1562275-256*(4064+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4091_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4092.size=min 256 (1562275-256*(4064+28))
              have he : min 256 (1562275-256*(4064+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4092_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4093.size=min 256 (1562275-256*(4064+29))
              have he : min 256 (1562275-256*(4064+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4093_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4094.size=min 256 (1562275-256*(4064+30))
              have he : min 256 (1562275-256*(4064+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4094_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4095.size=min 256 (1562275-256*(4064+31))
              have he : min 256 (1562275-256*(4064+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4095_size_checked
  ·
    have he : 1562275≤256*(4064+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00127Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00127_boundary (b : Nat) (hb : b<32) (hpos : 0<4064+b) (hactive : 256*(4064+b)<1562275) :
    ((if b=0 then rawPart00127Previous else rawPart00127Lookup (b-1))[255]!).singletonWord <
      ((rawPart00127Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4063[255]!).singletonWord<(rawFrame00Block4064[0]!).singletonWord
            have hs : rawFrame00Block4063.size=256 := beq_iff_eq.mp rawFrame00Block4063_size_checked
            have hh := of_decide_eq_true rawFrame00Block4064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4064[255]!).singletonWord<(rawFrame00Block4065[0]!).singletonWord
            have hs : rawFrame00Block4064.size=256 := beq_iff_eq.mp rawFrame00Block4064_size_checked
            have hh := of_decide_eq_true rawFrame00Block4065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4065[255]!).singletonWord<(rawFrame00Block4066[0]!).singletonWord
            have hs : rawFrame00Block4065.size=256 := beq_iff_eq.mp rawFrame00Block4065_size_checked
            have hh := of_decide_eq_true rawFrame00Block4066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4066[255]!).singletonWord<(rawFrame00Block4067[0]!).singletonWord
            have hs : rawFrame00Block4066.size=256 := beq_iff_eq.mp rawFrame00Block4066_size_checked
            have hh := of_decide_eq_true rawFrame00Block4067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4067[255]!).singletonWord<(rawFrame00Block4068[0]!).singletonWord
            have hs : rawFrame00Block4067.size=256 := beq_iff_eq.mp rawFrame00Block4067_size_checked
            have hh := of_decide_eq_true rawFrame00Block4068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4068[255]!).singletonWord<(rawFrame00Block4069[0]!).singletonWord
            have hs : rawFrame00Block4068.size=256 := beq_iff_eq.mp rawFrame00Block4068_size_checked
            have hh := of_decide_eq_true rawFrame00Block4069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4069[255]!).singletonWord<(rawFrame00Block4070[0]!).singletonWord
            have hs : rawFrame00Block4069.size=256 := beq_iff_eq.mp rawFrame00Block4069_size_checked
            have hh := of_decide_eq_true rawFrame00Block4070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4070[255]!).singletonWord<(rawFrame00Block4071[0]!).singletonWord
            have hs : rawFrame00Block4070.size=256 := beq_iff_eq.mp rawFrame00Block4070_size_checked
            have hh := of_decide_eq_true rawFrame00Block4071_boundary_checked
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
            change (rawFrame00Block4071[255]!).singletonWord<(rawFrame00Block4072[0]!).singletonWord
            have hs : rawFrame00Block4071.size=256 := beq_iff_eq.mp rawFrame00Block4071_size_checked
            have hh := of_decide_eq_true rawFrame00Block4072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4072[255]!).singletonWord<(rawFrame00Block4073[0]!).singletonWord
            have hs : rawFrame00Block4072.size=256 := beq_iff_eq.mp rawFrame00Block4072_size_checked
            have hh := of_decide_eq_true rawFrame00Block4073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4073[255]!).singletonWord<(rawFrame00Block4074[0]!).singletonWord
            have hs : rawFrame00Block4073.size=256 := beq_iff_eq.mp rawFrame00Block4073_size_checked
            have hh := of_decide_eq_true rawFrame00Block4074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4074[255]!).singletonWord<(rawFrame00Block4075[0]!).singletonWord
            have hs : rawFrame00Block4074.size=256 := beq_iff_eq.mp rawFrame00Block4074_size_checked
            have hh := of_decide_eq_true rawFrame00Block4075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4075[255]!).singletonWord<(rawFrame00Block4076[0]!).singletonWord
            have hs : rawFrame00Block4075.size=256 := beq_iff_eq.mp rawFrame00Block4075_size_checked
            have hh := of_decide_eq_true rawFrame00Block4076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4076[255]!).singletonWord<(rawFrame00Block4077[0]!).singletonWord
            have hs : rawFrame00Block4076.size=256 := beq_iff_eq.mp rawFrame00Block4076_size_checked
            have hh := of_decide_eq_true rawFrame00Block4077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4077[255]!).singletonWord<(rawFrame00Block4078[0]!).singletonWord
            have hs : rawFrame00Block4077.size=256 := beq_iff_eq.mp rawFrame00Block4077_size_checked
            have hh := of_decide_eq_true rawFrame00Block4078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4078[255]!).singletonWord<(rawFrame00Block4079[0]!).singletonWord
            have hs : rawFrame00Block4078.size=256 := beq_iff_eq.mp rawFrame00Block4078_size_checked
            have hh := of_decide_eq_true rawFrame00Block4079_boundary_checked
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
            change (rawFrame00Block4079[255]!).singletonWord<(rawFrame00Block4080[0]!).singletonWord
            have hs : rawFrame00Block4079.size=256 := beq_iff_eq.mp rawFrame00Block4079_size_checked
            have hh := of_decide_eq_true rawFrame00Block4080_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4080[255]!).singletonWord<(rawFrame00Block4081[0]!).singletonWord
            have hs : rawFrame00Block4080.size=256 := beq_iff_eq.mp rawFrame00Block4080_size_checked
            have hh := of_decide_eq_true rawFrame00Block4081_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4081[255]!).singletonWord<(rawFrame00Block4082[0]!).singletonWord
            have hs : rawFrame00Block4081.size=256 := beq_iff_eq.mp rawFrame00Block4081_size_checked
            have hh := of_decide_eq_true rawFrame00Block4082_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4082[255]!).singletonWord<(rawFrame00Block4083[0]!).singletonWord
            have hs : rawFrame00Block4082.size=256 := beq_iff_eq.mp rawFrame00Block4082_size_checked
            have hh := of_decide_eq_true rawFrame00Block4083_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4083[255]!).singletonWord<(rawFrame00Block4084[0]!).singletonWord
            have hs : rawFrame00Block4083.size=256 := beq_iff_eq.mp rawFrame00Block4083_size_checked
            have hh := of_decide_eq_true rawFrame00Block4084_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4084[255]!).singletonWord<(rawFrame00Block4085[0]!).singletonWord
            have hs : rawFrame00Block4084.size=256 := beq_iff_eq.mp rawFrame00Block4084_size_checked
            have hh := of_decide_eq_true rawFrame00Block4085_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4085[255]!).singletonWord<(rawFrame00Block4086[0]!).singletonWord
            have hs : rawFrame00Block4085.size=256 := beq_iff_eq.mp rawFrame00Block4085_size_checked
            have hh := of_decide_eq_true rawFrame00Block4086_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4086[255]!).singletonWord<(rawFrame00Block4087[0]!).singletonWord
            have hs : rawFrame00Block4086.size=256 := beq_iff_eq.mp rawFrame00Block4086_size_checked
            have hh := of_decide_eq_true rawFrame00Block4087_boundary_checked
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
            change (rawFrame00Block4087[255]!).singletonWord<(rawFrame00Block4088[0]!).singletonWord
            have hs : rawFrame00Block4087.size=256 := beq_iff_eq.mp rawFrame00Block4087_size_checked
            have hh := of_decide_eq_true rawFrame00Block4088_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4088[255]!).singletonWord<(rawFrame00Block4089[0]!).singletonWord
            have hs : rawFrame00Block4088.size=256 := beq_iff_eq.mp rawFrame00Block4088_size_checked
            have hh := of_decide_eq_true rawFrame00Block4089_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4089[255]!).singletonWord<(rawFrame00Block4090[0]!).singletonWord
            have hs : rawFrame00Block4089.size=256 := beq_iff_eq.mp rawFrame00Block4089_size_checked
            have hh := of_decide_eq_true rawFrame00Block4090_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4090[255]!).singletonWord<(rawFrame00Block4091[0]!).singletonWord
            have hs : rawFrame00Block4090.size=256 := beq_iff_eq.mp rawFrame00Block4090_size_checked
            have hh := of_decide_eq_true rawFrame00Block4091_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4091[255]!).singletonWord<(rawFrame00Block4092[0]!).singletonWord
            have hs : rawFrame00Block4091.size=256 := beq_iff_eq.mp rawFrame00Block4091_size_checked
            have hh := of_decide_eq_true rawFrame00Block4092_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4092[255]!).singletonWord<(rawFrame00Block4093[0]!).singletonWord
            have hs : rawFrame00Block4092.size=256 := beq_iff_eq.mp rawFrame00Block4092_size_checked
            have hh := of_decide_eq_true rawFrame00Block4093_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4093[255]!).singletonWord<(rawFrame00Block4094[0]!).singletonWord
            have hs : rawFrame00Block4093.size=256 := beq_iff_eq.mp rawFrame00Block4093_size_checked
            have hh := of_decide_eq_true rawFrame00Block4094_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4094[255]!).singletonWord<(rawFrame00Block4095[0]!).singletonWord
            have hs : rawFrame00Block4094.size=256 := beq_iff_eq.mp rawFrame00Block4094_size_checked
            have hh := of_decide_eq_true rawFrame00Block4095_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00127_checked
#print axioms RawPart00127_size
#print axioms RawPart00127_boundary

end TanukiP62.RawSyndromeCover.CertificateData

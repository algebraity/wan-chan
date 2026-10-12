import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00189Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part189Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00189_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00189Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6048=true
              exact rawFrame00Block6048_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6049=true
              exact rawFrame00Block6049_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6050=true
              exact rawFrame00Block6050_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6051=true
              exact rawFrame00Block6051_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6052=true
              exact rawFrame00Block6052_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6053=true
              exact rawFrame00Block6053_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6054=true
              exact rawFrame00Block6054_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6055=true
              exact rawFrame00Block6055_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6056=true
              exact rawFrame00Block6056_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6057=true
              exact rawFrame00Block6057_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6058=true
              exact rawFrame00Block6058_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6059=true
              exact rawFrame00Block6059_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6060=true
              exact rawFrame00Block6060_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6061=true
              exact rawFrame00Block6061_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6062=true
              exact rawFrame00Block6062_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6063=true
              exact rawFrame00Block6063_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6064=true
              exact rawFrame00Block6064_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6065=true
              exact rawFrame00Block6065_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6066=true
              exact rawFrame00Block6066_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6067=true
              exact rawFrame00Block6067_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6068=true
              exact rawFrame00Block6068_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6069=true
              exact rawFrame00Block6069_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6070=true
              exact rawFrame00Block6070_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6071=true
              exact rawFrame00Block6071_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6072=true
              exact rawFrame00Block6072_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6073=true
              exact rawFrame00Block6073_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6074=true
              exact rawFrame00Block6074_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6075=true
              exact rawFrame00Block6075_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6076=true
              exact rawFrame00Block6076_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6077=true
              exact rawFrame00Block6077_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6078=true
              exact rawFrame00Block6078_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6079=true
              exact rawFrame00Block6079_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00189Lookup b)=true
    rw [show rawPart00189Lookup b=#[] by simp only [rawPart00189Lookup,if_neg hc]]
    rfl

theorem RawPart00189_size (b : Nat) (hb : b<32) : (rawPart00189Lookup b).size=min 256 (1562275-256*(6048+b)) := by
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
              change rawFrame00Block6048.size=min 256 (1562275-256*(6048+0))
              have he : min 256 (1562275-256*(6048+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6048_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block6049.size=min 256 (1562275-256*(6048+1))
              have he : min 256 (1562275-256*(6048+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6049_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block6050.size=min 256 (1562275-256*(6048+2))
              have he : min 256 (1562275-256*(6048+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6050_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block6051.size=min 256 (1562275-256*(6048+3))
              have he : min 256 (1562275-256*(6048+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6051_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block6052.size=min 256 (1562275-256*(6048+4))
              have he : min 256 (1562275-256*(6048+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6052_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block6053.size=min 256 (1562275-256*(6048+5))
              have he : min 256 (1562275-256*(6048+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6053_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block6054.size=min 256 (1562275-256*(6048+6))
              have he : min 256 (1562275-256*(6048+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6054_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block6055.size=min 256 (1562275-256*(6048+7))
              have he : min 256 (1562275-256*(6048+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6055_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block6056.size=min 256 (1562275-256*(6048+8))
              have he : min 256 (1562275-256*(6048+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6056_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block6057.size=min 256 (1562275-256*(6048+9))
              have he : min 256 (1562275-256*(6048+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6057_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block6058.size=min 256 (1562275-256*(6048+10))
              have he : min 256 (1562275-256*(6048+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6058_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block6059.size=min 256 (1562275-256*(6048+11))
              have he : min 256 (1562275-256*(6048+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6059_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block6060.size=min 256 (1562275-256*(6048+12))
              have he : min 256 (1562275-256*(6048+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6060_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block6061.size=min 256 (1562275-256*(6048+13))
              have he : min 256 (1562275-256*(6048+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6061_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block6062.size=min 256 (1562275-256*(6048+14))
              have he : min 256 (1562275-256*(6048+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6062_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block6063.size=min 256 (1562275-256*(6048+15))
              have he : min 256 (1562275-256*(6048+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6063_size_checked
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
              change rawFrame00Block6064.size=min 256 (1562275-256*(6048+16))
              have he : min 256 (1562275-256*(6048+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6064_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block6065.size=min 256 (1562275-256*(6048+17))
              have he : min 256 (1562275-256*(6048+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6065_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block6066.size=min 256 (1562275-256*(6048+18))
              have he : min 256 (1562275-256*(6048+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6066_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block6067.size=min 256 (1562275-256*(6048+19))
              have he : min 256 (1562275-256*(6048+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6067_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block6068.size=min 256 (1562275-256*(6048+20))
              have he : min 256 (1562275-256*(6048+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6068_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block6069.size=min 256 (1562275-256*(6048+21))
              have he : min 256 (1562275-256*(6048+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6069_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block6070.size=min 256 (1562275-256*(6048+22))
              have he : min 256 (1562275-256*(6048+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6070_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block6071.size=min 256 (1562275-256*(6048+23))
              have he : min 256 (1562275-256*(6048+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6071_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block6072.size=min 256 (1562275-256*(6048+24))
              have he : min 256 (1562275-256*(6048+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6072_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block6073.size=min 256 (1562275-256*(6048+25))
              have he : min 256 (1562275-256*(6048+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6073_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block6074.size=min 256 (1562275-256*(6048+26))
              have he : min 256 (1562275-256*(6048+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6074_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block6075.size=min 256 (1562275-256*(6048+27))
              have he : min 256 (1562275-256*(6048+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6075_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block6076.size=min 256 (1562275-256*(6048+28))
              have he : min 256 (1562275-256*(6048+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6076_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block6077.size=min 256 (1562275-256*(6048+29))
              have he : min 256 (1562275-256*(6048+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6077_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block6078.size=min 256 (1562275-256*(6048+30))
              have he : min 256 (1562275-256*(6048+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6078_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block6079.size=min 256 (1562275-256*(6048+31))
              have he : min 256 (1562275-256*(6048+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6079_size_checked
  ·
    have he : 1562275≤256*(6048+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00189Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00189_boundary (b : Nat) (hb : b<32) (hpos : 0<6048+b) (hactive : 256*(6048+b)<1562275) :
    ((if b=0 then rawPart00189Previous else rawPart00189Lookup (b-1))[255]!).singletonWord <
      ((rawPart00189Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block6047[255]!).singletonWord<(rawFrame00Block6048[0]!).singletonWord
            have hs : rawFrame00Block6047.size=256 := beq_iff_eq.mp rawFrame00Block6047_size_checked
            have hh := of_decide_eq_true rawFrame00Block6048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block6048[255]!).singletonWord<(rawFrame00Block6049[0]!).singletonWord
            have hs : rawFrame00Block6048.size=256 := beq_iff_eq.mp rawFrame00Block6048_size_checked
            have hh := of_decide_eq_true rawFrame00Block6049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block6049[255]!).singletonWord<(rawFrame00Block6050[0]!).singletonWord
            have hs : rawFrame00Block6049.size=256 := beq_iff_eq.mp rawFrame00Block6049_size_checked
            have hh := of_decide_eq_true rawFrame00Block6050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block6050[255]!).singletonWord<(rawFrame00Block6051[0]!).singletonWord
            have hs : rawFrame00Block6050.size=256 := beq_iff_eq.mp rawFrame00Block6050_size_checked
            have hh := of_decide_eq_true rawFrame00Block6051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block6051[255]!).singletonWord<(rawFrame00Block6052[0]!).singletonWord
            have hs : rawFrame00Block6051.size=256 := beq_iff_eq.mp rawFrame00Block6051_size_checked
            have hh := of_decide_eq_true rawFrame00Block6052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block6052[255]!).singletonWord<(rawFrame00Block6053[0]!).singletonWord
            have hs : rawFrame00Block6052.size=256 := beq_iff_eq.mp rawFrame00Block6052_size_checked
            have hh := of_decide_eq_true rawFrame00Block6053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block6053[255]!).singletonWord<(rawFrame00Block6054[0]!).singletonWord
            have hs : rawFrame00Block6053.size=256 := beq_iff_eq.mp rawFrame00Block6053_size_checked
            have hh := of_decide_eq_true rawFrame00Block6054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block6054[255]!).singletonWord<(rawFrame00Block6055[0]!).singletonWord
            have hs : rawFrame00Block6054.size=256 := beq_iff_eq.mp rawFrame00Block6054_size_checked
            have hh := of_decide_eq_true rawFrame00Block6055_boundary_checked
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
            change (rawFrame00Block6055[255]!).singletonWord<(rawFrame00Block6056[0]!).singletonWord
            have hs : rawFrame00Block6055.size=256 := beq_iff_eq.mp rawFrame00Block6055_size_checked
            have hh := of_decide_eq_true rawFrame00Block6056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block6056[255]!).singletonWord<(rawFrame00Block6057[0]!).singletonWord
            have hs : rawFrame00Block6056.size=256 := beq_iff_eq.mp rawFrame00Block6056_size_checked
            have hh := of_decide_eq_true rawFrame00Block6057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block6057[255]!).singletonWord<(rawFrame00Block6058[0]!).singletonWord
            have hs : rawFrame00Block6057.size=256 := beq_iff_eq.mp rawFrame00Block6057_size_checked
            have hh := of_decide_eq_true rawFrame00Block6058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block6058[255]!).singletonWord<(rawFrame00Block6059[0]!).singletonWord
            have hs : rawFrame00Block6058.size=256 := beq_iff_eq.mp rawFrame00Block6058_size_checked
            have hh := of_decide_eq_true rawFrame00Block6059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block6059[255]!).singletonWord<(rawFrame00Block6060[0]!).singletonWord
            have hs : rawFrame00Block6059.size=256 := beq_iff_eq.mp rawFrame00Block6059_size_checked
            have hh := of_decide_eq_true rawFrame00Block6060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block6060[255]!).singletonWord<(rawFrame00Block6061[0]!).singletonWord
            have hs : rawFrame00Block6060.size=256 := beq_iff_eq.mp rawFrame00Block6060_size_checked
            have hh := of_decide_eq_true rawFrame00Block6061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block6061[255]!).singletonWord<(rawFrame00Block6062[0]!).singletonWord
            have hs : rawFrame00Block6061.size=256 := beq_iff_eq.mp rawFrame00Block6061_size_checked
            have hh := of_decide_eq_true rawFrame00Block6062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block6062[255]!).singletonWord<(rawFrame00Block6063[0]!).singletonWord
            have hs : rawFrame00Block6062.size=256 := beq_iff_eq.mp rawFrame00Block6062_size_checked
            have hh := of_decide_eq_true rawFrame00Block6063_boundary_checked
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
            change (rawFrame00Block6063[255]!).singletonWord<(rawFrame00Block6064[0]!).singletonWord
            have hs : rawFrame00Block6063.size=256 := beq_iff_eq.mp rawFrame00Block6063_size_checked
            have hh := of_decide_eq_true rawFrame00Block6064_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block6064[255]!).singletonWord<(rawFrame00Block6065[0]!).singletonWord
            have hs : rawFrame00Block6064.size=256 := beq_iff_eq.mp rawFrame00Block6064_size_checked
            have hh := of_decide_eq_true rawFrame00Block6065_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block6065[255]!).singletonWord<(rawFrame00Block6066[0]!).singletonWord
            have hs : rawFrame00Block6065.size=256 := beq_iff_eq.mp rawFrame00Block6065_size_checked
            have hh := of_decide_eq_true rawFrame00Block6066_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block6066[255]!).singletonWord<(rawFrame00Block6067[0]!).singletonWord
            have hs : rawFrame00Block6066.size=256 := beq_iff_eq.mp rawFrame00Block6066_size_checked
            have hh := of_decide_eq_true rawFrame00Block6067_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block6067[255]!).singletonWord<(rawFrame00Block6068[0]!).singletonWord
            have hs : rawFrame00Block6067.size=256 := beq_iff_eq.mp rawFrame00Block6067_size_checked
            have hh := of_decide_eq_true rawFrame00Block6068_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block6068[255]!).singletonWord<(rawFrame00Block6069[0]!).singletonWord
            have hs : rawFrame00Block6068.size=256 := beq_iff_eq.mp rawFrame00Block6068_size_checked
            have hh := of_decide_eq_true rawFrame00Block6069_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block6069[255]!).singletonWord<(rawFrame00Block6070[0]!).singletonWord
            have hs : rawFrame00Block6069.size=256 := beq_iff_eq.mp rawFrame00Block6069_size_checked
            have hh := of_decide_eq_true rawFrame00Block6070_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block6070[255]!).singletonWord<(rawFrame00Block6071[0]!).singletonWord
            have hs : rawFrame00Block6070.size=256 := beq_iff_eq.mp rawFrame00Block6070_size_checked
            have hh := of_decide_eq_true rawFrame00Block6071_boundary_checked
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
            change (rawFrame00Block6071[255]!).singletonWord<(rawFrame00Block6072[0]!).singletonWord
            have hs : rawFrame00Block6071.size=256 := beq_iff_eq.mp rawFrame00Block6071_size_checked
            have hh := of_decide_eq_true rawFrame00Block6072_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block6072[255]!).singletonWord<(rawFrame00Block6073[0]!).singletonWord
            have hs : rawFrame00Block6072.size=256 := beq_iff_eq.mp rawFrame00Block6072_size_checked
            have hh := of_decide_eq_true rawFrame00Block6073_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block6073[255]!).singletonWord<(rawFrame00Block6074[0]!).singletonWord
            have hs : rawFrame00Block6073.size=256 := beq_iff_eq.mp rawFrame00Block6073_size_checked
            have hh := of_decide_eq_true rawFrame00Block6074_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block6074[255]!).singletonWord<(rawFrame00Block6075[0]!).singletonWord
            have hs : rawFrame00Block6074.size=256 := beq_iff_eq.mp rawFrame00Block6074_size_checked
            have hh := of_decide_eq_true rawFrame00Block6075_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block6075[255]!).singletonWord<(rawFrame00Block6076[0]!).singletonWord
            have hs : rawFrame00Block6075.size=256 := beq_iff_eq.mp rawFrame00Block6075_size_checked
            have hh := of_decide_eq_true rawFrame00Block6076_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block6076[255]!).singletonWord<(rawFrame00Block6077[0]!).singletonWord
            have hs : rawFrame00Block6076.size=256 := beq_iff_eq.mp rawFrame00Block6076_size_checked
            have hh := of_decide_eq_true rawFrame00Block6077_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block6077[255]!).singletonWord<(rawFrame00Block6078[0]!).singletonWord
            have hs : rawFrame00Block6077.size=256 := beq_iff_eq.mp rawFrame00Block6077_size_checked
            have hh := of_decide_eq_true rawFrame00Block6078_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block6078[255]!).singletonWord<(rawFrame00Block6079[0]!).singletonWord
            have hs : rawFrame00Block6078.size=256 := beq_iff_eq.mp rawFrame00Block6078_size_checked
            have hh := of_decide_eq_true rawFrame00Block6079_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00189_checked
#print axioms RawPart00189_size
#print axioms RawPart00189_boundary

end TanukiP62.RawSyndromeCover.CertificateData

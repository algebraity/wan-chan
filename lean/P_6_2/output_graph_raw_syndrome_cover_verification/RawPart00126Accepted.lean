import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00126Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part126Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part125Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00126_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00126Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4032=true
              exact rawFrame00Block4032_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4033=true
              exact rawFrame00Block4033_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4034=true
              exact rawFrame00Block4034_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4035=true
              exact rawFrame00Block4035_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4036=true
              exact rawFrame00Block4036_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4037=true
              exact rawFrame00Block4037_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4038=true
              exact rawFrame00Block4038_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4039=true
              exact rawFrame00Block4039_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4040=true
              exact rawFrame00Block4040_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4041=true
              exact rawFrame00Block4041_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4042=true
              exact rawFrame00Block4042_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4043=true
              exact rawFrame00Block4043_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4044=true
              exact rawFrame00Block4044_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4045=true
              exact rawFrame00Block4045_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4046=true
              exact rawFrame00Block4046_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4047=true
              exact rawFrame00Block4047_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4048=true
              exact rawFrame00Block4048_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4049=true
              exact rawFrame00Block4049_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4050=true
              exact rawFrame00Block4050_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4051=true
              exact rawFrame00Block4051_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4052=true
              exact rawFrame00Block4052_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4053=true
              exact rawFrame00Block4053_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4054=true
              exact rawFrame00Block4054_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4055=true
              exact rawFrame00Block4055_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4056=true
              exact rawFrame00Block4056_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4057=true
              exact rawFrame00Block4057_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4058=true
              exact rawFrame00Block4058_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4059=true
              exact rawFrame00Block4059_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4060=true
              exact rawFrame00Block4060_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4061=true
              exact rawFrame00Block4061_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4062=true
              exact rawFrame00Block4062_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4063=true
              exact rawFrame00Block4063_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00126Lookup b)=true
    rw [show rawPart00126Lookup b=#[] by simp only [rawPart00126Lookup,if_neg hc]]
    rfl

theorem RawPart00126_size (b : Nat) (hb : b<32) : (rawPart00126Lookup b).size=min 256 (1562275-256*(4032+b)) := by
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
              change rawFrame00Block4032.size=min 256 (1562275-256*(4032+0))
              have he : min 256 (1562275-256*(4032+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4032_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4033.size=min 256 (1562275-256*(4032+1))
              have he : min 256 (1562275-256*(4032+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4033_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4034.size=min 256 (1562275-256*(4032+2))
              have he : min 256 (1562275-256*(4032+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4034_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4035.size=min 256 (1562275-256*(4032+3))
              have he : min 256 (1562275-256*(4032+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4035_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4036.size=min 256 (1562275-256*(4032+4))
              have he : min 256 (1562275-256*(4032+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4036_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4037.size=min 256 (1562275-256*(4032+5))
              have he : min 256 (1562275-256*(4032+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4037_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4038.size=min 256 (1562275-256*(4032+6))
              have he : min 256 (1562275-256*(4032+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4038_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4039.size=min 256 (1562275-256*(4032+7))
              have he : min 256 (1562275-256*(4032+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4039_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4040.size=min 256 (1562275-256*(4032+8))
              have he : min 256 (1562275-256*(4032+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4040_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4041.size=min 256 (1562275-256*(4032+9))
              have he : min 256 (1562275-256*(4032+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4041_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4042.size=min 256 (1562275-256*(4032+10))
              have he : min 256 (1562275-256*(4032+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4042_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4043.size=min 256 (1562275-256*(4032+11))
              have he : min 256 (1562275-256*(4032+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4043_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4044.size=min 256 (1562275-256*(4032+12))
              have he : min 256 (1562275-256*(4032+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4044_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4045.size=min 256 (1562275-256*(4032+13))
              have he : min 256 (1562275-256*(4032+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4045_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4046.size=min 256 (1562275-256*(4032+14))
              have he : min 256 (1562275-256*(4032+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4046_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4047.size=min 256 (1562275-256*(4032+15))
              have he : min 256 (1562275-256*(4032+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4047_size_checked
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
              change rawFrame00Block4048.size=min 256 (1562275-256*(4032+16))
              have he : min 256 (1562275-256*(4032+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4048_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4049.size=min 256 (1562275-256*(4032+17))
              have he : min 256 (1562275-256*(4032+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4049_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4050.size=min 256 (1562275-256*(4032+18))
              have he : min 256 (1562275-256*(4032+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4050_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4051.size=min 256 (1562275-256*(4032+19))
              have he : min 256 (1562275-256*(4032+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4051_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4052.size=min 256 (1562275-256*(4032+20))
              have he : min 256 (1562275-256*(4032+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4052_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4053.size=min 256 (1562275-256*(4032+21))
              have he : min 256 (1562275-256*(4032+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4053_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4054.size=min 256 (1562275-256*(4032+22))
              have he : min 256 (1562275-256*(4032+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4054_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4055.size=min 256 (1562275-256*(4032+23))
              have he : min 256 (1562275-256*(4032+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4055_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4056.size=min 256 (1562275-256*(4032+24))
              have he : min 256 (1562275-256*(4032+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4056_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4057.size=min 256 (1562275-256*(4032+25))
              have he : min 256 (1562275-256*(4032+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4057_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4058.size=min 256 (1562275-256*(4032+26))
              have he : min 256 (1562275-256*(4032+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4058_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4059.size=min 256 (1562275-256*(4032+27))
              have he : min 256 (1562275-256*(4032+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4059_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4060.size=min 256 (1562275-256*(4032+28))
              have he : min 256 (1562275-256*(4032+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4060_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4061.size=min 256 (1562275-256*(4032+29))
              have he : min 256 (1562275-256*(4032+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4061_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4062.size=min 256 (1562275-256*(4032+30))
              have he : min 256 (1562275-256*(4032+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4062_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4063.size=min 256 (1562275-256*(4032+31))
              have he : min 256 (1562275-256*(4032+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4063_size_checked
  ·
    have he : 1562275≤256*(4032+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00126Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00126_boundary (b : Nat) (hb : b<32) (hpos : 0<4032+b) (hactive : 256*(4032+b)<1562275) :
    ((if b=0 then rawPart00126Previous else rawPart00126Lookup (b-1))[255]!).singletonWord <
      ((rawPart00126Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4031[255]!).singletonWord<(rawFrame00Block4032[0]!).singletonWord
            have hs : rawFrame00Block4031.size=256 := beq_iff_eq.mp rawFrame00Block4031_size_checked
            have hh := of_decide_eq_true rawFrame00Block4032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4032[255]!).singletonWord<(rawFrame00Block4033[0]!).singletonWord
            have hs : rawFrame00Block4032.size=256 := beq_iff_eq.mp rawFrame00Block4032_size_checked
            have hh := of_decide_eq_true rawFrame00Block4033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4033[255]!).singletonWord<(rawFrame00Block4034[0]!).singletonWord
            have hs : rawFrame00Block4033.size=256 := beq_iff_eq.mp rawFrame00Block4033_size_checked
            have hh := of_decide_eq_true rawFrame00Block4034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4034[255]!).singletonWord<(rawFrame00Block4035[0]!).singletonWord
            have hs : rawFrame00Block4034.size=256 := beq_iff_eq.mp rawFrame00Block4034_size_checked
            have hh := of_decide_eq_true rawFrame00Block4035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4035[255]!).singletonWord<(rawFrame00Block4036[0]!).singletonWord
            have hs : rawFrame00Block4035.size=256 := beq_iff_eq.mp rawFrame00Block4035_size_checked
            have hh := of_decide_eq_true rawFrame00Block4036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4036[255]!).singletonWord<(rawFrame00Block4037[0]!).singletonWord
            have hs : rawFrame00Block4036.size=256 := beq_iff_eq.mp rawFrame00Block4036_size_checked
            have hh := of_decide_eq_true rawFrame00Block4037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4037[255]!).singletonWord<(rawFrame00Block4038[0]!).singletonWord
            have hs : rawFrame00Block4037.size=256 := beq_iff_eq.mp rawFrame00Block4037_size_checked
            have hh := of_decide_eq_true rawFrame00Block4038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4038[255]!).singletonWord<(rawFrame00Block4039[0]!).singletonWord
            have hs : rawFrame00Block4038.size=256 := beq_iff_eq.mp rawFrame00Block4038_size_checked
            have hh := of_decide_eq_true rawFrame00Block4039_boundary_checked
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
            change (rawFrame00Block4039[255]!).singletonWord<(rawFrame00Block4040[0]!).singletonWord
            have hs : rawFrame00Block4039.size=256 := beq_iff_eq.mp rawFrame00Block4039_size_checked
            have hh := of_decide_eq_true rawFrame00Block4040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4040[255]!).singletonWord<(rawFrame00Block4041[0]!).singletonWord
            have hs : rawFrame00Block4040.size=256 := beq_iff_eq.mp rawFrame00Block4040_size_checked
            have hh := of_decide_eq_true rawFrame00Block4041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4041[255]!).singletonWord<(rawFrame00Block4042[0]!).singletonWord
            have hs : rawFrame00Block4041.size=256 := beq_iff_eq.mp rawFrame00Block4041_size_checked
            have hh := of_decide_eq_true rawFrame00Block4042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4042[255]!).singletonWord<(rawFrame00Block4043[0]!).singletonWord
            have hs : rawFrame00Block4042.size=256 := beq_iff_eq.mp rawFrame00Block4042_size_checked
            have hh := of_decide_eq_true rawFrame00Block4043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4043[255]!).singletonWord<(rawFrame00Block4044[0]!).singletonWord
            have hs : rawFrame00Block4043.size=256 := beq_iff_eq.mp rawFrame00Block4043_size_checked
            have hh := of_decide_eq_true rawFrame00Block4044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4044[255]!).singletonWord<(rawFrame00Block4045[0]!).singletonWord
            have hs : rawFrame00Block4044.size=256 := beq_iff_eq.mp rawFrame00Block4044_size_checked
            have hh := of_decide_eq_true rawFrame00Block4045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4045[255]!).singletonWord<(rawFrame00Block4046[0]!).singletonWord
            have hs : rawFrame00Block4045.size=256 := beq_iff_eq.mp rawFrame00Block4045_size_checked
            have hh := of_decide_eq_true rawFrame00Block4046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4046[255]!).singletonWord<(rawFrame00Block4047[0]!).singletonWord
            have hs : rawFrame00Block4046.size=256 := beq_iff_eq.mp rawFrame00Block4046_size_checked
            have hh := of_decide_eq_true rawFrame00Block4047_boundary_checked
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
            change (rawFrame00Block4047[255]!).singletonWord<(rawFrame00Block4048[0]!).singletonWord
            have hs : rawFrame00Block4047.size=256 := beq_iff_eq.mp rawFrame00Block4047_size_checked
            have hh := of_decide_eq_true rawFrame00Block4048_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4048[255]!).singletonWord<(rawFrame00Block4049[0]!).singletonWord
            have hs : rawFrame00Block4048.size=256 := beq_iff_eq.mp rawFrame00Block4048_size_checked
            have hh := of_decide_eq_true rawFrame00Block4049_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4049[255]!).singletonWord<(rawFrame00Block4050[0]!).singletonWord
            have hs : rawFrame00Block4049.size=256 := beq_iff_eq.mp rawFrame00Block4049_size_checked
            have hh := of_decide_eq_true rawFrame00Block4050_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4050[255]!).singletonWord<(rawFrame00Block4051[0]!).singletonWord
            have hs : rawFrame00Block4050.size=256 := beq_iff_eq.mp rawFrame00Block4050_size_checked
            have hh := of_decide_eq_true rawFrame00Block4051_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4051[255]!).singletonWord<(rawFrame00Block4052[0]!).singletonWord
            have hs : rawFrame00Block4051.size=256 := beq_iff_eq.mp rawFrame00Block4051_size_checked
            have hh := of_decide_eq_true rawFrame00Block4052_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4052[255]!).singletonWord<(rawFrame00Block4053[0]!).singletonWord
            have hs : rawFrame00Block4052.size=256 := beq_iff_eq.mp rawFrame00Block4052_size_checked
            have hh := of_decide_eq_true rawFrame00Block4053_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4053[255]!).singletonWord<(rawFrame00Block4054[0]!).singletonWord
            have hs : rawFrame00Block4053.size=256 := beq_iff_eq.mp rawFrame00Block4053_size_checked
            have hh := of_decide_eq_true rawFrame00Block4054_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4054[255]!).singletonWord<(rawFrame00Block4055[0]!).singletonWord
            have hs : rawFrame00Block4054.size=256 := beq_iff_eq.mp rawFrame00Block4054_size_checked
            have hh := of_decide_eq_true rawFrame00Block4055_boundary_checked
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
            change (rawFrame00Block4055[255]!).singletonWord<(rawFrame00Block4056[0]!).singletonWord
            have hs : rawFrame00Block4055.size=256 := beq_iff_eq.mp rawFrame00Block4055_size_checked
            have hh := of_decide_eq_true rawFrame00Block4056_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4056[255]!).singletonWord<(rawFrame00Block4057[0]!).singletonWord
            have hs : rawFrame00Block4056.size=256 := beq_iff_eq.mp rawFrame00Block4056_size_checked
            have hh := of_decide_eq_true rawFrame00Block4057_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4057[255]!).singletonWord<(rawFrame00Block4058[0]!).singletonWord
            have hs : rawFrame00Block4057.size=256 := beq_iff_eq.mp rawFrame00Block4057_size_checked
            have hh := of_decide_eq_true rawFrame00Block4058_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4058[255]!).singletonWord<(rawFrame00Block4059[0]!).singletonWord
            have hs : rawFrame00Block4058.size=256 := beq_iff_eq.mp rawFrame00Block4058_size_checked
            have hh := of_decide_eq_true rawFrame00Block4059_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4059[255]!).singletonWord<(rawFrame00Block4060[0]!).singletonWord
            have hs : rawFrame00Block4059.size=256 := beq_iff_eq.mp rawFrame00Block4059_size_checked
            have hh := of_decide_eq_true rawFrame00Block4060_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4060[255]!).singletonWord<(rawFrame00Block4061[0]!).singletonWord
            have hs : rawFrame00Block4060.size=256 := beq_iff_eq.mp rawFrame00Block4060_size_checked
            have hh := of_decide_eq_true rawFrame00Block4061_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4061[255]!).singletonWord<(rawFrame00Block4062[0]!).singletonWord
            have hs : rawFrame00Block4061.size=256 := beq_iff_eq.mp rawFrame00Block4061_size_checked
            have hh := of_decide_eq_true rawFrame00Block4062_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4062[255]!).singletonWord<(rawFrame00Block4063[0]!).singletonWord
            have hs : rawFrame00Block4062.size=256 := beq_iff_eq.mp rawFrame00Block4062_size_checked
            have hh := of_decide_eq_true rawFrame00Block4063_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00126_checked
#print axioms RawPart00126_size
#print axioms RawPart00126_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00128Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part128Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part127Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00128_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00128Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4096=true
              exact rawFrame00Block4096_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4097=true
              exact rawFrame00Block4097_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4098=true
              exact rawFrame00Block4098_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4099=true
              exact rawFrame00Block4099_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4100=true
              exact rawFrame00Block4100_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4101=true
              exact rawFrame00Block4101_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4102=true
              exact rawFrame00Block4102_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4103=true
              exact rawFrame00Block4103_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4104=true
              exact rawFrame00Block4104_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4105=true
              exact rawFrame00Block4105_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4106=true
              exact rawFrame00Block4106_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4107=true
              exact rawFrame00Block4107_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4108=true
              exact rawFrame00Block4108_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4109=true
              exact rawFrame00Block4109_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4110=true
              exact rawFrame00Block4110_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4111=true
              exact rawFrame00Block4111_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4112=true
              exact rawFrame00Block4112_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4113=true
              exact rawFrame00Block4113_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4114=true
              exact rawFrame00Block4114_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4115=true
              exact rawFrame00Block4115_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4116=true
              exact rawFrame00Block4116_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4117=true
              exact rawFrame00Block4117_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4118=true
              exact rawFrame00Block4118_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4119=true
              exact rawFrame00Block4119_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4120=true
              exact rawFrame00Block4120_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4121=true
              exact rawFrame00Block4121_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4122=true
              exact rawFrame00Block4122_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4123=true
              exact rawFrame00Block4123_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4124=true
              exact rawFrame00Block4124_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4125=true
              exact rawFrame00Block4125_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4126=true
              exact rawFrame00Block4126_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4127=true
              exact rawFrame00Block4127_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00128Lookup b)=true
    rw [show rawPart00128Lookup b=#[] by simp only [rawPart00128Lookup,if_neg hc]]
    rfl

theorem RawPart00128_size (b : Nat) (hb : b<32) : (rawPart00128Lookup b).size=min 256 (1562275-256*(4096+b)) := by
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
              change rawFrame00Block4096.size=min 256 (1562275-256*(4096+0))
              have he : min 256 (1562275-256*(4096+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4096_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4097.size=min 256 (1562275-256*(4096+1))
              have he : min 256 (1562275-256*(4096+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4097_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4098.size=min 256 (1562275-256*(4096+2))
              have he : min 256 (1562275-256*(4096+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4098_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4099.size=min 256 (1562275-256*(4096+3))
              have he : min 256 (1562275-256*(4096+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4099_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4100.size=min 256 (1562275-256*(4096+4))
              have he : min 256 (1562275-256*(4096+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4100_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4101.size=min 256 (1562275-256*(4096+5))
              have he : min 256 (1562275-256*(4096+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4101_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4102.size=min 256 (1562275-256*(4096+6))
              have he : min 256 (1562275-256*(4096+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4102_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4103.size=min 256 (1562275-256*(4096+7))
              have he : min 256 (1562275-256*(4096+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4103_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4104.size=min 256 (1562275-256*(4096+8))
              have he : min 256 (1562275-256*(4096+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4104_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4105.size=min 256 (1562275-256*(4096+9))
              have he : min 256 (1562275-256*(4096+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4105_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4106.size=min 256 (1562275-256*(4096+10))
              have he : min 256 (1562275-256*(4096+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4106_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4107.size=min 256 (1562275-256*(4096+11))
              have he : min 256 (1562275-256*(4096+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4107_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4108.size=min 256 (1562275-256*(4096+12))
              have he : min 256 (1562275-256*(4096+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4108_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4109.size=min 256 (1562275-256*(4096+13))
              have he : min 256 (1562275-256*(4096+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4109_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4110.size=min 256 (1562275-256*(4096+14))
              have he : min 256 (1562275-256*(4096+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4110_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4111.size=min 256 (1562275-256*(4096+15))
              have he : min 256 (1562275-256*(4096+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4111_size_checked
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
              change rawFrame00Block4112.size=min 256 (1562275-256*(4096+16))
              have he : min 256 (1562275-256*(4096+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4112_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4113.size=min 256 (1562275-256*(4096+17))
              have he : min 256 (1562275-256*(4096+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4113_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4114.size=min 256 (1562275-256*(4096+18))
              have he : min 256 (1562275-256*(4096+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4114_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4115.size=min 256 (1562275-256*(4096+19))
              have he : min 256 (1562275-256*(4096+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4115_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4116.size=min 256 (1562275-256*(4096+20))
              have he : min 256 (1562275-256*(4096+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4116_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4117.size=min 256 (1562275-256*(4096+21))
              have he : min 256 (1562275-256*(4096+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4117_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4118.size=min 256 (1562275-256*(4096+22))
              have he : min 256 (1562275-256*(4096+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4118_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4119.size=min 256 (1562275-256*(4096+23))
              have he : min 256 (1562275-256*(4096+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4119_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4120.size=min 256 (1562275-256*(4096+24))
              have he : min 256 (1562275-256*(4096+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4120_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4121.size=min 256 (1562275-256*(4096+25))
              have he : min 256 (1562275-256*(4096+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4121_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4122.size=min 256 (1562275-256*(4096+26))
              have he : min 256 (1562275-256*(4096+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4122_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4123.size=min 256 (1562275-256*(4096+27))
              have he : min 256 (1562275-256*(4096+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4123_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4124.size=min 256 (1562275-256*(4096+28))
              have he : min 256 (1562275-256*(4096+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4124_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4125.size=min 256 (1562275-256*(4096+29))
              have he : min 256 (1562275-256*(4096+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4125_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4126.size=min 256 (1562275-256*(4096+30))
              have he : min 256 (1562275-256*(4096+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4126_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4127.size=min 256 (1562275-256*(4096+31))
              have he : min 256 (1562275-256*(4096+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4127_size_checked
  ·
    have he : 1562275≤256*(4096+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00128Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00128_boundary (b : Nat) (hb : b<32) (hpos : 0<4096+b) (hactive : 256*(4096+b)<1562275) :
    ((if b=0 then rawPart00128Previous else rawPart00128Lookup (b-1))[255]!).singletonWord <
      ((rawPart00128Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4095[255]!).singletonWord<(rawFrame00Block4096[0]!).singletonWord
            have hs : rawFrame00Block4095.size=256 := beq_iff_eq.mp rawFrame00Block4095_size_checked
            have hh := of_decide_eq_true rawFrame00Block4096_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4096[255]!).singletonWord<(rawFrame00Block4097[0]!).singletonWord
            have hs : rawFrame00Block4096.size=256 := beq_iff_eq.mp rawFrame00Block4096_size_checked
            have hh := of_decide_eq_true rawFrame00Block4097_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4097[255]!).singletonWord<(rawFrame00Block4098[0]!).singletonWord
            have hs : rawFrame00Block4097.size=256 := beq_iff_eq.mp rawFrame00Block4097_size_checked
            have hh := of_decide_eq_true rawFrame00Block4098_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4098[255]!).singletonWord<(rawFrame00Block4099[0]!).singletonWord
            have hs : rawFrame00Block4098.size=256 := beq_iff_eq.mp rawFrame00Block4098_size_checked
            have hh := of_decide_eq_true rawFrame00Block4099_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4099[255]!).singletonWord<(rawFrame00Block4100[0]!).singletonWord
            have hs : rawFrame00Block4099.size=256 := beq_iff_eq.mp rawFrame00Block4099_size_checked
            have hh := of_decide_eq_true rawFrame00Block4100_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4100[255]!).singletonWord<(rawFrame00Block4101[0]!).singletonWord
            have hs : rawFrame00Block4100.size=256 := beq_iff_eq.mp rawFrame00Block4100_size_checked
            have hh := of_decide_eq_true rawFrame00Block4101_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4101[255]!).singletonWord<(rawFrame00Block4102[0]!).singletonWord
            have hs : rawFrame00Block4101.size=256 := beq_iff_eq.mp rawFrame00Block4101_size_checked
            have hh := of_decide_eq_true rawFrame00Block4102_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4102[255]!).singletonWord<(rawFrame00Block4103[0]!).singletonWord
            have hs : rawFrame00Block4102.size=256 := beq_iff_eq.mp rawFrame00Block4102_size_checked
            have hh := of_decide_eq_true rawFrame00Block4103_boundary_checked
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
            change (rawFrame00Block4103[255]!).singletonWord<(rawFrame00Block4104[0]!).singletonWord
            have hs : rawFrame00Block4103.size=256 := beq_iff_eq.mp rawFrame00Block4103_size_checked
            have hh := of_decide_eq_true rawFrame00Block4104_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4104[255]!).singletonWord<(rawFrame00Block4105[0]!).singletonWord
            have hs : rawFrame00Block4104.size=256 := beq_iff_eq.mp rawFrame00Block4104_size_checked
            have hh := of_decide_eq_true rawFrame00Block4105_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4105[255]!).singletonWord<(rawFrame00Block4106[0]!).singletonWord
            have hs : rawFrame00Block4105.size=256 := beq_iff_eq.mp rawFrame00Block4105_size_checked
            have hh := of_decide_eq_true rawFrame00Block4106_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4106[255]!).singletonWord<(rawFrame00Block4107[0]!).singletonWord
            have hs : rawFrame00Block4106.size=256 := beq_iff_eq.mp rawFrame00Block4106_size_checked
            have hh := of_decide_eq_true rawFrame00Block4107_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4107[255]!).singletonWord<(rawFrame00Block4108[0]!).singletonWord
            have hs : rawFrame00Block4107.size=256 := beq_iff_eq.mp rawFrame00Block4107_size_checked
            have hh := of_decide_eq_true rawFrame00Block4108_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4108[255]!).singletonWord<(rawFrame00Block4109[0]!).singletonWord
            have hs : rawFrame00Block4108.size=256 := beq_iff_eq.mp rawFrame00Block4108_size_checked
            have hh := of_decide_eq_true rawFrame00Block4109_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4109[255]!).singletonWord<(rawFrame00Block4110[0]!).singletonWord
            have hs : rawFrame00Block4109.size=256 := beq_iff_eq.mp rawFrame00Block4109_size_checked
            have hh := of_decide_eq_true rawFrame00Block4110_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4110[255]!).singletonWord<(rawFrame00Block4111[0]!).singletonWord
            have hs : rawFrame00Block4110.size=256 := beq_iff_eq.mp rawFrame00Block4110_size_checked
            have hh := of_decide_eq_true rawFrame00Block4111_boundary_checked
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
            change (rawFrame00Block4111[255]!).singletonWord<(rawFrame00Block4112[0]!).singletonWord
            have hs : rawFrame00Block4111.size=256 := beq_iff_eq.mp rawFrame00Block4111_size_checked
            have hh := of_decide_eq_true rawFrame00Block4112_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4112[255]!).singletonWord<(rawFrame00Block4113[0]!).singletonWord
            have hs : rawFrame00Block4112.size=256 := beq_iff_eq.mp rawFrame00Block4112_size_checked
            have hh := of_decide_eq_true rawFrame00Block4113_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4113[255]!).singletonWord<(rawFrame00Block4114[0]!).singletonWord
            have hs : rawFrame00Block4113.size=256 := beq_iff_eq.mp rawFrame00Block4113_size_checked
            have hh := of_decide_eq_true rawFrame00Block4114_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4114[255]!).singletonWord<(rawFrame00Block4115[0]!).singletonWord
            have hs : rawFrame00Block4114.size=256 := beq_iff_eq.mp rawFrame00Block4114_size_checked
            have hh := of_decide_eq_true rawFrame00Block4115_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4115[255]!).singletonWord<(rawFrame00Block4116[0]!).singletonWord
            have hs : rawFrame00Block4115.size=256 := beq_iff_eq.mp rawFrame00Block4115_size_checked
            have hh := of_decide_eq_true rawFrame00Block4116_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4116[255]!).singletonWord<(rawFrame00Block4117[0]!).singletonWord
            have hs : rawFrame00Block4116.size=256 := beq_iff_eq.mp rawFrame00Block4116_size_checked
            have hh := of_decide_eq_true rawFrame00Block4117_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4117[255]!).singletonWord<(rawFrame00Block4118[0]!).singletonWord
            have hs : rawFrame00Block4117.size=256 := beq_iff_eq.mp rawFrame00Block4117_size_checked
            have hh := of_decide_eq_true rawFrame00Block4118_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4118[255]!).singletonWord<(rawFrame00Block4119[0]!).singletonWord
            have hs : rawFrame00Block4118.size=256 := beq_iff_eq.mp rawFrame00Block4118_size_checked
            have hh := of_decide_eq_true rawFrame00Block4119_boundary_checked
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
            change (rawFrame00Block4119[255]!).singletonWord<(rawFrame00Block4120[0]!).singletonWord
            have hs : rawFrame00Block4119.size=256 := beq_iff_eq.mp rawFrame00Block4119_size_checked
            have hh := of_decide_eq_true rawFrame00Block4120_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4120[255]!).singletonWord<(rawFrame00Block4121[0]!).singletonWord
            have hs : rawFrame00Block4120.size=256 := beq_iff_eq.mp rawFrame00Block4120_size_checked
            have hh := of_decide_eq_true rawFrame00Block4121_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4121[255]!).singletonWord<(rawFrame00Block4122[0]!).singletonWord
            have hs : rawFrame00Block4121.size=256 := beq_iff_eq.mp rawFrame00Block4121_size_checked
            have hh := of_decide_eq_true rawFrame00Block4122_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4122[255]!).singletonWord<(rawFrame00Block4123[0]!).singletonWord
            have hs : rawFrame00Block4122.size=256 := beq_iff_eq.mp rawFrame00Block4122_size_checked
            have hh := of_decide_eq_true rawFrame00Block4123_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4123[255]!).singletonWord<(rawFrame00Block4124[0]!).singletonWord
            have hs : rawFrame00Block4123.size=256 := beq_iff_eq.mp rawFrame00Block4123_size_checked
            have hh := of_decide_eq_true rawFrame00Block4124_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4124[255]!).singletonWord<(rawFrame00Block4125[0]!).singletonWord
            have hs : rawFrame00Block4124.size=256 := beq_iff_eq.mp rawFrame00Block4124_size_checked
            have hh := of_decide_eq_true rawFrame00Block4125_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4125[255]!).singletonWord<(rawFrame00Block4126[0]!).singletonWord
            have hs : rawFrame00Block4125.size=256 := beq_iff_eq.mp rawFrame00Block4125_size_checked
            have hh := of_decide_eq_true rawFrame00Block4126_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4126[255]!).singletonWord<(rawFrame00Block4127[0]!).singletonWord
            have hs : rawFrame00Block4126.size=256 := beq_iff_eq.mp rawFrame00Block4126_size_checked
            have hh := of_decide_eq_true rawFrame00Block4127_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00128_checked
#print axioms RawPart00128_size
#print axioms RawPart00128_boundary

end TanukiP62.RawSyndromeCover.CertificateData

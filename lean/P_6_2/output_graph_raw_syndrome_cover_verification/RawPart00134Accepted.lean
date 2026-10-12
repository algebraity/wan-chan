import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00134Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part134Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00134_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00134Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4288=true
              exact rawFrame00Block4288_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4289=true
              exact rawFrame00Block4289_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4290=true
              exact rawFrame00Block4290_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4291=true
              exact rawFrame00Block4291_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4292=true
              exact rawFrame00Block4292_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4293=true
              exact rawFrame00Block4293_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4294=true
              exact rawFrame00Block4294_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4295=true
              exact rawFrame00Block4295_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4296=true
              exact rawFrame00Block4296_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4297=true
              exact rawFrame00Block4297_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4298=true
              exact rawFrame00Block4298_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4299=true
              exact rawFrame00Block4299_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4300=true
              exact rawFrame00Block4300_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4301=true
              exact rawFrame00Block4301_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4302=true
              exact rawFrame00Block4302_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4303=true
              exact rawFrame00Block4303_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4304=true
              exact rawFrame00Block4304_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4305=true
              exact rawFrame00Block4305_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4306=true
              exact rawFrame00Block4306_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4307=true
              exact rawFrame00Block4307_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4308=true
              exact rawFrame00Block4308_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4309=true
              exact rawFrame00Block4309_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4310=true
              exact rawFrame00Block4310_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4311=true
              exact rawFrame00Block4311_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4312=true
              exact rawFrame00Block4312_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4313=true
              exact rawFrame00Block4313_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4314=true
              exact rawFrame00Block4314_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4315=true
              exact rawFrame00Block4315_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4316=true
              exact rawFrame00Block4316_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4317=true
              exact rawFrame00Block4317_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4318=true
              exact rawFrame00Block4318_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4319=true
              exact rawFrame00Block4319_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00134Lookup b)=true
    rw [show rawPart00134Lookup b=#[] by simp only [rawPart00134Lookup,if_neg hc]]
    rfl

theorem RawPart00134_size (b : Nat) (hb : b<32) : (rawPart00134Lookup b).size=min 256 (1562275-256*(4288+b)) := by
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
              change rawFrame00Block4288.size=min 256 (1562275-256*(4288+0))
              have he : min 256 (1562275-256*(4288+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4288_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4289.size=min 256 (1562275-256*(4288+1))
              have he : min 256 (1562275-256*(4288+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4289_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4290.size=min 256 (1562275-256*(4288+2))
              have he : min 256 (1562275-256*(4288+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4290_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4291.size=min 256 (1562275-256*(4288+3))
              have he : min 256 (1562275-256*(4288+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4291_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4292.size=min 256 (1562275-256*(4288+4))
              have he : min 256 (1562275-256*(4288+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4292_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4293.size=min 256 (1562275-256*(4288+5))
              have he : min 256 (1562275-256*(4288+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4293_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4294.size=min 256 (1562275-256*(4288+6))
              have he : min 256 (1562275-256*(4288+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4294_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4295.size=min 256 (1562275-256*(4288+7))
              have he : min 256 (1562275-256*(4288+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4295_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4296.size=min 256 (1562275-256*(4288+8))
              have he : min 256 (1562275-256*(4288+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4296_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4297.size=min 256 (1562275-256*(4288+9))
              have he : min 256 (1562275-256*(4288+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4297_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4298.size=min 256 (1562275-256*(4288+10))
              have he : min 256 (1562275-256*(4288+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4298_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4299.size=min 256 (1562275-256*(4288+11))
              have he : min 256 (1562275-256*(4288+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4299_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4300.size=min 256 (1562275-256*(4288+12))
              have he : min 256 (1562275-256*(4288+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4300_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4301.size=min 256 (1562275-256*(4288+13))
              have he : min 256 (1562275-256*(4288+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4301_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4302.size=min 256 (1562275-256*(4288+14))
              have he : min 256 (1562275-256*(4288+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4302_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4303.size=min 256 (1562275-256*(4288+15))
              have he : min 256 (1562275-256*(4288+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4303_size_checked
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
              change rawFrame00Block4304.size=min 256 (1562275-256*(4288+16))
              have he : min 256 (1562275-256*(4288+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4304_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4305.size=min 256 (1562275-256*(4288+17))
              have he : min 256 (1562275-256*(4288+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4305_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4306.size=min 256 (1562275-256*(4288+18))
              have he : min 256 (1562275-256*(4288+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4306_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4307.size=min 256 (1562275-256*(4288+19))
              have he : min 256 (1562275-256*(4288+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4307_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4308.size=min 256 (1562275-256*(4288+20))
              have he : min 256 (1562275-256*(4288+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4308_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4309.size=min 256 (1562275-256*(4288+21))
              have he : min 256 (1562275-256*(4288+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4309_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4310.size=min 256 (1562275-256*(4288+22))
              have he : min 256 (1562275-256*(4288+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4310_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4311.size=min 256 (1562275-256*(4288+23))
              have he : min 256 (1562275-256*(4288+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4311_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4312.size=min 256 (1562275-256*(4288+24))
              have he : min 256 (1562275-256*(4288+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4312_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4313.size=min 256 (1562275-256*(4288+25))
              have he : min 256 (1562275-256*(4288+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4313_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4314.size=min 256 (1562275-256*(4288+26))
              have he : min 256 (1562275-256*(4288+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4314_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4315.size=min 256 (1562275-256*(4288+27))
              have he : min 256 (1562275-256*(4288+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4315_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4316.size=min 256 (1562275-256*(4288+28))
              have he : min 256 (1562275-256*(4288+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4316_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4317.size=min 256 (1562275-256*(4288+29))
              have he : min 256 (1562275-256*(4288+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4317_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4318.size=min 256 (1562275-256*(4288+30))
              have he : min 256 (1562275-256*(4288+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4318_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4319.size=min 256 (1562275-256*(4288+31))
              have he : min 256 (1562275-256*(4288+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4319_size_checked
  ·
    have he : 1562275≤256*(4288+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00134Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00134_boundary (b : Nat) (hb : b<32) (hpos : 0<4288+b) (hactive : 256*(4288+b)<1562275) :
    ((if b=0 then rawPart00134Previous else rawPart00134Lookup (b-1))[255]!).singletonWord <
      ((rawPart00134Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4287[255]!).singletonWord<(rawFrame00Block4288[0]!).singletonWord
            have hs : rawFrame00Block4287.size=256 := beq_iff_eq.mp rawFrame00Block4287_size_checked
            have hh := of_decide_eq_true rawFrame00Block4288_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4288[255]!).singletonWord<(rawFrame00Block4289[0]!).singletonWord
            have hs : rawFrame00Block4288.size=256 := beq_iff_eq.mp rawFrame00Block4288_size_checked
            have hh := of_decide_eq_true rawFrame00Block4289_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4289[255]!).singletonWord<(rawFrame00Block4290[0]!).singletonWord
            have hs : rawFrame00Block4289.size=256 := beq_iff_eq.mp rawFrame00Block4289_size_checked
            have hh := of_decide_eq_true rawFrame00Block4290_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4290[255]!).singletonWord<(rawFrame00Block4291[0]!).singletonWord
            have hs : rawFrame00Block4290.size=256 := beq_iff_eq.mp rawFrame00Block4290_size_checked
            have hh := of_decide_eq_true rawFrame00Block4291_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4291[255]!).singletonWord<(rawFrame00Block4292[0]!).singletonWord
            have hs : rawFrame00Block4291.size=256 := beq_iff_eq.mp rawFrame00Block4291_size_checked
            have hh := of_decide_eq_true rawFrame00Block4292_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4292[255]!).singletonWord<(rawFrame00Block4293[0]!).singletonWord
            have hs : rawFrame00Block4292.size=256 := beq_iff_eq.mp rawFrame00Block4292_size_checked
            have hh := of_decide_eq_true rawFrame00Block4293_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4293[255]!).singletonWord<(rawFrame00Block4294[0]!).singletonWord
            have hs : rawFrame00Block4293.size=256 := beq_iff_eq.mp rawFrame00Block4293_size_checked
            have hh := of_decide_eq_true rawFrame00Block4294_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4294[255]!).singletonWord<(rawFrame00Block4295[0]!).singletonWord
            have hs : rawFrame00Block4294.size=256 := beq_iff_eq.mp rawFrame00Block4294_size_checked
            have hh := of_decide_eq_true rawFrame00Block4295_boundary_checked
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
            change (rawFrame00Block4295[255]!).singletonWord<(rawFrame00Block4296[0]!).singletonWord
            have hs : rawFrame00Block4295.size=256 := beq_iff_eq.mp rawFrame00Block4295_size_checked
            have hh := of_decide_eq_true rawFrame00Block4296_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4296[255]!).singletonWord<(rawFrame00Block4297[0]!).singletonWord
            have hs : rawFrame00Block4296.size=256 := beq_iff_eq.mp rawFrame00Block4296_size_checked
            have hh := of_decide_eq_true rawFrame00Block4297_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4297[255]!).singletonWord<(rawFrame00Block4298[0]!).singletonWord
            have hs : rawFrame00Block4297.size=256 := beq_iff_eq.mp rawFrame00Block4297_size_checked
            have hh := of_decide_eq_true rawFrame00Block4298_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4298[255]!).singletonWord<(rawFrame00Block4299[0]!).singletonWord
            have hs : rawFrame00Block4298.size=256 := beq_iff_eq.mp rawFrame00Block4298_size_checked
            have hh := of_decide_eq_true rawFrame00Block4299_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4299[255]!).singletonWord<(rawFrame00Block4300[0]!).singletonWord
            have hs : rawFrame00Block4299.size=256 := beq_iff_eq.mp rawFrame00Block4299_size_checked
            have hh := of_decide_eq_true rawFrame00Block4300_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4300[255]!).singletonWord<(rawFrame00Block4301[0]!).singletonWord
            have hs : rawFrame00Block4300.size=256 := beq_iff_eq.mp rawFrame00Block4300_size_checked
            have hh := of_decide_eq_true rawFrame00Block4301_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4301[255]!).singletonWord<(rawFrame00Block4302[0]!).singletonWord
            have hs : rawFrame00Block4301.size=256 := beq_iff_eq.mp rawFrame00Block4301_size_checked
            have hh := of_decide_eq_true rawFrame00Block4302_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4302[255]!).singletonWord<(rawFrame00Block4303[0]!).singletonWord
            have hs : rawFrame00Block4302.size=256 := beq_iff_eq.mp rawFrame00Block4302_size_checked
            have hh := of_decide_eq_true rawFrame00Block4303_boundary_checked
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
            change (rawFrame00Block4303[255]!).singletonWord<(rawFrame00Block4304[0]!).singletonWord
            have hs : rawFrame00Block4303.size=256 := beq_iff_eq.mp rawFrame00Block4303_size_checked
            have hh := of_decide_eq_true rawFrame00Block4304_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4304[255]!).singletonWord<(rawFrame00Block4305[0]!).singletonWord
            have hs : rawFrame00Block4304.size=256 := beq_iff_eq.mp rawFrame00Block4304_size_checked
            have hh := of_decide_eq_true rawFrame00Block4305_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4305[255]!).singletonWord<(rawFrame00Block4306[0]!).singletonWord
            have hs : rawFrame00Block4305.size=256 := beq_iff_eq.mp rawFrame00Block4305_size_checked
            have hh := of_decide_eq_true rawFrame00Block4306_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4306[255]!).singletonWord<(rawFrame00Block4307[0]!).singletonWord
            have hs : rawFrame00Block4306.size=256 := beq_iff_eq.mp rawFrame00Block4306_size_checked
            have hh := of_decide_eq_true rawFrame00Block4307_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4307[255]!).singletonWord<(rawFrame00Block4308[0]!).singletonWord
            have hs : rawFrame00Block4307.size=256 := beq_iff_eq.mp rawFrame00Block4307_size_checked
            have hh := of_decide_eq_true rawFrame00Block4308_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4308[255]!).singletonWord<(rawFrame00Block4309[0]!).singletonWord
            have hs : rawFrame00Block4308.size=256 := beq_iff_eq.mp rawFrame00Block4308_size_checked
            have hh := of_decide_eq_true rawFrame00Block4309_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4309[255]!).singletonWord<(rawFrame00Block4310[0]!).singletonWord
            have hs : rawFrame00Block4309.size=256 := beq_iff_eq.mp rawFrame00Block4309_size_checked
            have hh := of_decide_eq_true rawFrame00Block4310_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4310[255]!).singletonWord<(rawFrame00Block4311[0]!).singletonWord
            have hs : rawFrame00Block4310.size=256 := beq_iff_eq.mp rawFrame00Block4310_size_checked
            have hh := of_decide_eq_true rawFrame00Block4311_boundary_checked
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
            change (rawFrame00Block4311[255]!).singletonWord<(rawFrame00Block4312[0]!).singletonWord
            have hs : rawFrame00Block4311.size=256 := beq_iff_eq.mp rawFrame00Block4311_size_checked
            have hh := of_decide_eq_true rawFrame00Block4312_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4312[255]!).singletonWord<(rawFrame00Block4313[0]!).singletonWord
            have hs : rawFrame00Block4312.size=256 := beq_iff_eq.mp rawFrame00Block4312_size_checked
            have hh := of_decide_eq_true rawFrame00Block4313_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4313[255]!).singletonWord<(rawFrame00Block4314[0]!).singletonWord
            have hs : rawFrame00Block4313.size=256 := beq_iff_eq.mp rawFrame00Block4313_size_checked
            have hh := of_decide_eq_true rawFrame00Block4314_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4314[255]!).singletonWord<(rawFrame00Block4315[0]!).singletonWord
            have hs : rawFrame00Block4314.size=256 := beq_iff_eq.mp rawFrame00Block4314_size_checked
            have hh := of_decide_eq_true rawFrame00Block4315_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4315[255]!).singletonWord<(rawFrame00Block4316[0]!).singletonWord
            have hs : rawFrame00Block4315.size=256 := beq_iff_eq.mp rawFrame00Block4315_size_checked
            have hh := of_decide_eq_true rawFrame00Block4316_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4316[255]!).singletonWord<(rawFrame00Block4317[0]!).singletonWord
            have hs : rawFrame00Block4316.size=256 := beq_iff_eq.mp rawFrame00Block4316_size_checked
            have hh := of_decide_eq_true rawFrame00Block4317_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4317[255]!).singletonWord<(rawFrame00Block4318[0]!).singletonWord
            have hs : rawFrame00Block4317.size=256 := beq_iff_eq.mp rawFrame00Block4317_size_checked
            have hh := of_decide_eq_true rawFrame00Block4318_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4318[255]!).singletonWord<(rawFrame00Block4319[0]!).singletonWord
            have hs : rawFrame00Block4318.size=256 := beq_iff_eq.mp rawFrame00Block4318_size_checked
            have hh := of_decide_eq_true rawFrame00Block4319_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00134_checked
#print axioms RawPart00134_size
#print axioms RawPart00134_boundary

end TanukiP62.RawSyndromeCover.CertificateData

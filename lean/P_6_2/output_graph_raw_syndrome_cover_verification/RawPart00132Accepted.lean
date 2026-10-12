import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00132Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00132_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00132Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4224=true
              exact rawFrame00Block4224_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4225=true
              exact rawFrame00Block4225_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4226=true
              exact rawFrame00Block4226_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4227=true
              exact rawFrame00Block4227_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4228=true
              exact rawFrame00Block4228_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4229=true
              exact rawFrame00Block4229_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4230=true
              exact rawFrame00Block4230_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4231=true
              exact rawFrame00Block4231_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4232=true
              exact rawFrame00Block4232_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4233=true
              exact rawFrame00Block4233_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4234=true
              exact rawFrame00Block4234_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4235=true
              exact rawFrame00Block4235_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4236=true
              exact rawFrame00Block4236_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4237=true
              exact rawFrame00Block4237_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4238=true
              exact rawFrame00Block4238_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4239=true
              exact rawFrame00Block4239_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4240=true
              exact rawFrame00Block4240_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4241=true
              exact rawFrame00Block4241_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4242=true
              exact rawFrame00Block4242_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4243=true
              exact rawFrame00Block4243_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4244=true
              exact rawFrame00Block4244_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4245=true
              exact rawFrame00Block4245_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4246=true
              exact rawFrame00Block4246_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4247=true
              exact rawFrame00Block4247_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4248=true
              exact rawFrame00Block4248_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4249=true
              exact rawFrame00Block4249_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4250=true
              exact rawFrame00Block4250_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4251=true
              exact rawFrame00Block4251_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4252=true
              exact rawFrame00Block4252_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4253=true
              exact rawFrame00Block4253_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4254=true
              exact rawFrame00Block4254_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4255=true
              exact rawFrame00Block4255_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00132Lookup b)=true
    rw [show rawPart00132Lookup b=#[] by simp only [rawPart00132Lookup,if_neg hc]]
    rfl

theorem RawPart00132_size (b : Nat) (hb : b<32) : (rawPart00132Lookup b).size=min 256 (1562275-256*(4224+b)) := by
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
              change rawFrame00Block4224.size=min 256 (1562275-256*(4224+0))
              have he : min 256 (1562275-256*(4224+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4224_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4225.size=min 256 (1562275-256*(4224+1))
              have he : min 256 (1562275-256*(4224+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4225_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4226.size=min 256 (1562275-256*(4224+2))
              have he : min 256 (1562275-256*(4224+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4226_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4227.size=min 256 (1562275-256*(4224+3))
              have he : min 256 (1562275-256*(4224+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4227_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4228.size=min 256 (1562275-256*(4224+4))
              have he : min 256 (1562275-256*(4224+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4228_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4229.size=min 256 (1562275-256*(4224+5))
              have he : min 256 (1562275-256*(4224+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4229_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4230.size=min 256 (1562275-256*(4224+6))
              have he : min 256 (1562275-256*(4224+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4230_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4231.size=min 256 (1562275-256*(4224+7))
              have he : min 256 (1562275-256*(4224+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4231_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4232.size=min 256 (1562275-256*(4224+8))
              have he : min 256 (1562275-256*(4224+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4232_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4233.size=min 256 (1562275-256*(4224+9))
              have he : min 256 (1562275-256*(4224+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4233_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4234.size=min 256 (1562275-256*(4224+10))
              have he : min 256 (1562275-256*(4224+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4234_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4235.size=min 256 (1562275-256*(4224+11))
              have he : min 256 (1562275-256*(4224+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4235_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4236.size=min 256 (1562275-256*(4224+12))
              have he : min 256 (1562275-256*(4224+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4236_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4237.size=min 256 (1562275-256*(4224+13))
              have he : min 256 (1562275-256*(4224+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4237_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4238.size=min 256 (1562275-256*(4224+14))
              have he : min 256 (1562275-256*(4224+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4238_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4239.size=min 256 (1562275-256*(4224+15))
              have he : min 256 (1562275-256*(4224+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4239_size_checked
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
              change rawFrame00Block4240.size=min 256 (1562275-256*(4224+16))
              have he : min 256 (1562275-256*(4224+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4240_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4241.size=min 256 (1562275-256*(4224+17))
              have he : min 256 (1562275-256*(4224+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4241_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4242.size=min 256 (1562275-256*(4224+18))
              have he : min 256 (1562275-256*(4224+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4242_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4243.size=min 256 (1562275-256*(4224+19))
              have he : min 256 (1562275-256*(4224+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4243_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4244.size=min 256 (1562275-256*(4224+20))
              have he : min 256 (1562275-256*(4224+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4244_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4245.size=min 256 (1562275-256*(4224+21))
              have he : min 256 (1562275-256*(4224+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4245_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4246.size=min 256 (1562275-256*(4224+22))
              have he : min 256 (1562275-256*(4224+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4246_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4247.size=min 256 (1562275-256*(4224+23))
              have he : min 256 (1562275-256*(4224+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4247_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4248.size=min 256 (1562275-256*(4224+24))
              have he : min 256 (1562275-256*(4224+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4248_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4249.size=min 256 (1562275-256*(4224+25))
              have he : min 256 (1562275-256*(4224+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4249_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4250.size=min 256 (1562275-256*(4224+26))
              have he : min 256 (1562275-256*(4224+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4250_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4251.size=min 256 (1562275-256*(4224+27))
              have he : min 256 (1562275-256*(4224+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4251_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4252.size=min 256 (1562275-256*(4224+28))
              have he : min 256 (1562275-256*(4224+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4252_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4253.size=min 256 (1562275-256*(4224+29))
              have he : min 256 (1562275-256*(4224+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4253_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4254.size=min 256 (1562275-256*(4224+30))
              have he : min 256 (1562275-256*(4224+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4254_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4255.size=min 256 (1562275-256*(4224+31))
              have he : min 256 (1562275-256*(4224+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4255_size_checked
  ·
    have he : 1562275≤256*(4224+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00132Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00132_boundary (b : Nat) (hb : b<32) (hpos : 0<4224+b) (hactive : 256*(4224+b)<1562275) :
    ((if b=0 then rawPart00132Previous else rawPart00132Lookup (b-1))[255]!).singletonWord <
      ((rawPart00132Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4223[255]!).singletonWord<(rawFrame00Block4224[0]!).singletonWord
            have hs : rawFrame00Block4223.size=256 := beq_iff_eq.mp rawFrame00Block4223_size_checked
            have hh := of_decide_eq_true rawFrame00Block4224_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4224[255]!).singletonWord<(rawFrame00Block4225[0]!).singletonWord
            have hs : rawFrame00Block4224.size=256 := beq_iff_eq.mp rawFrame00Block4224_size_checked
            have hh := of_decide_eq_true rawFrame00Block4225_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4225[255]!).singletonWord<(rawFrame00Block4226[0]!).singletonWord
            have hs : rawFrame00Block4225.size=256 := beq_iff_eq.mp rawFrame00Block4225_size_checked
            have hh := of_decide_eq_true rawFrame00Block4226_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4226[255]!).singletonWord<(rawFrame00Block4227[0]!).singletonWord
            have hs : rawFrame00Block4226.size=256 := beq_iff_eq.mp rawFrame00Block4226_size_checked
            have hh := of_decide_eq_true rawFrame00Block4227_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4227[255]!).singletonWord<(rawFrame00Block4228[0]!).singletonWord
            have hs : rawFrame00Block4227.size=256 := beq_iff_eq.mp rawFrame00Block4227_size_checked
            have hh := of_decide_eq_true rawFrame00Block4228_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4228[255]!).singletonWord<(rawFrame00Block4229[0]!).singletonWord
            have hs : rawFrame00Block4228.size=256 := beq_iff_eq.mp rawFrame00Block4228_size_checked
            have hh := of_decide_eq_true rawFrame00Block4229_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4229[255]!).singletonWord<(rawFrame00Block4230[0]!).singletonWord
            have hs : rawFrame00Block4229.size=256 := beq_iff_eq.mp rawFrame00Block4229_size_checked
            have hh := of_decide_eq_true rawFrame00Block4230_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4230[255]!).singletonWord<(rawFrame00Block4231[0]!).singletonWord
            have hs : rawFrame00Block4230.size=256 := beq_iff_eq.mp rawFrame00Block4230_size_checked
            have hh := of_decide_eq_true rawFrame00Block4231_boundary_checked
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
            change (rawFrame00Block4231[255]!).singletonWord<(rawFrame00Block4232[0]!).singletonWord
            have hs : rawFrame00Block4231.size=256 := beq_iff_eq.mp rawFrame00Block4231_size_checked
            have hh := of_decide_eq_true rawFrame00Block4232_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4232[255]!).singletonWord<(rawFrame00Block4233[0]!).singletonWord
            have hs : rawFrame00Block4232.size=256 := beq_iff_eq.mp rawFrame00Block4232_size_checked
            have hh := of_decide_eq_true rawFrame00Block4233_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4233[255]!).singletonWord<(rawFrame00Block4234[0]!).singletonWord
            have hs : rawFrame00Block4233.size=256 := beq_iff_eq.mp rawFrame00Block4233_size_checked
            have hh := of_decide_eq_true rawFrame00Block4234_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4234[255]!).singletonWord<(rawFrame00Block4235[0]!).singletonWord
            have hs : rawFrame00Block4234.size=256 := beq_iff_eq.mp rawFrame00Block4234_size_checked
            have hh := of_decide_eq_true rawFrame00Block4235_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4235[255]!).singletonWord<(rawFrame00Block4236[0]!).singletonWord
            have hs : rawFrame00Block4235.size=256 := beq_iff_eq.mp rawFrame00Block4235_size_checked
            have hh := of_decide_eq_true rawFrame00Block4236_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4236[255]!).singletonWord<(rawFrame00Block4237[0]!).singletonWord
            have hs : rawFrame00Block4236.size=256 := beq_iff_eq.mp rawFrame00Block4236_size_checked
            have hh := of_decide_eq_true rawFrame00Block4237_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4237[255]!).singletonWord<(rawFrame00Block4238[0]!).singletonWord
            have hs : rawFrame00Block4237.size=256 := beq_iff_eq.mp rawFrame00Block4237_size_checked
            have hh := of_decide_eq_true rawFrame00Block4238_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4238[255]!).singletonWord<(rawFrame00Block4239[0]!).singletonWord
            have hs : rawFrame00Block4238.size=256 := beq_iff_eq.mp rawFrame00Block4238_size_checked
            have hh := of_decide_eq_true rawFrame00Block4239_boundary_checked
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
            change (rawFrame00Block4239[255]!).singletonWord<(rawFrame00Block4240[0]!).singletonWord
            have hs : rawFrame00Block4239.size=256 := beq_iff_eq.mp rawFrame00Block4239_size_checked
            have hh := of_decide_eq_true rawFrame00Block4240_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4240[255]!).singletonWord<(rawFrame00Block4241[0]!).singletonWord
            have hs : rawFrame00Block4240.size=256 := beq_iff_eq.mp rawFrame00Block4240_size_checked
            have hh := of_decide_eq_true rawFrame00Block4241_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4241[255]!).singletonWord<(rawFrame00Block4242[0]!).singletonWord
            have hs : rawFrame00Block4241.size=256 := beq_iff_eq.mp rawFrame00Block4241_size_checked
            have hh := of_decide_eq_true rawFrame00Block4242_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4242[255]!).singletonWord<(rawFrame00Block4243[0]!).singletonWord
            have hs : rawFrame00Block4242.size=256 := beq_iff_eq.mp rawFrame00Block4242_size_checked
            have hh := of_decide_eq_true rawFrame00Block4243_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4243[255]!).singletonWord<(rawFrame00Block4244[0]!).singletonWord
            have hs : rawFrame00Block4243.size=256 := beq_iff_eq.mp rawFrame00Block4243_size_checked
            have hh := of_decide_eq_true rawFrame00Block4244_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4244[255]!).singletonWord<(rawFrame00Block4245[0]!).singletonWord
            have hs : rawFrame00Block4244.size=256 := beq_iff_eq.mp rawFrame00Block4244_size_checked
            have hh := of_decide_eq_true rawFrame00Block4245_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4245[255]!).singletonWord<(rawFrame00Block4246[0]!).singletonWord
            have hs : rawFrame00Block4245.size=256 := beq_iff_eq.mp rawFrame00Block4245_size_checked
            have hh := of_decide_eq_true rawFrame00Block4246_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4246[255]!).singletonWord<(rawFrame00Block4247[0]!).singletonWord
            have hs : rawFrame00Block4246.size=256 := beq_iff_eq.mp rawFrame00Block4246_size_checked
            have hh := of_decide_eq_true rawFrame00Block4247_boundary_checked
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
            change (rawFrame00Block4247[255]!).singletonWord<(rawFrame00Block4248[0]!).singletonWord
            have hs : rawFrame00Block4247.size=256 := beq_iff_eq.mp rawFrame00Block4247_size_checked
            have hh := of_decide_eq_true rawFrame00Block4248_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4248[255]!).singletonWord<(rawFrame00Block4249[0]!).singletonWord
            have hs : rawFrame00Block4248.size=256 := beq_iff_eq.mp rawFrame00Block4248_size_checked
            have hh := of_decide_eq_true rawFrame00Block4249_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4249[255]!).singletonWord<(rawFrame00Block4250[0]!).singletonWord
            have hs : rawFrame00Block4249.size=256 := beq_iff_eq.mp rawFrame00Block4249_size_checked
            have hh := of_decide_eq_true rawFrame00Block4250_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4250[255]!).singletonWord<(rawFrame00Block4251[0]!).singletonWord
            have hs : rawFrame00Block4250.size=256 := beq_iff_eq.mp rawFrame00Block4250_size_checked
            have hh := of_decide_eq_true rawFrame00Block4251_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4251[255]!).singletonWord<(rawFrame00Block4252[0]!).singletonWord
            have hs : rawFrame00Block4251.size=256 := beq_iff_eq.mp rawFrame00Block4251_size_checked
            have hh := of_decide_eq_true rawFrame00Block4252_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4252[255]!).singletonWord<(rawFrame00Block4253[0]!).singletonWord
            have hs : rawFrame00Block4252.size=256 := beq_iff_eq.mp rawFrame00Block4252_size_checked
            have hh := of_decide_eq_true rawFrame00Block4253_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4253[255]!).singletonWord<(rawFrame00Block4254[0]!).singletonWord
            have hs : rawFrame00Block4253.size=256 := beq_iff_eq.mp rawFrame00Block4253_size_checked
            have hh := of_decide_eq_true rawFrame00Block4254_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4254[255]!).singletonWord<(rawFrame00Block4255[0]!).singletonWord
            have hs : rawFrame00Block4254.size=256 := beq_iff_eq.mp rawFrame00Block4254_size_checked
            have hh := of_decide_eq_true rawFrame00Block4255_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00132_checked
#print axioms RawPart00132_size
#print axioms RawPart00132_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00131Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part131Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00131_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00131Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4192=true
              exact rawFrame00Block4192_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4193=true
              exact rawFrame00Block4193_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4194=true
              exact rawFrame00Block4194_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4195=true
              exact rawFrame00Block4195_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4196=true
              exact rawFrame00Block4196_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4197=true
              exact rawFrame00Block4197_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4198=true
              exact rawFrame00Block4198_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4199=true
              exact rawFrame00Block4199_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4200=true
              exact rawFrame00Block4200_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4201=true
              exact rawFrame00Block4201_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4202=true
              exact rawFrame00Block4202_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4203=true
              exact rawFrame00Block4203_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4204=true
              exact rawFrame00Block4204_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4205=true
              exact rawFrame00Block4205_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4206=true
              exact rawFrame00Block4206_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4207=true
              exact rawFrame00Block4207_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4208=true
              exact rawFrame00Block4208_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4209=true
              exact rawFrame00Block4209_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4210=true
              exact rawFrame00Block4210_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4211=true
              exact rawFrame00Block4211_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4212=true
              exact rawFrame00Block4212_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4213=true
              exact rawFrame00Block4213_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4214=true
              exact rawFrame00Block4214_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4215=true
              exact rawFrame00Block4215_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4216=true
              exact rawFrame00Block4216_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4217=true
              exact rawFrame00Block4217_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4218=true
              exact rawFrame00Block4218_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4219=true
              exact rawFrame00Block4219_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4220=true
              exact rawFrame00Block4220_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4221=true
              exact rawFrame00Block4221_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4222=true
              exact rawFrame00Block4222_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4223=true
              exact rawFrame00Block4223_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00131Lookup b)=true
    rw [show rawPart00131Lookup b=#[] by simp only [rawPart00131Lookup,if_neg hc]]
    rfl

theorem RawPart00131_size (b : Nat) (hb : b<32) : (rawPart00131Lookup b).size=min 256 (1562275-256*(4192+b)) := by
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
              change rawFrame00Block4192.size=min 256 (1562275-256*(4192+0))
              have he : min 256 (1562275-256*(4192+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4192_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4193.size=min 256 (1562275-256*(4192+1))
              have he : min 256 (1562275-256*(4192+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4193_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4194.size=min 256 (1562275-256*(4192+2))
              have he : min 256 (1562275-256*(4192+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4194_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4195.size=min 256 (1562275-256*(4192+3))
              have he : min 256 (1562275-256*(4192+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4195_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4196.size=min 256 (1562275-256*(4192+4))
              have he : min 256 (1562275-256*(4192+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4196_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4197.size=min 256 (1562275-256*(4192+5))
              have he : min 256 (1562275-256*(4192+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4197_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4198.size=min 256 (1562275-256*(4192+6))
              have he : min 256 (1562275-256*(4192+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4198_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4199.size=min 256 (1562275-256*(4192+7))
              have he : min 256 (1562275-256*(4192+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4199_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4200.size=min 256 (1562275-256*(4192+8))
              have he : min 256 (1562275-256*(4192+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4200_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4201.size=min 256 (1562275-256*(4192+9))
              have he : min 256 (1562275-256*(4192+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4201_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4202.size=min 256 (1562275-256*(4192+10))
              have he : min 256 (1562275-256*(4192+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4202_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4203.size=min 256 (1562275-256*(4192+11))
              have he : min 256 (1562275-256*(4192+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4203_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4204.size=min 256 (1562275-256*(4192+12))
              have he : min 256 (1562275-256*(4192+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4204_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4205.size=min 256 (1562275-256*(4192+13))
              have he : min 256 (1562275-256*(4192+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4205_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4206.size=min 256 (1562275-256*(4192+14))
              have he : min 256 (1562275-256*(4192+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4206_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4207.size=min 256 (1562275-256*(4192+15))
              have he : min 256 (1562275-256*(4192+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4207_size_checked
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
              change rawFrame00Block4208.size=min 256 (1562275-256*(4192+16))
              have he : min 256 (1562275-256*(4192+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4208_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4209.size=min 256 (1562275-256*(4192+17))
              have he : min 256 (1562275-256*(4192+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4209_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4210.size=min 256 (1562275-256*(4192+18))
              have he : min 256 (1562275-256*(4192+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4210_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4211.size=min 256 (1562275-256*(4192+19))
              have he : min 256 (1562275-256*(4192+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4211_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4212.size=min 256 (1562275-256*(4192+20))
              have he : min 256 (1562275-256*(4192+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4212_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4213.size=min 256 (1562275-256*(4192+21))
              have he : min 256 (1562275-256*(4192+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4213_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4214.size=min 256 (1562275-256*(4192+22))
              have he : min 256 (1562275-256*(4192+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4214_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4215.size=min 256 (1562275-256*(4192+23))
              have he : min 256 (1562275-256*(4192+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4215_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4216.size=min 256 (1562275-256*(4192+24))
              have he : min 256 (1562275-256*(4192+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4216_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4217.size=min 256 (1562275-256*(4192+25))
              have he : min 256 (1562275-256*(4192+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4217_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4218.size=min 256 (1562275-256*(4192+26))
              have he : min 256 (1562275-256*(4192+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4218_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4219.size=min 256 (1562275-256*(4192+27))
              have he : min 256 (1562275-256*(4192+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4219_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4220.size=min 256 (1562275-256*(4192+28))
              have he : min 256 (1562275-256*(4192+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4220_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4221.size=min 256 (1562275-256*(4192+29))
              have he : min 256 (1562275-256*(4192+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4221_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4222.size=min 256 (1562275-256*(4192+30))
              have he : min 256 (1562275-256*(4192+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4222_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4223.size=min 256 (1562275-256*(4192+31))
              have he : min 256 (1562275-256*(4192+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4223_size_checked
  ·
    have he : 1562275≤256*(4192+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00131Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00131_boundary (b : Nat) (hb : b<32) (hpos : 0<4192+b) (hactive : 256*(4192+b)<1562275) :
    ((if b=0 then rawPart00131Previous else rawPart00131Lookup (b-1))[255]!).singletonWord <
      ((rawPart00131Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4191[255]!).singletonWord<(rawFrame00Block4192[0]!).singletonWord
            have hs : rawFrame00Block4191.size=256 := beq_iff_eq.mp rawFrame00Block4191_size_checked
            have hh := of_decide_eq_true rawFrame00Block4192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4192[255]!).singletonWord<(rawFrame00Block4193[0]!).singletonWord
            have hs : rawFrame00Block4192.size=256 := beq_iff_eq.mp rawFrame00Block4192_size_checked
            have hh := of_decide_eq_true rawFrame00Block4193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4193[255]!).singletonWord<(rawFrame00Block4194[0]!).singletonWord
            have hs : rawFrame00Block4193.size=256 := beq_iff_eq.mp rawFrame00Block4193_size_checked
            have hh := of_decide_eq_true rawFrame00Block4194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4194[255]!).singletonWord<(rawFrame00Block4195[0]!).singletonWord
            have hs : rawFrame00Block4194.size=256 := beq_iff_eq.mp rawFrame00Block4194_size_checked
            have hh := of_decide_eq_true rawFrame00Block4195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4195[255]!).singletonWord<(rawFrame00Block4196[0]!).singletonWord
            have hs : rawFrame00Block4195.size=256 := beq_iff_eq.mp rawFrame00Block4195_size_checked
            have hh := of_decide_eq_true rawFrame00Block4196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4196[255]!).singletonWord<(rawFrame00Block4197[0]!).singletonWord
            have hs : rawFrame00Block4196.size=256 := beq_iff_eq.mp rawFrame00Block4196_size_checked
            have hh := of_decide_eq_true rawFrame00Block4197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4197[255]!).singletonWord<(rawFrame00Block4198[0]!).singletonWord
            have hs : rawFrame00Block4197.size=256 := beq_iff_eq.mp rawFrame00Block4197_size_checked
            have hh := of_decide_eq_true rawFrame00Block4198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4198[255]!).singletonWord<(rawFrame00Block4199[0]!).singletonWord
            have hs : rawFrame00Block4198.size=256 := beq_iff_eq.mp rawFrame00Block4198_size_checked
            have hh := of_decide_eq_true rawFrame00Block4199_boundary_checked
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
            change (rawFrame00Block4199[255]!).singletonWord<(rawFrame00Block4200[0]!).singletonWord
            have hs : rawFrame00Block4199.size=256 := beq_iff_eq.mp rawFrame00Block4199_size_checked
            have hh := of_decide_eq_true rawFrame00Block4200_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4200[255]!).singletonWord<(rawFrame00Block4201[0]!).singletonWord
            have hs : rawFrame00Block4200.size=256 := beq_iff_eq.mp rawFrame00Block4200_size_checked
            have hh := of_decide_eq_true rawFrame00Block4201_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4201[255]!).singletonWord<(rawFrame00Block4202[0]!).singletonWord
            have hs : rawFrame00Block4201.size=256 := beq_iff_eq.mp rawFrame00Block4201_size_checked
            have hh := of_decide_eq_true rawFrame00Block4202_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4202[255]!).singletonWord<(rawFrame00Block4203[0]!).singletonWord
            have hs : rawFrame00Block4202.size=256 := beq_iff_eq.mp rawFrame00Block4202_size_checked
            have hh := of_decide_eq_true rawFrame00Block4203_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4203[255]!).singletonWord<(rawFrame00Block4204[0]!).singletonWord
            have hs : rawFrame00Block4203.size=256 := beq_iff_eq.mp rawFrame00Block4203_size_checked
            have hh := of_decide_eq_true rawFrame00Block4204_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4204[255]!).singletonWord<(rawFrame00Block4205[0]!).singletonWord
            have hs : rawFrame00Block4204.size=256 := beq_iff_eq.mp rawFrame00Block4204_size_checked
            have hh := of_decide_eq_true rawFrame00Block4205_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4205[255]!).singletonWord<(rawFrame00Block4206[0]!).singletonWord
            have hs : rawFrame00Block4205.size=256 := beq_iff_eq.mp rawFrame00Block4205_size_checked
            have hh := of_decide_eq_true rawFrame00Block4206_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4206[255]!).singletonWord<(rawFrame00Block4207[0]!).singletonWord
            have hs : rawFrame00Block4206.size=256 := beq_iff_eq.mp rawFrame00Block4206_size_checked
            have hh := of_decide_eq_true rawFrame00Block4207_boundary_checked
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
            change (rawFrame00Block4207[255]!).singletonWord<(rawFrame00Block4208[0]!).singletonWord
            have hs : rawFrame00Block4207.size=256 := beq_iff_eq.mp rawFrame00Block4207_size_checked
            have hh := of_decide_eq_true rawFrame00Block4208_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4208[255]!).singletonWord<(rawFrame00Block4209[0]!).singletonWord
            have hs : rawFrame00Block4208.size=256 := beq_iff_eq.mp rawFrame00Block4208_size_checked
            have hh := of_decide_eq_true rawFrame00Block4209_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4209[255]!).singletonWord<(rawFrame00Block4210[0]!).singletonWord
            have hs : rawFrame00Block4209.size=256 := beq_iff_eq.mp rawFrame00Block4209_size_checked
            have hh := of_decide_eq_true rawFrame00Block4210_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4210[255]!).singletonWord<(rawFrame00Block4211[0]!).singletonWord
            have hs : rawFrame00Block4210.size=256 := beq_iff_eq.mp rawFrame00Block4210_size_checked
            have hh := of_decide_eq_true rawFrame00Block4211_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4211[255]!).singletonWord<(rawFrame00Block4212[0]!).singletonWord
            have hs : rawFrame00Block4211.size=256 := beq_iff_eq.mp rawFrame00Block4211_size_checked
            have hh := of_decide_eq_true rawFrame00Block4212_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4212[255]!).singletonWord<(rawFrame00Block4213[0]!).singletonWord
            have hs : rawFrame00Block4212.size=256 := beq_iff_eq.mp rawFrame00Block4212_size_checked
            have hh := of_decide_eq_true rawFrame00Block4213_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4213[255]!).singletonWord<(rawFrame00Block4214[0]!).singletonWord
            have hs : rawFrame00Block4213.size=256 := beq_iff_eq.mp rawFrame00Block4213_size_checked
            have hh := of_decide_eq_true rawFrame00Block4214_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4214[255]!).singletonWord<(rawFrame00Block4215[0]!).singletonWord
            have hs : rawFrame00Block4214.size=256 := beq_iff_eq.mp rawFrame00Block4214_size_checked
            have hh := of_decide_eq_true rawFrame00Block4215_boundary_checked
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
            change (rawFrame00Block4215[255]!).singletonWord<(rawFrame00Block4216[0]!).singletonWord
            have hs : rawFrame00Block4215.size=256 := beq_iff_eq.mp rawFrame00Block4215_size_checked
            have hh := of_decide_eq_true rawFrame00Block4216_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4216[255]!).singletonWord<(rawFrame00Block4217[0]!).singletonWord
            have hs : rawFrame00Block4216.size=256 := beq_iff_eq.mp rawFrame00Block4216_size_checked
            have hh := of_decide_eq_true rawFrame00Block4217_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4217[255]!).singletonWord<(rawFrame00Block4218[0]!).singletonWord
            have hs : rawFrame00Block4217.size=256 := beq_iff_eq.mp rawFrame00Block4217_size_checked
            have hh := of_decide_eq_true rawFrame00Block4218_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4218[255]!).singletonWord<(rawFrame00Block4219[0]!).singletonWord
            have hs : rawFrame00Block4218.size=256 := beq_iff_eq.mp rawFrame00Block4218_size_checked
            have hh := of_decide_eq_true rawFrame00Block4219_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4219[255]!).singletonWord<(rawFrame00Block4220[0]!).singletonWord
            have hs : rawFrame00Block4219.size=256 := beq_iff_eq.mp rawFrame00Block4219_size_checked
            have hh := of_decide_eq_true rawFrame00Block4220_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4220[255]!).singletonWord<(rawFrame00Block4221[0]!).singletonWord
            have hs : rawFrame00Block4220.size=256 := beq_iff_eq.mp rawFrame00Block4220_size_checked
            have hh := of_decide_eq_true rawFrame00Block4221_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4221[255]!).singletonWord<(rawFrame00Block4222[0]!).singletonWord
            have hs : rawFrame00Block4221.size=256 := beq_iff_eq.mp rawFrame00Block4221_size_checked
            have hh := of_decide_eq_true rawFrame00Block4222_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4222[255]!).singletonWord<(rawFrame00Block4223[0]!).singletonWord
            have hs : rawFrame00Block4222.size=256 := beq_iff_eq.mp rawFrame00Block4222_size_checked
            have hh := of_decide_eq_true rawFrame00Block4223_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00131_checked
#print axioms RawPart00131_size
#print axioms RawPart00131_boundary

end TanukiP62.RawSyndromeCover.CertificateData

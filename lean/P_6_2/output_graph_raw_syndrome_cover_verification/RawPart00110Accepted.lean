import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00110Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part110Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part109Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00110_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00110Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3520=true
              exact rawFrame00Block3520_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3521=true
              exact rawFrame00Block3521_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3522=true
              exact rawFrame00Block3522_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3523=true
              exact rawFrame00Block3523_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3524=true
              exact rawFrame00Block3524_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3525=true
              exact rawFrame00Block3525_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3526=true
              exact rawFrame00Block3526_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3527=true
              exact rawFrame00Block3527_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3528=true
              exact rawFrame00Block3528_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3529=true
              exact rawFrame00Block3529_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3530=true
              exact rawFrame00Block3530_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3531=true
              exact rawFrame00Block3531_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3532=true
              exact rawFrame00Block3532_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3533=true
              exact rawFrame00Block3533_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3534=true
              exact rawFrame00Block3534_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3535=true
              exact rawFrame00Block3535_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3536=true
              exact rawFrame00Block3536_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3537=true
              exact rawFrame00Block3537_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3538=true
              exact rawFrame00Block3538_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3539=true
              exact rawFrame00Block3539_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3540=true
              exact rawFrame00Block3540_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3541=true
              exact rawFrame00Block3541_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3542=true
              exact rawFrame00Block3542_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3543=true
              exact rawFrame00Block3543_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3544=true
              exact rawFrame00Block3544_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3545=true
              exact rawFrame00Block3545_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3546=true
              exact rawFrame00Block3546_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3547=true
              exact rawFrame00Block3547_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3548=true
              exact rawFrame00Block3548_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3549=true
              exact rawFrame00Block3549_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3550=true
              exact rawFrame00Block3550_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3551=true
              exact rawFrame00Block3551_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00110Lookup b)=true
    rw [show rawPart00110Lookup b=#[] by simp only [rawPart00110Lookup,if_neg hc]]
    rfl

theorem RawPart00110_size (b : Nat) (hb : b<32) : (rawPart00110Lookup b).size=min 256 (1562275-256*(3520+b)) := by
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
              change rawFrame00Block3520.size=min 256 (1562275-256*(3520+0))
              have he : min 256 (1562275-256*(3520+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3520_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3521.size=min 256 (1562275-256*(3520+1))
              have he : min 256 (1562275-256*(3520+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3521_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3522.size=min 256 (1562275-256*(3520+2))
              have he : min 256 (1562275-256*(3520+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3522_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3523.size=min 256 (1562275-256*(3520+3))
              have he : min 256 (1562275-256*(3520+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3523_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3524.size=min 256 (1562275-256*(3520+4))
              have he : min 256 (1562275-256*(3520+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3524_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3525.size=min 256 (1562275-256*(3520+5))
              have he : min 256 (1562275-256*(3520+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3525_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3526.size=min 256 (1562275-256*(3520+6))
              have he : min 256 (1562275-256*(3520+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3526_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3527.size=min 256 (1562275-256*(3520+7))
              have he : min 256 (1562275-256*(3520+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3527_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3528.size=min 256 (1562275-256*(3520+8))
              have he : min 256 (1562275-256*(3520+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3528_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3529.size=min 256 (1562275-256*(3520+9))
              have he : min 256 (1562275-256*(3520+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3529_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3530.size=min 256 (1562275-256*(3520+10))
              have he : min 256 (1562275-256*(3520+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3530_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3531.size=min 256 (1562275-256*(3520+11))
              have he : min 256 (1562275-256*(3520+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3531_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3532.size=min 256 (1562275-256*(3520+12))
              have he : min 256 (1562275-256*(3520+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3532_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3533.size=min 256 (1562275-256*(3520+13))
              have he : min 256 (1562275-256*(3520+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3533_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3534.size=min 256 (1562275-256*(3520+14))
              have he : min 256 (1562275-256*(3520+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3534_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3535.size=min 256 (1562275-256*(3520+15))
              have he : min 256 (1562275-256*(3520+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3535_size_checked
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
              change rawFrame00Block3536.size=min 256 (1562275-256*(3520+16))
              have he : min 256 (1562275-256*(3520+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3536_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3537.size=min 256 (1562275-256*(3520+17))
              have he : min 256 (1562275-256*(3520+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3537_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3538.size=min 256 (1562275-256*(3520+18))
              have he : min 256 (1562275-256*(3520+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3538_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3539.size=min 256 (1562275-256*(3520+19))
              have he : min 256 (1562275-256*(3520+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3539_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3540.size=min 256 (1562275-256*(3520+20))
              have he : min 256 (1562275-256*(3520+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3540_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3541.size=min 256 (1562275-256*(3520+21))
              have he : min 256 (1562275-256*(3520+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3541_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3542.size=min 256 (1562275-256*(3520+22))
              have he : min 256 (1562275-256*(3520+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3542_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3543.size=min 256 (1562275-256*(3520+23))
              have he : min 256 (1562275-256*(3520+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3543_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3544.size=min 256 (1562275-256*(3520+24))
              have he : min 256 (1562275-256*(3520+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3544_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3545.size=min 256 (1562275-256*(3520+25))
              have he : min 256 (1562275-256*(3520+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3545_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3546.size=min 256 (1562275-256*(3520+26))
              have he : min 256 (1562275-256*(3520+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3546_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3547.size=min 256 (1562275-256*(3520+27))
              have he : min 256 (1562275-256*(3520+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3547_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3548.size=min 256 (1562275-256*(3520+28))
              have he : min 256 (1562275-256*(3520+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3548_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3549.size=min 256 (1562275-256*(3520+29))
              have he : min 256 (1562275-256*(3520+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3549_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3550.size=min 256 (1562275-256*(3520+30))
              have he : min 256 (1562275-256*(3520+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3550_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3551.size=min 256 (1562275-256*(3520+31))
              have he : min 256 (1562275-256*(3520+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3551_size_checked
  ·
    have he : 1562275≤256*(3520+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00110Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00110_boundary (b : Nat) (hb : b<32) (hpos : 0<3520+b) (hactive : 256*(3520+b)<1562275) :
    ((if b=0 then rawPart00110Previous else rawPart00110Lookup (b-1))[255]!).singletonWord <
      ((rawPart00110Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3519[255]!).singletonWord<(rawFrame00Block3520[0]!).singletonWord
            have hs : rawFrame00Block3519.size=256 := beq_iff_eq.mp rawFrame00Block3519_size_checked
            have hh := of_decide_eq_true rawFrame00Block3520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3520[255]!).singletonWord<(rawFrame00Block3521[0]!).singletonWord
            have hs : rawFrame00Block3520.size=256 := beq_iff_eq.mp rawFrame00Block3520_size_checked
            have hh := of_decide_eq_true rawFrame00Block3521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3521[255]!).singletonWord<(rawFrame00Block3522[0]!).singletonWord
            have hs : rawFrame00Block3521.size=256 := beq_iff_eq.mp rawFrame00Block3521_size_checked
            have hh := of_decide_eq_true rawFrame00Block3522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3522[255]!).singletonWord<(rawFrame00Block3523[0]!).singletonWord
            have hs : rawFrame00Block3522.size=256 := beq_iff_eq.mp rawFrame00Block3522_size_checked
            have hh := of_decide_eq_true rawFrame00Block3523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3523[255]!).singletonWord<(rawFrame00Block3524[0]!).singletonWord
            have hs : rawFrame00Block3523.size=256 := beq_iff_eq.mp rawFrame00Block3523_size_checked
            have hh := of_decide_eq_true rawFrame00Block3524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3524[255]!).singletonWord<(rawFrame00Block3525[0]!).singletonWord
            have hs : rawFrame00Block3524.size=256 := beq_iff_eq.mp rawFrame00Block3524_size_checked
            have hh := of_decide_eq_true rawFrame00Block3525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3525[255]!).singletonWord<(rawFrame00Block3526[0]!).singletonWord
            have hs : rawFrame00Block3525.size=256 := beq_iff_eq.mp rawFrame00Block3525_size_checked
            have hh := of_decide_eq_true rawFrame00Block3526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3526[255]!).singletonWord<(rawFrame00Block3527[0]!).singletonWord
            have hs : rawFrame00Block3526.size=256 := beq_iff_eq.mp rawFrame00Block3526_size_checked
            have hh := of_decide_eq_true rawFrame00Block3527_boundary_checked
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
            change (rawFrame00Block3527[255]!).singletonWord<(rawFrame00Block3528[0]!).singletonWord
            have hs : rawFrame00Block3527.size=256 := beq_iff_eq.mp rawFrame00Block3527_size_checked
            have hh := of_decide_eq_true rawFrame00Block3528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3528[255]!).singletonWord<(rawFrame00Block3529[0]!).singletonWord
            have hs : rawFrame00Block3528.size=256 := beq_iff_eq.mp rawFrame00Block3528_size_checked
            have hh := of_decide_eq_true rawFrame00Block3529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3529[255]!).singletonWord<(rawFrame00Block3530[0]!).singletonWord
            have hs : rawFrame00Block3529.size=256 := beq_iff_eq.mp rawFrame00Block3529_size_checked
            have hh := of_decide_eq_true rawFrame00Block3530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3530[255]!).singletonWord<(rawFrame00Block3531[0]!).singletonWord
            have hs : rawFrame00Block3530.size=256 := beq_iff_eq.mp rawFrame00Block3530_size_checked
            have hh := of_decide_eq_true rawFrame00Block3531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3531[255]!).singletonWord<(rawFrame00Block3532[0]!).singletonWord
            have hs : rawFrame00Block3531.size=256 := beq_iff_eq.mp rawFrame00Block3531_size_checked
            have hh := of_decide_eq_true rawFrame00Block3532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3532[255]!).singletonWord<(rawFrame00Block3533[0]!).singletonWord
            have hs : rawFrame00Block3532.size=256 := beq_iff_eq.mp rawFrame00Block3532_size_checked
            have hh := of_decide_eq_true rawFrame00Block3533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3533[255]!).singletonWord<(rawFrame00Block3534[0]!).singletonWord
            have hs : rawFrame00Block3533.size=256 := beq_iff_eq.mp rawFrame00Block3533_size_checked
            have hh := of_decide_eq_true rawFrame00Block3534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3534[255]!).singletonWord<(rawFrame00Block3535[0]!).singletonWord
            have hs : rawFrame00Block3534.size=256 := beq_iff_eq.mp rawFrame00Block3534_size_checked
            have hh := of_decide_eq_true rawFrame00Block3535_boundary_checked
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
            change (rawFrame00Block3535[255]!).singletonWord<(rawFrame00Block3536[0]!).singletonWord
            have hs : rawFrame00Block3535.size=256 := beq_iff_eq.mp rawFrame00Block3535_size_checked
            have hh := of_decide_eq_true rawFrame00Block3536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3536[255]!).singletonWord<(rawFrame00Block3537[0]!).singletonWord
            have hs : rawFrame00Block3536.size=256 := beq_iff_eq.mp rawFrame00Block3536_size_checked
            have hh := of_decide_eq_true rawFrame00Block3537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3537[255]!).singletonWord<(rawFrame00Block3538[0]!).singletonWord
            have hs : rawFrame00Block3537.size=256 := beq_iff_eq.mp rawFrame00Block3537_size_checked
            have hh := of_decide_eq_true rawFrame00Block3538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3538[255]!).singletonWord<(rawFrame00Block3539[0]!).singletonWord
            have hs : rawFrame00Block3538.size=256 := beq_iff_eq.mp rawFrame00Block3538_size_checked
            have hh := of_decide_eq_true rawFrame00Block3539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3539[255]!).singletonWord<(rawFrame00Block3540[0]!).singletonWord
            have hs : rawFrame00Block3539.size=256 := beq_iff_eq.mp rawFrame00Block3539_size_checked
            have hh := of_decide_eq_true rawFrame00Block3540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3540[255]!).singletonWord<(rawFrame00Block3541[0]!).singletonWord
            have hs : rawFrame00Block3540.size=256 := beq_iff_eq.mp rawFrame00Block3540_size_checked
            have hh := of_decide_eq_true rawFrame00Block3541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3541[255]!).singletonWord<(rawFrame00Block3542[0]!).singletonWord
            have hs : rawFrame00Block3541.size=256 := beq_iff_eq.mp rawFrame00Block3541_size_checked
            have hh := of_decide_eq_true rawFrame00Block3542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3542[255]!).singletonWord<(rawFrame00Block3543[0]!).singletonWord
            have hs : rawFrame00Block3542.size=256 := beq_iff_eq.mp rawFrame00Block3542_size_checked
            have hh := of_decide_eq_true rawFrame00Block3543_boundary_checked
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
            change (rawFrame00Block3543[255]!).singletonWord<(rawFrame00Block3544[0]!).singletonWord
            have hs : rawFrame00Block3543.size=256 := beq_iff_eq.mp rawFrame00Block3543_size_checked
            have hh := of_decide_eq_true rawFrame00Block3544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3544[255]!).singletonWord<(rawFrame00Block3545[0]!).singletonWord
            have hs : rawFrame00Block3544.size=256 := beq_iff_eq.mp rawFrame00Block3544_size_checked
            have hh := of_decide_eq_true rawFrame00Block3545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3545[255]!).singletonWord<(rawFrame00Block3546[0]!).singletonWord
            have hs : rawFrame00Block3545.size=256 := beq_iff_eq.mp rawFrame00Block3545_size_checked
            have hh := of_decide_eq_true rawFrame00Block3546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3546[255]!).singletonWord<(rawFrame00Block3547[0]!).singletonWord
            have hs : rawFrame00Block3546.size=256 := beq_iff_eq.mp rawFrame00Block3546_size_checked
            have hh := of_decide_eq_true rawFrame00Block3547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3547[255]!).singletonWord<(rawFrame00Block3548[0]!).singletonWord
            have hs : rawFrame00Block3547.size=256 := beq_iff_eq.mp rawFrame00Block3547_size_checked
            have hh := of_decide_eq_true rawFrame00Block3548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3548[255]!).singletonWord<(rawFrame00Block3549[0]!).singletonWord
            have hs : rawFrame00Block3548.size=256 := beq_iff_eq.mp rawFrame00Block3548_size_checked
            have hh := of_decide_eq_true rawFrame00Block3549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3549[255]!).singletonWord<(rawFrame00Block3550[0]!).singletonWord
            have hs : rawFrame00Block3549.size=256 := beq_iff_eq.mp rawFrame00Block3549_size_checked
            have hh := of_decide_eq_true rawFrame00Block3550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3550[255]!).singletonWord<(rawFrame00Block3551[0]!).singletonWord
            have hs : rawFrame00Block3550.size=256 := beq_iff_eq.mp rawFrame00Block3550_size_checked
            have hh := of_decide_eq_true rawFrame00Block3551_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00110_checked
#print axioms RawPart00110_size
#print axioms RawPart00110_boundary

end TanukiP62.RawSyndromeCover.CertificateData

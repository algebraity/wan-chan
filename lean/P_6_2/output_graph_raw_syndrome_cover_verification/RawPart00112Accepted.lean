import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00112Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part112Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part111Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00112_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00112Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3584=true
              exact rawFrame00Block3584_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3585=true
              exact rawFrame00Block3585_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3586=true
              exact rawFrame00Block3586_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3587=true
              exact rawFrame00Block3587_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3588=true
              exact rawFrame00Block3588_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3589=true
              exact rawFrame00Block3589_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3590=true
              exact rawFrame00Block3590_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3591=true
              exact rawFrame00Block3591_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3592=true
              exact rawFrame00Block3592_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3593=true
              exact rawFrame00Block3593_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3594=true
              exact rawFrame00Block3594_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3595=true
              exact rawFrame00Block3595_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3596=true
              exact rawFrame00Block3596_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3597=true
              exact rawFrame00Block3597_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3598=true
              exact rawFrame00Block3598_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3599=true
              exact rawFrame00Block3599_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3600=true
              exact rawFrame00Block3600_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3601=true
              exact rawFrame00Block3601_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3602=true
              exact rawFrame00Block3602_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3603=true
              exact rawFrame00Block3603_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3604=true
              exact rawFrame00Block3604_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3605=true
              exact rawFrame00Block3605_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3606=true
              exact rawFrame00Block3606_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3607=true
              exact rawFrame00Block3607_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3608=true
              exact rawFrame00Block3608_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3609=true
              exact rawFrame00Block3609_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3610=true
              exact rawFrame00Block3610_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3611=true
              exact rawFrame00Block3611_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3612=true
              exact rawFrame00Block3612_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3613=true
              exact rawFrame00Block3613_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3614=true
              exact rawFrame00Block3614_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3615=true
              exact rawFrame00Block3615_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00112Lookup b)=true
    rw [show rawPart00112Lookup b=#[] by simp only [rawPart00112Lookup,if_neg hc]]
    rfl

theorem RawPart00112_size (b : Nat) (hb : b<32) : (rawPart00112Lookup b).size=min 256 (1562275-256*(3584+b)) := by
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
              change rawFrame00Block3584.size=min 256 (1562275-256*(3584+0))
              have he : min 256 (1562275-256*(3584+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3584_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3585.size=min 256 (1562275-256*(3584+1))
              have he : min 256 (1562275-256*(3584+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3585_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3586.size=min 256 (1562275-256*(3584+2))
              have he : min 256 (1562275-256*(3584+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3586_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3587.size=min 256 (1562275-256*(3584+3))
              have he : min 256 (1562275-256*(3584+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3587_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3588.size=min 256 (1562275-256*(3584+4))
              have he : min 256 (1562275-256*(3584+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3588_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3589.size=min 256 (1562275-256*(3584+5))
              have he : min 256 (1562275-256*(3584+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3589_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3590.size=min 256 (1562275-256*(3584+6))
              have he : min 256 (1562275-256*(3584+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3590_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3591.size=min 256 (1562275-256*(3584+7))
              have he : min 256 (1562275-256*(3584+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3591_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3592.size=min 256 (1562275-256*(3584+8))
              have he : min 256 (1562275-256*(3584+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3592_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3593.size=min 256 (1562275-256*(3584+9))
              have he : min 256 (1562275-256*(3584+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3593_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3594.size=min 256 (1562275-256*(3584+10))
              have he : min 256 (1562275-256*(3584+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3594_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3595.size=min 256 (1562275-256*(3584+11))
              have he : min 256 (1562275-256*(3584+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3595_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3596.size=min 256 (1562275-256*(3584+12))
              have he : min 256 (1562275-256*(3584+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3596_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3597.size=min 256 (1562275-256*(3584+13))
              have he : min 256 (1562275-256*(3584+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3597_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3598.size=min 256 (1562275-256*(3584+14))
              have he : min 256 (1562275-256*(3584+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3598_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3599.size=min 256 (1562275-256*(3584+15))
              have he : min 256 (1562275-256*(3584+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3599_size_checked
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
              change rawFrame00Block3600.size=min 256 (1562275-256*(3584+16))
              have he : min 256 (1562275-256*(3584+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3600_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3601.size=min 256 (1562275-256*(3584+17))
              have he : min 256 (1562275-256*(3584+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3601_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3602.size=min 256 (1562275-256*(3584+18))
              have he : min 256 (1562275-256*(3584+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3602_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3603.size=min 256 (1562275-256*(3584+19))
              have he : min 256 (1562275-256*(3584+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3603_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3604.size=min 256 (1562275-256*(3584+20))
              have he : min 256 (1562275-256*(3584+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3604_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3605.size=min 256 (1562275-256*(3584+21))
              have he : min 256 (1562275-256*(3584+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3605_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3606.size=min 256 (1562275-256*(3584+22))
              have he : min 256 (1562275-256*(3584+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3606_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3607.size=min 256 (1562275-256*(3584+23))
              have he : min 256 (1562275-256*(3584+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3607_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3608.size=min 256 (1562275-256*(3584+24))
              have he : min 256 (1562275-256*(3584+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3608_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3609.size=min 256 (1562275-256*(3584+25))
              have he : min 256 (1562275-256*(3584+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3609_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3610.size=min 256 (1562275-256*(3584+26))
              have he : min 256 (1562275-256*(3584+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3610_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3611.size=min 256 (1562275-256*(3584+27))
              have he : min 256 (1562275-256*(3584+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3611_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3612.size=min 256 (1562275-256*(3584+28))
              have he : min 256 (1562275-256*(3584+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3612_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3613.size=min 256 (1562275-256*(3584+29))
              have he : min 256 (1562275-256*(3584+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3613_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3614.size=min 256 (1562275-256*(3584+30))
              have he : min 256 (1562275-256*(3584+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3614_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3615.size=min 256 (1562275-256*(3584+31))
              have he : min 256 (1562275-256*(3584+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3615_size_checked
  ·
    have he : 1562275≤256*(3584+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00112Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00112_boundary (b : Nat) (hb : b<32) (hpos : 0<3584+b) (hactive : 256*(3584+b)<1562275) :
    ((if b=0 then rawPart00112Previous else rawPart00112Lookup (b-1))[255]!).singletonWord <
      ((rawPart00112Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3583[255]!).singletonWord<(rawFrame00Block3584[0]!).singletonWord
            have hs : rawFrame00Block3583.size=256 := beq_iff_eq.mp rawFrame00Block3583_size_checked
            have hh := of_decide_eq_true rawFrame00Block3584_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3584[255]!).singletonWord<(rawFrame00Block3585[0]!).singletonWord
            have hs : rawFrame00Block3584.size=256 := beq_iff_eq.mp rawFrame00Block3584_size_checked
            have hh := of_decide_eq_true rawFrame00Block3585_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3585[255]!).singletonWord<(rawFrame00Block3586[0]!).singletonWord
            have hs : rawFrame00Block3585.size=256 := beq_iff_eq.mp rawFrame00Block3585_size_checked
            have hh := of_decide_eq_true rawFrame00Block3586_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3586[255]!).singletonWord<(rawFrame00Block3587[0]!).singletonWord
            have hs : rawFrame00Block3586.size=256 := beq_iff_eq.mp rawFrame00Block3586_size_checked
            have hh := of_decide_eq_true rawFrame00Block3587_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3587[255]!).singletonWord<(rawFrame00Block3588[0]!).singletonWord
            have hs : rawFrame00Block3587.size=256 := beq_iff_eq.mp rawFrame00Block3587_size_checked
            have hh := of_decide_eq_true rawFrame00Block3588_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3588[255]!).singletonWord<(rawFrame00Block3589[0]!).singletonWord
            have hs : rawFrame00Block3588.size=256 := beq_iff_eq.mp rawFrame00Block3588_size_checked
            have hh := of_decide_eq_true rawFrame00Block3589_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3589[255]!).singletonWord<(rawFrame00Block3590[0]!).singletonWord
            have hs : rawFrame00Block3589.size=256 := beq_iff_eq.mp rawFrame00Block3589_size_checked
            have hh := of_decide_eq_true rawFrame00Block3590_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3590[255]!).singletonWord<(rawFrame00Block3591[0]!).singletonWord
            have hs : rawFrame00Block3590.size=256 := beq_iff_eq.mp rawFrame00Block3590_size_checked
            have hh := of_decide_eq_true rawFrame00Block3591_boundary_checked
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
            change (rawFrame00Block3591[255]!).singletonWord<(rawFrame00Block3592[0]!).singletonWord
            have hs : rawFrame00Block3591.size=256 := beq_iff_eq.mp rawFrame00Block3591_size_checked
            have hh := of_decide_eq_true rawFrame00Block3592_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3592[255]!).singletonWord<(rawFrame00Block3593[0]!).singletonWord
            have hs : rawFrame00Block3592.size=256 := beq_iff_eq.mp rawFrame00Block3592_size_checked
            have hh := of_decide_eq_true rawFrame00Block3593_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3593[255]!).singletonWord<(rawFrame00Block3594[0]!).singletonWord
            have hs : rawFrame00Block3593.size=256 := beq_iff_eq.mp rawFrame00Block3593_size_checked
            have hh := of_decide_eq_true rawFrame00Block3594_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3594[255]!).singletonWord<(rawFrame00Block3595[0]!).singletonWord
            have hs : rawFrame00Block3594.size=256 := beq_iff_eq.mp rawFrame00Block3594_size_checked
            have hh := of_decide_eq_true rawFrame00Block3595_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3595[255]!).singletonWord<(rawFrame00Block3596[0]!).singletonWord
            have hs : rawFrame00Block3595.size=256 := beq_iff_eq.mp rawFrame00Block3595_size_checked
            have hh := of_decide_eq_true rawFrame00Block3596_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3596[255]!).singletonWord<(rawFrame00Block3597[0]!).singletonWord
            have hs : rawFrame00Block3596.size=256 := beq_iff_eq.mp rawFrame00Block3596_size_checked
            have hh := of_decide_eq_true rawFrame00Block3597_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3597[255]!).singletonWord<(rawFrame00Block3598[0]!).singletonWord
            have hs : rawFrame00Block3597.size=256 := beq_iff_eq.mp rawFrame00Block3597_size_checked
            have hh := of_decide_eq_true rawFrame00Block3598_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3598[255]!).singletonWord<(rawFrame00Block3599[0]!).singletonWord
            have hs : rawFrame00Block3598.size=256 := beq_iff_eq.mp rawFrame00Block3598_size_checked
            have hh := of_decide_eq_true rawFrame00Block3599_boundary_checked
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
            change (rawFrame00Block3599[255]!).singletonWord<(rawFrame00Block3600[0]!).singletonWord
            have hs : rawFrame00Block3599.size=256 := beq_iff_eq.mp rawFrame00Block3599_size_checked
            have hh := of_decide_eq_true rawFrame00Block3600_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3600[255]!).singletonWord<(rawFrame00Block3601[0]!).singletonWord
            have hs : rawFrame00Block3600.size=256 := beq_iff_eq.mp rawFrame00Block3600_size_checked
            have hh := of_decide_eq_true rawFrame00Block3601_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3601[255]!).singletonWord<(rawFrame00Block3602[0]!).singletonWord
            have hs : rawFrame00Block3601.size=256 := beq_iff_eq.mp rawFrame00Block3601_size_checked
            have hh := of_decide_eq_true rawFrame00Block3602_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3602[255]!).singletonWord<(rawFrame00Block3603[0]!).singletonWord
            have hs : rawFrame00Block3602.size=256 := beq_iff_eq.mp rawFrame00Block3602_size_checked
            have hh := of_decide_eq_true rawFrame00Block3603_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3603[255]!).singletonWord<(rawFrame00Block3604[0]!).singletonWord
            have hs : rawFrame00Block3603.size=256 := beq_iff_eq.mp rawFrame00Block3603_size_checked
            have hh := of_decide_eq_true rawFrame00Block3604_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3604[255]!).singletonWord<(rawFrame00Block3605[0]!).singletonWord
            have hs : rawFrame00Block3604.size=256 := beq_iff_eq.mp rawFrame00Block3604_size_checked
            have hh := of_decide_eq_true rawFrame00Block3605_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3605[255]!).singletonWord<(rawFrame00Block3606[0]!).singletonWord
            have hs : rawFrame00Block3605.size=256 := beq_iff_eq.mp rawFrame00Block3605_size_checked
            have hh := of_decide_eq_true rawFrame00Block3606_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3606[255]!).singletonWord<(rawFrame00Block3607[0]!).singletonWord
            have hs : rawFrame00Block3606.size=256 := beq_iff_eq.mp rawFrame00Block3606_size_checked
            have hh := of_decide_eq_true rawFrame00Block3607_boundary_checked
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
            change (rawFrame00Block3607[255]!).singletonWord<(rawFrame00Block3608[0]!).singletonWord
            have hs : rawFrame00Block3607.size=256 := beq_iff_eq.mp rawFrame00Block3607_size_checked
            have hh := of_decide_eq_true rawFrame00Block3608_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3608[255]!).singletonWord<(rawFrame00Block3609[0]!).singletonWord
            have hs : rawFrame00Block3608.size=256 := beq_iff_eq.mp rawFrame00Block3608_size_checked
            have hh := of_decide_eq_true rawFrame00Block3609_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3609[255]!).singletonWord<(rawFrame00Block3610[0]!).singletonWord
            have hs : rawFrame00Block3609.size=256 := beq_iff_eq.mp rawFrame00Block3609_size_checked
            have hh := of_decide_eq_true rawFrame00Block3610_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3610[255]!).singletonWord<(rawFrame00Block3611[0]!).singletonWord
            have hs : rawFrame00Block3610.size=256 := beq_iff_eq.mp rawFrame00Block3610_size_checked
            have hh := of_decide_eq_true rawFrame00Block3611_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3611[255]!).singletonWord<(rawFrame00Block3612[0]!).singletonWord
            have hs : rawFrame00Block3611.size=256 := beq_iff_eq.mp rawFrame00Block3611_size_checked
            have hh := of_decide_eq_true rawFrame00Block3612_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3612[255]!).singletonWord<(rawFrame00Block3613[0]!).singletonWord
            have hs : rawFrame00Block3612.size=256 := beq_iff_eq.mp rawFrame00Block3612_size_checked
            have hh := of_decide_eq_true rawFrame00Block3613_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3613[255]!).singletonWord<(rawFrame00Block3614[0]!).singletonWord
            have hs : rawFrame00Block3613.size=256 := beq_iff_eq.mp rawFrame00Block3613_size_checked
            have hh := of_decide_eq_true rawFrame00Block3614_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3614[255]!).singletonWord<(rawFrame00Block3615[0]!).singletonWord
            have hs : rawFrame00Block3614.size=256 := beq_iff_eq.mp rawFrame00Block3614_size_checked
            have hh := of_decide_eq_true rawFrame00Block3615_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00112_checked
#print axioms RawPart00112_size
#print axioms RawPart00112_boundary

end TanukiP62.RawSyndromeCover.CertificateData

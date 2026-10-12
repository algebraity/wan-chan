import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00116Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part116Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part115Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00116_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00116Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3712=true
              exact rawFrame00Block3712_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3713=true
              exact rawFrame00Block3713_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3714=true
              exact rawFrame00Block3714_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3715=true
              exact rawFrame00Block3715_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3716=true
              exact rawFrame00Block3716_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3717=true
              exact rawFrame00Block3717_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3718=true
              exact rawFrame00Block3718_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3719=true
              exact rawFrame00Block3719_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3720=true
              exact rawFrame00Block3720_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3721=true
              exact rawFrame00Block3721_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3722=true
              exact rawFrame00Block3722_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3723=true
              exact rawFrame00Block3723_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3724=true
              exact rawFrame00Block3724_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3725=true
              exact rawFrame00Block3725_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3726=true
              exact rawFrame00Block3726_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3727=true
              exact rawFrame00Block3727_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3728=true
              exact rawFrame00Block3728_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3729=true
              exact rawFrame00Block3729_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3730=true
              exact rawFrame00Block3730_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3731=true
              exact rawFrame00Block3731_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3732=true
              exact rawFrame00Block3732_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3733=true
              exact rawFrame00Block3733_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3734=true
              exact rawFrame00Block3734_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3735=true
              exact rawFrame00Block3735_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3736=true
              exact rawFrame00Block3736_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3737=true
              exact rawFrame00Block3737_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3738=true
              exact rawFrame00Block3738_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3739=true
              exact rawFrame00Block3739_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3740=true
              exact rawFrame00Block3740_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3741=true
              exact rawFrame00Block3741_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3742=true
              exact rawFrame00Block3742_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3743=true
              exact rawFrame00Block3743_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00116Lookup b)=true
    rw [show rawPart00116Lookup b=#[] by simp only [rawPart00116Lookup,if_neg hc]]
    rfl

theorem RawPart00116_size (b : Nat) (hb : b<32) : (rawPart00116Lookup b).size=min 256 (1562275-256*(3712+b)) := by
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
              change rawFrame00Block3712.size=min 256 (1562275-256*(3712+0))
              have he : min 256 (1562275-256*(3712+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3712_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3713.size=min 256 (1562275-256*(3712+1))
              have he : min 256 (1562275-256*(3712+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3713_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3714.size=min 256 (1562275-256*(3712+2))
              have he : min 256 (1562275-256*(3712+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3714_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3715.size=min 256 (1562275-256*(3712+3))
              have he : min 256 (1562275-256*(3712+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3715_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3716.size=min 256 (1562275-256*(3712+4))
              have he : min 256 (1562275-256*(3712+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3716_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3717.size=min 256 (1562275-256*(3712+5))
              have he : min 256 (1562275-256*(3712+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3717_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3718.size=min 256 (1562275-256*(3712+6))
              have he : min 256 (1562275-256*(3712+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3718_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3719.size=min 256 (1562275-256*(3712+7))
              have he : min 256 (1562275-256*(3712+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3719_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3720.size=min 256 (1562275-256*(3712+8))
              have he : min 256 (1562275-256*(3712+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3720_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3721.size=min 256 (1562275-256*(3712+9))
              have he : min 256 (1562275-256*(3712+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3721_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3722.size=min 256 (1562275-256*(3712+10))
              have he : min 256 (1562275-256*(3712+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3722_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3723.size=min 256 (1562275-256*(3712+11))
              have he : min 256 (1562275-256*(3712+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3723_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3724.size=min 256 (1562275-256*(3712+12))
              have he : min 256 (1562275-256*(3712+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3724_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3725.size=min 256 (1562275-256*(3712+13))
              have he : min 256 (1562275-256*(3712+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3725_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3726.size=min 256 (1562275-256*(3712+14))
              have he : min 256 (1562275-256*(3712+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3726_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3727.size=min 256 (1562275-256*(3712+15))
              have he : min 256 (1562275-256*(3712+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3727_size_checked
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
              change rawFrame00Block3728.size=min 256 (1562275-256*(3712+16))
              have he : min 256 (1562275-256*(3712+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3728_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3729.size=min 256 (1562275-256*(3712+17))
              have he : min 256 (1562275-256*(3712+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3729_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3730.size=min 256 (1562275-256*(3712+18))
              have he : min 256 (1562275-256*(3712+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3730_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3731.size=min 256 (1562275-256*(3712+19))
              have he : min 256 (1562275-256*(3712+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3731_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3732.size=min 256 (1562275-256*(3712+20))
              have he : min 256 (1562275-256*(3712+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3732_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3733.size=min 256 (1562275-256*(3712+21))
              have he : min 256 (1562275-256*(3712+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3733_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3734.size=min 256 (1562275-256*(3712+22))
              have he : min 256 (1562275-256*(3712+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3734_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3735.size=min 256 (1562275-256*(3712+23))
              have he : min 256 (1562275-256*(3712+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3735_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3736.size=min 256 (1562275-256*(3712+24))
              have he : min 256 (1562275-256*(3712+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3736_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3737.size=min 256 (1562275-256*(3712+25))
              have he : min 256 (1562275-256*(3712+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3737_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3738.size=min 256 (1562275-256*(3712+26))
              have he : min 256 (1562275-256*(3712+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3738_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3739.size=min 256 (1562275-256*(3712+27))
              have he : min 256 (1562275-256*(3712+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3739_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3740.size=min 256 (1562275-256*(3712+28))
              have he : min 256 (1562275-256*(3712+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3740_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3741.size=min 256 (1562275-256*(3712+29))
              have he : min 256 (1562275-256*(3712+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3741_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3742.size=min 256 (1562275-256*(3712+30))
              have he : min 256 (1562275-256*(3712+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3742_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3743.size=min 256 (1562275-256*(3712+31))
              have he : min 256 (1562275-256*(3712+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3743_size_checked
  ·
    have he : 1562275≤256*(3712+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00116Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00116_boundary (b : Nat) (hb : b<32) (hpos : 0<3712+b) (hactive : 256*(3712+b)<1562275) :
    ((if b=0 then rawPart00116Previous else rawPart00116Lookup (b-1))[255]!).singletonWord <
      ((rawPart00116Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3711[255]!).singletonWord<(rawFrame00Block3712[0]!).singletonWord
            have hs : rawFrame00Block3711.size=256 := beq_iff_eq.mp rawFrame00Block3711_size_checked
            have hh := of_decide_eq_true rawFrame00Block3712_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3712[255]!).singletonWord<(rawFrame00Block3713[0]!).singletonWord
            have hs : rawFrame00Block3712.size=256 := beq_iff_eq.mp rawFrame00Block3712_size_checked
            have hh := of_decide_eq_true rawFrame00Block3713_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3713[255]!).singletonWord<(rawFrame00Block3714[0]!).singletonWord
            have hs : rawFrame00Block3713.size=256 := beq_iff_eq.mp rawFrame00Block3713_size_checked
            have hh := of_decide_eq_true rawFrame00Block3714_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3714[255]!).singletonWord<(rawFrame00Block3715[0]!).singletonWord
            have hs : rawFrame00Block3714.size=256 := beq_iff_eq.mp rawFrame00Block3714_size_checked
            have hh := of_decide_eq_true rawFrame00Block3715_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3715[255]!).singletonWord<(rawFrame00Block3716[0]!).singletonWord
            have hs : rawFrame00Block3715.size=256 := beq_iff_eq.mp rawFrame00Block3715_size_checked
            have hh := of_decide_eq_true rawFrame00Block3716_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3716[255]!).singletonWord<(rawFrame00Block3717[0]!).singletonWord
            have hs : rawFrame00Block3716.size=256 := beq_iff_eq.mp rawFrame00Block3716_size_checked
            have hh := of_decide_eq_true rawFrame00Block3717_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3717[255]!).singletonWord<(rawFrame00Block3718[0]!).singletonWord
            have hs : rawFrame00Block3717.size=256 := beq_iff_eq.mp rawFrame00Block3717_size_checked
            have hh := of_decide_eq_true rawFrame00Block3718_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3718[255]!).singletonWord<(rawFrame00Block3719[0]!).singletonWord
            have hs : rawFrame00Block3718.size=256 := beq_iff_eq.mp rawFrame00Block3718_size_checked
            have hh := of_decide_eq_true rawFrame00Block3719_boundary_checked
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
            change (rawFrame00Block3719[255]!).singletonWord<(rawFrame00Block3720[0]!).singletonWord
            have hs : rawFrame00Block3719.size=256 := beq_iff_eq.mp rawFrame00Block3719_size_checked
            have hh := of_decide_eq_true rawFrame00Block3720_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3720[255]!).singletonWord<(rawFrame00Block3721[0]!).singletonWord
            have hs : rawFrame00Block3720.size=256 := beq_iff_eq.mp rawFrame00Block3720_size_checked
            have hh := of_decide_eq_true rawFrame00Block3721_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3721[255]!).singletonWord<(rawFrame00Block3722[0]!).singletonWord
            have hs : rawFrame00Block3721.size=256 := beq_iff_eq.mp rawFrame00Block3721_size_checked
            have hh := of_decide_eq_true rawFrame00Block3722_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3722[255]!).singletonWord<(rawFrame00Block3723[0]!).singletonWord
            have hs : rawFrame00Block3722.size=256 := beq_iff_eq.mp rawFrame00Block3722_size_checked
            have hh := of_decide_eq_true rawFrame00Block3723_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3723[255]!).singletonWord<(rawFrame00Block3724[0]!).singletonWord
            have hs : rawFrame00Block3723.size=256 := beq_iff_eq.mp rawFrame00Block3723_size_checked
            have hh := of_decide_eq_true rawFrame00Block3724_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3724[255]!).singletonWord<(rawFrame00Block3725[0]!).singletonWord
            have hs : rawFrame00Block3724.size=256 := beq_iff_eq.mp rawFrame00Block3724_size_checked
            have hh := of_decide_eq_true rawFrame00Block3725_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3725[255]!).singletonWord<(rawFrame00Block3726[0]!).singletonWord
            have hs : rawFrame00Block3725.size=256 := beq_iff_eq.mp rawFrame00Block3725_size_checked
            have hh := of_decide_eq_true rawFrame00Block3726_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3726[255]!).singletonWord<(rawFrame00Block3727[0]!).singletonWord
            have hs : rawFrame00Block3726.size=256 := beq_iff_eq.mp rawFrame00Block3726_size_checked
            have hh := of_decide_eq_true rawFrame00Block3727_boundary_checked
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
            change (rawFrame00Block3727[255]!).singletonWord<(rawFrame00Block3728[0]!).singletonWord
            have hs : rawFrame00Block3727.size=256 := beq_iff_eq.mp rawFrame00Block3727_size_checked
            have hh := of_decide_eq_true rawFrame00Block3728_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3728[255]!).singletonWord<(rawFrame00Block3729[0]!).singletonWord
            have hs : rawFrame00Block3728.size=256 := beq_iff_eq.mp rawFrame00Block3728_size_checked
            have hh := of_decide_eq_true rawFrame00Block3729_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3729[255]!).singletonWord<(rawFrame00Block3730[0]!).singletonWord
            have hs : rawFrame00Block3729.size=256 := beq_iff_eq.mp rawFrame00Block3729_size_checked
            have hh := of_decide_eq_true rawFrame00Block3730_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3730[255]!).singletonWord<(rawFrame00Block3731[0]!).singletonWord
            have hs : rawFrame00Block3730.size=256 := beq_iff_eq.mp rawFrame00Block3730_size_checked
            have hh := of_decide_eq_true rawFrame00Block3731_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3731[255]!).singletonWord<(rawFrame00Block3732[0]!).singletonWord
            have hs : rawFrame00Block3731.size=256 := beq_iff_eq.mp rawFrame00Block3731_size_checked
            have hh := of_decide_eq_true rawFrame00Block3732_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3732[255]!).singletonWord<(rawFrame00Block3733[0]!).singletonWord
            have hs : rawFrame00Block3732.size=256 := beq_iff_eq.mp rawFrame00Block3732_size_checked
            have hh := of_decide_eq_true rawFrame00Block3733_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3733[255]!).singletonWord<(rawFrame00Block3734[0]!).singletonWord
            have hs : rawFrame00Block3733.size=256 := beq_iff_eq.mp rawFrame00Block3733_size_checked
            have hh := of_decide_eq_true rawFrame00Block3734_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3734[255]!).singletonWord<(rawFrame00Block3735[0]!).singletonWord
            have hs : rawFrame00Block3734.size=256 := beq_iff_eq.mp rawFrame00Block3734_size_checked
            have hh := of_decide_eq_true rawFrame00Block3735_boundary_checked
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
            change (rawFrame00Block3735[255]!).singletonWord<(rawFrame00Block3736[0]!).singletonWord
            have hs : rawFrame00Block3735.size=256 := beq_iff_eq.mp rawFrame00Block3735_size_checked
            have hh := of_decide_eq_true rawFrame00Block3736_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3736[255]!).singletonWord<(rawFrame00Block3737[0]!).singletonWord
            have hs : rawFrame00Block3736.size=256 := beq_iff_eq.mp rawFrame00Block3736_size_checked
            have hh := of_decide_eq_true rawFrame00Block3737_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3737[255]!).singletonWord<(rawFrame00Block3738[0]!).singletonWord
            have hs : rawFrame00Block3737.size=256 := beq_iff_eq.mp rawFrame00Block3737_size_checked
            have hh := of_decide_eq_true rawFrame00Block3738_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3738[255]!).singletonWord<(rawFrame00Block3739[0]!).singletonWord
            have hs : rawFrame00Block3738.size=256 := beq_iff_eq.mp rawFrame00Block3738_size_checked
            have hh := of_decide_eq_true rawFrame00Block3739_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3739[255]!).singletonWord<(rawFrame00Block3740[0]!).singletonWord
            have hs : rawFrame00Block3739.size=256 := beq_iff_eq.mp rawFrame00Block3739_size_checked
            have hh := of_decide_eq_true rawFrame00Block3740_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3740[255]!).singletonWord<(rawFrame00Block3741[0]!).singletonWord
            have hs : rawFrame00Block3740.size=256 := beq_iff_eq.mp rawFrame00Block3740_size_checked
            have hh := of_decide_eq_true rawFrame00Block3741_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3741[255]!).singletonWord<(rawFrame00Block3742[0]!).singletonWord
            have hs : rawFrame00Block3741.size=256 := beq_iff_eq.mp rawFrame00Block3741_size_checked
            have hh := of_decide_eq_true rawFrame00Block3742_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3742[255]!).singletonWord<(rawFrame00Block3743[0]!).singletonWord
            have hs : rawFrame00Block3742.size=256 := beq_iff_eq.mp rawFrame00Block3742_size_checked
            have hh := of_decide_eq_true rawFrame00Block3743_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00116_checked
#print axioms RawPart00116_size
#print axioms RawPart00116_boundary

end TanukiP62.RawSyndromeCover.CertificateData

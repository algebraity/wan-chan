import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart09024Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part024Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame09Part023Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart09024_checked (b : Nat) : blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09024Lookup b)=true := by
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
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0768=true
              exact rawFrame09Block0768_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0769=true
              exact rawFrame09Block0769_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0770=true
              exact rawFrame09Block0770_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0771=true
              exact rawFrame09Block0771_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0772=true
              exact rawFrame09Block0772_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0773=true
              exact rawFrame09Block0773_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0774=true
              exact rawFrame09Block0774_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0775=true
              exact rawFrame09Block0775_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0776=true
              exact rawFrame09Block0776_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0777=true
              exact rawFrame09Block0777_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0778=true
              exact rawFrame09Block0778_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0779=true
              exact rawFrame09Block0779_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0780=true
              exact rawFrame09Block0780_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0781=true
              exact rawFrame09Block0781_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0782=true
              exact rawFrame09Block0782_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0783=true
              exact rawFrame09Block0783_checked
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
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0784=true
              exact rawFrame09Block0784_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0785=true
              exact rawFrame09Block0785_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0786=true
              exact rawFrame09Block0786_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0787=true
              exact rawFrame09Block0787_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0788=true
              exact rawFrame09Block0788_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0789=true
              exact rawFrame09Block0789_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0790=true
              exact rawFrame09Block0790_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0791=true
              exact rawFrame09Block0791_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0792=true
              exact rawFrame09Block0792_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0793=true
              exact rawFrame09Block0793_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0794=true
              exact rawFrame09Block0794_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0795=true
              exact rawFrame09Block0795_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0796=true
              exact rawFrame09Block0796_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0797=true
              exact rawFrame09Block0797_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0798=true
              exact rawFrame09Block0798_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) rawFrame09Block0799=true
              exact rawFrame09Block0799_checked
  ·
    change blockCheck (getRawFrame 9) targetLengths[9]! (getNormalizedTarget 9) (rawPart09024Lookup b)=true
    rw [show rawPart09024Lookup b=#[] by simp only [rawPart09024Lookup,if_neg hc]]
    rfl

theorem RawPart09024_size (b : Nat) (hb : b<32) : (rawPart09024Lookup b).size=min 256 (230230-256*(768+b)) := by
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
              change rawFrame09Block0768.size=min 256 (230230-256*(768+0))
              have he : min 256 (230230-256*(768+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0768_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame09Block0769.size=min 256 (230230-256*(768+1))
              have he : min 256 (230230-256*(768+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0769_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame09Block0770.size=min 256 (230230-256*(768+2))
              have he : min 256 (230230-256*(768+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0770_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame09Block0771.size=min 256 (230230-256*(768+3))
              have he : min 256 (230230-256*(768+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0771_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame09Block0772.size=min 256 (230230-256*(768+4))
              have he : min 256 (230230-256*(768+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0772_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame09Block0773.size=min 256 (230230-256*(768+5))
              have he : min 256 (230230-256*(768+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0773_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame09Block0774.size=min 256 (230230-256*(768+6))
              have he : min 256 (230230-256*(768+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0774_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame09Block0775.size=min 256 (230230-256*(768+7))
              have he : min 256 (230230-256*(768+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0775_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame09Block0776.size=min 256 (230230-256*(768+8))
              have he : min 256 (230230-256*(768+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0776_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame09Block0777.size=min 256 (230230-256*(768+9))
              have he : min 256 (230230-256*(768+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0777_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame09Block0778.size=min 256 (230230-256*(768+10))
              have he : min 256 (230230-256*(768+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0778_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame09Block0779.size=min 256 (230230-256*(768+11))
              have he : min 256 (230230-256*(768+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0779_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame09Block0780.size=min 256 (230230-256*(768+12))
              have he : min 256 (230230-256*(768+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0780_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame09Block0781.size=min 256 (230230-256*(768+13))
              have he : min 256 (230230-256*(768+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0781_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame09Block0782.size=min 256 (230230-256*(768+14))
              have he : min 256 (230230-256*(768+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0782_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame09Block0783.size=min 256 (230230-256*(768+15))
              have he : min 256 (230230-256*(768+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0783_size_checked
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
              change rawFrame09Block0784.size=min 256 (230230-256*(768+16))
              have he : min 256 (230230-256*(768+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0784_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame09Block0785.size=min 256 (230230-256*(768+17))
              have he : min 256 (230230-256*(768+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0785_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame09Block0786.size=min 256 (230230-256*(768+18))
              have he : min 256 (230230-256*(768+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0786_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame09Block0787.size=min 256 (230230-256*(768+19))
              have he : min 256 (230230-256*(768+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0787_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame09Block0788.size=min 256 (230230-256*(768+20))
              have he : min 256 (230230-256*(768+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0788_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame09Block0789.size=min 256 (230230-256*(768+21))
              have he : min 256 (230230-256*(768+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0789_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame09Block0790.size=min 256 (230230-256*(768+22))
              have he : min 256 (230230-256*(768+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0790_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame09Block0791.size=min 256 (230230-256*(768+23))
              have he : min 256 (230230-256*(768+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0791_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame09Block0792.size=min 256 (230230-256*(768+24))
              have he : min 256 (230230-256*(768+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0792_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame09Block0793.size=min 256 (230230-256*(768+25))
              have he : min 256 (230230-256*(768+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0793_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame09Block0794.size=min 256 (230230-256*(768+26))
              have he : min 256 (230230-256*(768+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0794_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame09Block0795.size=min 256 (230230-256*(768+27))
              have he : min 256 (230230-256*(768+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0795_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame09Block0796.size=min 256 (230230-256*(768+28))
              have he : min 256 (230230-256*(768+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0796_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame09Block0797.size=min 256 (230230-256*(768+29))
              have he : min 256 (230230-256*(768+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0797_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame09Block0798.size=min 256 (230230-256*(768+30))
              have he : min 256 (230230-256*(768+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0798_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame09Block0799.size=min 256 (230230-256*(768+31))
              have he : min 256 (230230-256*(768+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame09Block0799_size_checked
  ·
    have he : 230230≤256*(768+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart09024Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart09024_boundary (b : Nat) (hb : b<32) (hpos : 0<768+b) (hactive : 256*(768+b)<230230) :
    ((if b=0 then rawPart09024Previous else rawPart09024Lookup (b-1))[255]!).singletonWord <
      ((rawPart09024Lookup b)[0]!).singletonWord := by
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
            change (rawFrame09Block0767[255]!).singletonWord<(rawFrame09Block0768[0]!).singletonWord
            have hs : rawFrame09Block0767.size=256 := beq_iff_eq.mp rawFrame09Block0767_size_checked
            have hh := of_decide_eq_true rawFrame09Block0768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame09Block0768[255]!).singletonWord<(rawFrame09Block0769[0]!).singletonWord
            have hs : rawFrame09Block0768.size=256 := beq_iff_eq.mp rawFrame09Block0768_size_checked
            have hh := of_decide_eq_true rawFrame09Block0769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame09Block0769[255]!).singletonWord<(rawFrame09Block0770[0]!).singletonWord
            have hs : rawFrame09Block0769.size=256 := beq_iff_eq.mp rawFrame09Block0769_size_checked
            have hh := of_decide_eq_true rawFrame09Block0770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame09Block0770[255]!).singletonWord<(rawFrame09Block0771[0]!).singletonWord
            have hs : rawFrame09Block0770.size=256 := beq_iff_eq.mp rawFrame09Block0770_size_checked
            have hh := of_decide_eq_true rawFrame09Block0771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame09Block0771[255]!).singletonWord<(rawFrame09Block0772[0]!).singletonWord
            have hs : rawFrame09Block0771.size=256 := beq_iff_eq.mp rawFrame09Block0771_size_checked
            have hh := of_decide_eq_true rawFrame09Block0772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame09Block0772[255]!).singletonWord<(rawFrame09Block0773[0]!).singletonWord
            have hs : rawFrame09Block0772.size=256 := beq_iff_eq.mp rawFrame09Block0772_size_checked
            have hh := of_decide_eq_true rawFrame09Block0773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame09Block0773[255]!).singletonWord<(rawFrame09Block0774[0]!).singletonWord
            have hs : rawFrame09Block0773.size=256 := beq_iff_eq.mp rawFrame09Block0773_size_checked
            have hh := of_decide_eq_true rawFrame09Block0774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame09Block0774[255]!).singletonWord<(rawFrame09Block0775[0]!).singletonWord
            have hs : rawFrame09Block0774.size=256 := beq_iff_eq.mp rawFrame09Block0774_size_checked
            have hh := of_decide_eq_true rawFrame09Block0775_boundary_checked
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
            change (rawFrame09Block0775[255]!).singletonWord<(rawFrame09Block0776[0]!).singletonWord
            have hs : rawFrame09Block0775.size=256 := beq_iff_eq.mp rawFrame09Block0775_size_checked
            have hh := of_decide_eq_true rawFrame09Block0776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame09Block0776[255]!).singletonWord<(rawFrame09Block0777[0]!).singletonWord
            have hs : rawFrame09Block0776.size=256 := beq_iff_eq.mp rawFrame09Block0776_size_checked
            have hh := of_decide_eq_true rawFrame09Block0777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame09Block0777[255]!).singletonWord<(rawFrame09Block0778[0]!).singletonWord
            have hs : rawFrame09Block0777.size=256 := beq_iff_eq.mp rawFrame09Block0777_size_checked
            have hh := of_decide_eq_true rawFrame09Block0778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame09Block0778[255]!).singletonWord<(rawFrame09Block0779[0]!).singletonWord
            have hs : rawFrame09Block0778.size=256 := beq_iff_eq.mp rawFrame09Block0778_size_checked
            have hh := of_decide_eq_true rawFrame09Block0779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame09Block0779[255]!).singletonWord<(rawFrame09Block0780[0]!).singletonWord
            have hs : rawFrame09Block0779.size=256 := beq_iff_eq.mp rawFrame09Block0779_size_checked
            have hh := of_decide_eq_true rawFrame09Block0780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame09Block0780[255]!).singletonWord<(rawFrame09Block0781[0]!).singletonWord
            have hs : rawFrame09Block0780.size=256 := beq_iff_eq.mp rawFrame09Block0780_size_checked
            have hh := of_decide_eq_true rawFrame09Block0781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame09Block0781[255]!).singletonWord<(rawFrame09Block0782[0]!).singletonWord
            have hs : rawFrame09Block0781.size=256 := beq_iff_eq.mp rawFrame09Block0781_size_checked
            have hh := of_decide_eq_true rawFrame09Block0782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame09Block0782[255]!).singletonWord<(rawFrame09Block0783[0]!).singletonWord
            have hs : rawFrame09Block0782.size=256 := beq_iff_eq.mp rawFrame09Block0782_size_checked
            have hh := of_decide_eq_true rawFrame09Block0783_boundary_checked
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
            change (rawFrame09Block0783[255]!).singletonWord<(rawFrame09Block0784[0]!).singletonWord
            have hs : rawFrame09Block0783.size=256 := beq_iff_eq.mp rawFrame09Block0783_size_checked
            have hh := of_decide_eq_true rawFrame09Block0784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame09Block0784[255]!).singletonWord<(rawFrame09Block0785[0]!).singletonWord
            have hs : rawFrame09Block0784.size=256 := beq_iff_eq.mp rawFrame09Block0784_size_checked
            have hh := of_decide_eq_true rawFrame09Block0785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame09Block0785[255]!).singletonWord<(rawFrame09Block0786[0]!).singletonWord
            have hs : rawFrame09Block0785.size=256 := beq_iff_eq.mp rawFrame09Block0785_size_checked
            have hh := of_decide_eq_true rawFrame09Block0786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame09Block0786[255]!).singletonWord<(rawFrame09Block0787[0]!).singletonWord
            have hs : rawFrame09Block0786.size=256 := beq_iff_eq.mp rawFrame09Block0786_size_checked
            have hh := of_decide_eq_true rawFrame09Block0787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame09Block0787[255]!).singletonWord<(rawFrame09Block0788[0]!).singletonWord
            have hs : rawFrame09Block0787.size=256 := beq_iff_eq.mp rawFrame09Block0787_size_checked
            have hh := of_decide_eq_true rawFrame09Block0788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame09Block0788[255]!).singletonWord<(rawFrame09Block0789[0]!).singletonWord
            have hs : rawFrame09Block0788.size=256 := beq_iff_eq.mp rawFrame09Block0788_size_checked
            have hh := of_decide_eq_true rawFrame09Block0789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame09Block0789[255]!).singletonWord<(rawFrame09Block0790[0]!).singletonWord
            have hs : rawFrame09Block0789.size=256 := beq_iff_eq.mp rawFrame09Block0789_size_checked
            have hh := of_decide_eq_true rawFrame09Block0790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame09Block0790[255]!).singletonWord<(rawFrame09Block0791[0]!).singletonWord
            have hs : rawFrame09Block0790.size=256 := beq_iff_eq.mp rawFrame09Block0790_size_checked
            have hh := of_decide_eq_true rawFrame09Block0791_boundary_checked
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
            change (rawFrame09Block0791[255]!).singletonWord<(rawFrame09Block0792[0]!).singletonWord
            have hs : rawFrame09Block0791.size=256 := beq_iff_eq.mp rawFrame09Block0791_size_checked
            have hh := of_decide_eq_true rawFrame09Block0792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame09Block0792[255]!).singletonWord<(rawFrame09Block0793[0]!).singletonWord
            have hs : rawFrame09Block0792.size=256 := beq_iff_eq.mp rawFrame09Block0792_size_checked
            have hh := of_decide_eq_true rawFrame09Block0793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame09Block0793[255]!).singletonWord<(rawFrame09Block0794[0]!).singletonWord
            have hs : rawFrame09Block0793.size=256 := beq_iff_eq.mp rawFrame09Block0793_size_checked
            have hh := of_decide_eq_true rawFrame09Block0794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame09Block0794[255]!).singletonWord<(rawFrame09Block0795[0]!).singletonWord
            have hs : rawFrame09Block0794.size=256 := beq_iff_eq.mp rawFrame09Block0794_size_checked
            have hh := of_decide_eq_true rawFrame09Block0795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame09Block0795[255]!).singletonWord<(rawFrame09Block0796[0]!).singletonWord
            have hs : rawFrame09Block0795.size=256 := beq_iff_eq.mp rawFrame09Block0795_size_checked
            have hh := of_decide_eq_true rawFrame09Block0796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame09Block0796[255]!).singletonWord<(rawFrame09Block0797[0]!).singletonWord
            have hs : rawFrame09Block0796.size=256 := beq_iff_eq.mp rawFrame09Block0796_size_checked
            have hh := of_decide_eq_true rawFrame09Block0797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame09Block0797[255]!).singletonWord<(rawFrame09Block0798[0]!).singletonWord
            have hs : rawFrame09Block0797.size=256 := beq_iff_eq.mp rawFrame09Block0797_size_checked
            have hh := of_decide_eq_true rawFrame09Block0798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame09Block0798[255]!).singletonWord<(rawFrame09Block0799[0]!).singletonWord
            have hs : rawFrame09Block0798.size=256 := beq_iff_eq.mp rawFrame09Block0798_size_checked
            have hh := of_decide_eq_true rawFrame09Block0799_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart09024_checked
#print axioms RawPart09024_size
#print axioms RawPart09024_boundary

end TanukiP62.RawSyndromeCover.CertificateData

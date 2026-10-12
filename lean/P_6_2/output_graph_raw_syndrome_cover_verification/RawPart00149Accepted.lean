import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00149Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part149Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part148Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00149_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00149Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4768=true
              exact rawFrame00Block4768_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4769=true
              exact rawFrame00Block4769_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4770=true
              exact rawFrame00Block4770_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4771=true
              exact rawFrame00Block4771_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4772=true
              exact rawFrame00Block4772_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4773=true
              exact rawFrame00Block4773_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4774=true
              exact rawFrame00Block4774_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4775=true
              exact rawFrame00Block4775_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4776=true
              exact rawFrame00Block4776_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4777=true
              exact rawFrame00Block4777_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4778=true
              exact rawFrame00Block4778_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4779=true
              exact rawFrame00Block4779_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4780=true
              exact rawFrame00Block4780_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4781=true
              exact rawFrame00Block4781_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4782=true
              exact rawFrame00Block4782_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4783=true
              exact rawFrame00Block4783_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4784=true
              exact rawFrame00Block4784_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4785=true
              exact rawFrame00Block4785_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4786=true
              exact rawFrame00Block4786_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4787=true
              exact rawFrame00Block4787_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4788=true
              exact rawFrame00Block4788_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4789=true
              exact rawFrame00Block4789_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4790=true
              exact rawFrame00Block4790_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4791=true
              exact rawFrame00Block4791_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4792=true
              exact rawFrame00Block4792_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4793=true
              exact rawFrame00Block4793_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4794=true
              exact rawFrame00Block4794_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4795=true
              exact rawFrame00Block4795_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4796=true
              exact rawFrame00Block4796_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4797=true
              exact rawFrame00Block4797_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4798=true
              exact rawFrame00Block4798_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4799=true
              exact rawFrame00Block4799_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00149Lookup b)=true
    rw [show rawPart00149Lookup b=#[] by simp only [rawPart00149Lookup,if_neg hc]]
    rfl

theorem RawPart00149_size (b : Nat) (hb : b<32) : (rawPart00149Lookup b).size=min 256 (1562275-256*(4768+b)) := by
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
              change rawFrame00Block4768.size=min 256 (1562275-256*(4768+0))
              have he : min 256 (1562275-256*(4768+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4768_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4769.size=min 256 (1562275-256*(4768+1))
              have he : min 256 (1562275-256*(4768+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4769_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4770.size=min 256 (1562275-256*(4768+2))
              have he : min 256 (1562275-256*(4768+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4770_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4771.size=min 256 (1562275-256*(4768+3))
              have he : min 256 (1562275-256*(4768+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4771_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4772.size=min 256 (1562275-256*(4768+4))
              have he : min 256 (1562275-256*(4768+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4772_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4773.size=min 256 (1562275-256*(4768+5))
              have he : min 256 (1562275-256*(4768+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4773_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4774.size=min 256 (1562275-256*(4768+6))
              have he : min 256 (1562275-256*(4768+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4774_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4775.size=min 256 (1562275-256*(4768+7))
              have he : min 256 (1562275-256*(4768+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4775_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4776.size=min 256 (1562275-256*(4768+8))
              have he : min 256 (1562275-256*(4768+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4776_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4777.size=min 256 (1562275-256*(4768+9))
              have he : min 256 (1562275-256*(4768+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4777_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4778.size=min 256 (1562275-256*(4768+10))
              have he : min 256 (1562275-256*(4768+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4778_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4779.size=min 256 (1562275-256*(4768+11))
              have he : min 256 (1562275-256*(4768+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4779_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4780.size=min 256 (1562275-256*(4768+12))
              have he : min 256 (1562275-256*(4768+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4780_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4781.size=min 256 (1562275-256*(4768+13))
              have he : min 256 (1562275-256*(4768+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4781_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4782.size=min 256 (1562275-256*(4768+14))
              have he : min 256 (1562275-256*(4768+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4782_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4783.size=min 256 (1562275-256*(4768+15))
              have he : min 256 (1562275-256*(4768+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4783_size_checked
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
              change rawFrame00Block4784.size=min 256 (1562275-256*(4768+16))
              have he : min 256 (1562275-256*(4768+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4784_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4785.size=min 256 (1562275-256*(4768+17))
              have he : min 256 (1562275-256*(4768+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4785_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4786.size=min 256 (1562275-256*(4768+18))
              have he : min 256 (1562275-256*(4768+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4786_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4787.size=min 256 (1562275-256*(4768+19))
              have he : min 256 (1562275-256*(4768+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4787_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4788.size=min 256 (1562275-256*(4768+20))
              have he : min 256 (1562275-256*(4768+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4788_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4789.size=min 256 (1562275-256*(4768+21))
              have he : min 256 (1562275-256*(4768+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4789_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4790.size=min 256 (1562275-256*(4768+22))
              have he : min 256 (1562275-256*(4768+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4790_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4791.size=min 256 (1562275-256*(4768+23))
              have he : min 256 (1562275-256*(4768+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4791_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4792.size=min 256 (1562275-256*(4768+24))
              have he : min 256 (1562275-256*(4768+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4792_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4793.size=min 256 (1562275-256*(4768+25))
              have he : min 256 (1562275-256*(4768+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4793_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4794.size=min 256 (1562275-256*(4768+26))
              have he : min 256 (1562275-256*(4768+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4794_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4795.size=min 256 (1562275-256*(4768+27))
              have he : min 256 (1562275-256*(4768+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4795_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4796.size=min 256 (1562275-256*(4768+28))
              have he : min 256 (1562275-256*(4768+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4796_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4797.size=min 256 (1562275-256*(4768+29))
              have he : min 256 (1562275-256*(4768+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4797_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4798.size=min 256 (1562275-256*(4768+30))
              have he : min 256 (1562275-256*(4768+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4798_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4799.size=min 256 (1562275-256*(4768+31))
              have he : min 256 (1562275-256*(4768+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4799_size_checked
  ·
    have he : 1562275≤256*(4768+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00149Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00149_boundary (b : Nat) (hb : b<32) (hpos : 0<4768+b) (hactive : 256*(4768+b)<1562275) :
    ((if b=0 then rawPart00149Previous else rawPart00149Lookup (b-1))[255]!).singletonWord <
      ((rawPart00149Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4767[255]!).singletonWord<(rawFrame00Block4768[0]!).singletonWord
            have hs : rawFrame00Block4767.size=256 := beq_iff_eq.mp rawFrame00Block4767_size_checked
            have hh := of_decide_eq_true rawFrame00Block4768_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4768[255]!).singletonWord<(rawFrame00Block4769[0]!).singletonWord
            have hs : rawFrame00Block4768.size=256 := beq_iff_eq.mp rawFrame00Block4768_size_checked
            have hh := of_decide_eq_true rawFrame00Block4769_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4769[255]!).singletonWord<(rawFrame00Block4770[0]!).singletonWord
            have hs : rawFrame00Block4769.size=256 := beq_iff_eq.mp rawFrame00Block4769_size_checked
            have hh := of_decide_eq_true rawFrame00Block4770_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4770[255]!).singletonWord<(rawFrame00Block4771[0]!).singletonWord
            have hs : rawFrame00Block4770.size=256 := beq_iff_eq.mp rawFrame00Block4770_size_checked
            have hh := of_decide_eq_true rawFrame00Block4771_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4771[255]!).singletonWord<(rawFrame00Block4772[0]!).singletonWord
            have hs : rawFrame00Block4771.size=256 := beq_iff_eq.mp rawFrame00Block4771_size_checked
            have hh := of_decide_eq_true rawFrame00Block4772_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4772[255]!).singletonWord<(rawFrame00Block4773[0]!).singletonWord
            have hs : rawFrame00Block4772.size=256 := beq_iff_eq.mp rawFrame00Block4772_size_checked
            have hh := of_decide_eq_true rawFrame00Block4773_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4773[255]!).singletonWord<(rawFrame00Block4774[0]!).singletonWord
            have hs : rawFrame00Block4773.size=256 := beq_iff_eq.mp rawFrame00Block4773_size_checked
            have hh := of_decide_eq_true rawFrame00Block4774_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4774[255]!).singletonWord<(rawFrame00Block4775[0]!).singletonWord
            have hs : rawFrame00Block4774.size=256 := beq_iff_eq.mp rawFrame00Block4774_size_checked
            have hh := of_decide_eq_true rawFrame00Block4775_boundary_checked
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
            change (rawFrame00Block4775[255]!).singletonWord<(rawFrame00Block4776[0]!).singletonWord
            have hs : rawFrame00Block4775.size=256 := beq_iff_eq.mp rawFrame00Block4775_size_checked
            have hh := of_decide_eq_true rawFrame00Block4776_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4776[255]!).singletonWord<(rawFrame00Block4777[0]!).singletonWord
            have hs : rawFrame00Block4776.size=256 := beq_iff_eq.mp rawFrame00Block4776_size_checked
            have hh := of_decide_eq_true rawFrame00Block4777_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4777[255]!).singletonWord<(rawFrame00Block4778[0]!).singletonWord
            have hs : rawFrame00Block4777.size=256 := beq_iff_eq.mp rawFrame00Block4777_size_checked
            have hh := of_decide_eq_true rawFrame00Block4778_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4778[255]!).singletonWord<(rawFrame00Block4779[0]!).singletonWord
            have hs : rawFrame00Block4778.size=256 := beq_iff_eq.mp rawFrame00Block4778_size_checked
            have hh := of_decide_eq_true rawFrame00Block4779_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4779[255]!).singletonWord<(rawFrame00Block4780[0]!).singletonWord
            have hs : rawFrame00Block4779.size=256 := beq_iff_eq.mp rawFrame00Block4779_size_checked
            have hh := of_decide_eq_true rawFrame00Block4780_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4780[255]!).singletonWord<(rawFrame00Block4781[0]!).singletonWord
            have hs : rawFrame00Block4780.size=256 := beq_iff_eq.mp rawFrame00Block4780_size_checked
            have hh := of_decide_eq_true rawFrame00Block4781_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4781[255]!).singletonWord<(rawFrame00Block4782[0]!).singletonWord
            have hs : rawFrame00Block4781.size=256 := beq_iff_eq.mp rawFrame00Block4781_size_checked
            have hh := of_decide_eq_true rawFrame00Block4782_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4782[255]!).singletonWord<(rawFrame00Block4783[0]!).singletonWord
            have hs : rawFrame00Block4782.size=256 := beq_iff_eq.mp rawFrame00Block4782_size_checked
            have hh := of_decide_eq_true rawFrame00Block4783_boundary_checked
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
            change (rawFrame00Block4783[255]!).singletonWord<(rawFrame00Block4784[0]!).singletonWord
            have hs : rawFrame00Block4783.size=256 := beq_iff_eq.mp rawFrame00Block4783_size_checked
            have hh := of_decide_eq_true rawFrame00Block4784_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4784[255]!).singletonWord<(rawFrame00Block4785[0]!).singletonWord
            have hs : rawFrame00Block4784.size=256 := beq_iff_eq.mp rawFrame00Block4784_size_checked
            have hh := of_decide_eq_true rawFrame00Block4785_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4785[255]!).singletonWord<(rawFrame00Block4786[0]!).singletonWord
            have hs : rawFrame00Block4785.size=256 := beq_iff_eq.mp rawFrame00Block4785_size_checked
            have hh := of_decide_eq_true rawFrame00Block4786_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4786[255]!).singletonWord<(rawFrame00Block4787[0]!).singletonWord
            have hs : rawFrame00Block4786.size=256 := beq_iff_eq.mp rawFrame00Block4786_size_checked
            have hh := of_decide_eq_true rawFrame00Block4787_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4787[255]!).singletonWord<(rawFrame00Block4788[0]!).singletonWord
            have hs : rawFrame00Block4787.size=256 := beq_iff_eq.mp rawFrame00Block4787_size_checked
            have hh := of_decide_eq_true rawFrame00Block4788_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4788[255]!).singletonWord<(rawFrame00Block4789[0]!).singletonWord
            have hs : rawFrame00Block4788.size=256 := beq_iff_eq.mp rawFrame00Block4788_size_checked
            have hh := of_decide_eq_true rawFrame00Block4789_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4789[255]!).singletonWord<(rawFrame00Block4790[0]!).singletonWord
            have hs : rawFrame00Block4789.size=256 := beq_iff_eq.mp rawFrame00Block4789_size_checked
            have hh := of_decide_eq_true rawFrame00Block4790_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4790[255]!).singletonWord<(rawFrame00Block4791[0]!).singletonWord
            have hs : rawFrame00Block4790.size=256 := beq_iff_eq.mp rawFrame00Block4790_size_checked
            have hh := of_decide_eq_true rawFrame00Block4791_boundary_checked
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
            change (rawFrame00Block4791[255]!).singletonWord<(rawFrame00Block4792[0]!).singletonWord
            have hs : rawFrame00Block4791.size=256 := beq_iff_eq.mp rawFrame00Block4791_size_checked
            have hh := of_decide_eq_true rawFrame00Block4792_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4792[255]!).singletonWord<(rawFrame00Block4793[0]!).singletonWord
            have hs : rawFrame00Block4792.size=256 := beq_iff_eq.mp rawFrame00Block4792_size_checked
            have hh := of_decide_eq_true rawFrame00Block4793_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4793[255]!).singletonWord<(rawFrame00Block4794[0]!).singletonWord
            have hs : rawFrame00Block4793.size=256 := beq_iff_eq.mp rawFrame00Block4793_size_checked
            have hh := of_decide_eq_true rawFrame00Block4794_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4794[255]!).singletonWord<(rawFrame00Block4795[0]!).singletonWord
            have hs : rawFrame00Block4794.size=256 := beq_iff_eq.mp rawFrame00Block4794_size_checked
            have hh := of_decide_eq_true rawFrame00Block4795_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4795[255]!).singletonWord<(rawFrame00Block4796[0]!).singletonWord
            have hs : rawFrame00Block4795.size=256 := beq_iff_eq.mp rawFrame00Block4795_size_checked
            have hh := of_decide_eq_true rawFrame00Block4796_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4796[255]!).singletonWord<(rawFrame00Block4797[0]!).singletonWord
            have hs : rawFrame00Block4796.size=256 := beq_iff_eq.mp rawFrame00Block4796_size_checked
            have hh := of_decide_eq_true rawFrame00Block4797_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4797[255]!).singletonWord<(rawFrame00Block4798[0]!).singletonWord
            have hs : rawFrame00Block4797.size=256 := beq_iff_eq.mp rawFrame00Block4797_size_checked
            have hh := of_decide_eq_true rawFrame00Block4798_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4798[255]!).singletonWord<(rawFrame00Block4799[0]!).singletonWord
            have hs : rawFrame00Block4798.size=256 := beq_iff_eq.mp rawFrame00Block4798_size_checked
            have hh := of_decide_eq_true rawFrame00Block4799_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00149_checked
#print axioms RawPart00149_size
#print axioms RawPart00149_boundary

end TanukiP62.RawSyndromeCover.CertificateData

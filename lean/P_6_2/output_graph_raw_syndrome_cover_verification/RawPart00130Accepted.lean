import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00130Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part130Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part129Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00130_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00130Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4160=true
              exact rawFrame00Block4160_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4161=true
              exact rawFrame00Block4161_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4162=true
              exact rawFrame00Block4162_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4163=true
              exact rawFrame00Block4163_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4164=true
              exact rawFrame00Block4164_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4165=true
              exact rawFrame00Block4165_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4166=true
              exact rawFrame00Block4166_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4167=true
              exact rawFrame00Block4167_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4168=true
              exact rawFrame00Block4168_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4169=true
              exact rawFrame00Block4169_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4170=true
              exact rawFrame00Block4170_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4171=true
              exact rawFrame00Block4171_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4172=true
              exact rawFrame00Block4172_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4173=true
              exact rawFrame00Block4173_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4174=true
              exact rawFrame00Block4174_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4175=true
              exact rawFrame00Block4175_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4176=true
              exact rawFrame00Block4176_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4177=true
              exact rawFrame00Block4177_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4178=true
              exact rawFrame00Block4178_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4179=true
              exact rawFrame00Block4179_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4180=true
              exact rawFrame00Block4180_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4181=true
              exact rawFrame00Block4181_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4182=true
              exact rawFrame00Block4182_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4183=true
              exact rawFrame00Block4183_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4184=true
              exact rawFrame00Block4184_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4185=true
              exact rawFrame00Block4185_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4186=true
              exact rawFrame00Block4186_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4187=true
              exact rawFrame00Block4187_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4188=true
              exact rawFrame00Block4188_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4189=true
              exact rawFrame00Block4189_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4190=true
              exact rawFrame00Block4190_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4191=true
              exact rawFrame00Block4191_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00130Lookup b)=true
    rw [show rawPart00130Lookup b=#[] by simp only [rawPart00130Lookup,if_neg hc]]
    rfl

theorem RawPart00130_size (b : Nat) (hb : b<32) : (rawPart00130Lookup b).size=min 256 (1562275-256*(4160+b)) := by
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
              change rawFrame00Block4160.size=min 256 (1562275-256*(4160+0))
              have he : min 256 (1562275-256*(4160+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4160_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4161.size=min 256 (1562275-256*(4160+1))
              have he : min 256 (1562275-256*(4160+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4161_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4162.size=min 256 (1562275-256*(4160+2))
              have he : min 256 (1562275-256*(4160+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4162_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4163.size=min 256 (1562275-256*(4160+3))
              have he : min 256 (1562275-256*(4160+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4163_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4164.size=min 256 (1562275-256*(4160+4))
              have he : min 256 (1562275-256*(4160+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4164_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4165.size=min 256 (1562275-256*(4160+5))
              have he : min 256 (1562275-256*(4160+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4165_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4166.size=min 256 (1562275-256*(4160+6))
              have he : min 256 (1562275-256*(4160+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4166_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4167.size=min 256 (1562275-256*(4160+7))
              have he : min 256 (1562275-256*(4160+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4167_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4168.size=min 256 (1562275-256*(4160+8))
              have he : min 256 (1562275-256*(4160+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4168_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4169.size=min 256 (1562275-256*(4160+9))
              have he : min 256 (1562275-256*(4160+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4169_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4170.size=min 256 (1562275-256*(4160+10))
              have he : min 256 (1562275-256*(4160+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4170_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4171.size=min 256 (1562275-256*(4160+11))
              have he : min 256 (1562275-256*(4160+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4171_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4172.size=min 256 (1562275-256*(4160+12))
              have he : min 256 (1562275-256*(4160+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4172_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4173.size=min 256 (1562275-256*(4160+13))
              have he : min 256 (1562275-256*(4160+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4173_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4174.size=min 256 (1562275-256*(4160+14))
              have he : min 256 (1562275-256*(4160+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4174_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4175.size=min 256 (1562275-256*(4160+15))
              have he : min 256 (1562275-256*(4160+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4175_size_checked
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
              change rawFrame00Block4176.size=min 256 (1562275-256*(4160+16))
              have he : min 256 (1562275-256*(4160+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4176_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4177.size=min 256 (1562275-256*(4160+17))
              have he : min 256 (1562275-256*(4160+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4177_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4178.size=min 256 (1562275-256*(4160+18))
              have he : min 256 (1562275-256*(4160+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4178_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4179.size=min 256 (1562275-256*(4160+19))
              have he : min 256 (1562275-256*(4160+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4179_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4180.size=min 256 (1562275-256*(4160+20))
              have he : min 256 (1562275-256*(4160+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4180_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4181.size=min 256 (1562275-256*(4160+21))
              have he : min 256 (1562275-256*(4160+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4181_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4182.size=min 256 (1562275-256*(4160+22))
              have he : min 256 (1562275-256*(4160+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4182_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4183.size=min 256 (1562275-256*(4160+23))
              have he : min 256 (1562275-256*(4160+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4183_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4184.size=min 256 (1562275-256*(4160+24))
              have he : min 256 (1562275-256*(4160+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4184_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4185.size=min 256 (1562275-256*(4160+25))
              have he : min 256 (1562275-256*(4160+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4185_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4186.size=min 256 (1562275-256*(4160+26))
              have he : min 256 (1562275-256*(4160+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4186_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4187.size=min 256 (1562275-256*(4160+27))
              have he : min 256 (1562275-256*(4160+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4187_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4188.size=min 256 (1562275-256*(4160+28))
              have he : min 256 (1562275-256*(4160+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4188_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4189.size=min 256 (1562275-256*(4160+29))
              have he : min 256 (1562275-256*(4160+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4189_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4190.size=min 256 (1562275-256*(4160+30))
              have he : min 256 (1562275-256*(4160+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4190_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4191.size=min 256 (1562275-256*(4160+31))
              have he : min 256 (1562275-256*(4160+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4191_size_checked
  ·
    have he : 1562275≤256*(4160+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00130Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00130_boundary (b : Nat) (hb : b<32) (hpos : 0<4160+b) (hactive : 256*(4160+b)<1562275) :
    ((if b=0 then rawPart00130Previous else rawPart00130Lookup (b-1))[255]!).singletonWord <
      ((rawPart00130Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4159[255]!).singletonWord<(rawFrame00Block4160[0]!).singletonWord
            have hs : rawFrame00Block4159.size=256 := beq_iff_eq.mp rawFrame00Block4159_size_checked
            have hh := of_decide_eq_true rawFrame00Block4160_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4160[255]!).singletonWord<(rawFrame00Block4161[0]!).singletonWord
            have hs : rawFrame00Block4160.size=256 := beq_iff_eq.mp rawFrame00Block4160_size_checked
            have hh := of_decide_eq_true rawFrame00Block4161_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4161[255]!).singletonWord<(rawFrame00Block4162[0]!).singletonWord
            have hs : rawFrame00Block4161.size=256 := beq_iff_eq.mp rawFrame00Block4161_size_checked
            have hh := of_decide_eq_true rawFrame00Block4162_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4162[255]!).singletonWord<(rawFrame00Block4163[0]!).singletonWord
            have hs : rawFrame00Block4162.size=256 := beq_iff_eq.mp rawFrame00Block4162_size_checked
            have hh := of_decide_eq_true rawFrame00Block4163_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4163[255]!).singletonWord<(rawFrame00Block4164[0]!).singletonWord
            have hs : rawFrame00Block4163.size=256 := beq_iff_eq.mp rawFrame00Block4163_size_checked
            have hh := of_decide_eq_true rawFrame00Block4164_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4164[255]!).singletonWord<(rawFrame00Block4165[0]!).singletonWord
            have hs : rawFrame00Block4164.size=256 := beq_iff_eq.mp rawFrame00Block4164_size_checked
            have hh := of_decide_eq_true rawFrame00Block4165_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4165[255]!).singletonWord<(rawFrame00Block4166[0]!).singletonWord
            have hs : rawFrame00Block4165.size=256 := beq_iff_eq.mp rawFrame00Block4165_size_checked
            have hh := of_decide_eq_true rawFrame00Block4166_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4166[255]!).singletonWord<(rawFrame00Block4167[0]!).singletonWord
            have hs : rawFrame00Block4166.size=256 := beq_iff_eq.mp rawFrame00Block4166_size_checked
            have hh := of_decide_eq_true rawFrame00Block4167_boundary_checked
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
            change (rawFrame00Block4167[255]!).singletonWord<(rawFrame00Block4168[0]!).singletonWord
            have hs : rawFrame00Block4167.size=256 := beq_iff_eq.mp rawFrame00Block4167_size_checked
            have hh := of_decide_eq_true rawFrame00Block4168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4168[255]!).singletonWord<(rawFrame00Block4169[0]!).singletonWord
            have hs : rawFrame00Block4168.size=256 := beq_iff_eq.mp rawFrame00Block4168_size_checked
            have hh := of_decide_eq_true rawFrame00Block4169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4169[255]!).singletonWord<(rawFrame00Block4170[0]!).singletonWord
            have hs : rawFrame00Block4169.size=256 := beq_iff_eq.mp rawFrame00Block4169_size_checked
            have hh := of_decide_eq_true rawFrame00Block4170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4170[255]!).singletonWord<(rawFrame00Block4171[0]!).singletonWord
            have hs : rawFrame00Block4170.size=256 := beq_iff_eq.mp rawFrame00Block4170_size_checked
            have hh := of_decide_eq_true rawFrame00Block4171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4171[255]!).singletonWord<(rawFrame00Block4172[0]!).singletonWord
            have hs : rawFrame00Block4171.size=256 := beq_iff_eq.mp rawFrame00Block4171_size_checked
            have hh := of_decide_eq_true rawFrame00Block4172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4172[255]!).singletonWord<(rawFrame00Block4173[0]!).singletonWord
            have hs : rawFrame00Block4172.size=256 := beq_iff_eq.mp rawFrame00Block4172_size_checked
            have hh := of_decide_eq_true rawFrame00Block4173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4173[255]!).singletonWord<(rawFrame00Block4174[0]!).singletonWord
            have hs : rawFrame00Block4173.size=256 := beq_iff_eq.mp rawFrame00Block4173_size_checked
            have hh := of_decide_eq_true rawFrame00Block4174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4174[255]!).singletonWord<(rawFrame00Block4175[0]!).singletonWord
            have hs : rawFrame00Block4174.size=256 := beq_iff_eq.mp rawFrame00Block4174_size_checked
            have hh := of_decide_eq_true rawFrame00Block4175_boundary_checked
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
            change (rawFrame00Block4175[255]!).singletonWord<(rawFrame00Block4176[0]!).singletonWord
            have hs : rawFrame00Block4175.size=256 := beq_iff_eq.mp rawFrame00Block4175_size_checked
            have hh := of_decide_eq_true rawFrame00Block4176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4176[255]!).singletonWord<(rawFrame00Block4177[0]!).singletonWord
            have hs : rawFrame00Block4176.size=256 := beq_iff_eq.mp rawFrame00Block4176_size_checked
            have hh := of_decide_eq_true rawFrame00Block4177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4177[255]!).singletonWord<(rawFrame00Block4178[0]!).singletonWord
            have hs : rawFrame00Block4177.size=256 := beq_iff_eq.mp rawFrame00Block4177_size_checked
            have hh := of_decide_eq_true rawFrame00Block4178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4178[255]!).singletonWord<(rawFrame00Block4179[0]!).singletonWord
            have hs : rawFrame00Block4178.size=256 := beq_iff_eq.mp rawFrame00Block4178_size_checked
            have hh := of_decide_eq_true rawFrame00Block4179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4179[255]!).singletonWord<(rawFrame00Block4180[0]!).singletonWord
            have hs : rawFrame00Block4179.size=256 := beq_iff_eq.mp rawFrame00Block4179_size_checked
            have hh := of_decide_eq_true rawFrame00Block4180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4180[255]!).singletonWord<(rawFrame00Block4181[0]!).singletonWord
            have hs : rawFrame00Block4180.size=256 := beq_iff_eq.mp rawFrame00Block4180_size_checked
            have hh := of_decide_eq_true rawFrame00Block4181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4181[255]!).singletonWord<(rawFrame00Block4182[0]!).singletonWord
            have hs : rawFrame00Block4181.size=256 := beq_iff_eq.mp rawFrame00Block4181_size_checked
            have hh := of_decide_eq_true rawFrame00Block4182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4182[255]!).singletonWord<(rawFrame00Block4183[0]!).singletonWord
            have hs : rawFrame00Block4182.size=256 := beq_iff_eq.mp rawFrame00Block4182_size_checked
            have hh := of_decide_eq_true rawFrame00Block4183_boundary_checked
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
            change (rawFrame00Block4183[255]!).singletonWord<(rawFrame00Block4184[0]!).singletonWord
            have hs : rawFrame00Block4183.size=256 := beq_iff_eq.mp rawFrame00Block4183_size_checked
            have hh := of_decide_eq_true rawFrame00Block4184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4184[255]!).singletonWord<(rawFrame00Block4185[0]!).singletonWord
            have hs : rawFrame00Block4184.size=256 := beq_iff_eq.mp rawFrame00Block4184_size_checked
            have hh := of_decide_eq_true rawFrame00Block4185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4185[255]!).singletonWord<(rawFrame00Block4186[0]!).singletonWord
            have hs : rawFrame00Block4185.size=256 := beq_iff_eq.mp rawFrame00Block4185_size_checked
            have hh := of_decide_eq_true rawFrame00Block4186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4186[255]!).singletonWord<(rawFrame00Block4187[0]!).singletonWord
            have hs : rawFrame00Block4186.size=256 := beq_iff_eq.mp rawFrame00Block4186_size_checked
            have hh := of_decide_eq_true rawFrame00Block4187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4187[255]!).singletonWord<(rawFrame00Block4188[0]!).singletonWord
            have hs : rawFrame00Block4187.size=256 := beq_iff_eq.mp rawFrame00Block4187_size_checked
            have hh := of_decide_eq_true rawFrame00Block4188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4188[255]!).singletonWord<(rawFrame00Block4189[0]!).singletonWord
            have hs : rawFrame00Block4188.size=256 := beq_iff_eq.mp rawFrame00Block4188_size_checked
            have hh := of_decide_eq_true rawFrame00Block4189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4189[255]!).singletonWord<(rawFrame00Block4190[0]!).singletonWord
            have hs : rawFrame00Block4189.size=256 := beq_iff_eq.mp rawFrame00Block4189_size_checked
            have hh := of_decide_eq_true rawFrame00Block4190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4190[255]!).singletonWord<(rawFrame00Block4191[0]!).singletonWord
            have hs : rawFrame00Block4190.size=256 := beq_iff_eq.mp rawFrame00Block4190_size_checked
            have hh := of_decide_eq_true rawFrame00Block4191_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00130_checked
#print axioms RawPart00130_size
#print axioms RawPart00130_boundary

end TanukiP62.RawSyndromeCover.CertificateData

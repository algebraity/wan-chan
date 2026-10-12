import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00133Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part133Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part132Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00133_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00133Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4256=true
              exact rawFrame00Block4256_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4257=true
              exact rawFrame00Block4257_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4258=true
              exact rawFrame00Block4258_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4259=true
              exact rawFrame00Block4259_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4260=true
              exact rawFrame00Block4260_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4261=true
              exact rawFrame00Block4261_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4262=true
              exact rawFrame00Block4262_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4263=true
              exact rawFrame00Block4263_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4264=true
              exact rawFrame00Block4264_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4265=true
              exact rawFrame00Block4265_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4266=true
              exact rawFrame00Block4266_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4267=true
              exact rawFrame00Block4267_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4268=true
              exact rawFrame00Block4268_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4269=true
              exact rawFrame00Block4269_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4270=true
              exact rawFrame00Block4270_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4271=true
              exact rawFrame00Block4271_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4272=true
              exact rawFrame00Block4272_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4273=true
              exact rawFrame00Block4273_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4274=true
              exact rawFrame00Block4274_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4275=true
              exact rawFrame00Block4275_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4276=true
              exact rawFrame00Block4276_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4277=true
              exact rawFrame00Block4277_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4278=true
              exact rawFrame00Block4278_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4279=true
              exact rawFrame00Block4279_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4280=true
              exact rawFrame00Block4280_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4281=true
              exact rawFrame00Block4281_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4282=true
              exact rawFrame00Block4282_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4283=true
              exact rawFrame00Block4283_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4284=true
              exact rawFrame00Block4284_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4285=true
              exact rawFrame00Block4285_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4286=true
              exact rawFrame00Block4286_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4287=true
              exact rawFrame00Block4287_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00133Lookup b)=true
    rw [show rawPart00133Lookup b=#[] by simp only [rawPart00133Lookup,if_neg hc]]
    rfl

theorem RawPart00133_size (b : Nat) (hb : b<32) : (rawPart00133Lookup b).size=min 256 (1562275-256*(4256+b)) := by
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
              change rawFrame00Block4256.size=min 256 (1562275-256*(4256+0))
              have he : min 256 (1562275-256*(4256+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4256_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4257.size=min 256 (1562275-256*(4256+1))
              have he : min 256 (1562275-256*(4256+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4257_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4258.size=min 256 (1562275-256*(4256+2))
              have he : min 256 (1562275-256*(4256+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4258_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4259.size=min 256 (1562275-256*(4256+3))
              have he : min 256 (1562275-256*(4256+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4259_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4260.size=min 256 (1562275-256*(4256+4))
              have he : min 256 (1562275-256*(4256+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4260_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4261.size=min 256 (1562275-256*(4256+5))
              have he : min 256 (1562275-256*(4256+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4261_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4262.size=min 256 (1562275-256*(4256+6))
              have he : min 256 (1562275-256*(4256+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4262_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4263.size=min 256 (1562275-256*(4256+7))
              have he : min 256 (1562275-256*(4256+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4263_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4264.size=min 256 (1562275-256*(4256+8))
              have he : min 256 (1562275-256*(4256+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4264_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4265.size=min 256 (1562275-256*(4256+9))
              have he : min 256 (1562275-256*(4256+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4265_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4266.size=min 256 (1562275-256*(4256+10))
              have he : min 256 (1562275-256*(4256+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4266_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4267.size=min 256 (1562275-256*(4256+11))
              have he : min 256 (1562275-256*(4256+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4267_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4268.size=min 256 (1562275-256*(4256+12))
              have he : min 256 (1562275-256*(4256+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4268_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4269.size=min 256 (1562275-256*(4256+13))
              have he : min 256 (1562275-256*(4256+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4269_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4270.size=min 256 (1562275-256*(4256+14))
              have he : min 256 (1562275-256*(4256+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4270_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4271.size=min 256 (1562275-256*(4256+15))
              have he : min 256 (1562275-256*(4256+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4271_size_checked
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
              change rawFrame00Block4272.size=min 256 (1562275-256*(4256+16))
              have he : min 256 (1562275-256*(4256+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4272_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4273.size=min 256 (1562275-256*(4256+17))
              have he : min 256 (1562275-256*(4256+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4273_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4274.size=min 256 (1562275-256*(4256+18))
              have he : min 256 (1562275-256*(4256+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4274_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4275.size=min 256 (1562275-256*(4256+19))
              have he : min 256 (1562275-256*(4256+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4275_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4276.size=min 256 (1562275-256*(4256+20))
              have he : min 256 (1562275-256*(4256+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4276_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4277.size=min 256 (1562275-256*(4256+21))
              have he : min 256 (1562275-256*(4256+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4277_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4278.size=min 256 (1562275-256*(4256+22))
              have he : min 256 (1562275-256*(4256+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4278_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4279.size=min 256 (1562275-256*(4256+23))
              have he : min 256 (1562275-256*(4256+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4279_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4280.size=min 256 (1562275-256*(4256+24))
              have he : min 256 (1562275-256*(4256+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4280_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4281.size=min 256 (1562275-256*(4256+25))
              have he : min 256 (1562275-256*(4256+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4281_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4282.size=min 256 (1562275-256*(4256+26))
              have he : min 256 (1562275-256*(4256+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4282_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4283.size=min 256 (1562275-256*(4256+27))
              have he : min 256 (1562275-256*(4256+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4283_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4284.size=min 256 (1562275-256*(4256+28))
              have he : min 256 (1562275-256*(4256+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4284_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4285.size=min 256 (1562275-256*(4256+29))
              have he : min 256 (1562275-256*(4256+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4285_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4286.size=min 256 (1562275-256*(4256+30))
              have he : min 256 (1562275-256*(4256+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4286_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4287.size=min 256 (1562275-256*(4256+31))
              have he : min 256 (1562275-256*(4256+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4287_size_checked
  ·
    have he : 1562275≤256*(4256+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00133Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00133_boundary (b : Nat) (hb : b<32) (hpos : 0<4256+b) (hactive : 256*(4256+b)<1562275) :
    ((if b=0 then rawPart00133Previous else rawPart00133Lookup (b-1))[255]!).singletonWord <
      ((rawPart00133Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4255[255]!).singletonWord<(rawFrame00Block4256[0]!).singletonWord
            have hs : rawFrame00Block4255.size=256 := beq_iff_eq.mp rawFrame00Block4255_size_checked
            have hh := of_decide_eq_true rawFrame00Block4256_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4256[255]!).singletonWord<(rawFrame00Block4257[0]!).singletonWord
            have hs : rawFrame00Block4256.size=256 := beq_iff_eq.mp rawFrame00Block4256_size_checked
            have hh := of_decide_eq_true rawFrame00Block4257_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4257[255]!).singletonWord<(rawFrame00Block4258[0]!).singletonWord
            have hs : rawFrame00Block4257.size=256 := beq_iff_eq.mp rawFrame00Block4257_size_checked
            have hh := of_decide_eq_true rawFrame00Block4258_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4258[255]!).singletonWord<(rawFrame00Block4259[0]!).singletonWord
            have hs : rawFrame00Block4258.size=256 := beq_iff_eq.mp rawFrame00Block4258_size_checked
            have hh := of_decide_eq_true rawFrame00Block4259_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4259[255]!).singletonWord<(rawFrame00Block4260[0]!).singletonWord
            have hs : rawFrame00Block4259.size=256 := beq_iff_eq.mp rawFrame00Block4259_size_checked
            have hh := of_decide_eq_true rawFrame00Block4260_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4260[255]!).singletonWord<(rawFrame00Block4261[0]!).singletonWord
            have hs : rawFrame00Block4260.size=256 := beq_iff_eq.mp rawFrame00Block4260_size_checked
            have hh := of_decide_eq_true rawFrame00Block4261_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4261[255]!).singletonWord<(rawFrame00Block4262[0]!).singletonWord
            have hs : rawFrame00Block4261.size=256 := beq_iff_eq.mp rawFrame00Block4261_size_checked
            have hh := of_decide_eq_true rawFrame00Block4262_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4262[255]!).singletonWord<(rawFrame00Block4263[0]!).singletonWord
            have hs : rawFrame00Block4262.size=256 := beq_iff_eq.mp rawFrame00Block4262_size_checked
            have hh := of_decide_eq_true rawFrame00Block4263_boundary_checked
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
            change (rawFrame00Block4263[255]!).singletonWord<(rawFrame00Block4264[0]!).singletonWord
            have hs : rawFrame00Block4263.size=256 := beq_iff_eq.mp rawFrame00Block4263_size_checked
            have hh := of_decide_eq_true rawFrame00Block4264_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4264[255]!).singletonWord<(rawFrame00Block4265[0]!).singletonWord
            have hs : rawFrame00Block4264.size=256 := beq_iff_eq.mp rawFrame00Block4264_size_checked
            have hh := of_decide_eq_true rawFrame00Block4265_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4265[255]!).singletonWord<(rawFrame00Block4266[0]!).singletonWord
            have hs : rawFrame00Block4265.size=256 := beq_iff_eq.mp rawFrame00Block4265_size_checked
            have hh := of_decide_eq_true rawFrame00Block4266_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4266[255]!).singletonWord<(rawFrame00Block4267[0]!).singletonWord
            have hs : rawFrame00Block4266.size=256 := beq_iff_eq.mp rawFrame00Block4266_size_checked
            have hh := of_decide_eq_true rawFrame00Block4267_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4267[255]!).singletonWord<(rawFrame00Block4268[0]!).singletonWord
            have hs : rawFrame00Block4267.size=256 := beq_iff_eq.mp rawFrame00Block4267_size_checked
            have hh := of_decide_eq_true rawFrame00Block4268_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4268[255]!).singletonWord<(rawFrame00Block4269[0]!).singletonWord
            have hs : rawFrame00Block4268.size=256 := beq_iff_eq.mp rawFrame00Block4268_size_checked
            have hh := of_decide_eq_true rawFrame00Block4269_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4269[255]!).singletonWord<(rawFrame00Block4270[0]!).singletonWord
            have hs : rawFrame00Block4269.size=256 := beq_iff_eq.mp rawFrame00Block4269_size_checked
            have hh := of_decide_eq_true rawFrame00Block4270_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4270[255]!).singletonWord<(rawFrame00Block4271[0]!).singletonWord
            have hs : rawFrame00Block4270.size=256 := beq_iff_eq.mp rawFrame00Block4270_size_checked
            have hh := of_decide_eq_true rawFrame00Block4271_boundary_checked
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
            change (rawFrame00Block4271[255]!).singletonWord<(rawFrame00Block4272[0]!).singletonWord
            have hs : rawFrame00Block4271.size=256 := beq_iff_eq.mp rawFrame00Block4271_size_checked
            have hh := of_decide_eq_true rawFrame00Block4272_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4272[255]!).singletonWord<(rawFrame00Block4273[0]!).singletonWord
            have hs : rawFrame00Block4272.size=256 := beq_iff_eq.mp rawFrame00Block4272_size_checked
            have hh := of_decide_eq_true rawFrame00Block4273_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4273[255]!).singletonWord<(rawFrame00Block4274[0]!).singletonWord
            have hs : rawFrame00Block4273.size=256 := beq_iff_eq.mp rawFrame00Block4273_size_checked
            have hh := of_decide_eq_true rawFrame00Block4274_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4274[255]!).singletonWord<(rawFrame00Block4275[0]!).singletonWord
            have hs : rawFrame00Block4274.size=256 := beq_iff_eq.mp rawFrame00Block4274_size_checked
            have hh := of_decide_eq_true rawFrame00Block4275_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4275[255]!).singletonWord<(rawFrame00Block4276[0]!).singletonWord
            have hs : rawFrame00Block4275.size=256 := beq_iff_eq.mp rawFrame00Block4275_size_checked
            have hh := of_decide_eq_true rawFrame00Block4276_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4276[255]!).singletonWord<(rawFrame00Block4277[0]!).singletonWord
            have hs : rawFrame00Block4276.size=256 := beq_iff_eq.mp rawFrame00Block4276_size_checked
            have hh := of_decide_eq_true rawFrame00Block4277_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4277[255]!).singletonWord<(rawFrame00Block4278[0]!).singletonWord
            have hs : rawFrame00Block4277.size=256 := beq_iff_eq.mp rawFrame00Block4277_size_checked
            have hh := of_decide_eq_true rawFrame00Block4278_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4278[255]!).singletonWord<(rawFrame00Block4279[0]!).singletonWord
            have hs : rawFrame00Block4278.size=256 := beq_iff_eq.mp rawFrame00Block4278_size_checked
            have hh := of_decide_eq_true rawFrame00Block4279_boundary_checked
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
            change (rawFrame00Block4279[255]!).singletonWord<(rawFrame00Block4280[0]!).singletonWord
            have hs : rawFrame00Block4279.size=256 := beq_iff_eq.mp rawFrame00Block4279_size_checked
            have hh := of_decide_eq_true rawFrame00Block4280_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4280[255]!).singletonWord<(rawFrame00Block4281[0]!).singletonWord
            have hs : rawFrame00Block4280.size=256 := beq_iff_eq.mp rawFrame00Block4280_size_checked
            have hh := of_decide_eq_true rawFrame00Block4281_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4281[255]!).singletonWord<(rawFrame00Block4282[0]!).singletonWord
            have hs : rawFrame00Block4281.size=256 := beq_iff_eq.mp rawFrame00Block4281_size_checked
            have hh := of_decide_eq_true rawFrame00Block4282_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4282[255]!).singletonWord<(rawFrame00Block4283[0]!).singletonWord
            have hs : rawFrame00Block4282.size=256 := beq_iff_eq.mp rawFrame00Block4282_size_checked
            have hh := of_decide_eq_true rawFrame00Block4283_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4283[255]!).singletonWord<(rawFrame00Block4284[0]!).singletonWord
            have hs : rawFrame00Block4283.size=256 := beq_iff_eq.mp rawFrame00Block4283_size_checked
            have hh := of_decide_eq_true rawFrame00Block4284_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4284[255]!).singletonWord<(rawFrame00Block4285[0]!).singletonWord
            have hs : rawFrame00Block4284.size=256 := beq_iff_eq.mp rawFrame00Block4284_size_checked
            have hh := of_decide_eq_true rawFrame00Block4285_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4285[255]!).singletonWord<(rawFrame00Block4286[0]!).singletonWord
            have hs : rawFrame00Block4285.size=256 := beq_iff_eq.mp rawFrame00Block4285_size_checked
            have hh := of_decide_eq_true rawFrame00Block4286_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4286[255]!).singletonWord<(rawFrame00Block4287[0]!).singletonWord
            have hs : rawFrame00Block4286.size=256 := beq_iff_eq.mp rawFrame00Block4286_size_checked
            have hh := of_decide_eq_true rawFrame00Block4287_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00133_checked
#print axioms RawPart00133_size
#print axioms RawPart00133_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00141Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part141Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part140Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00141_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00141Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4512=true
              exact rawFrame00Block4512_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4513=true
              exact rawFrame00Block4513_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4514=true
              exact rawFrame00Block4514_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4515=true
              exact rawFrame00Block4515_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4516=true
              exact rawFrame00Block4516_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4517=true
              exact rawFrame00Block4517_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4518=true
              exact rawFrame00Block4518_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4519=true
              exact rawFrame00Block4519_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4520=true
              exact rawFrame00Block4520_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4521=true
              exact rawFrame00Block4521_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4522=true
              exact rawFrame00Block4522_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4523=true
              exact rawFrame00Block4523_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4524=true
              exact rawFrame00Block4524_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4525=true
              exact rawFrame00Block4525_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4526=true
              exact rawFrame00Block4526_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4527=true
              exact rawFrame00Block4527_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4528=true
              exact rawFrame00Block4528_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4529=true
              exact rawFrame00Block4529_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4530=true
              exact rawFrame00Block4530_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4531=true
              exact rawFrame00Block4531_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4532=true
              exact rawFrame00Block4532_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4533=true
              exact rawFrame00Block4533_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4534=true
              exact rawFrame00Block4534_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4535=true
              exact rawFrame00Block4535_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4536=true
              exact rawFrame00Block4536_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4537=true
              exact rawFrame00Block4537_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4538=true
              exact rawFrame00Block4538_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4539=true
              exact rawFrame00Block4539_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4540=true
              exact rawFrame00Block4540_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4541=true
              exact rawFrame00Block4541_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4542=true
              exact rawFrame00Block4542_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4543=true
              exact rawFrame00Block4543_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00141Lookup b)=true
    rw [show rawPart00141Lookup b=#[] by simp only [rawPart00141Lookup,if_neg hc]]
    rfl

theorem RawPart00141_size (b : Nat) (hb : b<32) : (rawPart00141Lookup b).size=min 256 (1562275-256*(4512+b)) := by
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
              change rawFrame00Block4512.size=min 256 (1562275-256*(4512+0))
              have he : min 256 (1562275-256*(4512+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4512_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4513.size=min 256 (1562275-256*(4512+1))
              have he : min 256 (1562275-256*(4512+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4513_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4514.size=min 256 (1562275-256*(4512+2))
              have he : min 256 (1562275-256*(4512+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4514_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4515.size=min 256 (1562275-256*(4512+3))
              have he : min 256 (1562275-256*(4512+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4515_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4516.size=min 256 (1562275-256*(4512+4))
              have he : min 256 (1562275-256*(4512+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4516_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4517.size=min 256 (1562275-256*(4512+5))
              have he : min 256 (1562275-256*(4512+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4517_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4518.size=min 256 (1562275-256*(4512+6))
              have he : min 256 (1562275-256*(4512+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4518_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4519.size=min 256 (1562275-256*(4512+7))
              have he : min 256 (1562275-256*(4512+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4519_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4520.size=min 256 (1562275-256*(4512+8))
              have he : min 256 (1562275-256*(4512+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4520_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4521.size=min 256 (1562275-256*(4512+9))
              have he : min 256 (1562275-256*(4512+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4521_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4522.size=min 256 (1562275-256*(4512+10))
              have he : min 256 (1562275-256*(4512+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4522_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4523.size=min 256 (1562275-256*(4512+11))
              have he : min 256 (1562275-256*(4512+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4523_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4524.size=min 256 (1562275-256*(4512+12))
              have he : min 256 (1562275-256*(4512+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4524_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4525.size=min 256 (1562275-256*(4512+13))
              have he : min 256 (1562275-256*(4512+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4525_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4526.size=min 256 (1562275-256*(4512+14))
              have he : min 256 (1562275-256*(4512+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4526_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4527.size=min 256 (1562275-256*(4512+15))
              have he : min 256 (1562275-256*(4512+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4527_size_checked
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
              change rawFrame00Block4528.size=min 256 (1562275-256*(4512+16))
              have he : min 256 (1562275-256*(4512+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4528_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4529.size=min 256 (1562275-256*(4512+17))
              have he : min 256 (1562275-256*(4512+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4529_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4530.size=min 256 (1562275-256*(4512+18))
              have he : min 256 (1562275-256*(4512+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4530_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4531.size=min 256 (1562275-256*(4512+19))
              have he : min 256 (1562275-256*(4512+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4531_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4532.size=min 256 (1562275-256*(4512+20))
              have he : min 256 (1562275-256*(4512+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4532_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4533.size=min 256 (1562275-256*(4512+21))
              have he : min 256 (1562275-256*(4512+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4533_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4534.size=min 256 (1562275-256*(4512+22))
              have he : min 256 (1562275-256*(4512+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4534_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4535.size=min 256 (1562275-256*(4512+23))
              have he : min 256 (1562275-256*(4512+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4535_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4536.size=min 256 (1562275-256*(4512+24))
              have he : min 256 (1562275-256*(4512+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4536_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4537.size=min 256 (1562275-256*(4512+25))
              have he : min 256 (1562275-256*(4512+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4537_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4538.size=min 256 (1562275-256*(4512+26))
              have he : min 256 (1562275-256*(4512+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4538_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4539.size=min 256 (1562275-256*(4512+27))
              have he : min 256 (1562275-256*(4512+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4539_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4540.size=min 256 (1562275-256*(4512+28))
              have he : min 256 (1562275-256*(4512+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4540_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4541.size=min 256 (1562275-256*(4512+29))
              have he : min 256 (1562275-256*(4512+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4541_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4542.size=min 256 (1562275-256*(4512+30))
              have he : min 256 (1562275-256*(4512+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4542_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4543.size=min 256 (1562275-256*(4512+31))
              have he : min 256 (1562275-256*(4512+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4543_size_checked
  ·
    have he : 1562275≤256*(4512+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00141Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00141_boundary (b : Nat) (hb : b<32) (hpos : 0<4512+b) (hactive : 256*(4512+b)<1562275) :
    ((if b=0 then rawPart00141Previous else rawPart00141Lookup (b-1))[255]!).singletonWord <
      ((rawPart00141Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4511[255]!).singletonWord<(rawFrame00Block4512[0]!).singletonWord
            have hs : rawFrame00Block4511.size=256 := beq_iff_eq.mp rawFrame00Block4511_size_checked
            have hh := of_decide_eq_true rawFrame00Block4512_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4512[255]!).singletonWord<(rawFrame00Block4513[0]!).singletonWord
            have hs : rawFrame00Block4512.size=256 := beq_iff_eq.mp rawFrame00Block4512_size_checked
            have hh := of_decide_eq_true rawFrame00Block4513_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4513[255]!).singletonWord<(rawFrame00Block4514[0]!).singletonWord
            have hs : rawFrame00Block4513.size=256 := beq_iff_eq.mp rawFrame00Block4513_size_checked
            have hh := of_decide_eq_true rawFrame00Block4514_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4514[255]!).singletonWord<(rawFrame00Block4515[0]!).singletonWord
            have hs : rawFrame00Block4514.size=256 := beq_iff_eq.mp rawFrame00Block4514_size_checked
            have hh := of_decide_eq_true rawFrame00Block4515_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4515[255]!).singletonWord<(rawFrame00Block4516[0]!).singletonWord
            have hs : rawFrame00Block4515.size=256 := beq_iff_eq.mp rawFrame00Block4515_size_checked
            have hh := of_decide_eq_true rawFrame00Block4516_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4516[255]!).singletonWord<(rawFrame00Block4517[0]!).singletonWord
            have hs : rawFrame00Block4516.size=256 := beq_iff_eq.mp rawFrame00Block4516_size_checked
            have hh := of_decide_eq_true rawFrame00Block4517_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4517[255]!).singletonWord<(rawFrame00Block4518[0]!).singletonWord
            have hs : rawFrame00Block4517.size=256 := beq_iff_eq.mp rawFrame00Block4517_size_checked
            have hh := of_decide_eq_true rawFrame00Block4518_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4518[255]!).singletonWord<(rawFrame00Block4519[0]!).singletonWord
            have hs : rawFrame00Block4518.size=256 := beq_iff_eq.mp rawFrame00Block4518_size_checked
            have hh := of_decide_eq_true rawFrame00Block4519_boundary_checked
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
            change (rawFrame00Block4519[255]!).singletonWord<(rawFrame00Block4520[0]!).singletonWord
            have hs : rawFrame00Block4519.size=256 := beq_iff_eq.mp rawFrame00Block4519_size_checked
            have hh := of_decide_eq_true rawFrame00Block4520_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4520[255]!).singletonWord<(rawFrame00Block4521[0]!).singletonWord
            have hs : rawFrame00Block4520.size=256 := beq_iff_eq.mp rawFrame00Block4520_size_checked
            have hh := of_decide_eq_true rawFrame00Block4521_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4521[255]!).singletonWord<(rawFrame00Block4522[0]!).singletonWord
            have hs : rawFrame00Block4521.size=256 := beq_iff_eq.mp rawFrame00Block4521_size_checked
            have hh := of_decide_eq_true rawFrame00Block4522_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4522[255]!).singletonWord<(rawFrame00Block4523[0]!).singletonWord
            have hs : rawFrame00Block4522.size=256 := beq_iff_eq.mp rawFrame00Block4522_size_checked
            have hh := of_decide_eq_true rawFrame00Block4523_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4523[255]!).singletonWord<(rawFrame00Block4524[0]!).singletonWord
            have hs : rawFrame00Block4523.size=256 := beq_iff_eq.mp rawFrame00Block4523_size_checked
            have hh := of_decide_eq_true rawFrame00Block4524_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4524[255]!).singletonWord<(rawFrame00Block4525[0]!).singletonWord
            have hs : rawFrame00Block4524.size=256 := beq_iff_eq.mp rawFrame00Block4524_size_checked
            have hh := of_decide_eq_true rawFrame00Block4525_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4525[255]!).singletonWord<(rawFrame00Block4526[0]!).singletonWord
            have hs : rawFrame00Block4525.size=256 := beq_iff_eq.mp rawFrame00Block4525_size_checked
            have hh := of_decide_eq_true rawFrame00Block4526_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4526[255]!).singletonWord<(rawFrame00Block4527[0]!).singletonWord
            have hs : rawFrame00Block4526.size=256 := beq_iff_eq.mp rawFrame00Block4526_size_checked
            have hh := of_decide_eq_true rawFrame00Block4527_boundary_checked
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
            change (rawFrame00Block4527[255]!).singletonWord<(rawFrame00Block4528[0]!).singletonWord
            have hs : rawFrame00Block4527.size=256 := beq_iff_eq.mp rawFrame00Block4527_size_checked
            have hh := of_decide_eq_true rawFrame00Block4528_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4528[255]!).singletonWord<(rawFrame00Block4529[0]!).singletonWord
            have hs : rawFrame00Block4528.size=256 := beq_iff_eq.mp rawFrame00Block4528_size_checked
            have hh := of_decide_eq_true rawFrame00Block4529_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4529[255]!).singletonWord<(rawFrame00Block4530[0]!).singletonWord
            have hs : rawFrame00Block4529.size=256 := beq_iff_eq.mp rawFrame00Block4529_size_checked
            have hh := of_decide_eq_true rawFrame00Block4530_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4530[255]!).singletonWord<(rawFrame00Block4531[0]!).singletonWord
            have hs : rawFrame00Block4530.size=256 := beq_iff_eq.mp rawFrame00Block4530_size_checked
            have hh := of_decide_eq_true rawFrame00Block4531_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4531[255]!).singletonWord<(rawFrame00Block4532[0]!).singletonWord
            have hs : rawFrame00Block4531.size=256 := beq_iff_eq.mp rawFrame00Block4531_size_checked
            have hh := of_decide_eq_true rawFrame00Block4532_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4532[255]!).singletonWord<(rawFrame00Block4533[0]!).singletonWord
            have hs : rawFrame00Block4532.size=256 := beq_iff_eq.mp rawFrame00Block4532_size_checked
            have hh := of_decide_eq_true rawFrame00Block4533_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4533[255]!).singletonWord<(rawFrame00Block4534[0]!).singletonWord
            have hs : rawFrame00Block4533.size=256 := beq_iff_eq.mp rawFrame00Block4533_size_checked
            have hh := of_decide_eq_true rawFrame00Block4534_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4534[255]!).singletonWord<(rawFrame00Block4535[0]!).singletonWord
            have hs : rawFrame00Block4534.size=256 := beq_iff_eq.mp rawFrame00Block4534_size_checked
            have hh := of_decide_eq_true rawFrame00Block4535_boundary_checked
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
            change (rawFrame00Block4535[255]!).singletonWord<(rawFrame00Block4536[0]!).singletonWord
            have hs : rawFrame00Block4535.size=256 := beq_iff_eq.mp rawFrame00Block4535_size_checked
            have hh := of_decide_eq_true rawFrame00Block4536_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4536[255]!).singletonWord<(rawFrame00Block4537[0]!).singletonWord
            have hs : rawFrame00Block4536.size=256 := beq_iff_eq.mp rawFrame00Block4536_size_checked
            have hh := of_decide_eq_true rawFrame00Block4537_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4537[255]!).singletonWord<(rawFrame00Block4538[0]!).singletonWord
            have hs : rawFrame00Block4537.size=256 := beq_iff_eq.mp rawFrame00Block4537_size_checked
            have hh := of_decide_eq_true rawFrame00Block4538_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4538[255]!).singletonWord<(rawFrame00Block4539[0]!).singletonWord
            have hs : rawFrame00Block4538.size=256 := beq_iff_eq.mp rawFrame00Block4538_size_checked
            have hh := of_decide_eq_true rawFrame00Block4539_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4539[255]!).singletonWord<(rawFrame00Block4540[0]!).singletonWord
            have hs : rawFrame00Block4539.size=256 := beq_iff_eq.mp rawFrame00Block4539_size_checked
            have hh := of_decide_eq_true rawFrame00Block4540_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4540[255]!).singletonWord<(rawFrame00Block4541[0]!).singletonWord
            have hs : rawFrame00Block4540.size=256 := beq_iff_eq.mp rawFrame00Block4540_size_checked
            have hh := of_decide_eq_true rawFrame00Block4541_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4541[255]!).singletonWord<(rawFrame00Block4542[0]!).singletonWord
            have hs : rawFrame00Block4541.size=256 := beq_iff_eq.mp rawFrame00Block4541_size_checked
            have hh := of_decide_eq_true rawFrame00Block4542_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4542[255]!).singletonWord<(rawFrame00Block4543[0]!).singletonWord
            have hs : rawFrame00Block4542.size=256 := beq_iff_eq.mp rawFrame00Block4542_size_checked
            have hh := of_decide_eq_true rawFrame00Block4543_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00141_checked
#print axioms RawPart00141_size
#print axioms RawPart00141_boundary

end TanukiP62.RawSyndromeCover.CertificateData

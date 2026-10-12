import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00139Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part139Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part138Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00139_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00139Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4448=true
              exact rawFrame00Block4448_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4449=true
              exact rawFrame00Block4449_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4450=true
              exact rawFrame00Block4450_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4451=true
              exact rawFrame00Block4451_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4452=true
              exact rawFrame00Block4452_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4453=true
              exact rawFrame00Block4453_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4454=true
              exact rawFrame00Block4454_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4455=true
              exact rawFrame00Block4455_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4456=true
              exact rawFrame00Block4456_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4457=true
              exact rawFrame00Block4457_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4458=true
              exact rawFrame00Block4458_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4459=true
              exact rawFrame00Block4459_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4460=true
              exact rawFrame00Block4460_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4461=true
              exact rawFrame00Block4461_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4462=true
              exact rawFrame00Block4462_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4463=true
              exact rawFrame00Block4463_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4464=true
              exact rawFrame00Block4464_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4465=true
              exact rawFrame00Block4465_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4466=true
              exact rawFrame00Block4466_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4467=true
              exact rawFrame00Block4467_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4468=true
              exact rawFrame00Block4468_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4469=true
              exact rawFrame00Block4469_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4470=true
              exact rawFrame00Block4470_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4471=true
              exact rawFrame00Block4471_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4472=true
              exact rawFrame00Block4472_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4473=true
              exact rawFrame00Block4473_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4474=true
              exact rawFrame00Block4474_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4475=true
              exact rawFrame00Block4475_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4476=true
              exact rawFrame00Block4476_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4477=true
              exact rawFrame00Block4477_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4478=true
              exact rawFrame00Block4478_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4479=true
              exact rawFrame00Block4479_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00139Lookup b)=true
    rw [show rawPart00139Lookup b=#[] by simp only [rawPart00139Lookup,if_neg hc]]
    rfl

theorem RawPart00139_size (b : Nat) (hb : b<32) : (rawPart00139Lookup b).size=min 256 (1562275-256*(4448+b)) := by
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
              change rawFrame00Block4448.size=min 256 (1562275-256*(4448+0))
              have he : min 256 (1562275-256*(4448+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4448_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4449.size=min 256 (1562275-256*(4448+1))
              have he : min 256 (1562275-256*(4448+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4449_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4450.size=min 256 (1562275-256*(4448+2))
              have he : min 256 (1562275-256*(4448+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4450_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4451.size=min 256 (1562275-256*(4448+3))
              have he : min 256 (1562275-256*(4448+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4451_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4452.size=min 256 (1562275-256*(4448+4))
              have he : min 256 (1562275-256*(4448+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4452_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4453.size=min 256 (1562275-256*(4448+5))
              have he : min 256 (1562275-256*(4448+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4453_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4454.size=min 256 (1562275-256*(4448+6))
              have he : min 256 (1562275-256*(4448+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4454_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4455.size=min 256 (1562275-256*(4448+7))
              have he : min 256 (1562275-256*(4448+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4455_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4456.size=min 256 (1562275-256*(4448+8))
              have he : min 256 (1562275-256*(4448+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4456_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4457.size=min 256 (1562275-256*(4448+9))
              have he : min 256 (1562275-256*(4448+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4457_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4458.size=min 256 (1562275-256*(4448+10))
              have he : min 256 (1562275-256*(4448+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4458_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4459.size=min 256 (1562275-256*(4448+11))
              have he : min 256 (1562275-256*(4448+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4459_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4460.size=min 256 (1562275-256*(4448+12))
              have he : min 256 (1562275-256*(4448+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4460_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4461.size=min 256 (1562275-256*(4448+13))
              have he : min 256 (1562275-256*(4448+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4461_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4462.size=min 256 (1562275-256*(4448+14))
              have he : min 256 (1562275-256*(4448+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4462_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4463.size=min 256 (1562275-256*(4448+15))
              have he : min 256 (1562275-256*(4448+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4463_size_checked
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
              change rawFrame00Block4464.size=min 256 (1562275-256*(4448+16))
              have he : min 256 (1562275-256*(4448+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4464_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4465.size=min 256 (1562275-256*(4448+17))
              have he : min 256 (1562275-256*(4448+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4465_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4466.size=min 256 (1562275-256*(4448+18))
              have he : min 256 (1562275-256*(4448+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4466_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4467.size=min 256 (1562275-256*(4448+19))
              have he : min 256 (1562275-256*(4448+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4467_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4468.size=min 256 (1562275-256*(4448+20))
              have he : min 256 (1562275-256*(4448+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4468_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4469.size=min 256 (1562275-256*(4448+21))
              have he : min 256 (1562275-256*(4448+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4469_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4470.size=min 256 (1562275-256*(4448+22))
              have he : min 256 (1562275-256*(4448+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4470_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4471.size=min 256 (1562275-256*(4448+23))
              have he : min 256 (1562275-256*(4448+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4471_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4472.size=min 256 (1562275-256*(4448+24))
              have he : min 256 (1562275-256*(4448+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4472_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4473.size=min 256 (1562275-256*(4448+25))
              have he : min 256 (1562275-256*(4448+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4473_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4474.size=min 256 (1562275-256*(4448+26))
              have he : min 256 (1562275-256*(4448+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4474_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4475.size=min 256 (1562275-256*(4448+27))
              have he : min 256 (1562275-256*(4448+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4475_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4476.size=min 256 (1562275-256*(4448+28))
              have he : min 256 (1562275-256*(4448+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4476_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4477.size=min 256 (1562275-256*(4448+29))
              have he : min 256 (1562275-256*(4448+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4477_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4478.size=min 256 (1562275-256*(4448+30))
              have he : min 256 (1562275-256*(4448+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4478_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4479.size=min 256 (1562275-256*(4448+31))
              have he : min 256 (1562275-256*(4448+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4479_size_checked
  ·
    have he : 1562275≤256*(4448+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00139Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00139_boundary (b : Nat) (hb : b<32) (hpos : 0<4448+b) (hactive : 256*(4448+b)<1562275) :
    ((if b=0 then rawPart00139Previous else rawPart00139Lookup (b-1))[255]!).singletonWord <
      ((rawPart00139Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4447[255]!).singletonWord<(rawFrame00Block4448[0]!).singletonWord
            have hs : rawFrame00Block4447.size=256 := beq_iff_eq.mp rawFrame00Block4447_size_checked
            have hh := of_decide_eq_true rawFrame00Block4448_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4448[255]!).singletonWord<(rawFrame00Block4449[0]!).singletonWord
            have hs : rawFrame00Block4448.size=256 := beq_iff_eq.mp rawFrame00Block4448_size_checked
            have hh := of_decide_eq_true rawFrame00Block4449_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4449[255]!).singletonWord<(rawFrame00Block4450[0]!).singletonWord
            have hs : rawFrame00Block4449.size=256 := beq_iff_eq.mp rawFrame00Block4449_size_checked
            have hh := of_decide_eq_true rawFrame00Block4450_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4450[255]!).singletonWord<(rawFrame00Block4451[0]!).singletonWord
            have hs : rawFrame00Block4450.size=256 := beq_iff_eq.mp rawFrame00Block4450_size_checked
            have hh := of_decide_eq_true rawFrame00Block4451_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4451[255]!).singletonWord<(rawFrame00Block4452[0]!).singletonWord
            have hs : rawFrame00Block4451.size=256 := beq_iff_eq.mp rawFrame00Block4451_size_checked
            have hh := of_decide_eq_true rawFrame00Block4452_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4452[255]!).singletonWord<(rawFrame00Block4453[0]!).singletonWord
            have hs : rawFrame00Block4452.size=256 := beq_iff_eq.mp rawFrame00Block4452_size_checked
            have hh := of_decide_eq_true rawFrame00Block4453_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4453[255]!).singletonWord<(rawFrame00Block4454[0]!).singletonWord
            have hs : rawFrame00Block4453.size=256 := beq_iff_eq.mp rawFrame00Block4453_size_checked
            have hh := of_decide_eq_true rawFrame00Block4454_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4454[255]!).singletonWord<(rawFrame00Block4455[0]!).singletonWord
            have hs : rawFrame00Block4454.size=256 := beq_iff_eq.mp rawFrame00Block4454_size_checked
            have hh := of_decide_eq_true rawFrame00Block4455_boundary_checked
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
            change (rawFrame00Block4455[255]!).singletonWord<(rawFrame00Block4456[0]!).singletonWord
            have hs : rawFrame00Block4455.size=256 := beq_iff_eq.mp rawFrame00Block4455_size_checked
            have hh := of_decide_eq_true rawFrame00Block4456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4456[255]!).singletonWord<(rawFrame00Block4457[0]!).singletonWord
            have hs : rawFrame00Block4456.size=256 := beq_iff_eq.mp rawFrame00Block4456_size_checked
            have hh := of_decide_eq_true rawFrame00Block4457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4457[255]!).singletonWord<(rawFrame00Block4458[0]!).singletonWord
            have hs : rawFrame00Block4457.size=256 := beq_iff_eq.mp rawFrame00Block4457_size_checked
            have hh := of_decide_eq_true rawFrame00Block4458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4458[255]!).singletonWord<(rawFrame00Block4459[0]!).singletonWord
            have hs : rawFrame00Block4458.size=256 := beq_iff_eq.mp rawFrame00Block4458_size_checked
            have hh := of_decide_eq_true rawFrame00Block4459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4459[255]!).singletonWord<(rawFrame00Block4460[0]!).singletonWord
            have hs : rawFrame00Block4459.size=256 := beq_iff_eq.mp rawFrame00Block4459_size_checked
            have hh := of_decide_eq_true rawFrame00Block4460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4460[255]!).singletonWord<(rawFrame00Block4461[0]!).singletonWord
            have hs : rawFrame00Block4460.size=256 := beq_iff_eq.mp rawFrame00Block4460_size_checked
            have hh := of_decide_eq_true rawFrame00Block4461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4461[255]!).singletonWord<(rawFrame00Block4462[0]!).singletonWord
            have hs : rawFrame00Block4461.size=256 := beq_iff_eq.mp rawFrame00Block4461_size_checked
            have hh := of_decide_eq_true rawFrame00Block4462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4462[255]!).singletonWord<(rawFrame00Block4463[0]!).singletonWord
            have hs : rawFrame00Block4462.size=256 := beq_iff_eq.mp rawFrame00Block4462_size_checked
            have hh := of_decide_eq_true rawFrame00Block4463_boundary_checked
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
            change (rawFrame00Block4463[255]!).singletonWord<(rawFrame00Block4464[0]!).singletonWord
            have hs : rawFrame00Block4463.size=256 := beq_iff_eq.mp rawFrame00Block4463_size_checked
            have hh := of_decide_eq_true rawFrame00Block4464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4464[255]!).singletonWord<(rawFrame00Block4465[0]!).singletonWord
            have hs : rawFrame00Block4464.size=256 := beq_iff_eq.mp rawFrame00Block4464_size_checked
            have hh := of_decide_eq_true rawFrame00Block4465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4465[255]!).singletonWord<(rawFrame00Block4466[0]!).singletonWord
            have hs : rawFrame00Block4465.size=256 := beq_iff_eq.mp rawFrame00Block4465_size_checked
            have hh := of_decide_eq_true rawFrame00Block4466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4466[255]!).singletonWord<(rawFrame00Block4467[0]!).singletonWord
            have hs : rawFrame00Block4466.size=256 := beq_iff_eq.mp rawFrame00Block4466_size_checked
            have hh := of_decide_eq_true rawFrame00Block4467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4467[255]!).singletonWord<(rawFrame00Block4468[0]!).singletonWord
            have hs : rawFrame00Block4467.size=256 := beq_iff_eq.mp rawFrame00Block4467_size_checked
            have hh := of_decide_eq_true rawFrame00Block4468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4468[255]!).singletonWord<(rawFrame00Block4469[0]!).singletonWord
            have hs : rawFrame00Block4468.size=256 := beq_iff_eq.mp rawFrame00Block4468_size_checked
            have hh := of_decide_eq_true rawFrame00Block4469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4469[255]!).singletonWord<(rawFrame00Block4470[0]!).singletonWord
            have hs : rawFrame00Block4469.size=256 := beq_iff_eq.mp rawFrame00Block4469_size_checked
            have hh := of_decide_eq_true rawFrame00Block4470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4470[255]!).singletonWord<(rawFrame00Block4471[0]!).singletonWord
            have hs : rawFrame00Block4470.size=256 := beq_iff_eq.mp rawFrame00Block4470_size_checked
            have hh := of_decide_eq_true rawFrame00Block4471_boundary_checked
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
            change (rawFrame00Block4471[255]!).singletonWord<(rawFrame00Block4472[0]!).singletonWord
            have hs : rawFrame00Block4471.size=256 := beq_iff_eq.mp rawFrame00Block4471_size_checked
            have hh := of_decide_eq_true rawFrame00Block4472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4472[255]!).singletonWord<(rawFrame00Block4473[0]!).singletonWord
            have hs : rawFrame00Block4472.size=256 := beq_iff_eq.mp rawFrame00Block4472_size_checked
            have hh := of_decide_eq_true rawFrame00Block4473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4473[255]!).singletonWord<(rawFrame00Block4474[0]!).singletonWord
            have hs : rawFrame00Block4473.size=256 := beq_iff_eq.mp rawFrame00Block4473_size_checked
            have hh := of_decide_eq_true rawFrame00Block4474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4474[255]!).singletonWord<(rawFrame00Block4475[0]!).singletonWord
            have hs : rawFrame00Block4474.size=256 := beq_iff_eq.mp rawFrame00Block4474_size_checked
            have hh := of_decide_eq_true rawFrame00Block4475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4475[255]!).singletonWord<(rawFrame00Block4476[0]!).singletonWord
            have hs : rawFrame00Block4475.size=256 := beq_iff_eq.mp rawFrame00Block4475_size_checked
            have hh := of_decide_eq_true rawFrame00Block4476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4476[255]!).singletonWord<(rawFrame00Block4477[0]!).singletonWord
            have hs : rawFrame00Block4476.size=256 := beq_iff_eq.mp rawFrame00Block4476_size_checked
            have hh := of_decide_eq_true rawFrame00Block4477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4477[255]!).singletonWord<(rawFrame00Block4478[0]!).singletonWord
            have hs : rawFrame00Block4477.size=256 := beq_iff_eq.mp rawFrame00Block4477_size_checked
            have hh := of_decide_eq_true rawFrame00Block4478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4478[255]!).singletonWord<(rawFrame00Block4479[0]!).singletonWord
            have hs : rawFrame00Block4478.size=256 := beq_iff_eq.mp rawFrame00Block4478_size_checked
            have hh := of_decide_eq_true rawFrame00Block4479_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00139_checked
#print axioms RawPart00139_size
#print axioms RawPart00139_boundary

end TanukiP62.RawSyndromeCover.CertificateData

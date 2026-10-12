import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00108Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part108Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part107Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00108_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00108Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3456=true
              exact rawFrame00Block3456_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3457=true
              exact rawFrame00Block3457_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3458=true
              exact rawFrame00Block3458_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3459=true
              exact rawFrame00Block3459_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3460=true
              exact rawFrame00Block3460_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3461=true
              exact rawFrame00Block3461_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3462=true
              exact rawFrame00Block3462_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3463=true
              exact rawFrame00Block3463_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3464=true
              exact rawFrame00Block3464_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3465=true
              exact rawFrame00Block3465_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3466=true
              exact rawFrame00Block3466_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3467=true
              exact rawFrame00Block3467_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3468=true
              exact rawFrame00Block3468_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3469=true
              exact rawFrame00Block3469_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3470=true
              exact rawFrame00Block3470_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3471=true
              exact rawFrame00Block3471_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3472=true
              exact rawFrame00Block3472_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3473=true
              exact rawFrame00Block3473_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3474=true
              exact rawFrame00Block3474_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3475=true
              exact rawFrame00Block3475_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3476=true
              exact rawFrame00Block3476_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3477=true
              exact rawFrame00Block3477_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3478=true
              exact rawFrame00Block3478_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3479=true
              exact rawFrame00Block3479_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3480=true
              exact rawFrame00Block3480_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3481=true
              exact rawFrame00Block3481_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3482=true
              exact rawFrame00Block3482_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3483=true
              exact rawFrame00Block3483_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3484=true
              exact rawFrame00Block3484_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3485=true
              exact rawFrame00Block3485_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3486=true
              exact rawFrame00Block3486_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3487=true
              exact rawFrame00Block3487_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00108Lookup b)=true
    rw [show rawPart00108Lookup b=#[] by simp only [rawPart00108Lookup,if_neg hc]]
    rfl

theorem RawPart00108_size (b : Nat) (hb : b<32) : (rawPart00108Lookup b).size=min 256 (1562275-256*(3456+b)) := by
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
              change rawFrame00Block3456.size=min 256 (1562275-256*(3456+0))
              have he : min 256 (1562275-256*(3456+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3456_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3457.size=min 256 (1562275-256*(3456+1))
              have he : min 256 (1562275-256*(3456+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3457_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3458.size=min 256 (1562275-256*(3456+2))
              have he : min 256 (1562275-256*(3456+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3458_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3459.size=min 256 (1562275-256*(3456+3))
              have he : min 256 (1562275-256*(3456+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3459_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3460.size=min 256 (1562275-256*(3456+4))
              have he : min 256 (1562275-256*(3456+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3460_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3461.size=min 256 (1562275-256*(3456+5))
              have he : min 256 (1562275-256*(3456+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3461_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3462.size=min 256 (1562275-256*(3456+6))
              have he : min 256 (1562275-256*(3456+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3462_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3463.size=min 256 (1562275-256*(3456+7))
              have he : min 256 (1562275-256*(3456+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3463_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3464.size=min 256 (1562275-256*(3456+8))
              have he : min 256 (1562275-256*(3456+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3464_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3465.size=min 256 (1562275-256*(3456+9))
              have he : min 256 (1562275-256*(3456+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3465_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3466.size=min 256 (1562275-256*(3456+10))
              have he : min 256 (1562275-256*(3456+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3466_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3467.size=min 256 (1562275-256*(3456+11))
              have he : min 256 (1562275-256*(3456+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3467_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3468.size=min 256 (1562275-256*(3456+12))
              have he : min 256 (1562275-256*(3456+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3468_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3469.size=min 256 (1562275-256*(3456+13))
              have he : min 256 (1562275-256*(3456+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3469_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3470.size=min 256 (1562275-256*(3456+14))
              have he : min 256 (1562275-256*(3456+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3470_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3471.size=min 256 (1562275-256*(3456+15))
              have he : min 256 (1562275-256*(3456+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3471_size_checked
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
              change rawFrame00Block3472.size=min 256 (1562275-256*(3456+16))
              have he : min 256 (1562275-256*(3456+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3472_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3473.size=min 256 (1562275-256*(3456+17))
              have he : min 256 (1562275-256*(3456+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3473_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3474.size=min 256 (1562275-256*(3456+18))
              have he : min 256 (1562275-256*(3456+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3474_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3475.size=min 256 (1562275-256*(3456+19))
              have he : min 256 (1562275-256*(3456+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3475_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3476.size=min 256 (1562275-256*(3456+20))
              have he : min 256 (1562275-256*(3456+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3476_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3477.size=min 256 (1562275-256*(3456+21))
              have he : min 256 (1562275-256*(3456+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3477_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3478.size=min 256 (1562275-256*(3456+22))
              have he : min 256 (1562275-256*(3456+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3478_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3479.size=min 256 (1562275-256*(3456+23))
              have he : min 256 (1562275-256*(3456+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3479_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3480.size=min 256 (1562275-256*(3456+24))
              have he : min 256 (1562275-256*(3456+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3480_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3481.size=min 256 (1562275-256*(3456+25))
              have he : min 256 (1562275-256*(3456+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3481_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3482.size=min 256 (1562275-256*(3456+26))
              have he : min 256 (1562275-256*(3456+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3482_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3483.size=min 256 (1562275-256*(3456+27))
              have he : min 256 (1562275-256*(3456+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3483_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3484.size=min 256 (1562275-256*(3456+28))
              have he : min 256 (1562275-256*(3456+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3484_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3485.size=min 256 (1562275-256*(3456+29))
              have he : min 256 (1562275-256*(3456+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3485_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3486.size=min 256 (1562275-256*(3456+30))
              have he : min 256 (1562275-256*(3456+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3486_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3487.size=min 256 (1562275-256*(3456+31))
              have he : min 256 (1562275-256*(3456+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3487_size_checked
  ·
    have he : 1562275≤256*(3456+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00108Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00108_boundary (b : Nat) (hb : b<32) (hpos : 0<3456+b) (hactive : 256*(3456+b)<1562275) :
    ((if b=0 then rawPart00108Previous else rawPart00108Lookup (b-1))[255]!).singletonWord <
      ((rawPart00108Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3455[255]!).singletonWord<(rawFrame00Block3456[0]!).singletonWord
            have hs : rawFrame00Block3455.size=256 := beq_iff_eq.mp rawFrame00Block3455_size_checked
            have hh := of_decide_eq_true rawFrame00Block3456_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3456[255]!).singletonWord<(rawFrame00Block3457[0]!).singletonWord
            have hs : rawFrame00Block3456.size=256 := beq_iff_eq.mp rawFrame00Block3456_size_checked
            have hh := of_decide_eq_true rawFrame00Block3457_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3457[255]!).singletonWord<(rawFrame00Block3458[0]!).singletonWord
            have hs : rawFrame00Block3457.size=256 := beq_iff_eq.mp rawFrame00Block3457_size_checked
            have hh := of_decide_eq_true rawFrame00Block3458_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3458[255]!).singletonWord<(rawFrame00Block3459[0]!).singletonWord
            have hs : rawFrame00Block3458.size=256 := beq_iff_eq.mp rawFrame00Block3458_size_checked
            have hh := of_decide_eq_true rawFrame00Block3459_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3459[255]!).singletonWord<(rawFrame00Block3460[0]!).singletonWord
            have hs : rawFrame00Block3459.size=256 := beq_iff_eq.mp rawFrame00Block3459_size_checked
            have hh := of_decide_eq_true rawFrame00Block3460_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3460[255]!).singletonWord<(rawFrame00Block3461[0]!).singletonWord
            have hs : rawFrame00Block3460.size=256 := beq_iff_eq.mp rawFrame00Block3460_size_checked
            have hh := of_decide_eq_true rawFrame00Block3461_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3461[255]!).singletonWord<(rawFrame00Block3462[0]!).singletonWord
            have hs : rawFrame00Block3461.size=256 := beq_iff_eq.mp rawFrame00Block3461_size_checked
            have hh := of_decide_eq_true rawFrame00Block3462_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3462[255]!).singletonWord<(rawFrame00Block3463[0]!).singletonWord
            have hs : rawFrame00Block3462.size=256 := beq_iff_eq.mp rawFrame00Block3462_size_checked
            have hh := of_decide_eq_true rawFrame00Block3463_boundary_checked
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
            change (rawFrame00Block3463[255]!).singletonWord<(rawFrame00Block3464[0]!).singletonWord
            have hs : rawFrame00Block3463.size=256 := beq_iff_eq.mp rawFrame00Block3463_size_checked
            have hh := of_decide_eq_true rawFrame00Block3464_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3464[255]!).singletonWord<(rawFrame00Block3465[0]!).singletonWord
            have hs : rawFrame00Block3464.size=256 := beq_iff_eq.mp rawFrame00Block3464_size_checked
            have hh := of_decide_eq_true rawFrame00Block3465_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3465[255]!).singletonWord<(rawFrame00Block3466[0]!).singletonWord
            have hs : rawFrame00Block3465.size=256 := beq_iff_eq.mp rawFrame00Block3465_size_checked
            have hh := of_decide_eq_true rawFrame00Block3466_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3466[255]!).singletonWord<(rawFrame00Block3467[0]!).singletonWord
            have hs : rawFrame00Block3466.size=256 := beq_iff_eq.mp rawFrame00Block3466_size_checked
            have hh := of_decide_eq_true rawFrame00Block3467_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3467[255]!).singletonWord<(rawFrame00Block3468[0]!).singletonWord
            have hs : rawFrame00Block3467.size=256 := beq_iff_eq.mp rawFrame00Block3467_size_checked
            have hh := of_decide_eq_true rawFrame00Block3468_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3468[255]!).singletonWord<(rawFrame00Block3469[0]!).singletonWord
            have hs : rawFrame00Block3468.size=256 := beq_iff_eq.mp rawFrame00Block3468_size_checked
            have hh := of_decide_eq_true rawFrame00Block3469_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3469[255]!).singletonWord<(rawFrame00Block3470[0]!).singletonWord
            have hs : rawFrame00Block3469.size=256 := beq_iff_eq.mp rawFrame00Block3469_size_checked
            have hh := of_decide_eq_true rawFrame00Block3470_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3470[255]!).singletonWord<(rawFrame00Block3471[0]!).singletonWord
            have hs : rawFrame00Block3470.size=256 := beq_iff_eq.mp rawFrame00Block3470_size_checked
            have hh := of_decide_eq_true rawFrame00Block3471_boundary_checked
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
            change (rawFrame00Block3471[255]!).singletonWord<(rawFrame00Block3472[0]!).singletonWord
            have hs : rawFrame00Block3471.size=256 := beq_iff_eq.mp rawFrame00Block3471_size_checked
            have hh := of_decide_eq_true rawFrame00Block3472_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3472[255]!).singletonWord<(rawFrame00Block3473[0]!).singletonWord
            have hs : rawFrame00Block3472.size=256 := beq_iff_eq.mp rawFrame00Block3472_size_checked
            have hh := of_decide_eq_true rawFrame00Block3473_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3473[255]!).singletonWord<(rawFrame00Block3474[0]!).singletonWord
            have hs : rawFrame00Block3473.size=256 := beq_iff_eq.mp rawFrame00Block3473_size_checked
            have hh := of_decide_eq_true rawFrame00Block3474_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3474[255]!).singletonWord<(rawFrame00Block3475[0]!).singletonWord
            have hs : rawFrame00Block3474.size=256 := beq_iff_eq.mp rawFrame00Block3474_size_checked
            have hh := of_decide_eq_true rawFrame00Block3475_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3475[255]!).singletonWord<(rawFrame00Block3476[0]!).singletonWord
            have hs : rawFrame00Block3475.size=256 := beq_iff_eq.mp rawFrame00Block3475_size_checked
            have hh := of_decide_eq_true rawFrame00Block3476_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3476[255]!).singletonWord<(rawFrame00Block3477[0]!).singletonWord
            have hs : rawFrame00Block3476.size=256 := beq_iff_eq.mp rawFrame00Block3476_size_checked
            have hh := of_decide_eq_true rawFrame00Block3477_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3477[255]!).singletonWord<(rawFrame00Block3478[0]!).singletonWord
            have hs : rawFrame00Block3477.size=256 := beq_iff_eq.mp rawFrame00Block3477_size_checked
            have hh := of_decide_eq_true rawFrame00Block3478_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3478[255]!).singletonWord<(rawFrame00Block3479[0]!).singletonWord
            have hs : rawFrame00Block3478.size=256 := beq_iff_eq.mp rawFrame00Block3478_size_checked
            have hh := of_decide_eq_true rawFrame00Block3479_boundary_checked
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
            change (rawFrame00Block3479[255]!).singletonWord<(rawFrame00Block3480[0]!).singletonWord
            have hs : rawFrame00Block3479.size=256 := beq_iff_eq.mp rawFrame00Block3479_size_checked
            have hh := of_decide_eq_true rawFrame00Block3480_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3480[255]!).singletonWord<(rawFrame00Block3481[0]!).singletonWord
            have hs : rawFrame00Block3480.size=256 := beq_iff_eq.mp rawFrame00Block3480_size_checked
            have hh := of_decide_eq_true rawFrame00Block3481_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3481[255]!).singletonWord<(rawFrame00Block3482[0]!).singletonWord
            have hs : rawFrame00Block3481.size=256 := beq_iff_eq.mp rawFrame00Block3481_size_checked
            have hh := of_decide_eq_true rawFrame00Block3482_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3482[255]!).singletonWord<(rawFrame00Block3483[0]!).singletonWord
            have hs : rawFrame00Block3482.size=256 := beq_iff_eq.mp rawFrame00Block3482_size_checked
            have hh := of_decide_eq_true rawFrame00Block3483_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3483[255]!).singletonWord<(rawFrame00Block3484[0]!).singletonWord
            have hs : rawFrame00Block3483.size=256 := beq_iff_eq.mp rawFrame00Block3483_size_checked
            have hh := of_decide_eq_true rawFrame00Block3484_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3484[255]!).singletonWord<(rawFrame00Block3485[0]!).singletonWord
            have hs : rawFrame00Block3484.size=256 := beq_iff_eq.mp rawFrame00Block3484_size_checked
            have hh := of_decide_eq_true rawFrame00Block3485_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3485[255]!).singletonWord<(rawFrame00Block3486[0]!).singletonWord
            have hs : rawFrame00Block3485.size=256 := beq_iff_eq.mp rawFrame00Block3485_size_checked
            have hh := of_decide_eq_true rawFrame00Block3486_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3486[255]!).singletonWord<(rawFrame00Block3487[0]!).singletonWord
            have hs : rawFrame00Block3486.size=256 := beq_iff_eq.mp rawFrame00Block3486_size_checked
            have hh := of_decide_eq_true rawFrame00Block3487_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00108_checked
#print axioms RawPart00108_size
#print axioms RawPart00108_boundary

end TanukiP62.RawSyndromeCover.CertificateData

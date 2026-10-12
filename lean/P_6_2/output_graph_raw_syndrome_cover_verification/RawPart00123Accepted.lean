import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00123Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part123Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00123_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00123Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3936=true
              exact rawFrame00Block3936_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3937=true
              exact rawFrame00Block3937_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3938=true
              exact rawFrame00Block3938_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3939=true
              exact rawFrame00Block3939_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3940=true
              exact rawFrame00Block3940_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3941=true
              exact rawFrame00Block3941_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3942=true
              exact rawFrame00Block3942_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3943=true
              exact rawFrame00Block3943_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3944=true
              exact rawFrame00Block3944_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3945=true
              exact rawFrame00Block3945_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3946=true
              exact rawFrame00Block3946_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3947=true
              exact rawFrame00Block3947_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3948=true
              exact rawFrame00Block3948_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3949=true
              exact rawFrame00Block3949_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3950=true
              exact rawFrame00Block3950_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3951=true
              exact rawFrame00Block3951_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3952=true
              exact rawFrame00Block3952_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3953=true
              exact rawFrame00Block3953_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3954=true
              exact rawFrame00Block3954_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3955=true
              exact rawFrame00Block3955_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3956=true
              exact rawFrame00Block3956_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3957=true
              exact rawFrame00Block3957_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3958=true
              exact rawFrame00Block3958_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3959=true
              exact rawFrame00Block3959_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3960=true
              exact rawFrame00Block3960_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3961=true
              exact rawFrame00Block3961_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3962=true
              exact rawFrame00Block3962_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3963=true
              exact rawFrame00Block3963_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3964=true
              exact rawFrame00Block3964_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3965=true
              exact rawFrame00Block3965_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3966=true
              exact rawFrame00Block3966_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3967=true
              exact rawFrame00Block3967_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00123Lookup b)=true
    rw [show rawPart00123Lookup b=#[] by simp only [rawPart00123Lookup,if_neg hc]]
    rfl

theorem RawPart00123_size (b : Nat) (hb : b<32) : (rawPart00123Lookup b).size=min 256 (1562275-256*(3936+b)) := by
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
              change rawFrame00Block3936.size=min 256 (1562275-256*(3936+0))
              have he : min 256 (1562275-256*(3936+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3936_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3937.size=min 256 (1562275-256*(3936+1))
              have he : min 256 (1562275-256*(3936+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3937_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3938.size=min 256 (1562275-256*(3936+2))
              have he : min 256 (1562275-256*(3936+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3938_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3939.size=min 256 (1562275-256*(3936+3))
              have he : min 256 (1562275-256*(3936+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3939_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3940.size=min 256 (1562275-256*(3936+4))
              have he : min 256 (1562275-256*(3936+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3940_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3941.size=min 256 (1562275-256*(3936+5))
              have he : min 256 (1562275-256*(3936+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3941_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3942.size=min 256 (1562275-256*(3936+6))
              have he : min 256 (1562275-256*(3936+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3942_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3943.size=min 256 (1562275-256*(3936+7))
              have he : min 256 (1562275-256*(3936+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3943_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3944.size=min 256 (1562275-256*(3936+8))
              have he : min 256 (1562275-256*(3936+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3944_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3945.size=min 256 (1562275-256*(3936+9))
              have he : min 256 (1562275-256*(3936+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3945_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3946.size=min 256 (1562275-256*(3936+10))
              have he : min 256 (1562275-256*(3936+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3946_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3947.size=min 256 (1562275-256*(3936+11))
              have he : min 256 (1562275-256*(3936+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3947_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3948.size=min 256 (1562275-256*(3936+12))
              have he : min 256 (1562275-256*(3936+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3948_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3949.size=min 256 (1562275-256*(3936+13))
              have he : min 256 (1562275-256*(3936+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3949_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3950.size=min 256 (1562275-256*(3936+14))
              have he : min 256 (1562275-256*(3936+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3950_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3951.size=min 256 (1562275-256*(3936+15))
              have he : min 256 (1562275-256*(3936+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3951_size_checked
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
              change rawFrame00Block3952.size=min 256 (1562275-256*(3936+16))
              have he : min 256 (1562275-256*(3936+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3952_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3953.size=min 256 (1562275-256*(3936+17))
              have he : min 256 (1562275-256*(3936+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3953_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3954.size=min 256 (1562275-256*(3936+18))
              have he : min 256 (1562275-256*(3936+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3954_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3955.size=min 256 (1562275-256*(3936+19))
              have he : min 256 (1562275-256*(3936+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3955_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3956.size=min 256 (1562275-256*(3936+20))
              have he : min 256 (1562275-256*(3936+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3956_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3957.size=min 256 (1562275-256*(3936+21))
              have he : min 256 (1562275-256*(3936+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3957_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3958.size=min 256 (1562275-256*(3936+22))
              have he : min 256 (1562275-256*(3936+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3958_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3959.size=min 256 (1562275-256*(3936+23))
              have he : min 256 (1562275-256*(3936+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3959_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3960.size=min 256 (1562275-256*(3936+24))
              have he : min 256 (1562275-256*(3936+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3960_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3961.size=min 256 (1562275-256*(3936+25))
              have he : min 256 (1562275-256*(3936+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3961_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3962.size=min 256 (1562275-256*(3936+26))
              have he : min 256 (1562275-256*(3936+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3962_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3963.size=min 256 (1562275-256*(3936+27))
              have he : min 256 (1562275-256*(3936+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3963_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3964.size=min 256 (1562275-256*(3936+28))
              have he : min 256 (1562275-256*(3936+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3964_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3965.size=min 256 (1562275-256*(3936+29))
              have he : min 256 (1562275-256*(3936+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3965_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3966.size=min 256 (1562275-256*(3936+30))
              have he : min 256 (1562275-256*(3936+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3966_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3967.size=min 256 (1562275-256*(3936+31))
              have he : min 256 (1562275-256*(3936+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3967_size_checked
  ·
    have he : 1562275≤256*(3936+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00123Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00123_boundary (b : Nat) (hb : b<32) (hpos : 0<3936+b) (hactive : 256*(3936+b)<1562275) :
    ((if b=0 then rawPart00123Previous else rawPart00123Lookup (b-1))[255]!).singletonWord <
      ((rawPart00123Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3935[255]!).singletonWord<(rawFrame00Block3936[0]!).singletonWord
            have hs : rawFrame00Block3935.size=256 := beq_iff_eq.mp rawFrame00Block3935_size_checked
            have hh := of_decide_eq_true rawFrame00Block3936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3936[255]!).singletonWord<(rawFrame00Block3937[0]!).singletonWord
            have hs : rawFrame00Block3936.size=256 := beq_iff_eq.mp rawFrame00Block3936_size_checked
            have hh := of_decide_eq_true rawFrame00Block3937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3937[255]!).singletonWord<(rawFrame00Block3938[0]!).singletonWord
            have hs : rawFrame00Block3937.size=256 := beq_iff_eq.mp rawFrame00Block3937_size_checked
            have hh := of_decide_eq_true rawFrame00Block3938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3938[255]!).singletonWord<(rawFrame00Block3939[0]!).singletonWord
            have hs : rawFrame00Block3938.size=256 := beq_iff_eq.mp rawFrame00Block3938_size_checked
            have hh := of_decide_eq_true rawFrame00Block3939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3939[255]!).singletonWord<(rawFrame00Block3940[0]!).singletonWord
            have hs : rawFrame00Block3939.size=256 := beq_iff_eq.mp rawFrame00Block3939_size_checked
            have hh := of_decide_eq_true rawFrame00Block3940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3940[255]!).singletonWord<(rawFrame00Block3941[0]!).singletonWord
            have hs : rawFrame00Block3940.size=256 := beq_iff_eq.mp rawFrame00Block3940_size_checked
            have hh := of_decide_eq_true rawFrame00Block3941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3941[255]!).singletonWord<(rawFrame00Block3942[0]!).singletonWord
            have hs : rawFrame00Block3941.size=256 := beq_iff_eq.mp rawFrame00Block3941_size_checked
            have hh := of_decide_eq_true rawFrame00Block3942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3942[255]!).singletonWord<(rawFrame00Block3943[0]!).singletonWord
            have hs : rawFrame00Block3942.size=256 := beq_iff_eq.mp rawFrame00Block3942_size_checked
            have hh := of_decide_eq_true rawFrame00Block3943_boundary_checked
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
            change (rawFrame00Block3943[255]!).singletonWord<(rawFrame00Block3944[0]!).singletonWord
            have hs : rawFrame00Block3943.size=256 := beq_iff_eq.mp rawFrame00Block3943_size_checked
            have hh := of_decide_eq_true rawFrame00Block3944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3944[255]!).singletonWord<(rawFrame00Block3945[0]!).singletonWord
            have hs : rawFrame00Block3944.size=256 := beq_iff_eq.mp rawFrame00Block3944_size_checked
            have hh := of_decide_eq_true rawFrame00Block3945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3945[255]!).singletonWord<(rawFrame00Block3946[0]!).singletonWord
            have hs : rawFrame00Block3945.size=256 := beq_iff_eq.mp rawFrame00Block3945_size_checked
            have hh := of_decide_eq_true rawFrame00Block3946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3946[255]!).singletonWord<(rawFrame00Block3947[0]!).singletonWord
            have hs : rawFrame00Block3946.size=256 := beq_iff_eq.mp rawFrame00Block3946_size_checked
            have hh := of_decide_eq_true rawFrame00Block3947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3947[255]!).singletonWord<(rawFrame00Block3948[0]!).singletonWord
            have hs : rawFrame00Block3947.size=256 := beq_iff_eq.mp rawFrame00Block3947_size_checked
            have hh := of_decide_eq_true rawFrame00Block3948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3948[255]!).singletonWord<(rawFrame00Block3949[0]!).singletonWord
            have hs : rawFrame00Block3948.size=256 := beq_iff_eq.mp rawFrame00Block3948_size_checked
            have hh := of_decide_eq_true rawFrame00Block3949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3949[255]!).singletonWord<(rawFrame00Block3950[0]!).singletonWord
            have hs : rawFrame00Block3949.size=256 := beq_iff_eq.mp rawFrame00Block3949_size_checked
            have hh := of_decide_eq_true rawFrame00Block3950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3950[255]!).singletonWord<(rawFrame00Block3951[0]!).singletonWord
            have hs : rawFrame00Block3950.size=256 := beq_iff_eq.mp rawFrame00Block3950_size_checked
            have hh := of_decide_eq_true rawFrame00Block3951_boundary_checked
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
            change (rawFrame00Block3951[255]!).singletonWord<(rawFrame00Block3952[0]!).singletonWord
            have hs : rawFrame00Block3951.size=256 := beq_iff_eq.mp rawFrame00Block3951_size_checked
            have hh := of_decide_eq_true rawFrame00Block3952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3952[255]!).singletonWord<(rawFrame00Block3953[0]!).singletonWord
            have hs : rawFrame00Block3952.size=256 := beq_iff_eq.mp rawFrame00Block3952_size_checked
            have hh := of_decide_eq_true rawFrame00Block3953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3953[255]!).singletonWord<(rawFrame00Block3954[0]!).singletonWord
            have hs : rawFrame00Block3953.size=256 := beq_iff_eq.mp rawFrame00Block3953_size_checked
            have hh := of_decide_eq_true rawFrame00Block3954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3954[255]!).singletonWord<(rawFrame00Block3955[0]!).singletonWord
            have hs : rawFrame00Block3954.size=256 := beq_iff_eq.mp rawFrame00Block3954_size_checked
            have hh := of_decide_eq_true rawFrame00Block3955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3955[255]!).singletonWord<(rawFrame00Block3956[0]!).singletonWord
            have hs : rawFrame00Block3955.size=256 := beq_iff_eq.mp rawFrame00Block3955_size_checked
            have hh := of_decide_eq_true rawFrame00Block3956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3956[255]!).singletonWord<(rawFrame00Block3957[0]!).singletonWord
            have hs : rawFrame00Block3956.size=256 := beq_iff_eq.mp rawFrame00Block3956_size_checked
            have hh := of_decide_eq_true rawFrame00Block3957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3957[255]!).singletonWord<(rawFrame00Block3958[0]!).singletonWord
            have hs : rawFrame00Block3957.size=256 := beq_iff_eq.mp rawFrame00Block3957_size_checked
            have hh := of_decide_eq_true rawFrame00Block3958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3958[255]!).singletonWord<(rawFrame00Block3959[0]!).singletonWord
            have hs : rawFrame00Block3958.size=256 := beq_iff_eq.mp rawFrame00Block3958_size_checked
            have hh := of_decide_eq_true rawFrame00Block3959_boundary_checked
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
            change (rawFrame00Block3959[255]!).singletonWord<(rawFrame00Block3960[0]!).singletonWord
            have hs : rawFrame00Block3959.size=256 := beq_iff_eq.mp rawFrame00Block3959_size_checked
            have hh := of_decide_eq_true rawFrame00Block3960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3960[255]!).singletonWord<(rawFrame00Block3961[0]!).singletonWord
            have hs : rawFrame00Block3960.size=256 := beq_iff_eq.mp rawFrame00Block3960_size_checked
            have hh := of_decide_eq_true rawFrame00Block3961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3961[255]!).singletonWord<(rawFrame00Block3962[0]!).singletonWord
            have hs : rawFrame00Block3961.size=256 := beq_iff_eq.mp rawFrame00Block3961_size_checked
            have hh := of_decide_eq_true rawFrame00Block3962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3962[255]!).singletonWord<(rawFrame00Block3963[0]!).singletonWord
            have hs : rawFrame00Block3962.size=256 := beq_iff_eq.mp rawFrame00Block3962_size_checked
            have hh := of_decide_eq_true rawFrame00Block3963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3963[255]!).singletonWord<(rawFrame00Block3964[0]!).singletonWord
            have hs : rawFrame00Block3963.size=256 := beq_iff_eq.mp rawFrame00Block3963_size_checked
            have hh := of_decide_eq_true rawFrame00Block3964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3964[255]!).singletonWord<(rawFrame00Block3965[0]!).singletonWord
            have hs : rawFrame00Block3964.size=256 := beq_iff_eq.mp rawFrame00Block3964_size_checked
            have hh := of_decide_eq_true rawFrame00Block3965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3965[255]!).singletonWord<(rawFrame00Block3966[0]!).singletonWord
            have hs : rawFrame00Block3965.size=256 := beq_iff_eq.mp rawFrame00Block3965_size_checked
            have hh := of_decide_eq_true rawFrame00Block3966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3966[255]!).singletonWord<(rawFrame00Block3967[0]!).singletonWord
            have hs : rawFrame00Block3966.size=256 := beq_iff_eq.mp rawFrame00Block3966_size_checked
            have hh := of_decide_eq_true rawFrame00Block3967_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00123_checked
#print axioms RawPart00123_size
#print axioms RawPart00123_boundary

end TanukiP62.RawSyndromeCover.CertificateData

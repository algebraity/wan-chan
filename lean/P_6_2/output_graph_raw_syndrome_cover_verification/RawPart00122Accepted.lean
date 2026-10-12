import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00122Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part122Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part121Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00122_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00122Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3904=true
              exact rawFrame00Block3904_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3905=true
              exact rawFrame00Block3905_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3906=true
              exact rawFrame00Block3906_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3907=true
              exact rawFrame00Block3907_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3908=true
              exact rawFrame00Block3908_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3909=true
              exact rawFrame00Block3909_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3910=true
              exact rawFrame00Block3910_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3911=true
              exact rawFrame00Block3911_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3912=true
              exact rawFrame00Block3912_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3913=true
              exact rawFrame00Block3913_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3914=true
              exact rawFrame00Block3914_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3915=true
              exact rawFrame00Block3915_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3916=true
              exact rawFrame00Block3916_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3917=true
              exact rawFrame00Block3917_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3918=true
              exact rawFrame00Block3918_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3919=true
              exact rawFrame00Block3919_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3920=true
              exact rawFrame00Block3920_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3921=true
              exact rawFrame00Block3921_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3922=true
              exact rawFrame00Block3922_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3923=true
              exact rawFrame00Block3923_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3924=true
              exact rawFrame00Block3924_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3925=true
              exact rawFrame00Block3925_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3926=true
              exact rawFrame00Block3926_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3927=true
              exact rawFrame00Block3927_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3928=true
              exact rawFrame00Block3928_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3929=true
              exact rawFrame00Block3929_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3930=true
              exact rawFrame00Block3930_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3931=true
              exact rawFrame00Block3931_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3932=true
              exact rawFrame00Block3932_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3933=true
              exact rawFrame00Block3933_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3934=true
              exact rawFrame00Block3934_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3935=true
              exact rawFrame00Block3935_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00122Lookup b)=true
    rw [show rawPart00122Lookup b=#[] by simp only [rawPart00122Lookup,if_neg hc]]
    rfl

theorem RawPart00122_size (b : Nat) (hb : b<32) : (rawPart00122Lookup b).size=min 256 (1562275-256*(3904+b)) := by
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
              change rawFrame00Block3904.size=min 256 (1562275-256*(3904+0))
              have he : min 256 (1562275-256*(3904+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3904_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3905.size=min 256 (1562275-256*(3904+1))
              have he : min 256 (1562275-256*(3904+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3905_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3906.size=min 256 (1562275-256*(3904+2))
              have he : min 256 (1562275-256*(3904+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3906_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3907.size=min 256 (1562275-256*(3904+3))
              have he : min 256 (1562275-256*(3904+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3907_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3908.size=min 256 (1562275-256*(3904+4))
              have he : min 256 (1562275-256*(3904+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3908_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3909.size=min 256 (1562275-256*(3904+5))
              have he : min 256 (1562275-256*(3904+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3909_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3910.size=min 256 (1562275-256*(3904+6))
              have he : min 256 (1562275-256*(3904+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3910_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3911.size=min 256 (1562275-256*(3904+7))
              have he : min 256 (1562275-256*(3904+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3911_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3912.size=min 256 (1562275-256*(3904+8))
              have he : min 256 (1562275-256*(3904+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3912_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3913.size=min 256 (1562275-256*(3904+9))
              have he : min 256 (1562275-256*(3904+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3913_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3914.size=min 256 (1562275-256*(3904+10))
              have he : min 256 (1562275-256*(3904+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3914_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3915.size=min 256 (1562275-256*(3904+11))
              have he : min 256 (1562275-256*(3904+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3915_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3916.size=min 256 (1562275-256*(3904+12))
              have he : min 256 (1562275-256*(3904+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3916_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3917.size=min 256 (1562275-256*(3904+13))
              have he : min 256 (1562275-256*(3904+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3917_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3918.size=min 256 (1562275-256*(3904+14))
              have he : min 256 (1562275-256*(3904+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3918_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3919.size=min 256 (1562275-256*(3904+15))
              have he : min 256 (1562275-256*(3904+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3919_size_checked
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
              change rawFrame00Block3920.size=min 256 (1562275-256*(3904+16))
              have he : min 256 (1562275-256*(3904+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3920_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3921.size=min 256 (1562275-256*(3904+17))
              have he : min 256 (1562275-256*(3904+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3921_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3922.size=min 256 (1562275-256*(3904+18))
              have he : min 256 (1562275-256*(3904+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3922_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3923.size=min 256 (1562275-256*(3904+19))
              have he : min 256 (1562275-256*(3904+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3923_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3924.size=min 256 (1562275-256*(3904+20))
              have he : min 256 (1562275-256*(3904+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3924_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3925.size=min 256 (1562275-256*(3904+21))
              have he : min 256 (1562275-256*(3904+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3925_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3926.size=min 256 (1562275-256*(3904+22))
              have he : min 256 (1562275-256*(3904+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3926_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3927.size=min 256 (1562275-256*(3904+23))
              have he : min 256 (1562275-256*(3904+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3927_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3928.size=min 256 (1562275-256*(3904+24))
              have he : min 256 (1562275-256*(3904+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3928_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3929.size=min 256 (1562275-256*(3904+25))
              have he : min 256 (1562275-256*(3904+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3929_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3930.size=min 256 (1562275-256*(3904+26))
              have he : min 256 (1562275-256*(3904+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3930_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3931.size=min 256 (1562275-256*(3904+27))
              have he : min 256 (1562275-256*(3904+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3931_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3932.size=min 256 (1562275-256*(3904+28))
              have he : min 256 (1562275-256*(3904+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3932_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3933.size=min 256 (1562275-256*(3904+29))
              have he : min 256 (1562275-256*(3904+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3933_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3934.size=min 256 (1562275-256*(3904+30))
              have he : min 256 (1562275-256*(3904+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3934_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3935.size=min 256 (1562275-256*(3904+31))
              have he : min 256 (1562275-256*(3904+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3935_size_checked
  ·
    have he : 1562275≤256*(3904+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00122Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00122_boundary (b : Nat) (hb : b<32) (hpos : 0<3904+b) (hactive : 256*(3904+b)<1562275) :
    ((if b=0 then rawPart00122Previous else rawPart00122Lookup (b-1))[255]!).singletonWord <
      ((rawPart00122Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3903[255]!).singletonWord<(rawFrame00Block3904[0]!).singletonWord
            have hs : rawFrame00Block3903.size=256 := beq_iff_eq.mp rawFrame00Block3903_size_checked
            have hh := of_decide_eq_true rawFrame00Block3904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3904[255]!).singletonWord<(rawFrame00Block3905[0]!).singletonWord
            have hs : rawFrame00Block3904.size=256 := beq_iff_eq.mp rawFrame00Block3904_size_checked
            have hh := of_decide_eq_true rawFrame00Block3905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3905[255]!).singletonWord<(rawFrame00Block3906[0]!).singletonWord
            have hs : rawFrame00Block3905.size=256 := beq_iff_eq.mp rawFrame00Block3905_size_checked
            have hh := of_decide_eq_true rawFrame00Block3906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3906[255]!).singletonWord<(rawFrame00Block3907[0]!).singletonWord
            have hs : rawFrame00Block3906.size=256 := beq_iff_eq.mp rawFrame00Block3906_size_checked
            have hh := of_decide_eq_true rawFrame00Block3907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3907[255]!).singletonWord<(rawFrame00Block3908[0]!).singletonWord
            have hs : rawFrame00Block3907.size=256 := beq_iff_eq.mp rawFrame00Block3907_size_checked
            have hh := of_decide_eq_true rawFrame00Block3908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3908[255]!).singletonWord<(rawFrame00Block3909[0]!).singletonWord
            have hs : rawFrame00Block3908.size=256 := beq_iff_eq.mp rawFrame00Block3908_size_checked
            have hh := of_decide_eq_true rawFrame00Block3909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3909[255]!).singletonWord<(rawFrame00Block3910[0]!).singletonWord
            have hs : rawFrame00Block3909.size=256 := beq_iff_eq.mp rawFrame00Block3909_size_checked
            have hh := of_decide_eq_true rawFrame00Block3910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3910[255]!).singletonWord<(rawFrame00Block3911[0]!).singletonWord
            have hs : rawFrame00Block3910.size=256 := beq_iff_eq.mp rawFrame00Block3910_size_checked
            have hh := of_decide_eq_true rawFrame00Block3911_boundary_checked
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
            change (rawFrame00Block3911[255]!).singletonWord<(rawFrame00Block3912[0]!).singletonWord
            have hs : rawFrame00Block3911.size=256 := beq_iff_eq.mp rawFrame00Block3911_size_checked
            have hh := of_decide_eq_true rawFrame00Block3912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3912[255]!).singletonWord<(rawFrame00Block3913[0]!).singletonWord
            have hs : rawFrame00Block3912.size=256 := beq_iff_eq.mp rawFrame00Block3912_size_checked
            have hh := of_decide_eq_true rawFrame00Block3913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3913[255]!).singletonWord<(rawFrame00Block3914[0]!).singletonWord
            have hs : rawFrame00Block3913.size=256 := beq_iff_eq.mp rawFrame00Block3913_size_checked
            have hh := of_decide_eq_true rawFrame00Block3914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3914[255]!).singletonWord<(rawFrame00Block3915[0]!).singletonWord
            have hs : rawFrame00Block3914.size=256 := beq_iff_eq.mp rawFrame00Block3914_size_checked
            have hh := of_decide_eq_true rawFrame00Block3915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3915[255]!).singletonWord<(rawFrame00Block3916[0]!).singletonWord
            have hs : rawFrame00Block3915.size=256 := beq_iff_eq.mp rawFrame00Block3915_size_checked
            have hh := of_decide_eq_true rawFrame00Block3916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3916[255]!).singletonWord<(rawFrame00Block3917[0]!).singletonWord
            have hs : rawFrame00Block3916.size=256 := beq_iff_eq.mp rawFrame00Block3916_size_checked
            have hh := of_decide_eq_true rawFrame00Block3917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3917[255]!).singletonWord<(rawFrame00Block3918[0]!).singletonWord
            have hs : rawFrame00Block3917.size=256 := beq_iff_eq.mp rawFrame00Block3917_size_checked
            have hh := of_decide_eq_true rawFrame00Block3918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3918[255]!).singletonWord<(rawFrame00Block3919[0]!).singletonWord
            have hs : rawFrame00Block3918.size=256 := beq_iff_eq.mp rawFrame00Block3918_size_checked
            have hh := of_decide_eq_true rawFrame00Block3919_boundary_checked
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
            change (rawFrame00Block3919[255]!).singletonWord<(rawFrame00Block3920[0]!).singletonWord
            have hs : rawFrame00Block3919.size=256 := beq_iff_eq.mp rawFrame00Block3919_size_checked
            have hh := of_decide_eq_true rawFrame00Block3920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3920[255]!).singletonWord<(rawFrame00Block3921[0]!).singletonWord
            have hs : rawFrame00Block3920.size=256 := beq_iff_eq.mp rawFrame00Block3920_size_checked
            have hh := of_decide_eq_true rawFrame00Block3921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3921[255]!).singletonWord<(rawFrame00Block3922[0]!).singletonWord
            have hs : rawFrame00Block3921.size=256 := beq_iff_eq.mp rawFrame00Block3921_size_checked
            have hh := of_decide_eq_true rawFrame00Block3922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3922[255]!).singletonWord<(rawFrame00Block3923[0]!).singletonWord
            have hs : rawFrame00Block3922.size=256 := beq_iff_eq.mp rawFrame00Block3922_size_checked
            have hh := of_decide_eq_true rawFrame00Block3923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3923[255]!).singletonWord<(rawFrame00Block3924[0]!).singletonWord
            have hs : rawFrame00Block3923.size=256 := beq_iff_eq.mp rawFrame00Block3923_size_checked
            have hh := of_decide_eq_true rawFrame00Block3924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3924[255]!).singletonWord<(rawFrame00Block3925[0]!).singletonWord
            have hs : rawFrame00Block3924.size=256 := beq_iff_eq.mp rawFrame00Block3924_size_checked
            have hh := of_decide_eq_true rawFrame00Block3925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3925[255]!).singletonWord<(rawFrame00Block3926[0]!).singletonWord
            have hs : rawFrame00Block3925.size=256 := beq_iff_eq.mp rawFrame00Block3925_size_checked
            have hh := of_decide_eq_true rawFrame00Block3926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3926[255]!).singletonWord<(rawFrame00Block3927[0]!).singletonWord
            have hs : rawFrame00Block3926.size=256 := beq_iff_eq.mp rawFrame00Block3926_size_checked
            have hh := of_decide_eq_true rawFrame00Block3927_boundary_checked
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
            change (rawFrame00Block3927[255]!).singletonWord<(rawFrame00Block3928[0]!).singletonWord
            have hs : rawFrame00Block3927.size=256 := beq_iff_eq.mp rawFrame00Block3927_size_checked
            have hh := of_decide_eq_true rawFrame00Block3928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3928[255]!).singletonWord<(rawFrame00Block3929[0]!).singletonWord
            have hs : rawFrame00Block3928.size=256 := beq_iff_eq.mp rawFrame00Block3928_size_checked
            have hh := of_decide_eq_true rawFrame00Block3929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3929[255]!).singletonWord<(rawFrame00Block3930[0]!).singletonWord
            have hs : rawFrame00Block3929.size=256 := beq_iff_eq.mp rawFrame00Block3929_size_checked
            have hh := of_decide_eq_true rawFrame00Block3930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3930[255]!).singletonWord<(rawFrame00Block3931[0]!).singletonWord
            have hs : rawFrame00Block3930.size=256 := beq_iff_eq.mp rawFrame00Block3930_size_checked
            have hh := of_decide_eq_true rawFrame00Block3931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3931[255]!).singletonWord<(rawFrame00Block3932[0]!).singletonWord
            have hs : rawFrame00Block3931.size=256 := beq_iff_eq.mp rawFrame00Block3931_size_checked
            have hh := of_decide_eq_true rawFrame00Block3932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3932[255]!).singletonWord<(rawFrame00Block3933[0]!).singletonWord
            have hs : rawFrame00Block3932.size=256 := beq_iff_eq.mp rawFrame00Block3932_size_checked
            have hh := of_decide_eq_true rawFrame00Block3933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3933[255]!).singletonWord<(rawFrame00Block3934[0]!).singletonWord
            have hs : rawFrame00Block3933.size=256 := beq_iff_eq.mp rawFrame00Block3933_size_checked
            have hh := of_decide_eq_true rawFrame00Block3934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3934[255]!).singletonWord<(rawFrame00Block3935[0]!).singletonWord
            have hs : rawFrame00Block3934.size=256 := beq_iff_eq.mp rawFrame00Block3934_size_checked
            have hh := of_decide_eq_true rawFrame00Block3935_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00122_checked
#print axioms RawPart00122_size
#print axioms RawPart00122_boundary

end TanukiP62.RawSyndromeCover.CertificateData

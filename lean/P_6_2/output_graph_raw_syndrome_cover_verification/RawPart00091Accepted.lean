import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00091Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00091_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00091Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2912=true
              exact rawFrame00Block2912_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2913=true
              exact rawFrame00Block2913_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2914=true
              exact rawFrame00Block2914_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2915=true
              exact rawFrame00Block2915_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2916=true
              exact rawFrame00Block2916_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2917=true
              exact rawFrame00Block2917_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2918=true
              exact rawFrame00Block2918_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2919=true
              exact rawFrame00Block2919_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2920=true
              exact rawFrame00Block2920_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2921=true
              exact rawFrame00Block2921_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2922=true
              exact rawFrame00Block2922_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2923=true
              exact rawFrame00Block2923_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2924=true
              exact rawFrame00Block2924_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2925=true
              exact rawFrame00Block2925_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2926=true
              exact rawFrame00Block2926_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2927=true
              exact rawFrame00Block2927_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2928=true
              exact rawFrame00Block2928_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2929=true
              exact rawFrame00Block2929_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2930=true
              exact rawFrame00Block2930_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2931=true
              exact rawFrame00Block2931_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2932=true
              exact rawFrame00Block2932_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2933=true
              exact rawFrame00Block2933_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2934=true
              exact rawFrame00Block2934_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2935=true
              exact rawFrame00Block2935_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2936=true
              exact rawFrame00Block2936_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2937=true
              exact rawFrame00Block2937_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2938=true
              exact rawFrame00Block2938_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2939=true
              exact rawFrame00Block2939_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2940=true
              exact rawFrame00Block2940_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2941=true
              exact rawFrame00Block2941_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2942=true
              exact rawFrame00Block2942_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2943=true
              exact rawFrame00Block2943_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00091Lookup b)=true
    rw [show rawPart00091Lookup b=#[] by simp only [rawPart00091Lookup,if_neg hc]]
    rfl

theorem RawPart00091_size (b : Nat) (hb : b<32) : (rawPart00091Lookup b).size=min 256 (1562275-256*(2912+b)) := by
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
              change rawFrame00Block2912.size=min 256 (1562275-256*(2912+0))
              have he : min 256 (1562275-256*(2912+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2912_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2913.size=min 256 (1562275-256*(2912+1))
              have he : min 256 (1562275-256*(2912+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2913_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2914.size=min 256 (1562275-256*(2912+2))
              have he : min 256 (1562275-256*(2912+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2914_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2915.size=min 256 (1562275-256*(2912+3))
              have he : min 256 (1562275-256*(2912+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2915_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2916.size=min 256 (1562275-256*(2912+4))
              have he : min 256 (1562275-256*(2912+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2916_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2917.size=min 256 (1562275-256*(2912+5))
              have he : min 256 (1562275-256*(2912+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2917_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2918.size=min 256 (1562275-256*(2912+6))
              have he : min 256 (1562275-256*(2912+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2918_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2919.size=min 256 (1562275-256*(2912+7))
              have he : min 256 (1562275-256*(2912+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2919_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2920.size=min 256 (1562275-256*(2912+8))
              have he : min 256 (1562275-256*(2912+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2920_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2921.size=min 256 (1562275-256*(2912+9))
              have he : min 256 (1562275-256*(2912+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2921_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2922.size=min 256 (1562275-256*(2912+10))
              have he : min 256 (1562275-256*(2912+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2922_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2923.size=min 256 (1562275-256*(2912+11))
              have he : min 256 (1562275-256*(2912+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2923_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2924.size=min 256 (1562275-256*(2912+12))
              have he : min 256 (1562275-256*(2912+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2924_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2925.size=min 256 (1562275-256*(2912+13))
              have he : min 256 (1562275-256*(2912+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2925_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2926.size=min 256 (1562275-256*(2912+14))
              have he : min 256 (1562275-256*(2912+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2926_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2927.size=min 256 (1562275-256*(2912+15))
              have he : min 256 (1562275-256*(2912+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2927_size_checked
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
              change rawFrame00Block2928.size=min 256 (1562275-256*(2912+16))
              have he : min 256 (1562275-256*(2912+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2928_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2929.size=min 256 (1562275-256*(2912+17))
              have he : min 256 (1562275-256*(2912+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2929_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2930.size=min 256 (1562275-256*(2912+18))
              have he : min 256 (1562275-256*(2912+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2930_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2931.size=min 256 (1562275-256*(2912+19))
              have he : min 256 (1562275-256*(2912+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2931_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2932.size=min 256 (1562275-256*(2912+20))
              have he : min 256 (1562275-256*(2912+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2932_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2933.size=min 256 (1562275-256*(2912+21))
              have he : min 256 (1562275-256*(2912+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2933_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2934.size=min 256 (1562275-256*(2912+22))
              have he : min 256 (1562275-256*(2912+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2934_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2935.size=min 256 (1562275-256*(2912+23))
              have he : min 256 (1562275-256*(2912+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2935_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2936.size=min 256 (1562275-256*(2912+24))
              have he : min 256 (1562275-256*(2912+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2936_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2937.size=min 256 (1562275-256*(2912+25))
              have he : min 256 (1562275-256*(2912+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2937_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2938.size=min 256 (1562275-256*(2912+26))
              have he : min 256 (1562275-256*(2912+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2938_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2939.size=min 256 (1562275-256*(2912+27))
              have he : min 256 (1562275-256*(2912+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2939_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2940.size=min 256 (1562275-256*(2912+28))
              have he : min 256 (1562275-256*(2912+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2940_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2941.size=min 256 (1562275-256*(2912+29))
              have he : min 256 (1562275-256*(2912+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2941_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2942.size=min 256 (1562275-256*(2912+30))
              have he : min 256 (1562275-256*(2912+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2942_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2943.size=min 256 (1562275-256*(2912+31))
              have he : min 256 (1562275-256*(2912+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2943_size_checked
  ·
    have he : 1562275≤256*(2912+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00091Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00091_boundary (b : Nat) (hb : b<32) (hpos : 0<2912+b) (hactive : 256*(2912+b)<1562275) :
    ((if b=0 then rawPart00091Previous else rawPart00091Lookup (b-1))[255]!).singletonWord <
      ((rawPart00091Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2911[255]!).singletonWord<(rawFrame00Block2912[0]!).singletonWord
            have hs : rawFrame00Block2911.size=256 := beq_iff_eq.mp rawFrame00Block2911_size_checked
            have hh := of_decide_eq_true rawFrame00Block2912_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2912[255]!).singletonWord<(rawFrame00Block2913[0]!).singletonWord
            have hs : rawFrame00Block2912.size=256 := beq_iff_eq.mp rawFrame00Block2912_size_checked
            have hh := of_decide_eq_true rawFrame00Block2913_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2913[255]!).singletonWord<(rawFrame00Block2914[0]!).singletonWord
            have hs : rawFrame00Block2913.size=256 := beq_iff_eq.mp rawFrame00Block2913_size_checked
            have hh := of_decide_eq_true rawFrame00Block2914_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2914[255]!).singletonWord<(rawFrame00Block2915[0]!).singletonWord
            have hs : rawFrame00Block2914.size=256 := beq_iff_eq.mp rawFrame00Block2914_size_checked
            have hh := of_decide_eq_true rawFrame00Block2915_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2915[255]!).singletonWord<(rawFrame00Block2916[0]!).singletonWord
            have hs : rawFrame00Block2915.size=256 := beq_iff_eq.mp rawFrame00Block2915_size_checked
            have hh := of_decide_eq_true rawFrame00Block2916_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2916[255]!).singletonWord<(rawFrame00Block2917[0]!).singletonWord
            have hs : rawFrame00Block2916.size=256 := beq_iff_eq.mp rawFrame00Block2916_size_checked
            have hh := of_decide_eq_true rawFrame00Block2917_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2917[255]!).singletonWord<(rawFrame00Block2918[0]!).singletonWord
            have hs : rawFrame00Block2917.size=256 := beq_iff_eq.mp rawFrame00Block2917_size_checked
            have hh := of_decide_eq_true rawFrame00Block2918_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2918[255]!).singletonWord<(rawFrame00Block2919[0]!).singletonWord
            have hs : rawFrame00Block2918.size=256 := beq_iff_eq.mp rawFrame00Block2918_size_checked
            have hh := of_decide_eq_true rawFrame00Block2919_boundary_checked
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
            change (rawFrame00Block2919[255]!).singletonWord<(rawFrame00Block2920[0]!).singletonWord
            have hs : rawFrame00Block2919.size=256 := beq_iff_eq.mp rawFrame00Block2919_size_checked
            have hh := of_decide_eq_true rawFrame00Block2920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2920[255]!).singletonWord<(rawFrame00Block2921[0]!).singletonWord
            have hs : rawFrame00Block2920.size=256 := beq_iff_eq.mp rawFrame00Block2920_size_checked
            have hh := of_decide_eq_true rawFrame00Block2921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2921[255]!).singletonWord<(rawFrame00Block2922[0]!).singletonWord
            have hs : rawFrame00Block2921.size=256 := beq_iff_eq.mp rawFrame00Block2921_size_checked
            have hh := of_decide_eq_true rawFrame00Block2922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2922[255]!).singletonWord<(rawFrame00Block2923[0]!).singletonWord
            have hs : rawFrame00Block2922.size=256 := beq_iff_eq.mp rawFrame00Block2922_size_checked
            have hh := of_decide_eq_true rawFrame00Block2923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2923[255]!).singletonWord<(rawFrame00Block2924[0]!).singletonWord
            have hs : rawFrame00Block2923.size=256 := beq_iff_eq.mp rawFrame00Block2923_size_checked
            have hh := of_decide_eq_true rawFrame00Block2924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2924[255]!).singletonWord<(rawFrame00Block2925[0]!).singletonWord
            have hs : rawFrame00Block2924.size=256 := beq_iff_eq.mp rawFrame00Block2924_size_checked
            have hh := of_decide_eq_true rawFrame00Block2925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2925[255]!).singletonWord<(rawFrame00Block2926[0]!).singletonWord
            have hs : rawFrame00Block2925.size=256 := beq_iff_eq.mp rawFrame00Block2925_size_checked
            have hh := of_decide_eq_true rawFrame00Block2926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2926[255]!).singletonWord<(rawFrame00Block2927[0]!).singletonWord
            have hs : rawFrame00Block2926.size=256 := beq_iff_eq.mp rawFrame00Block2926_size_checked
            have hh := of_decide_eq_true rawFrame00Block2927_boundary_checked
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
            change (rawFrame00Block2927[255]!).singletonWord<(rawFrame00Block2928[0]!).singletonWord
            have hs : rawFrame00Block2927.size=256 := beq_iff_eq.mp rawFrame00Block2927_size_checked
            have hh := of_decide_eq_true rawFrame00Block2928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2928[255]!).singletonWord<(rawFrame00Block2929[0]!).singletonWord
            have hs : rawFrame00Block2928.size=256 := beq_iff_eq.mp rawFrame00Block2928_size_checked
            have hh := of_decide_eq_true rawFrame00Block2929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2929[255]!).singletonWord<(rawFrame00Block2930[0]!).singletonWord
            have hs : rawFrame00Block2929.size=256 := beq_iff_eq.mp rawFrame00Block2929_size_checked
            have hh := of_decide_eq_true rawFrame00Block2930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2930[255]!).singletonWord<(rawFrame00Block2931[0]!).singletonWord
            have hs : rawFrame00Block2930.size=256 := beq_iff_eq.mp rawFrame00Block2930_size_checked
            have hh := of_decide_eq_true rawFrame00Block2931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2931[255]!).singletonWord<(rawFrame00Block2932[0]!).singletonWord
            have hs : rawFrame00Block2931.size=256 := beq_iff_eq.mp rawFrame00Block2931_size_checked
            have hh := of_decide_eq_true rawFrame00Block2932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2932[255]!).singletonWord<(rawFrame00Block2933[0]!).singletonWord
            have hs : rawFrame00Block2932.size=256 := beq_iff_eq.mp rawFrame00Block2932_size_checked
            have hh := of_decide_eq_true rawFrame00Block2933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2933[255]!).singletonWord<(rawFrame00Block2934[0]!).singletonWord
            have hs : rawFrame00Block2933.size=256 := beq_iff_eq.mp rawFrame00Block2933_size_checked
            have hh := of_decide_eq_true rawFrame00Block2934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2934[255]!).singletonWord<(rawFrame00Block2935[0]!).singletonWord
            have hs : rawFrame00Block2934.size=256 := beq_iff_eq.mp rawFrame00Block2934_size_checked
            have hh := of_decide_eq_true rawFrame00Block2935_boundary_checked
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
            change (rawFrame00Block2935[255]!).singletonWord<(rawFrame00Block2936[0]!).singletonWord
            have hs : rawFrame00Block2935.size=256 := beq_iff_eq.mp rawFrame00Block2935_size_checked
            have hh := of_decide_eq_true rawFrame00Block2936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2936[255]!).singletonWord<(rawFrame00Block2937[0]!).singletonWord
            have hs : rawFrame00Block2936.size=256 := beq_iff_eq.mp rawFrame00Block2936_size_checked
            have hh := of_decide_eq_true rawFrame00Block2937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2937[255]!).singletonWord<(rawFrame00Block2938[0]!).singletonWord
            have hs : rawFrame00Block2937.size=256 := beq_iff_eq.mp rawFrame00Block2937_size_checked
            have hh := of_decide_eq_true rawFrame00Block2938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2938[255]!).singletonWord<(rawFrame00Block2939[0]!).singletonWord
            have hs : rawFrame00Block2938.size=256 := beq_iff_eq.mp rawFrame00Block2938_size_checked
            have hh := of_decide_eq_true rawFrame00Block2939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2939[255]!).singletonWord<(rawFrame00Block2940[0]!).singletonWord
            have hs : rawFrame00Block2939.size=256 := beq_iff_eq.mp rawFrame00Block2939_size_checked
            have hh := of_decide_eq_true rawFrame00Block2940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2940[255]!).singletonWord<(rawFrame00Block2941[0]!).singletonWord
            have hs : rawFrame00Block2940.size=256 := beq_iff_eq.mp rawFrame00Block2940_size_checked
            have hh := of_decide_eq_true rawFrame00Block2941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2941[255]!).singletonWord<(rawFrame00Block2942[0]!).singletonWord
            have hs : rawFrame00Block2941.size=256 := beq_iff_eq.mp rawFrame00Block2941_size_checked
            have hh := of_decide_eq_true rawFrame00Block2942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2942[255]!).singletonWord<(rawFrame00Block2943[0]!).singletonWord
            have hs : rawFrame00Block2942.size=256 := beq_iff_eq.mp rawFrame00Block2942_size_checked
            have hh := of_decide_eq_true rawFrame00Block2943_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00091_checked
#print axioms RawPart00091_size
#print axioms RawPart00091_boundary

end TanukiP62.RawSyndromeCover.CertificateData

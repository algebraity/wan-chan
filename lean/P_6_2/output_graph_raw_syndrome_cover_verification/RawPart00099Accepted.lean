import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00099Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part099Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part098Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00099_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00099Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3168=true
              exact rawFrame00Block3168_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3169=true
              exact rawFrame00Block3169_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3170=true
              exact rawFrame00Block3170_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3171=true
              exact rawFrame00Block3171_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3172=true
              exact rawFrame00Block3172_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3173=true
              exact rawFrame00Block3173_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3174=true
              exact rawFrame00Block3174_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3175=true
              exact rawFrame00Block3175_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3176=true
              exact rawFrame00Block3176_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3177=true
              exact rawFrame00Block3177_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3178=true
              exact rawFrame00Block3178_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3179=true
              exact rawFrame00Block3179_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3180=true
              exact rawFrame00Block3180_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3181=true
              exact rawFrame00Block3181_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3182=true
              exact rawFrame00Block3182_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3183=true
              exact rawFrame00Block3183_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3184=true
              exact rawFrame00Block3184_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3185=true
              exact rawFrame00Block3185_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3186=true
              exact rawFrame00Block3186_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3187=true
              exact rawFrame00Block3187_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3188=true
              exact rawFrame00Block3188_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3189=true
              exact rawFrame00Block3189_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3190=true
              exact rawFrame00Block3190_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3191=true
              exact rawFrame00Block3191_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3192=true
              exact rawFrame00Block3192_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3193=true
              exact rawFrame00Block3193_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3194=true
              exact rawFrame00Block3194_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3195=true
              exact rawFrame00Block3195_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3196=true
              exact rawFrame00Block3196_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3197=true
              exact rawFrame00Block3197_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3198=true
              exact rawFrame00Block3198_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3199=true
              exact rawFrame00Block3199_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00099Lookup b)=true
    rw [show rawPart00099Lookup b=#[] by simp only [rawPart00099Lookup,if_neg hc]]
    rfl

theorem RawPart00099_size (b : Nat) (hb : b<32) : (rawPart00099Lookup b).size=min 256 (1562275-256*(3168+b)) := by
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
              change rawFrame00Block3168.size=min 256 (1562275-256*(3168+0))
              have he : min 256 (1562275-256*(3168+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3168_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3169.size=min 256 (1562275-256*(3168+1))
              have he : min 256 (1562275-256*(3168+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3169_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3170.size=min 256 (1562275-256*(3168+2))
              have he : min 256 (1562275-256*(3168+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3170_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3171.size=min 256 (1562275-256*(3168+3))
              have he : min 256 (1562275-256*(3168+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3171_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3172.size=min 256 (1562275-256*(3168+4))
              have he : min 256 (1562275-256*(3168+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3172_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3173.size=min 256 (1562275-256*(3168+5))
              have he : min 256 (1562275-256*(3168+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3173_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3174.size=min 256 (1562275-256*(3168+6))
              have he : min 256 (1562275-256*(3168+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3174_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3175.size=min 256 (1562275-256*(3168+7))
              have he : min 256 (1562275-256*(3168+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3175_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3176.size=min 256 (1562275-256*(3168+8))
              have he : min 256 (1562275-256*(3168+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3176_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3177.size=min 256 (1562275-256*(3168+9))
              have he : min 256 (1562275-256*(3168+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3177_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3178.size=min 256 (1562275-256*(3168+10))
              have he : min 256 (1562275-256*(3168+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3178_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3179.size=min 256 (1562275-256*(3168+11))
              have he : min 256 (1562275-256*(3168+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3179_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3180.size=min 256 (1562275-256*(3168+12))
              have he : min 256 (1562275-256*(3168+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3180_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3181.size=min 256 (1562275-256*(3168+13))
              have he : min 256 (1562275-256*(3168+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3181_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3182.size=min 256 (1562275-256*(3168+14))
              have he : min 256 (1562275-256*(3168+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3182_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3183.size=min 256 (1562275-256*(3168+15))
              have he : min 256 (1562275-256*(3168+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3183_size_checked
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
              change rawFrame00Block3184.size=min 256 (1562275-256*(3168+16))
              have he : min 256 (1562275-256*(3168+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3184_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3185.size=min 256 (1562275-256*(3168+17))
              have he : min 256 (1562275-256*(3168+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3185_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3186.size=min 256 (1562275-256*(3168+18))
              have he : min 256 (1562275-256*(3168+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3186_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3187.size=min 256 (1562275-256*(3168+19))
              have he : min 256 (1562275-256*(3168+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3187_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3188.size=min 256 (1562275-256*(3168+20))
              have he : min 256 (1562275-256*(3168+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3188_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3189.size=min 256 (1562275-256*(3168+21))
              have he : min 256 (1562275-256*(3168+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3189_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3190.size=min 256 (1562275-256*(3168+22))
              have he : min 256 (1562275-256*(3168+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3190_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3191.size=min 256 (1562275-256*(3168+23))
              have he : min 256 (1562275-256*(3168+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3191_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3192.size=min 256 (1562275-256*(3168+24))
              have he : min 256 (1562275-256*(3168+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3192_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3193.size=min 256 (1562275-256*(3168+25))
              have he : min 256 (1562275-256*(3168+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3193_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3194.size=min 256 (1562275-256*(3168+26))
              have he : min 256 (1562275-256*(3168+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3194_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3195.size=min 256 (1562275-256*(3168+27))
              have he : min 256 (1562275-256*(3168+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3195_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3196.size=min 256 (1562275-256*(3168+28))
              have he : min 256 (1562275-256*(3168+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3196_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3197.size=min 256 (1562275-256*(3168+29))
              have he : min 256 (1562275-256*(3168+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3197_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3198.size=min 256 (1562275-256*(3168+30))
              have he : min 256 (1562275-256*(3168+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3198_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3199.size=min 256 (1562275-256*(3168+31))
              have he : min 256 (1562275-256*(3168+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3199_size_checked
  ·
    have he : 1562275≤256*(3168+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00099Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00099_boundary (b : Nat) (hb : b<32) (hpos : 0<3168+b) (hactive : 256*(3168+b)<1562275) :
    ((if b=0 then rawPart00099Previous else rawPart00099Lookup (b-1))[255]!).singletonWord <
      ((rawPart00099Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3167[255]!).singletonWord<(rawFrame00Block3168[0]!).singletonWord
            have hs : rawFrame00Block3167.size=256 := beq_iff_eq.mp rawFrame00Block3167_size_checked
            have hh := of_decide_eq_true rawFrame00Block3168_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3168[255]!).singletonWord<(rawFrame00Block3169[0]!).singletonWord
            have hs : rawFrame00Block3168.size=256 := beq_iff_eq.mp rawFrame00Block3168_size_checked
            have hh := of_decide_eq_true rawFrame00Block3169_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3169[255]!).singletonWord<(rawFrame00Block3170[0]!).singletonWord
            have hs : rawFrame00Block3169.size=256 := beq_iff_eq.mp rawFrame00Block3169_size_checked
            have hh := of_decide_eq_true rawFrame00Block3170_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3170[255]!).singletonWord<(rawFrame00Block3171[0]!).singletonWord
            have hs : rawFrame00Block3170.size=256 := beq_iff_eq.mp rawFrame00Block3170_size_checked
            have hh := of_decide_eq_true rawFrame00Block3171_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3171[255]!).singletonWord<(rawFrame00Block3172[0]!).singletonWord
            have hs : rawFrame00Block3171.size=256 := beq_iff_eq.mp rawFrame00Block3171_size_checked
            have hh := of_decide_eq_true rawFrame00Block3172_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3172[255]!).singletonWord<(rawFrame00Block3173[0]!).singletonWord
            have hs : rawFrame00Block3172.size=256 := beq_iff_eq.mp rawFrame00Block3172_size_checked
            have hh := of_decide_eq_true rawFrame00Block3173_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3173[255]!).singletonWord<(rawFrame00Block3174[0]!).singletonWord
            have hs : rawFrame00Block3173.size=256 := beq_iff_eq.mp rawFrame00Block3173_size_checked
            have hh := of_decide_eq_true rawFrame00Block3174_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3174[255]!).singletonWord<(rawFrame00Block3175[0]!).singletonWord
            have hs : rawFrame00Block3174.size=256 := beq_iff_eq.mp rawFrame00Block3174_size_checked
            have hh := of_decide_eq_true rawFrame00Block3175_boundary_checked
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
            change (rawFrame00Block3175[255]!).singletonWord<(rawFrame00Block3176[0]!).singletonWord
            have hs : rawFrame00Block3175.size=256 := beq_iff_eq.mp rawFrame00Block3175_size_checked
            have hh := of_decide_eq_true rawFrame00Block3176_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3176[255]!).singletonWord<(rawFrame00Block3177[0]!).singletonWord
            have hs : rawFrame00Block3176.size=256 := beq_iff_eq.mp rawFrame00Block3176_size_checked
            have hh := of_decide_eq_true rawFrame00Block3177_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3177[255]!).singletonWord<(rawFrame00Block3178[0]!).singletonWord
            have hs : rawFrame00Block3177.size=256 := beq_iff_eq.mp rawFrame00Block3177_size_checked
            have hh := of_decide_eq_true rawFrame00Block3178_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3178[255]!).singletonWord<(rawFrame00Block3179[0]!).singletonWord
            have hs : rawFrame00Block3178.size=256 := beq_iff_eq.mp rawFrame00Block3178_size_checked
            have hh := of_decide_eq_true rawFrame00Block3179_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3179[255]!).singletonWord<(rawFrame00Block3180[0]!).singletonWord
            have hs : rawFrame00Block3179.size=256 := beq_iff_eq.mp rawFrame00Block3179_size_checked
            have hh := of_decide_eq_true rawFrame00Block3180_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3180[255]!).singletonWord<(rawFrame00Block3181[0]!).singletonWord
            have hs : rawFrame00Block3180.size=256 := beq_iff_eq.mp rawFrame00Block3180_size_checked
            have hh := of_decide_eq_true rawFrame00Block3181_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3181[255]!).singletonWord<(rawFrame00Block3182[0]!).singletonWord
            have hs : rawFrame00Block3181.size=256 := beq_iff_eq.mp rawFrame00Block3181_size_checked
            have hh := of_decide_eq_true rawFrame00Block3182_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3182[255]!).singletonWord<(rawFrame00Block3183[0]!).singletonWord
            have hs : rawFrame00Block3182.size=256 := beq_iff_eq.mp rawFrame00Block3182_size_checked
            have hh := of_decide_eq_true rawFrame00Block3183_boundary_checked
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
            change (rawFrame00Block3183[255]!).singletonWord<(rawFrame00Block3184[0]!).singletonWord
            have hs : rawFrame00Block3183.size=256 := beq_iff_eq.mp rawFrame00Block3183_size_checked
            have hh := of_decide_eq_true rawFrame00Block3184_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3184[255]!).singletonWord<(rawFrame00Block3185[0]!).singletonWord
            have hs : rawFrame00Block3184.size=256 := beq_iff_eq.mp rawFrame00Block3184_size_checked
            have hh := of_decide_eq_true rawFrame00Block3185_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3185[255]!).singletonWord<(rawFrame00Block3186[0]!).singletonWord
            have hs : rawFrame00Block3185.size=256 := beq_iff_eq.mp rawFrame00Block3185_size_checked
            have hh := of_decide_eq_true rawFrame00Block3186_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3186[255]!).singletonWord<(rawFrame00Block3187[0]!).singletonWord
            have hs : rawFrame00Block3186.size=256 := beq_iff_eq.mp rawFrame00Block3186_size_checked
            have hh := of_decide_eq_true rawFrame00Block3187_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3187[255]!).singletonWord<(rawFrame00Block3188[0]!).singletonWord
            have hs : rawFrame00Block3187.size=256 := beq_iff_eq.mp rawFrame00Block3187_size_checked
            have hh := of_decide_eq_true rawFrame00Block3188_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3188[255]!).singletonWord<(rawFrame00Block3189[0]!).singletonWord
            have hs : rawFrame00Block3188.size=256 := beq_iff_eq.mp rawFrame00Block3188_size_checked
            have hh := of_decide_eq_true rawFrame00Block3189_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3189[255]!).singletonWord<(rawFrame00Block3190[0]!).singletonWord
            have hs : rawFrame00Block3189.size=256 := beq_iff_eq.mp rawFrame00Block3189_size_checked
            have hh := of_decide_eq_true rawFrame00Block3190_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3190[255]!).singletonWord<(rawFrame00Block3191[0]!).singletonWord
            have hs : rawFrame00Block3190.size=256 := beq_iff_eq.mp rawFrame00Block3190_size_checked
            have hh := of_decide_eq_true rawFrame00Block3191_boundary_checked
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
            change (rawFrame00Block3191[255]!).singletonWord<(rawFrame00Block3192[0]!).singletonWord
            have hs : rawFrame00Block3191.size=256 := beq_iff_eq.mp rawFrame00Block3191_size_checked
            have hh := of_decide_eq_true rawFrame00Block3192_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3192[255]!).singletonWord<(rawFrame00Block3193[0]!).singletonWord
            have hs : rawFrame00Block3192.size=256 := beq_iff_eq.mp rawFrame00Block3192_size_checked
            have hh := of_decide_eq_true rawFrame00Block3193_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3193[255]!).singletonWord<(rawFrame00Block3194[0]!).singletonWord
            have hs : rawFrame00Block3193.size=256 := beq_iff_eq.mp rawFrame00Block3193_size_checked
            have hh := of_decide_eq_true rawFrame00Block3194_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3194[255]!).singletonWord<(rawFrame00Block3195[0]!).singletonWord
            have hs : rawFrame00Block3194.size=256 := beq_iff_eq.mp rawFrame00Block3194_size_checked
            have hh := of_decide_eq_true rawFrame00Block3195_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3195[255]!).singletonWord<(rawFrame00Block3196[0]!).singletonWord
            have hs : rawFrame00Block3195.size=256 := beq_iff_eq.mp rawFrame00Block3195_size_checked
            have hh := of_decide_eq_true rawFrame00Block3196_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3196[255]!).singletonWord<(rawFrame00Block3197[0]!).singletonWord
            have hs : rawFrame00Block3196.size=256 := beq_iff_eq.mp rawFrame00Block3196_size_checked
            have hh := of_decide_eq_true rawFrame00Block3197_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3197[255]!).singletonWord<(rawFrame00Block3198[0]!).singletonWord
            have hs : rawFrame00Block3197.size=256 := beq_iff_eq.mp rawFrame00Block3197_size_checked
            have hh := of_decide_eq_true rawFrame00Block3198_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3198[255]!).singletonWord<(rawFrame00Block3199[0]!).singletonWord
            have hs : rawFrame00Block3198.size=256 := beq_iff_eq.mp rawFrame00Block3198_size_checked
            have hh := of_decide_eq_true rawFrame00Block3199_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00099_checked
#print axioms RawPart00099_size
#print axioms RawPart00099_boundary

end TanukiP62.RawSyndromeCover.CertificateData

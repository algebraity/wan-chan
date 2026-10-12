import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00090Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part090Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part089Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00090_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00090Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2880=true
              exact rawFrame00Block2880_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2881=true
              exact rawFrame00Block2881_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2882=true
              exact rawFrame00Block2882_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2883=true
              exact rawFrame00Block2883_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2884=true
              exact rawFrame00Block2884_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2885=true
              exact rawFrame00Block2885_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2886=true
              exact rawFrame00Block2886_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2887=true
              exact rawFrame00Block2887_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2888=true
              exact rawFrame00Block2888_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2889=true
              exact rawFrame00Block2889_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2890=true
              exact rawFrame00Block2890_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2891=true
              exact rawFrame00Block2891_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2892=true
              exact rawFrame00Block2892_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2893=true
              exact rawFrame00Block2893_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2894=true
              exact rawFrame00Block2894_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2895=true
              exact rawFrame00Block2895_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2896=true
              exact rawFrame00Block2896_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2897=true
              exact rawFrame00Block2897_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2898=true
              exact rawFrame00Block2898_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2899=true
              exact rawFrame00Block2899_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2900=true
              exact rawFrame00Block2900_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2901=true
              exact rawFrame00Block2901_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2902=true
              exact rawFrame00Block2902_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2903=true
              exact rawFrame00Block2903_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2904=true
              exact rawFrame00Block2904_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2905=true
              exact rawFrame00Block2905_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2906=true
              exact rawFrame00Block2906_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2907=true
              exact rawFrame00Block2907_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2908=true
              exact rawFrame00Block2908_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2909=true
              exact rawFrame00Block2909_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2910=true
              exact rawFrame00Block2910_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2911=true
              exact rawFrame00Block2911_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00090Lookup b)=true
    rw [show rawPart00090Lookup b=#[] by simp only [rawPart00090Lookup,if_neg hc]]
    rfl

theorem RawPart00090_size (b : Nat) (hb : b<32) : (rawPart00090Lookup b).size=min 256 (1562275-256*(2880+b)) := by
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
              change rawFrame00Block2880.size=min 256 (1562275-256*(2880+0))
              have he : min 256 (1562275-256*(2880+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2880_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2881.size=min 256 (1562275-256*(2880+1))
              have he : min 256 (1562275-256*(2880+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2881_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2882.size=min 256 (1562275-256*(2880+2))
              have he : min 256 (1562275-256*(2880+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2882_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2883.size=min 256 (1562275-256*(2880+3))
              have he : min 256 (1562275-256*(2880+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2883_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2884.size=min 256 (1562275-256*(2880+4))
              have he : min 256 (1562275-256*(2880+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2884_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2885.size=min 256 (1562275-256*(2880+5))
              have he : min 256 (1562275-256*(2880+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2885_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2886.size=min 256 (1562275-256*(2880+6))
              have he : min 256 (1562275-256*(2880+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2886_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2887.size=min 256 (1562275-256*(2880+7))
              have he : min 256 (1562275-256*(2880+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2887_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2888.size=min 256 (1562275-256*(2880+8))
              have he : min 256 (1562275-256*(2880+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2888_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2889.size=min 256 (1562275-256*(2880+9))
              have he : min 256 (1562275-256*(2880+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2889_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2890.size=min 256 (1562275-256*(2880+10))
              have he : min 256 (1562275-256*(2880+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2890_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2891.size=min 256 (1562275-256*(2880+11))
              have he : min 256 (1562275-256*(2880+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2891_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2892.size=min 256 (1562275-256*(2880+12))
              have he : min 256 (1562275-256*(2880+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2892_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2893.size=min 256 (1562275-256*(2880+13))
              have he : min 256 (1562275-256*(2880+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2893_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2894.size=min 256 (1562275-256*(2880+14))
              have he : min 256 (1562275-256*(2880+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2894_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2895.size=min 256 (1562275-256*(2880+15))
              have he : min 256 (1562275-256*(2880+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2895_size_checked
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
              change rawFrame00Block2896.size=min 256 (1562275-256*(2880+16))
              have he : min 256 (1562275-256*(2880+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2896_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2897.size=min 256 (1562275-256*(2880+17))
              have he : min 256 (1562275-256*(2880+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2897_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2898.size=min 256 (1562275-256*(2880+18))
              have he : min 256 (1562275-256*(2880+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2898_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2899.size=min 256 (1562275-256*(2880+19))
              have he : min 256 (1562275-256*(2880+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2899_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2900.size=min 256 (1562275-256*(2880+20))
              have he : min 256 (1562275-256*(2880+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2900_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2901.size=min 256 (1562275-256*(2880+21))
              have he : min 256 (1562275-256*(2880+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2901_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2902.size=min 256 (1562275-256*(2880+22))
              have he : min 256 (1562275-256*(2880+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2902_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2903.size=min 256 (1562275-256*(2880+23))
              have he : min 256 (1562275-256*(2880+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2903_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2904.size=min 256 (1562275-256*(2880+24))
              have he : min 256 (1562275-256*(2880+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2904_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2905.size=min 256 (1562275-256*(2880+25))
              have he : min 256 (1562275-256*(2880+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2905_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2906.size=min 256 (1562275-256*(2880+26))
              have he : min 256 (1562275-256*(2880+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2906_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2907.size=min 256 (1562275-256*(2880+27))
              have he : min 256 (1562275-256*(2880+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2907_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2908.size=min 256 (1562275-256*(2880+28))
              have he : min 256 (1562275-256*(2880+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2908_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2909.size=min 256 (1562275-256*(2880+29))
              have he : min 256 (1562275-256*(2880+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2909_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2910.size=min 256 (1562275-256*(2880+30))
              have he : min 256 (1562275-256*(2880+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2910_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2911.size=min 256 (1562275-256*(2880+31))
              have he : min 256 (1562275-256*(2880+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2911_size_checked
  ·
    have he : 1562275≤256*(2880+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00090Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00090_boundary (b : Nat) (hb : b<32) (hpos : 0<2880+b) (hactive : 256*(2880+b)<1562275) :
    ((if b=0 then rawPart00090Previous else rawPart00090Lookup (b-1))[255]!).singletonWord <
      ((rawPart00090Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2879[255]!).singletonWord<(rawFrame00Block2880[0]!).singletonWord
            have hs : rawFrame00Block2879.size=256 := beq_iff_eq.mp rawFrame00Block2879_size_checked
            have hh := of_decide_eq_true rawFrame00Block2880_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2880[255]!).singletonWord<(rawFrame00Block2881[0]!).singletonWord
            have hs : rawFrame00Block2880.size=256 := beq_iff_eq.mp rawFrame00Block2880_size_checked
            have hh := of_decide_eq_true rawFrame00Block2881_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2881[255]!).singletonWord<(rawFrame00Block2882[0]!).singletonWord
            have hs : rawFrame00Block2881.size=256 := beq_iff_eq.mp rawFrame00Block2881_size_checked
            have hh := of_decide_eq_true rawFrame00Block2882_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2882[255]!).singletonWord<(rawFrame00Block2883[0]!).singletonWord
            have hs : rawFrame00Block2882.size=256 := beq_iff_eq.mp rawFrame00Block2882_size_checked
            have hh := of_decide_eq_true rawFrame00Block2883_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2883[255]!).singletonWord<(rawFrame00Block2884[0]!).singletonWord
            have hs : rawFrame00Block2883.size=256 := beq_iff_eq.mp rawFrame00Block2883_size_checked
            have hh := of_decide_eq_true rawFrame00Block2884_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2884[255]!).singletonWord<(rawFrame00Block2885[0]!).singletonWord
            have hs : rawFrame00Block2884.size=256 := beq_iff_eq.mp rawFrame00Block2884_size_checked
            have hh := of_decide_eq_true rawFrame00Block2885_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2885[255]!).singletonWord<(rawFrame00Block2886[0]!).singletonWord
            have hs : rawFrame00Block2885.size=256 := beq_iff_eq.mp rawFrame00Block2885_size_checked
            have hh := of_decide_eq_true rawFrame00Block2886_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2886[255]!).singletonWord<(rawFrame00Block2887[0]!).singletonWord
            have hs : rawFrame00Block2886.size=256 := beq_iff_eq.mp rawFrame00Block2886_size_checked
            have hh := of_decide_eq_true rawFrame00Block2887_boundary_checked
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
            change (rawFrame00Block2887[255]!).singletonWord<(rawFrame00Block2888[0]!).singletonWord
            have hs : rawFrame00Block2887.size=256 := beq_iff_eq.mp rawFrame00Block2887_size_checked
            have hh := of_decide_eq_true rawFrame00Block2888_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2888[255]!).singletonWord<(rawFrame00Block2889[0]!).singletonWord
            have hs : rawFrame00Block2888.size=256 := beq_iff_eq.mp rawFrame00Block2888_size_checked
            have hh := of_decide_eq_true rawFrame00Block2889_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2889[255]!).singletonWord<(rawFrame00Block2890[0]!).singletonWord
            have hs : rawFrame00Block2889.size=256 := beq_iff_eq.mp rawFrame00Block2889_size_checked
            have hh := of_decide_eq_true rawFrame00Block2890_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2890[255]!).singletonWord<(rawFrame00Block2891[0]!).singletonWord
            have hs : rawFrame00Block2890.size=256 := beq_iff_eq.mp rawFrame00Block2890_size_checked
            have hh := of_decide_eq_true rawFrame00Block2891_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2891[255]!).singletonWord<(rawFrame00Block2892[0]!).singletonWord
            have hs : rawFrame00Block2891.size=256 := beq_iff_eq.mp rawFrame00Block2891_size_checked
            have hh := of_decide_eq_true rawFrame00Block2892_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2892[255]!).singletonWord<(rawFrame00Block2893[0]!).singletonWord
            have hs : rawFrame00Block2892.size=256 := beq_iff_eq.mp rawFrame00Block2892_size_checked
            have hh := of_decide_eq_true rawFrame00Block2893_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2893[255]!).singletonWord<(rawFrame00Block2894[0]!).singletonWord
            have hs : rawFrame00Block2893.size=256 := beq_iff_eq.mp rawFrame00Block2893_size_checked
            have hh := of_decide_eq_true rawFrame00Block2894_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2894[255]!).singletonWord<(rawFrame00Block2895[0]!).singletonWord
            have hs : rawFrame00Block2894.size=256 := beq_iff_eq.mp rawFrame00Block2894_size_checked
            have hh := of_decide_eq_true rawFrame00Block2895_boundary_checked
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
            change (rawFrame00Block2895[255]!).singletonWord<(rawFrame00Block2896[0]!).singletonWord
            have hs : rawFrame00Block2895.size=256 := beq_iff_eq.mp rawFrame00Block2895_size_checked
            have hh := of_decide_eq_true rawFrame00Block2896_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2896[255]!).singletonWord<(rawFrame00Block2897[0]!).singletonWord
            have hs : rawFrame00Block2896.size=256 := beq_iff_eq.mp rawFrame00Block2896_size_checked
            have hh := of_decide_eq_true rawFrame00Block2897_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2897[255]!).singletonWord<(rawFrame00Block2898[0]!).singletonWord
            have hs : rawFrame00Block2897.size=256 := beq_iff_eq.mp rawFrame00Block2897_size_checked
            have hh := of_decide_eq_true rawFrame00Block2898_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2898[255]!).singletonWord<(rawFrame00Block2899[0]!).singletonWord
            have hs : rawFrame00Block2898.size=256 := beq_iff_eq.mp rawFrame00Block2898_size_checked
            have hh := of_decide_eq_true rawFrame00Block2899_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2899[255]!).singletonWord<(rawFrame00Block2900[0]!).singletonWord
            have hs : rawFrame00Block2899.size=256 := beq_iff_eq.mp rawFrame00Block2899_size_checked
            have hh := of_decide_eq_true rawFrame00Block2900_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2900[255]!).singletonWord<(rawFrame00Block2901[0]!).singletonWord
            have hs : rawFrame00Block2900.size=256 := beq_iff_eq.mp rawFrame00Block2900_size_checked
            have hh := of_decide_eq_true rawFrame00Block2901_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2901[255]!).singletonWord<(rawFrame00Block2902[0]!).singletonWord
            have hs : rawFrame00Block2901.size=256 := beq_iff_eq.mp rawFrame00Block2901_size_checked
            have hh := of_decide_eq_true rawFrame00Block2902_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2902[255]!).singletonWord<(rawFrame00Block2903[0]!).singletonWord
            have hs : rawFrame00Block2902.size=256 := beq_iff_eq.mp rawFrame00Block2902_size_checked
            have hh := of_decide_eq_true rawFrame00Block2903_boundary_checked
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
            change (rawFrame00Block2903[255]!).singletonWord<(rawFrame00Block2904[0]!).singletonWord
            have hs : rawFrame00Block2903.size=256 := beq_iff_eq.mp rawFrame00Block2903_size_checked
            have hh := of_decide_eq_true rawFrame00Block2904_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2904[255]!).singletonWord<(rawFrame00Block2905[0]!).singletonWord
            have hs : rawFrame00Block2904.size=256 := beq_iff_eq.mp rawFrame00Block2904_size_checked
            have hh := of_decide_eq_true rawFrame00Block2905_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2905[255]!).singletonWord<(rawFrame00Block2906[0]!).singletonWord
            have hs : rawFrame00Block2905.size=256 := beq_iff_eq.mp rawFrame00Block2905_size_checked
            have hh := of_decide_eq_true rawFrame00Block2906_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2906[255]!).singletonWord<(rawFrame00Block2907[0]!).singletonWord
            have hs : rawFrame00Block2906.size=256 := beq_iff_eq.mp rawFrame00Block2906_size_checked
            have hh := of_decide_eq_true rawFrame00Block2907_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2907[255]!).singletonWord<(rawFrame00Block2908[0]!).singletonWord
            have hs : rawFrame00Block2907.size=256 := beq_iff_eq.mp rawFrame00Block2907_size_checked
            have hh := of_decide_eq_true rawFrame00Block2908_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2908[255]!).singletonWord<(rawFrame00Block2909[0]!).singletonWord
            have hs : rawFrame00Block2908.size=256 := beq_iff_eq.mp rawFrame00Block2908_size_checked
            have hh := of_decide_eq_true rawFrame00Block2909_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2909[255]!).singletonWord<(rawFrame00Block2910[0]!).singletonWord
            have hs : rawFrame00Block2909.size=256 := beq_iff_eq.mp rawFrame00Block2909_size_checked
            have hh := of_decide_eq_true rawFrame00Block2910_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2910[255]!).singletonWord<(rawFrame00Block2911[0]!).singletonWord
            have hs : rawFrame00Block2910.size=256 := beq_iff_eq.mp rawFrame00Block2910_size_checked
            have hh := of_decide_eq_true rawFrame00Block2911_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00090_checked
#print axioms RawPart00090_size
#print axioms RawPart00090_boundary

end TanukiP62.RawSyndromeCover.CertificateData

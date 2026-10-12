import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00083Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part083Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part082Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00083_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00083Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2656=true
              exact rawFrame00Block2656_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2657=true
              exact rawFrame00Block2657_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2658=true
              exact rawFrame00Block2658_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2659=true
              exact rawFrame00Block2659_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2660=true
              exact rawFrame00Block2660_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2661=true
              exact rawFrame00Block2661_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2662=true
              exact rawFrame00Block2662_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2663=true
              exact rawFrame00Block2663_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2664=true
              exact rawFrame00Block2664_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2665=true
              exact rawFrame00Block2665_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2666=true
              exact rawFrame00Block2666_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2667=true
              exact rawFrame00Block2667_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2668=true
              exact rawFrame00Block2668_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2669=true
              exact rawFrame00Block2669_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2670=true
              exact rawFrame00Block2670_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2671=true
              exact rawFrame00Block2671_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2672=true
              exact rawFrame00Block2672_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2673=true
              exact rawFrame00Block2673_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2674=true
              exact rawFrame00Block2674_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2675=true
              exact rawFrame00Block2675_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2676=true
              exact rawFrame00Block2676_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2677=true
              exact rawFrame00Block2677_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2678=true
              exact rawFrame00Block2678_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2679=true
              exact rawFrame00Block2679_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2680=true
              exact rawFrame00Block2680_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2681=true
              exact rawFrame00Block2681_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2682=true
              exact rawFrame00Block2682_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2683=true
              exact rawFrame00Block2683_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2684=true
              exact rawFrame00Block2684_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2685=true
              exact rawFrame00Block2685_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2686=true
              exact rawFrame00Block2686_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2687=true
              exact rawFrame00Block2687_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00083Lookup b)=true
    rw [show rawPart00083Lookup b=#[] by simp only [rawPart00083Lookup,if_neg hc]]
    rfl

theorem RawPart00083_size (b : Nat) (hb : b<32) : (rawPart00083Lookup b).size=min 256 (1562275-256*(2656+b)) := by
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
              change rawFrame00Block2656.size=min 256 (1562275-256*(2656+0))
              have he : min 256 (1562275-256*(2656+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2656_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2657.size=min 256 (1562275-256*(2656+1))
              have he : min 256 (1562275-256*(2656+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2657_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2658.size=min 256 (1562275-256*(2656+2))
              have he : min 256 (1562275-256*(2656+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2658_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2659.size=min 256 (1562275-256*(2656+3))
              have he : min 256 (1562275-256*(2656+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2659_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2660.size=min 256 (1562275-256*(2656+4))
              have he : min 256 (1562275-256*(2656+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2660_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2661.size=min 256 (1562275-256*(2656+5))
              have he : min 256 (1562275-256*(2656+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2661_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2662.size=min 256 (1562275-256*(2656+6))
              have he : min 256 (1562275-256*(2656+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2662_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2663.size=min 256 (1562275-256*(2656+7))
              have he : min 256 (1562275-256*(2656+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2663_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2664.size=min 256 (1562275-256*(2656+8))
              have he : min 256 (1562275-256*(2656+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2664_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2665.size=min 256 (1562275-256*(2656+9))
              have he : min 256 (1562275-256*(2656+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2665_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2666.size=min 256 (1562275-256*(2656+10))
              have he : min 256 (1562275-256*(2656+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2666_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2667.size=min 256 (1562275-256*(2656+11))
              have he : min 256 (1562275-256*(2656+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2667_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2668.size=min 256 (1562275-256*(2656+12))
              have he : min 256 (1562275-256*(2656+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2668_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2669.size=min 256 (1562275-256*(2656+13))
              have he : min 256 (1562275-256*(2656+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2669_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2670.size=min 256 (1562275-256*(2656+14))
              have he : min 256 (1562275-256*(2656+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2670_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2671.size=min 256 (1562275-256*(2656+15))
              have he : min 256 (1562275-256*(2656+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2671_size_checked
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
              change rawFrame00Block2672.size=min 256 (1562275-256*(2656+16))
              have he : min 256 (1562275-256*(2656+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2672_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2673.size=min 256 (1562275-256*(2656+17))
              have he : min 256 (1562275-256*(2656+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2673_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2674.size=min 256 (1562275-256*(2656+18))
              have he : min 256 (1562275-256*(2656+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2674_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2675.size=min 256 (1562275-256*(2656+19))
              have he : min 256 (1562275-256*(2656+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2675_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2676.size=min 256 (1562275-256*(2656+20))
              have he : min 256 (1562275-256*(2656+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2676_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2677.size=min 256 (1562275-256*(2656+21))
              have he : min 256 (1562275-256*(2656+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2677_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2678.size=min 256 (1562275-256*(2656+22))
              have he : min 256 (1562275-256*(2656+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2678_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2679.size=min 256 (1562275-256*(2656+23))
              have he : min 256 (1562275-256*(2656+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2679_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2680.size=min 256 (1562275-256*(2656+24))
              have he : min 256 (1562275-256*(2656+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2680_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2681.size=min 256 (1562275-256*(2656+25))
              have he : min 256 (1562275-256*(2656+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2681_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2682.size=min 256 (1562275-256*(2656+26))
              have he : min 256 (1562275-256*(2656+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2682_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2683.size=min 256 (1562275-256*(2656+27))
              have he : min 256 (1562275-256*(2656+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2683_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2684.size=min 256 (1562275-256*(2656+28))
              have he : min 256 (1562275-256*(2656+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2684_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2685.size=min 256 (1562275-256*(2656+29))
              have he : min 256 (1562275-256*(2656+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2685_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2686.size=min 256 (1562275-256*(2656+30))
              have he : min 256 (1562275-256*(2656+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2686_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2687.size=min 256 (1562275-256*(2656+31))
              have he : min 256 (1562275-256*(2656+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2687_size_checked
  ·
    have he : 1562275≤256*(2656+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00083Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00083_boundary (b : Nat) (hb : b<32) (hpos : 0<2656+b) (hactive : 256*(2656+b)<1562275) :
    ((if b=0 then rawPart00083Previous else rawPart00083Lookup (b-1))[255]!).singletonWord <
      ((rawPart00083Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2655[255]!).singletonWord<(rawFrame00Block2656[0]!).singletonWord
            have hs : rawFrame00Block2655.size=256 := beq_iff_eq.mp rawFrame00Block2655_size_checked
            have hh := of_decide_eq_true rawFrame00Block2656_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2656[255]!).singletonWord<(rawFrame00Block2657[0]!).singletonWord
            have hs : rawFrame00Block2656.size=256 := beq_iff_eq.mp rawFrame00Block2656_size_checked
            have hh := of_decide_eq_true rawFrame00Block2657_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2657[255]!).singletonWord<(rawFrame00Block2658[0]!).singletonWord
            have hs : rawFrame00Block2657.size=256 := beq_iff_eq.mp rawFrame00Block2657_size_checked
            have hh := of_decide_eq_true rawFrame00Block2658_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2658[255]!).singletonWord<(rawFrame00Block2659[0]!).singletonWord
            have hs : rawFrame00Block2658.size=256 := beq_iff_eq.mp rawFrame00Block2658_size_checked
            have hh := of_decide_eq_true rawFrame00Block2659_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2659[255]!).singletonWord<(rawFrame00Block2660[0]!).singletonWord
            have hs : rawFrame00Block2659.size=256 := beq_iff_eq.mp rawFrame00Block2659_size_checked
            have hh := of_decide_eq_true rawFrame00Block2660_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2660[255]!).singletonWord<(rawFrame00Block2661[0]!).singletonWord
            have hs : rawFrame00Block2660.size=256 := beq_iff_eq.mp rawFrame00Block2660_size_checked
            have hh := of_decide_eq_true rawFrame00Block2661_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2661[255]!).singletonWord<(rawFrame00Block2662[0]!).singletonWord
            have hs : rawFrame00Block2661.size=256 := beq_iff_eq.mp rawFrame00Block2661_size_checked
            have hh := of_decide_eq_true rawFrame00Block2662_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2662[255]!).singletonWord<(rawFrame00Block2663[0]!).singletonWord
            have hs : rawFrame00Block2662.size=256 := beq_iff_eq.mp rawFrame00Block2662_size_checked
            have hh := of_decide_eq_true rawFrame00Block2663_boundary_checked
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
            change (rawFrame00Block2663[255]!).singletonWord<(rawFrame00Block2664[0]!).singletonWord
            have hs : rawFrame00Block2663.size=256 := beq_iff_eq.mp rawFrame00Block2663_size_checked
            have hh := of_decide_eq_true rawFrame00Block2664_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2664[255]!).singletonWord<(rawFrame00Block2665[0]!).singletonWord
            have hs : rawFrame00Block2664.size=256 := beq_iff_eq.mp rawFrame00Block2664_size_checked
            have hh := of_decide_eq_true rawFrame00Block2665_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2665[255]!).singletonWord<(rawFrame00Block2666[0]!).singletonWord
            have hs : rawFrame00Block2665.size=256 := beq_iff_eq.mp rawFrame00Block2665_size_checked
            have hh := of_decide_eq_true rawFrame00Block2666_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2666[255]!).singletonWord<(rawFrame00Block2667[0]!).singletonWord
            have hs : rawFrame00Block2666.size=256 := beq_iff_eq.mp rawFrame00Block2666_size_checked
            have hh := of_decide_eq_true rawFrame00Block2667_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2667[255]!).singletonWord<(rawFrame00Block2668[0]!).singletonWord
            have hs : rawFrame00Block2667.size=256 := beq_iff_eq.mp rawFrame00Block2667_size_checked
            have hh := of_decide_eq_true rawFrame00Block2668_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2668[255]!).singletonWord<(rawFrame00Block2669[0]!).singletonWord
            have hs : rawFrame00Block2668.size=256 := beq_iff_eq.mp rawFrame00Block2668_size_checked
            have hh := of_decide_eq_true rawFrame00Block2669_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2669[255]!).singletonWord<(rawFrame00Block2670[0]!).singletonWord
            have hs : rawFrame00Block2669.size=256 := beq_iff_eq.mp rawFrame00Block2669_size_checked
            have hh := of_decide_eq_true rawFrame00Block2670_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2670[255]!).singletonWord<(rawFrame00Block2671[0]!).singletonWord
            have hs : rawFrame00Block2670.size=256 := beq_iff_eq.mp rawFrame00Block2670_size_checked
            have hh := of_decide_eq_true rawFrame00Block2671_boundary_checked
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
            change (rawFrame00Block2671[255]!).singletonWord<(rawFrame00Block2672[0]!).singletonWord
            have hs : rawFrame00Block2671.size=256 := beq_iff_eq.mp rawFrame00Block2671_size_checked
            have hh := of_decide_eq_true rawFrame00Block2672_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2672[255]!).singletonWord<(rawFrame00Block2673[0]!).singletonWord
            have hs : rawFrame00Block2672.size=256 := beq_iff_eq.mp rawFrame00Block2672_size_checked
            have hh := of_decide_eq_true rawFrame00Block2673_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2673[255]!).singletonWord<(rawFrame00Block2674[0]!).singletonWord
            have hs : rawFrame00Block2673.size=256 := beq_iff_eq.mp rawFrame00Block2673_size_checked
            have hh := of_decide_eq_true rawFrame00Block2674_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2674[255]!).singletonWord<(rawFrame00Block2675[0]!).singletonWord
            have hs : rawFrame00Block2674.size=256 := beq_iff_eq.mp rawFrame00Block2674_size_checked
            have hh := of_decide_eq_true rawFrame00Block2675_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2675[255]!).singletonWord<(rawFrame00Block2676[0]!).singletonWord
            have hs : rawFrame00Block2675.size=256 := beq_iff_eq.mp rawFrame00Block2675_size_checked
            have hh := of_decide_eq_true rawFrame00Block2676_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2676[255]!).singletonWord<(rawFrame00Block2677[0]!).singletonWord
            have hs : rawFrame00Block2676.size=256 := beq_iff_eq.mp rawFrame00Block2676_size_checked
            have hh := of_decide_eq_true rawFrame00Block2677_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2677[255]!).singletonWord<(rawFrame00Block2678[0]!).singletonWord
            have hs : rawFrame00Block2677.size=256 := beq_iff_eq.mp rawFrame00Block2677_size_checked
            have hh := of_decide_eq_true rawFrame00Block2678_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2678[255]!).singletonWord<(rawFrame00Block2679[0]!).singletonWord
            have hs : rawFrame00Block2678.size=256 := beq_iff_eq.mp rawFrame00Block2678_size_checked
            have hh := of_decide_eq_true rawFrame00Block2679_boundary_checked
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
            change (rawFrame00Block2679[255]!).singletonWord<(rawFrame00Block2680[0]!).singletonWord
            have hs : rawFrame00Block2679.size=256 := beq_iff_eq.mp rawFrame00Block2679_size_checked
            have hh := of_decide_eq_true rawFrame00Block2680_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2680[255]!).singletonWord<(rawFrame00Block2681[0]!).singletonWord
            have hs : rawFrame00Block2680.size=256 := beq_iff_eq.mp rawFrame00Block2680_size_checked
            have hh := of_decide_eq_true rawFrame00Block2681_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2681[255]!).singletonWord<(rawFrame00Block2682[0]!).singletonWord
            have hs : rawFrame00Block2681.size=256 := beq_iff_eq.mp rawFrame00Block2681_size_checked
            have hh := of_decide_eq_true rawFrame00Block2682_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2682[255]!).singletonWord<(rawFrame00Block2683[0]!).singletonWord
            have hs : rawFrame00Block2682.size=256 := beq_iff_eq.mp rawFrame00Block2682_size_checked
            have hh := of_decide_eq_true rawFrame00Block2683_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2683[255]!).singletonWord<(rawFrame00Block2684[0]!).singletonWord
            have hs : rawFrame00Block2683.size=256 := beq_iff_eq.mp rawFrame00Block2683_size_checked
            have hh := of_decide_eq_true rawFrame00Block2684_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2684[255]!).singletonWord<(rawFrame00Block2685[0]!).singletonWord
            have hs : rawFrame00Block2684.size=256 := beq_iff_eq.mp rawFrame00Block2684_size_checked
            have hh := of_decide_eq_true rawFrame00Block2685_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2685[255]!).singletonWord<(rawFrame00Block2686[0]!).singletonWord
            have hs : rawFrame00Block2685.size=256 := beq_iff_eq.mp rawFrame00Block2685_size_checked
            have hh := of_decide_eq_true rawFrame00Block2686_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2686[255]!).singletonWord<(rawFrame00Block2687[0]!).singletonWord
            have hs : rawFrame00Block2686.size=256 := beq_iff_eq.mp rawFrame00Block2686_size_checked
            have hh := of_decide_eq_true rawFrame00Block2687_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00083_checked
#print axioms RawPart00083_size
#print axioms RawPart00083_boundary

end TanukiP62.RawSyndromeCover.CertificateData

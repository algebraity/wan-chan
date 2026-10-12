import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00092Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part092Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part091Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00092_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00092Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2944=true
              exact rawFrame00Block2944_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2945=true
              exact rawFrame00Block2945_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2946=true
              exact rawFrame00Block2946_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2947=true
              exact rawFrame00Block2947_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2948=true
              exact rawFrame00Block2948_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2949=true
              exact rawFrame00Block2949_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2950=true
              exact rawFrame00Block2950_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2951=true
              exact rawFrame00Block2951_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2952=true
              exact rawFrame00Block2952_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2953=true
              exact rawFrame00Block2953_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2954=true
              exact rawFrame00Block2954_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2955=true
              exact rawFrame00Block2955_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2956=true
              exact rawFrame00Block2956_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2957=true
              exact rawFrame00Block2957_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2958=true
              exact rawFrame00Block2958_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2959=true
              exact rawFrame00Block2959_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2960=true
              exact rawFrame00Block2960_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2961=true
              exact rawFrame00Block2961_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2962=true
              exact rawFrame00Block2962_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2963=true
              exact rawFrame00Block2963_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2964=true
              exact rawFrame00Block2964_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2965=true
              exact rawFrame00Block2965_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2966=true
              exact rawFrame00Block2966_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2967=true
              exact rawFrame00Block2967_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2968=true
              exact rawFrame00Block2968_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2969=true
              exact rawFrame00Block2969_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2970=true
              exact rawFrame00Block2970_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2971=true
              exact rawFrame00Block2971_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2972=true
              exact rawFrame00Block2972_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2973=true
              exact rawFrame00Block2973_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2974=true
              exact rawFrame00Block2974_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block2975=true
              exact rawFrame00Block2975_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00092Lookup b)=true
    rw [show rawPart00092Lookup b=#[] by simp only [rawPart00092Lookup,if_neg hc]]
    rfl

theorem RawPart00092_size (b : Nat) (hb : b<32) : (rawPart00092Lookup b).size=min 256 (1562275-256*(2944+b)) := by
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
              change rawFrame00Block2944.size=min 256 (1562275-256*(2944+0))
              have he : min 256 (1562275-256*(2944+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2944_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block2945.size=min 256 (1562275-256*(2944+1))
              have he : min 256 (1562275-256*(2944+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2945_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block2946.size=min 256 (1562275-256*(2944+2))
              have he : min 256 (1562275-256*(2944+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2946_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block2947.size=min 256 (1562275-256*(2944+3))
              have he : min 256 (1562275-256*(2944+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2947_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block2948.size=min 256 (1562275-256*(2944+4))
              have he : min 256 (1562275-256*(2944+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2948_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block2949.size=min 256 (1562275-256*(2944+5))
              have he : min 256 (1562275-256*(2944+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2949_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block2950.size=min 256 (1562275-256*(2944+6))
              have he : min 256 (1562275-256*(2944+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2950_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block2951.size=min 256 (1562275-256*(2944+7))
              have he : min 256 (1562275-256*(2944+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2951_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block2952.size=min 256 (1562275-256*(2944+8))
              have he : min 256 (1562275-256*(2944+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2952_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block2953.size=min 256 (1562275-256*(2944+9))
              have he : min 256 (1562275-256*(2944+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2953_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block2954.size=min 256 (1562275-256*(2944+10))
              have he : min 256 (1562275-256*(2944+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2954_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block2955.size=min 256 (1562275-256*(2944+11))
              have he : min 256 (1562275-256*(2944+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2955_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block2956.size=min 256 (1562275-256*(2944+12))
              have he : min 256 (1562275-256*(2944+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2956_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block2957.size=min 256 (1562275-256*(2944+13))
              have he : min 256 (1562275-256*(2944+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2957_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block2958.size=min 256 (1562275-256*(2944+14))
              have he : min 256 (1562275-256*(2944+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2958_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block2959.size=min 256 (1562275-256*(2944+15))
              have he : min 256 (1562275-256*(2944+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2959_size_checked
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
              change rawFrame00Block2960.size=min 256 (1562275-256*(2944+16))
              have he : min 256 (1562275-256*(2944+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2960_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block2961.size=min 256 (1562275-256*(2944+17))
              have he : min 256 (1562275-256*(2944+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2961_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block2962.size=min 256 (1562275-256*(2944+18))
              have he : min 256 (1562275-256*(2944+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2962_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block2963.size=min 256 (1562275-256*(2944+19))
              have he : min 256 (1562275-256*(2944+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2963_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block2964.size=min 256 (1562275-256*(2944+20))
              have he : min 256 (1562275-256*(2944+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2964_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block2965.size=min 256 (1562275-256*(2944+21))
              have he : min 256 (1562275-256*(2944+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2965_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block2966.size=min 256 (1562275-256*(2944+22))
              have he : min 256 (1562275-256*(2944+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2966_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block2967.size=min 256 (1562275-256*(2944+23))
              have he : min 256 (1562275-256*(2944+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2967_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block2968.size=min 256 (1562275-256*(2944+24))
              have he : min 256 (1562275-256*(2944+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2968_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block2969.size=min 256 (1562275-256*(2944+25))
              have he : min 256 (1562275-256*(2944+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2969_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block2970.size=min 256 (1562275-256*(2944+26))
              have he : min 256 (1562275-256*(2944+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2970_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block2971.size=min 256 (1562275-256*(2944+27))
              have he : min 256 (1562275-256*(2944+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2971_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block2972.size=min 256 (1562275-256*(2944+28))
              have he : min 256 (1562275-256*(2944+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2972_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block2973.size=min 256 (1562275-256*(2944+29))
              have he : min 256 (1562275-256*(2944+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2973_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block2974.size=min 256 (1562275-256*(2944+30))
              have he : min 256 (1562275-256*(2944+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2974_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block2975.size=min 256 (1562275-256*(2944+31))
              have he : min 256 (1562275-256*(2944+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block2975_size_checked
  ·
    have he : 1562275≤256*(2944+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00092Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00092_boundary (b : Nat) (hb : b<32) (hpos : 0<2944+b) (hactive : 256*(2944+b)<1562275) :
    ((if b=0 then rawPart00092Previous else rawPart00092Lookup (b-1))[255]!).singletonWord <
      ((rawPart00092Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block2943[255]!).singletonWord<(rawFrame00Block2944[0]!).singletonWord
            have hs : rawFrame00Block2943.size=256 := beq_iff_eq.mp rawFrame00Block2943_size_checked
            have hh := of_decide_eq_true rawFrame00Block2944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block2944[255]!).singletonWord<(rawFrame00Block2945[0]!).singletonWord
            have hs : rawFrame00Block2944.size=256 := beq_iff_eq.mp rawFrame00Block2944_size_checked
            have hh := of_decide_eq_true rawFrame00Block2945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block2945[255]!).singletonWord<(rawFrame00Block2946[0]!).singletonWord
            have hs : rawFrame00Block2945.size=256 := beq_iff_eq.mp rawFrame00Block2945_size_checked
            have hh := of_decide_eq_true rawFrame00Block2946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block2946[255]!).singletonWord<(rawFrame00Block2947[0]!).singletonWord
            have hs : rawFrame00Block2946.size=256 := beq_iff_eq.mp rawFrame00Block2946_size_checked
            have hh := of_decide_eq_true rawFrame00Block2947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block2947[255]!).singletonWord<(rawFrame00Block2948[0]!).singletonWord
            have hs : rawFrame00Block2947.size=256 := beq_iff_eq.mp rawFrame00Block2947_size_checked
            have hh := of_decide_eq_true rawFrame00Block2948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block2948[255]!).singletonWord<(rawFrame00Block2949[0]!).singletonWord
            have hs : rawFrame00Block2948.size=256 := beq_iff_eq.mp rawFrame00Block2948_size_checked
            have hh := of_decide_eq_true rawFrame00Block2949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block2949[255]!).singletonWord<(rawFrame00Block2950[0]!).singletonWord
            have hs : rawFrame00Block2949.size=256 := beq_iff_eq.mp rawFrame00Block2949_size_checked
            have hh := of_decide_eq_true rawFrame00Block2950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block2950[255]!).singletonWord<(rawFrame00Block2951[0]!).singletonWord
            have hs : rawFrame00Block2950.size=256 := beq_iff_eq.mp rawFrame00Block2950_size_checked
            have hh := of_decide_eq_true rawFrame00Block2951_boundary_checked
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
            change (rawFrame00Block2951[255]!).singletonWord<(rawFrame00Block2952[0]!).singletonWord
            have hs : rawFrame00Block2951.size=256 := beq_iff_eq.mp rawFrame00Block2951_size_checked
            have hh := of_decide_eq_true rawFrame00Block2952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block2952[255]!).singletonWord<(rawFrame00Block2953[0]!).singletonWord
            have hs : rawFrame00Block2952.size=256 := beq_iff_eq.mp rawFrame00Block2952_size_checked
            have hh := of_decide_eq_true rawFrame00Block2953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block2953[255]!).singletonWord<(rawFrame00Block2954[0]!).singletonWord
            have hs : rawFrame00Block2953.size=256 := beq_iff_eq.mp rawFrame00Block2953_size_checked
            have hh := of_decide_eq_true rawFrame00Block2954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block2954[255]!).singletonWord<(rawFrame00Block2955[0]!).singletonWord
            have hs : rawFrame00Block2954.size=256 := beq_iff_eq.mp rawFrame00Block2954_size_checked
            have hh := of_decide_eq_true rawFrame00Block2955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block2955[255]!).singletonWord<(rawFrame00Block2956[0]!).singletonWord
            have hs : rawFrame00Block2955.size=256 := beq_iff_eq.mp rawFrame00Block2955_size_checked
            have hh := of_decide_eq_true rawFrame00Block2956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block2956[255]!).singletonWord<(rawFrame00Block2957[0]!).singletonWord
            have hs : rawFrame00Block2956.size=256 := beq_iff_eq.mp rawFrame00Block2956_size_checked
            have hh := of_decide_eq_true rawFrame00Block2957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block2957[255]!).singletonWord<(rawFrame00Block2958[0]!).singletonWord
            have hs : rawFrame00Block2957.size=256 := beq_iff_eq.mp rawFrame00Block2957_size_checked
            have hh := of_decide_eq_true rawFrame00Block2958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block2958[255]!).singletonWord<(rawFrame00Block2959[0]!).singletonWord
            have hs : rawFrame00Block2958.size=256 := beq_iff_eq.mp rawFrame00Block2958_size_checked
            have hh := of_decide_eq_true rawFrame00Block2959_boundary_checked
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
            change (rawFrame00Block2959[255]!).singletonWord<(rawFrame00Block2960[0]!).singletonWord
            have hs : rawFrame00Block2959.size=256 := beq_iff_eq.mp rawFrame00Block2959_size_checked
            have hh := of_decide_eq_true rawFrame00Block2960_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block2960[255]!).singletonWord<(rawFrame00Block2961[0]!).singletonWord
            have hs : rawFrame00Block2960.size=256 := beq_iff_eq.mp rawFrame00Block2960_size_checked
            have hh := of_decide_eq_true rawFrame00Block2961_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block2961[255]!).singletonWord<(rawFrame00Block2962[0]!).singletonWord
            have hs : rawFrame00Block2961.size=256 := beq_iff_eq.mp rawFrame00Block2961_size_checked
            have hh := of_decide_eq_true rawFrame00Block2962_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block2962[255]!).singletonWord<(rawFrame00Block2963[0]!).singletonWord
            have hs : rawFrame00Block2962.size=256 := beq_iff_eq.mp rawFrame00Block2962_size_checked
            have hh := of_decide_eq_true rawFrame00Block2963_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block2963[255]!).singletonWord<(rawFrame00Block2964[0]!).singletonWord
            have hs : rawFrame00Block2963.size=256 := beq_iff_eq.mp rawFrame00Block2963_size_checked
            have hh := of_decide_eq_true rawFrame00Block2964_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block2964[255]!).singletonWord<(rawFrame00Block2965[0]!).singletonWord
            have hs : rawFrame00Block2964.size=256 := beq_iff_eq.mp rawFrame00Block2964_size_checked
            have hh := of_decide_eq_true rawFrame00Block2965_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block2965[255]!).singletonWord<(rawFrame00Block2966[0]!).singletonWord
            have hs : rawFrame00Block2965.size=256 := beq_iff_eq.mp rawFrame00Block2965_size_checked
            have hh := of_decide_eq_true rawFrame00Block2966_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block2966[255]!).singletonWord<(rawFrame00Block2967[0]!).singletonWord
            have hs : rawFrame00Block2966.size=256 := beq_iff_eq.mp rawFrame00Block2966_size_checked
            have hh := of_decide_eq_true rawFrame00Block2967_boundary_checked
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
            change (rawFrame00Block2967[255]!).singletonWord<(rawFrame00Block2968[0]!).singletonWord
            have hs : rawFrame00Block2967.size=256 := beq_iff_eq.mp rawFrame00Block2967_size_checked
            have hh := of_decide_eq_true rawFrame00Block2968_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block2968[255]!).singletonWord<(rawFrame00Block2969[0]!).singletonWord
            have hs : rawFrame00Block2968.size=256 := beq_iff_eq.mp rawFrame00Block2968_size_checked
            have hh := of_decide_eq_true rawFrame00Block2969_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block2969[255]!).singletonWord<(rawFrame00Block2970[0]!).singletonWord
            have hs : rawFrame00Block2969.size=256 := beq_iff_eq.mp rawFrame00Block2969_size_checked
            have hh := of_decide_eq_true rawFrame00Block2970_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block2970[255]!).singletonWord<(rawFrame00Block2971[0]!).singletonWord
            have hs : rawFrame00Block2970.size=256 := beq_iff_eq.mp rawFrame00Block2970_size_checked
            have hh := of_decide_eq_true rawFrame00Block2971_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block2971[255]!).singletonWord<(rawFrame00Block2972[0]!).singletonWord
            have hs : rawFrame00Block2971.size=256 := beq_iff_eq.mp rawFrame00Block2971_size_checked
            have hh := of_decide_eq_true rawFrame00Block2972_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block2972[255]!).singletonWord<(rawFrame00Block2973[0]!).singletonWord
            have hs : rawFrame00Block2972.size=256 := beq_iff_eq.mp rawFrame00Block2972_size_checked
            have hh := of_decide_eq_true rawFrame00Block2973_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block2973[255]!).singletonWord<(rawFrame00Block2974[0]!).singletonWord
            have hs : rawFrame00Block2973.size=256 := beq_iff_eq.mp rawFrame00Block2973_size_checked
            have hh := of_decide_eq_true rawFrame00Block2974_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block2974[255]!).singletonWord<(rawFrame00Block2975[0]!).singletonWord
            have hs : rawFrame00Block2974.size=256 := beq_iff_eq.mp rawFrame00Block2974_size_checked
            have hh := of_decide_eq_true rawFrame00Block2975_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00092_checked
#print axioms RawPart00092_size
#print axioms RawPart00092_boundary

end TanukiP62.RawSyndromeCover.CertificateData

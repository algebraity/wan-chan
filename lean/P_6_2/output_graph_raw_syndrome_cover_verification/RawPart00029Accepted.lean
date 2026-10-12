import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00029Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part029Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part028Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00029_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00029Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0928=true
              exact rawFrame00Block0928_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0929=true
              exact rawFrame00Block0929_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0930=true
              exact rawFrame00Block0930_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0931=true
              exact rawFrame00Block0931_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0932=true
              exact rawFrame00Block0932_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0933=true
              exact rawFrame00Block0933_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0934=true
              exact rawFrame00Block0934_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0935=true
              exact rawFrame00Block0935_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0936=true
              exact rawFrame00Block0936_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0937=true
              exact rawFrame00Block0937_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0938=true
              exact rawFrame00Block0938_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0939=true
              exact rawFrame00Block0939_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0940=true
              exact rawFrame00Block0940_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0941=true
              exact rawFrame00Block0941_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0942=true
              exact rawFrame00Block0942_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0943=true
              exact rawFrame00Block0943_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0944=true
              exact rawFrame00Block0944_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0945=true
              exact rawFrame00Block0945_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0946=true
              exact rawFrame00Block0946_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0947=true
              exact rawFrame00Block0947_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0948=true
              exact rawFrame00Block0948_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0949=true
              exact rawFrame00Block0949_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0950=true
              exact rawFrame00Block0950_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0951=true
              exact rawFrame00Block0951_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0952=true
              exact rawFrame00Block0952_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0953=true
              exact rawFrame00Block0953_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0954=true
              exact rawFrame00Block0954_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0955=true
              exact rawFrame00Block0955_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0956=true
              exact rawFrame00Block0956_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0957=true
              exact rawFrame00Block0957_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0958=true
              exact rawFrame00Block0958_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0959=true
              exact rawFrame00Block0959_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00029Lookup b)=true
    rw [show rawPart00029Lookup b=#[] by simp only [rawPart00029Lookup,if_neg hc]]
    rfl

theorem RawPart00029_size (b : Nat) (hb : b<32) : (rawPart00029Lookup b).size=min 256 (1562275-256*(928+b)) := by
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
              change rawFrame00Block0928.size=min 256 (1562275-256*(928+0))
              have he : min 256 (1562275-256*(928+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0928_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0929.size=min 256 (1562275-256*(928+1))
              have he : min 256 (1562275-256*(928+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0929_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0930.size=min 256 (1562275-256*(928+2))
              have he : min 256 (1562275-256*(928+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0930_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0931.size=min 256 (1562275-256*(928+3))
              have he : min 256 (1562275-256*(928+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0931_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0932.size=min 256 (1562275-256*(928+4))
              have he : min 256 (1562275-256*(928+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0932_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0933.size=min 256 (1562275-256*(928+5))
              have he : min 256 (1562275-256*(928+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0933_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0934.size=min 256 (1562275-256*(928+6))
              have he : min 256 (1562275-256*(928+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0934_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0935.size=min 256 (1562275-256*(928+7))
              have he : min 256 (1562275-256*(928+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0935_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0936.size=min 256 (1562275-256*(928+8))
              have he : min 256 (1562275-256*(928+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0936_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0937.size=min 256 (1562275-256*(928+9))
              have he : min 256 (1562275-256*(928+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0937_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0938.size=min 256 (1562275-256*(928+10))
              have he : min 256 (1562275-256*(928+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0938_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0939.size=min 256 (1562275-256*(928+11))
              have he : min 256 (1562275-256*(928+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0939_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0940.size=min 256 (1562275-256*(928+12))
              have he : min 256 (1562275-256*(928+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0940_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0941.size=min 256 (1562275-256*(928+13))
              have he : min 256 (1562275-256*(928+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0941_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0942.size=min 256 (1562275-256*(928+14))
              have he : min 256 (1562275-256*(928+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0942_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0943.size=min 256 (1562275-256*(928+15))
              have he : min 256 (1562275-256*(928+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0943_size_checked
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
              change rawFrame00Block0944.size=min 256 (1562275-256*(928+16))
              have he : min 256 (1562275-256*(928+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0944_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0945.size=min 256 (1562275-256*(928+17))
              have he : min 256 (1562275-256*(928+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0945_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0946.size=min 256 (1562275-256*(928+18))
              have he : min 256 (1562275-256*(928+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0946_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0947.size=min 256 (1562275-256*(928+19))
              have he : min 256 (1562275-256*(928+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0947_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0948.size=min 256 (1562275-256*(928+20))
              have he : min 256 (1562275-256*(928+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0948_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0949.size=min 256 (1562275-256*(928+21))
              have he : min 256 (1562275-256*(928+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0949_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0950.size=min 256 (1562275-256*(928+22))
              have he : min 256 (1562275-256*(928+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0950_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0951.size=min 256 (1562275-256*(928+23))
              have he : min 256 (1562275-256*(928+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0951_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0952.size=min 256 (1562275-256*(928+24))
              have he : min 256 (1562275-256*(928+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0952_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0953.size=min 256 (1562275-256*(928+25))
              have he : min 256 (1562275-256*(928+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0953_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0954.size=min 256 (1562275-256*(928+26))
              have he : min 256 (1562275-256*(928+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0954_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0955.size=min 256 (1562275-256*(928+27))
              have he : min 256 (1562275-256*(928+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0955_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0956.size=min 256 (1562275-256*(928+28))
              have he : min 256 (1562275-256*(928+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0956_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0957.size=min 256 (1562275-256*(928+29))
              have he : min 256 (1562275-256*(928+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0957_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0958.size=min 256 (1562275-256*(928+30))
              have he : min 256 (1562275-256*(928+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0958_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0959.size=min 256 (1562275-256*(928+31))
              have he : min 256 (1562275-256*(928+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0959_size_checked
  ·
    have he : 1562275≤256*(928+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00029Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00029_boundary (b : Nat) (hb : b<32) (hpos : 0<928+b) (hactive : 256*(928+b)<1562275) :
    ((if b=0 then rawPart00029Previous else rawPart00029Lookup (b-1))[255]!).singletonWord <
      ((rawPart00029Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0927[255]!).singletonWord<(rawFrame00Block0928[0]!).singletonWord
            have hs : rawFrame00Block0927.size=256 := beq_iff_eq.mp rawFrame00Block0927_size_checked
            have hh := of_decide_eq_true rawFrame00Block0928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0928[255]!).singletonWord<(rawFrame00Block0929[0]!).singletonWord
            have hs : rawFrame00Block0928.size=256 := beq_iff_eq.mp rawFrame00Block0928_size_checked
            have hh := of_decide_eq_true rawFrame00Block0929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0929[255]!).singletonWord<(rawFrame00Block0930[0]!).singletonWord
            have hs : rawFrame00Block0929.size=256 := beq_iff_eq.mp rawFrame00Block0929_size_checked
            have hh := of_decide_eq_true rawFrame00Block0930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0930[255]!).singletonWord<(rawFrame00Block0931[0]!).singletonWord
            have hs : rawFrame00Block0930.size=256 := beq_iff_eq.mp rawFrame00Block0930_size_checked
            have hh := of_decide_eq_true rawFrame00Block0931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0931[255]!).singletonWord<(rawFrame00Block0932[0]!).singletonWord
            have hs : rawFrame00Block0931.size=256 := beq_iff_eq.mp rawFrame00Block0931_size_checked
            have hh := of_decide_eq_true rawFrame00Block0932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0932[255]!).singletonWord<(rawFrame00Block0933[0]!).singletonWord
            have hs : rawFrame00Block0932.size=256 := beq_iff_eq.mp rawFrame00Block0932_size_checked
            have hh := of_decide_eq_true rawFrame00Block0933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0933[255]!).singletonWord<(rawFrame00Block0934[0]!).singletonWord
            have hs : rawFrame00Block0933.size=256 := beq_iff_eq.mp rawFrame00Block0933_size_checked
            have hh := of_decide_eq_true rawFrame00Block0934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0934[255]!).singletonWord<(rawFrame00Block0935[0]!).singletonWord
            have hs : rawFrame00Block0934.size=256 := beq_iff_eq.mp rawFrame00Block0934_size_checked
            have hh := of_decide_eq_true rawFrame00Block0935_boundary_checked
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
            change (rawFrame00Block0935[255]!).singletonWord<(rawFrame00Block0936[0]!).singletonWord
            have hs : rawFrame00Block0935.size=256 := beq_iff_eq.mp rawFrame00Block0935_size_checked
            have hh := of_decide_eq_true rawFrame00Block0936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0936[255]!).singletonWord<(rawFrame00Block0937[0]!).singletonWord
            have hs : rawFrame00Block0936.size=256 := beq_iff_eq.mp rawFrame00Block0936_size_checked
            have hh := of_decide_eq_true rawFrame00Block0937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0937[255]!).singletonWord<(rawFrame00Block0938[0]!).singletonWord
            have hs : rawFrame00Block0937.size=256 := beq_iff_eq.mp rawFrame00Block0937_size_checked
            have hh := of_decide_eq_true rawFrame00Block0938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0938[255]!).singletonWord<(rawFrame00Block0939[0]!).singletonWord
            have hs : rawFrame00Block0938.size=256 := beq_iff_eq.mp rawFrame00Block0938_size_checked
            have hh := of_decide_eq_true rawFrame00Block0939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0939[255]!).singletonWord<(rawFrame00Block0940[0]!).singletonWord
            have hs : rawFrame00Block0939.size=256 := beq_iff_eq.mp rawFrame00Block0939_size_checked
            have hh := of_decide_eq_true rawFrame00Block0940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0940[255]!).singletonWord<(rawFrame00Block0941[0]!).singletonWord
            have hs : rawFrame00Block0940.size=256 := beq_iff_eq.mp rawFrame00Block0940_size_checked
            have hh := of_decide_eq_true rawFrame00Block0941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0941[255]!).singletonWord<(rawFrame00Block0942[0]!).singletonWord
            have hs : rawFrame00Block0941.size=256 := beq_iff_eq.mp rawFrame00Block0941_size_checked
            have hh := of_decide_eq_true rawFrame00Block0942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0942[255]!).singletonWord<(rawFrame00Block0943[0]!).singletonWord
            have hs : rawFrame00Block0942.size=256 := beq_iff_eq.mp rawFrame00Block0942_size_checked
            have hh := of_decide_eq_true rawFrame00Block0943_boundary_checked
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
            change (rawFrame00Block0943[255]!).singletonWord<(rawFrame00Block0944[0]!).singletonWord
            have hs : rawFrame00Block0943.size=256 := beq_iff_eq.mp rawFrame00Block0943_size_checked
            have hh := of_decide_eq_true rawFrame00Block0944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0944[255]!).singletonWord<(rawFrame00Block0945[0]!).singletonWord
            have hs : rawFrame00Block0944.size=256 := beq_iff_eq.mp rawFrame00Block0944_size_checked
            have hh := of_decide_eq_true rawFrame00Block0945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0945[255]!).singletonWord<(rawFrame00Block0946[0]!).singletonWord
            have hs : rawFrame00Block0945.size=256 := beq_iff_eq.mp rawFrame00Block0945_size_checked
            have hh := of_decide_eq_true rawFrame00Block0946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0946[255]!).singletonWord<(rawFrame00Block0947[0]!).singletonWord
            have hs : rawFrame00Block0946.size=256 := beq_iff_eq.mp rawFrame00Block0946_size_checked
            have hh := of_decide_eq_true rawFrame00Block0947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0947[255]!).singletonWord<(rawFrame00Block0948[0]!).singletonWord
            have hs : rawFrame00Block0947.size=256 := beq_iff_eq.mp rawFrame00Block0947_size_checked
            have hh := of_decide_eq_true rawFrame00Block0948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0948[255]!).singletonWord<(rawFrame00Block0949[0]!).singletonWord
            have hs : rawFrame00Block0948.size=256 := beq_iff_eq.mp rawFrame00Block0948_size_checked
            have hh := of_decide_eq_true rawFrame00Block0949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0949[255]!).singletonWord<(rawFrame00Block0950[0]!).singletonWord
            have hs : rawFrame00Block0949.size=256 := beq_iff_eq.mp rawFrame00Block0949_size_checked
            have hh := of_decide_eq_true rawFrame00Block0950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0950[255]!).singletonWord<(rawFrame00Block0951[0]!).singletonWord
            have hs : rawFrame00Block0950.size=256 := beq_iff_eq.mp rawFrame00Block0950_size_checked
            have hh := of_decide_eq_true rawFrame00Block0951_boundary_checked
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
            change (rawFrame00Block0951[255]!).singletonWord<(rawFrame00Block0952[0]!).singletonWord
            have hs : rawFrame00Block0951.size=256 := beq_iff_eq.mp rawFrame00Block0951_size_checked
            have hh := of_decide_eq_true rawFrame00Block0952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0952[255]!).singletonWord<(rawFrame00Block0953[0]!).singletonWord
            have hs : rawFrame00Block0952.size=256 := beq_iff_eq.mp rawFrame00Block0952_size_checked
            have hh := of_decide_eq_true rawFrame00Block0953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0953[255]!).singletonWord<(rawFrame00Block0954[0]!).singletonWord
            have hs : rawFrame00Block0953.size=256 := beq_iff_eq.mp rawFrame00Block0953_size_checked
            have hh := of_decide_eq_true rawFrame00Block0954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0954[255]!).singletonWord<(rawFrame00Block0955[0]!).singletonWord
            have hs : rawFrame00Block0954.size=256 := beq_iff_eq.mp rawFrame00Block0954_size_checked
            have hh := of_decide_eq_true rawFrame00Block0955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0955[255]!).singletonWord<(rawFrame00Block0956[0]!).singletonWord
            have hs : rawFrame00Block0955.size=256 := beq_iff_eq.mp rawFrame00Block0955_size_checked
            have hh := of_decide_eq_true rawFrame00Block0956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0956[255]!).singletonWord<(rawFrame00Block0957[0]!).singletonWord
            have hs : rawFrame00Block0956.size=256 := beq_iff_eq.mp rawFrame00Block0956_size_checked
            have hh := of_decide_eq_true rawFrame00Block0957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0957[255]!).singletonWord<(rawFrame00Block0958[0]!).singletonWord
            have hs : rawFrame00Block0957.size=256 := beq_iff_eq.mp rawFrame00Block0957_size_checked
            have hh := of_decide_eq_true rawFrame00Block0958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0958[255]!).singletonWord<(rawFrame00Block0959[0]!).singletonWord
            have hs : rawFrame00Block0958.size=256 := beq_iff_eq.mp rawFrame00Block0958_size_checked
            have hh := of_decide_eq_true rawFrame00Block0959_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00029_checked
#print axioms RawPart00029_size
#print axioms RawPart00029_boundary

end TanukiP62.RawSyndromeCover.CertificateData

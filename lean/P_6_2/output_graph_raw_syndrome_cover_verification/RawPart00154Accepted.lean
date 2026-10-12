import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00154Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part154Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part153Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00154_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00154Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4928=true
              exact rawFrame00Block4928_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4929=true
              exact rawFrame00Block4929_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4930=true
              exact rawFrame00Block4930_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4931=true
              exact rawFrame00Block4931_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4932=true
              exact rawFrame00Block4932_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4933=true
              exact rawFrame00Block4933_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4934=true
              exact rawFrame00Block4934_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4935=true
              exact rawFrame00Block4935_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4936=true
              exact rawFrame00Block4936_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4937=true
              exact rawFrame00Block4937_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4938=true
              exact rawFrame00Block4938_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4939=true
              exact rawFrame00Block4939_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4940=true
              exact rawFrame00Block4940_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4941=true
              exact rawFrame00Block4941_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4942=true
              exact rawFrame00Block4942_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4943=true
              exact rawFrame00Block4943_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4944=true
              exact rawFrame00Block4944_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4945=true
              exact rawFrame00Block4945_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4946=true
              exact rawFrame00Block4946_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4947=true
              exact rawFrame00Block4947_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4948=true
              exact rawFrame00Block4948_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4949=true
              exact rawFrame00Block4949_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4950=true
              exact rawFrame00Block4950_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4951=true
              exact rawFrame00Block4951_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4952=true
              exact rawFrame00Block4952_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4953=true
              exact rawFrame00Block4953_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4954=true
              exact rawFrame00Block4954_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4955=true
              exact rawFrame00Block4955_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4956=true
              exact rawFrame00Block4956_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4957=true
              exact rawFrame00Block4957_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4958=true
              exact rawFrame00Block4958_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4959=true
              exact rawFrame00Block4959_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00154Lookup b)=true
    rw [show rawPart00154Lookup b=#[] by simp only [rawPart00154Lookup,if_neg hc]]
    rfl

theorem RawPart00154_size (b : Nat) (hb : b<32) : (rawPart00154Lookup b).size=min 256 (1562275-256*(4928+b)) := by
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
              change rawFrame00Block4928.size=min 256 (1562275-256*(4928+0))
              have he : min 256 (1562275-256*(4928+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4928_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4929.size=min 256 (1562275-256*(4928+1))
              have he : min 256 (1562275-256*(4928+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4929_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4930.size=min 256 (1562275-256*(4928+2))
              have he : min 256 (1562275-256*(4928+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4930_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4931.size=min 256 (1562275-256*(4928+3))
              have he : min 256 (1562275-256*(4928+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4931_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4932.size=min 256 (1562275-256*(4928+4))
              have he : min 256 (1562275-256*(4928+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4932_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4933.size=min 256 (1562275-256*(4928+5))
              have he : min 256 (1562275-256*(4928+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4933_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4934.size=min 256 (1562275-256*(4928+6))
              have he : min 256 (1562275-256*(4928+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4934_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4935.size=min 256 (1562275-256*(4928+7))
              have he : min 256 (1562275-256*(4928+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4935_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4936.size=min 256 (1562275-256*(4928+8))
              have he : min 256 (1562275-256*(4928+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4936_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4937.size=min 256 (1562275-256*(4928+9))
              have he : min 256 (1562275-256*(4928+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4937_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4938.size=min 256 (1562275-256*(4928+10))
              have he : min 256 (1562275-256*(4928+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4938_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4939.size=min 256 (1562275-256*(4928+11))
              have he : min 256 (1562275-256*(4928+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4939_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4940.size=min 256 (1562275-256*(4928+12))
              have he : min 256 (1562275-256*(4928+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4940_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4941.size=min 256 (1562275-256*(4928+13))
              have he : min 256 (1562275-256*(4928+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4941_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4942.size=min 256 (1562275-256*(4928+14))
              have he : min 256 (1562275-256*(4928+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4942_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4943.size=min 256 (1562275-256*(4928+15))
              have he : min 256 (1562275-256*(4928+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4943_size_checked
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
              change rawFrame00Block4944.size=min 256 (1562275-256*(4928+16))
              have he : min 256 (1562275-256*(4928+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4944_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4945.size=min 256 (1562275-256*(4928+17))
              have he : min 256 (1562275-256*(4928+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4945_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4946.size=min 256 (1562275-256*(4928+18))
              have he : min 256 (1562275-256*(4928+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4946_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4947.size=min 256 (1562275-256*(4928+19))
              have he : min 256 (1562275-256*(4928+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4947_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4948.size=min 256 (1562275-256*(4928+20))
              have he : min 256 (1562275-256*(4928+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4948_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4949.size=min 256 (1562275-256*(4928+21))
              have he : min 256 (1562275-256*(4928+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4949_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4950.size=min 256 (1562275-256*(4928+22))
              have he : min 256 (1562275-256*(4928+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4950_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4951.size=min 256 (1562275-256*(4928+23))
              have he : min 256 (1562275-256*(4928+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4951_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4952.size=min 256 (1562275-256*(4928+24))
              have he : min 256 (1562275-256*(4928+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4952_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4953.size=min 256 (1562275-256*(4928+25))
              have he : min 256 (1562275-256*(4928+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4953_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4954.size=min 256 (1562275-256*(4928+26))
              have he : min 256 (1562275-256*(4928+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4954_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4955.size=min 256 (1562275-256*(4928+27))
              have he : min 256 (1562275-256*(4928+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4955_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4956.size=min 256 (1562275-256*(4928+28))
              have he : min 256 (1562275-256*(4928+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4956_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4957.size=min 256 (1562275-256*(4928+29))
              have he : min 256 (1562275-256*(4928+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4957_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4958.size=min 256 (1562275-256*(4928+30))
              have he : min 256 (1562275-256*(4928+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4958_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4959.size=min 256 (1562275-256*(4928+31))
              have he : min 256 (1562275-256*(4928+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4959_size_checked
  ·
    have he : 1562275≤256*(4928+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00154Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00154_boundary (b : Nat) (hb : b<32) (hpos : 0<4928+b) (hactive : 256*(4928+b)<1562275) :
    ((if b=0 then rawPart00154Previous else rawPart00154Lookup (b-1))[255]!).singletonWord <
      ((rawPart00154Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4927[255]!).singletonWord<(rawFrame00Block4928[0]!).singletonWord
            have hs : rawFrame00Block4927.size=256 := beq_iff_eq.mp rawFrame00Block4927_size_checked
            have hh := of_decide_eq_true rawFrame00Block4928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4928[255]!).singletonWord<(rawFrame00Block4929[0]!).singletonWord
            have hs : rawFrame00Block4928.size=256 := beq_iff_eq.mp rawFrame00Block4928_size_checked
            have hh := of_decide_eq_true rawFrame00Block4929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4929[255]!).singletonWord<(rawFrame00Block4930[0]!).singletonWord
            have hs : rawFrame00Block4929.size=256 := beq_iff_eq.mp rawFrame00Block4929_size_checked
            have hh := of_decide_eq_true rawFrame00Block4930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4930[255]!).singletonWord<(rawFrame00Block4931[0]!).singletonWord
            have hs : rawFrame00Block4930.size=256 := beq_iff_eq.mp rawFrame00Block4930_size_checked
            have hh := of_decide_eq_true rawFrame00Block4931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4931[255]!).singletonWord<(rawFrame00Block4932[0]!).singletonWord
            have hs : rawFrame00Block4931.size=256 := beq_iff_eq.mp rawFrame00Block4931_size_checked
            have hh := of_decide_eq_true rawFrame00Block4932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4932[255]!).singletonWord<(rawFrame00Block4933[0]!).singletonWord
            have hs : rawFrame00Block4932.size=256 := beq_iff_eq.mp rawFrame00Block4932_size_checked
            have hh := of_decide_eq_true rawFrame00Block4933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4933[255]!).singletonWord<(rawFrame00Block4934[0]!).singletonWord
            have hs : rawFrame00Block4933.size=256 := beq_iff_eq.mp rawFrame00Block4933_size_checked
            have hh := of_decide_eq_true rawFrame00Block4934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4934[255]!).singletonWord<(rawFrame00Block4935[0]!).singletonWord
            have hs : rawFrame00Block4934.size=256 := beq_iff_eq.mp rawFrame00Block4934_size_checked
            have hh := of_decide_eq_true rawFrame00Block4935_boundary_checked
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
            change (rawFrame00Block4935[255]!).singletonWord<(rawFrame00Block4936[0]!).singletonWord
            have hs : rawFrame00Block4935.size=256 := beq_iff_eq.mp rawFrame00Block4935_size_checked
            have hh := of_decide_eq_true rawFrame00Block4936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4936[255]!).singletonWord<(rawFrame00Block4937[0]!).singletonWord
            have hs : rawFrame00Block4936.size=256 := beq_iff_eq.mp rawFrame00Block4936_size_checked
            have hh := of_decide_eq_true rawFrame00Block4937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4937[255]!).singletonWord<(rawFrame00Block4938[0]!).singletonWord
            have hs : rawFrame00Block4937.size=256 := beq_iff_eq.mp rawFrame00Block4937_size_checked
            have hh := of_decide_eq_true rawFrame00Block4938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4938[255]!).singletonWord<(rawFrame00Block4939[0]!).singletonWord
            have hs : rawFrame00Block4938.size=256 := beq_iff_eq.mp rawFrame00Block4938_size_checked
            have hh := of_decide_eq_true rawFrame00Block4939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4939[255]!).singletonWord<(rawFrame00Block4940[0]!).singletonWord
            have hs : rawFrame00Block4939.size=256 := beq_iff_eq.mp rawFrame00Block4939_size_checked
            have hh := of_decide_eq_true rawFrame00Block4940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4940[255]!).singletonWord<(rawFrame00Block4941[0]!).singletonWord
            have hs : rawFrame00Block4940.size=256 := beq_iff_eq.mp rawFrame00Block4940_size_checked
            have hh := of_decide_eq_true rawFrame00Block4941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4941[255]!).singletonWord<(rawFrame00Block4942[0]!).singletonWord
            have hs : rawFrame00Block4941.size=256 := beq_iff_eq.mp rawFrame00Block4941_size_checked
            have hh := of_decide_eq_true rawFrame00Block4942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4942[255]!).singletonWord<(rawFrame00Block4943[0]!).singletonWord
            have hs : rawFrame00Block4942.size=256 := beq_iff_eq.mp rawFrame00Block4942_size_checked
            have hh := of_decide_eq_true rawFrame00Block4943_boundary_checked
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
            change (rawFrame00Block4943[255]!).singletonWord<(rawFrame00Block4944[0]!).singletonWord
            have hs : rawFrame00Block4943.size=256 := beq_iff_eq.mp rawFrame00Block4943_size_checked
            have hh := of_decide_eq_true rawFrame00Block4944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4944[255]!).singletonWord<(rawFrame00Block4945[0]!).singletonWord
            have hs : rawFrame00Block4944.size=256 := beq_iff_eq.mp rawFrame00Block4944_size_checked
            have hh := of_decide_eq_true rawFrame00Block4945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4945[255]!).singletonWord<(rawFrame00Block4946[0]!).singletonWord
            have hs : rawFrame00Block4945.size=256 := beq_iff_eq.mp rawFrame00Block4945_size_checked
            have hh := of_decide_eq_true rawFrame00Block4946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4946[255]!).singletonWord<(rawFrame00Block4947[0]!).singletonWord
            have hs : rawFrame00Block4946.size=256 := beq_iff_eq.mp rawFrame00Block4946_size_checked
            have hh := of_decide_eq_true rawFrame00Block4947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4947[255]!).singletonWord<(rawFrame00Block4948[0]!).singletonWord
            have hs : rawFrame00Block4947.size=256 := beq_iff_eq.mp rawFrame00Block4947_size_checked
            have hh := of_decide_eq_true rawFrame00Block4948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4948[255]!).singletonWord<(rawFrame00Block4949[0]!).singletonWord
            have hs : rawFrame00Block4948.size=256 := beq_iff_eq.mp rawFrame00Block4948_size_checked
            have hh := of_decide_eq_true rawFrame00Block4949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4949[255]!).singletonWord<(rawFrame00Block4950[0]!).singletonWord
            have hs : rawFrame00Block4949.size=256 := beq_iff_eq.mp rawFrame00Block4949_size_checked
            have hh := of_decide_eq_true rawFrame00Block4950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4950[255]!).singletonWord<(rawFrame00Block4951[0]!).singletonWord
            have hs : rawFrame00Block4950.size=256 := beq_iff_eq.mp rawFrame00Block4950_size_checked
            have hh := of_decide_eq_true rawFrame00Block4951_boundary_checked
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
            change (rawFrame00Block4951[255]!).singletonWord<(rawFrame00Block4952[0]!).singletonWord
            have hs : rawFrame00Block4951.size=256 := beq_iff_eq.mp rawFrame00Block4951_size_checked
            have hh := of_decide_eq_true rawFrame00Block4952_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4952[255]!).singletonWord<(rawFrame00Block4953[0]!).singletonWord
            have hs : rawFrame00Block4952.size=256 := beq_iff_eq.mp rawFrame00Block4952_size_checked
            have hh := of_decide_eq_true rawFrame00Block4953_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4953[255]!).singletonWord<(rawFrame00Block4954[0]!).singletonWord
            have hs : rawFrame00Block4953.size=256 := beq_iff_eq.mp rawFrame00Block4953_size_checked
            have hh := of_decide_eq_true rawFrame00Block4954_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4954[255]!).singletonWord<(rawFrame00Block4955[0]!).singletonWord
            have hs : rawFrame00Block4954.size=256 := beq_iff_eq.mp rawFrame00Block4954_size_checked
            have hh := of_decide_eq_true rawFrame00Block4955_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4955[255]!).singletonWord<(rawFrame00Block4956[0]!).singletonWord
            have hs : rawFrame00Block4955.size=256 := beq_iff_eq.mp rawFrame00Block4955_size_checked
            have hh := of_decide_eq_true rawFrame00Block4956_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4956[255]!).singletonWord<(rawFrame00Block4957[0]!).singletonWord
            have hs : rawFrame00Block4956.size=256 := beq_iff_eq.mp rawFrame00Block4956_size_checked
            have hh := of_decide_eq_true rawFrame00Block4957_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4957[255]!).singletonWord<(rawFrame00Block4958[0]!).singletonWord
            have hs : rawFrame00Block4957.size=256 := beq_iff_eq.mp rawFrame00Block4957_size_checked
            have hh := of_decide_eq_true rawFrame00Block4958_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4958[255]!).singletonWord<(rawFrame00Block4959[0]!).singletonWord
            have hs : rawFrame00Block4958.size=256 := beq_iff_eq.mp rawFrame00Block4958_size_checked
            have hh := of_decide_eq_true rawFrame00Block4959_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00154_checked
#print axioms RawPart00154_size
#print axioms RawPart00154_boundary

end TanukiP62.RawSyndromeCover.CertificateData

import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00105Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part105Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part104Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00105_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00105Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3360=true
              exact rawFrame00Block3360_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3361=true
              exact rawFrame00Block3361_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3362=true
              exact rawFrame00Block3362_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3363=true
              exact rawFrame00Block3363_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3364=true
              exact rawFrame00Block3364_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3365=true
              exact rawFrame00Block3365_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3366=true
              exact rawFrame00Block3366_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3367=true
              exact rawFrame00Block3367_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3368=true
              exact rawFrame00Block3368_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3369=true
              exact rawFrame00Block3369_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3370=true
              exact rawFrame00Block3370_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3371=true
              exact rawFrame00Block3371_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3372=true
              exact rawFrame00Block3372_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3373=true
              exact rawFrame00Block3373_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3374=true
              exact rawFrame00Block3374_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3375=true
              exact rawFrame00Block3375_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3376=true
              exact rawFrame00Block3376_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3377=true
              exact rawFrame00Block3377_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3378=true
              exact rawFrame00Block3378_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3379=true
              exact rawFrame00Block3379_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3380=true
              exact rawFrame00Block3380_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3381=true
              exact rawFrame00Block3381_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3382=true
              exact rawFrame00Block3382_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3383=true
              exact rawFrame00Block3383_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3384=true
              exact rawFrame00Block3384_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3385=true
              exact rawFrame00Block3385_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3386=true
              exact rawFrame00Block3386_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3387=true
              exact rawFrame00Block3387_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3388=true
              exact rawFrame00Block3388_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3389=true
              exact rawFrame00Block3389_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3390=true
              exact rawFrame00Block3390_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block3391=true
              exact rawFrame00Block3391_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00105Lookup b)=true
    rw [show rawPart00105Lookup b=#[] by simp only [rawPart00105Lookup,if_neg hc]]
    rfl

theorem RawPart00105_size (b : Nat) (hb : b<32) : (rawPart00105Lookup b).size=min 256 (1562275-256*(3360+b)) := by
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
              change rawFrame00Block3360.size=min 256 (1562275-256*(3360+0))
              have he : min 256 (1562275-256*(3360+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3360_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block3361.size=min 256 (1562275-256*(3360+1))
              have he : min 256 (1562275-256*(3360+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3361_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block3362.size=min 256 (1562275-256*(3360+2))
              have he : min 256 (1562275-256*(3360+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3362_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block3363.size=min 256 (1562275-256*(3360+3))
              have he : min 256 (1562275-256*(3360+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3363_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block3364.size=min 256 (1562275-256*(3360+4))
              have he : min 256 (1562275-256*(3360+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3364_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block3365.size=min 256 (1562275-256*(3360+5))
              have he : min 256 (1562275-256*(3360+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3365_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block3366.size=min 256 (1562275-256*(3360+6))
              have he : min 256 (1562275-256*(3360+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3366_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block3367.size=min 256 (1562275-256*(3360+7))
              have he : min 256 (1562275-256*(3360+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3367_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block3368.size=min 256 (1562275-256*(3360+8))
              have he : min 256 (1562275-256*(3360+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3368_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block3369.size=min 256 (1562275-256*(3360+9))
              have he : min 256 (1562275-256*(3360+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3369_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block3370.size=min 256 (1562275-256*(3360+10))
              have he : min 256 (1562275-256*(3360+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3370_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block3371.size=min 256 (1562275-256*(3360+11))
              have he : min 256 (1562275-256*(3360+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3371_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block3372.size=min 256 (1562275-256*(3360+12))
              have he : min 256 (1562275-256*(3360+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3372_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block3373.size=min 256 (1562275-256*(3360+13))
              have he : min 256 (1562275-256*(3360+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3373_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block3374.size=min 256 (1562275-256*(3360+14))
              have he : min 256 (1562275-256*(3360+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3374_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block3375.size=min 256 (1562275-256*(3360+15))
              have he : min 256 (1562275-256*(3360+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3375_size_checked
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
              change rawFrame00Block3376.size=min 256 (1562275-256*(3360+16))
              have he : min 256 (1562275-256*(3360+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3376_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block3377.size=min 256 (1562275-256*(3360+17))
              have he : min 256 (1562275-256*(3360+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3377_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block3378.size=min 256 (1562275-256*(3360+18))
              have he : min 256 (1562275-256*(3360+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3378_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block3379.size=min 256 (1562275-256*(3360+19))
              have he : min 256 (1562275-256*(3360+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3379_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block3380.size=min 256 (1562275-256*(3360+20))
              have he : min 256 (1562275-256*(3360+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3380_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block3381.size=min 256 (1562275-256*(3360+21))
              have he : min 256 (1562275-256*(3360+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3381_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block3382.size=min 256 (1562275-256*(3360+22))
              have he : min 256 (1562275-256*(3360+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3382_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block3383.size=min 256 (1562275-256*(3360+23))
              have he : min 256 (1562275-256*(3360+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3383_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block3384.size=min 256 (1562275-256*(3360+24))
              have he : min 256 (1562275-256*(3360+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3384_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block3385.size=min 256 (1562275-256*(3360+25))
              have he : min 256 (1562275-256*(3360+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3385_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block3386.size=min 256 (1562275-256*(3360+26))
              have he : min 256 (1562275-256*(3360+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3386_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block3387.size=min 256 (1562275-256*(3360+27))
              have he : min 256 (1562275-256*(3360+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3387_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block3388.size=min 256 (1562275-256*(3360+28))
              have he : min 256 (1562275-256*(3360+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3388_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block3389.size=min 256 (1562275-256*(3360+29))
              have he : min 256 (1562275-256*(3360+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3389_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block3390.size=min 256 (1562275-256*(3360+30))
              have he : min 256 (1562275-256*(3360+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3390_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block3391.size=min 256 (1562275-256*(3360+31))
              have he : min 256 (1562275-256*(3360+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block3391_size_checked
  ·
    have he : 1562275≤256*(3360+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00105Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00105_boundary (b : Nat) (hb : b<32) (hpos : 0<3360+b) (hactive : 256*(3360+b)<1562275) :
    ((if b=0 then rawPart00105Previous else rawPart00105Lookup (b-1))[255]!).singletonWord <
      ((rawPart00105Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block3359[255]!).singletonWord<(rawFrame00Block3360[0]!).singletonWord
            have hs : rawFrame00Block3359.size=256 := beq_iff_eq.mp rawFrame00Block3359_size_checked
            have hh := of_decide_eq_true rawFrame00Block3360_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block3360[255]!).singletonWord<(rawFrame00Block3361[0]!).singletonWord
            have hs : rawFrame00Block3360.size=256 := beq_iff_eq.mp rawFrame00Block3360_size_checked
            have hh := of_decide_eq_true rawFrame00Block3361_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block3361[255]!).singletonWord<(rawFrame00Block3362[0]!).singletonWord
            have hs : rawFrame00Block3361.size=256 := beq_iff_eq.mp rawFrame00Block3361_size_checked
            have hh := of_decide_eq_true rawFrame00Block3362_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block3362[255]!).singletonWord<(rawFrame00Block3363[0]!).singletonWord
            have hs : rawFrame00Block3362.size=256 := beq_iff_eq.mp rawFrame00Block3362_size_checked
            have hh := of_decide_eq_true rawFrame00Block3363_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block3363[255]!).singletonWord<(rawFrame00Block3364[0]!).singletonWord
            have hs : rawFrame00Block3363.size=256 := beq_iff_eq.mp rawFrame00Block3363_size_checked
            have hh := of_decide_eq_true rawFrame00Block3364_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block3364[255]!).singletonWord<(rawFrame00Block3365[0]!).singletonWord
            have hs : rawFrame00Block3364.size=256 := beq_iff_eq.mp rawFrame00Block3364_size_checked
            have hh := of_decide_eq_true rawFrame00Block3365_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block3365[255]!).singletonWord<(rawFrame00Block3366[0]!).singletonWord
            have hs : rawFrame00Block3365.size=256 := beq_iff_eq.mp rawFrame00Block3365_size_checked
            have hh := of_decide_eq_true rawFrame00Block3366_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block3366[255]!).singletonWord<(rawFrame00Block3367[0]!).singletonWord
            have hs : rawFrame00Block3366.size=256 := beq_iff_eq.mp rawFrame00Block3366_size_checked
            have hh := of_decide_eq_true rawFrame00Block3367_boundary_checked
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
            change (rawFrame00Block3367[255]!).singletonWord<(rawFrame00Block3368[0]!).singletonWord
            have hs : rawFrame00Block3367.size=256 := beq_iff_eq.mp rawFrame00Block3367_size_checked
            have hh := of_decide_eq_true rawFrame00Block3368_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block3368[255]!).singletonWord<(rawFrame00Block3369[0]!).singletonWord
            have hs : rawFrame00Block3368.size=256 := beq_iff_eq.mp rawFrame00Block3368_size_checked
            have hh := of_decide_eq_true rawFrame00Block3369_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block3369[255]!).singletonWord<(rawFrame00Block3370[0]!).singletonWord
            have hs : rawFrame00Block3369.size=256 := beq_iff_eq.mp rawFrame00Block3369_size_checked
            have hh := of_decide_eq_true rawFrame00Block3370_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block3370[255]!).singletonWord<(rawFrame00Block3371[0]!).singletonWord
            have hs : rawFrame00Block3370.size=256 := beq_iff_eq.mp rawFrame00Block3370_size_checked
            have hh := of_decide_eq_true rawFrame00Block3371_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block3371[255]!).singletonWord<(rawFrame00Block3372[0]!).singletonWord
            have hs : rawFrame00Block3371.size=256 := beq_iff_eq.mp rawFrame00Block3371_size_checked
            have hh := of_decide_eq_true rawFrame00Block3372_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block3372[255]!).singletonWord<(rawFrame00Block3373[0]!).singletonWord
            have hs : rawFrame00Block3372.size=256 := beq_iff_eq.mp rawFrame00Block3372_size_checked
            have hh := of_decide_eq_true rawFrame00Block3373_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block3373[255]!).singletonWord<(rawFrame00Block3374[0]!).singletonWord
            have hs : rawFrame00Block3373.size=256 := beq_iff_eq.mp rawFrame00Block3373_size_checked
            have hh := of_decide_eq_true rawFrame00Block3374_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block3374[255]!).singletonWord<(rawFrame00Block3375[0]!).singletonWord
            have hs : rawFrame00Block3374.size=256 := beq_iff_eq.mp rawFrame00Block3374_size_checked
            have hh := of_decide_eq_true rawFrame00Block3375_boundary_checked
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
            change (rawFrame00Block3375[255]!).singletonWord<(rawFrame00Block3376[0]!).singletonWord
            have hs : rawFrame00Block3375.size=256 := beq_iff_eq.mp rawFrame00Block3375_size_checked
            have hh := of_decide_eq_true rawFrame00Block3376_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block3376[255]!).singletonWord<(rawFrame00Block3377[0]!).singletonWord
            have hs : rawFrame00Block3376.size=256 := beq_iff_eq.mp rawFrame00Block3376_size_checked
            have hh := of_decide_eq_true rawFrame00Block3377_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block3377[255]!).singletonWord<(rawFrame00Block3378[0]!).singletonWord
            have hs : rawFrame00Block3377.size=256 := beq_iff_eq.mp rawFrame00Block3377_size_checked
            have hh := of_decide_eq_true rawFrame00Block3378_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block3378[255]!).singletonWord<(rawFrame00Block3379[0]!).singletonWord
            have hs : rawFrame00Block3378.size=256 := beq_iff_eq.mp rawFrame00Block3378_size_checked
            have hh := of_decide_eq_true rawFrame00Block3379_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block3379[255]!).singletonWord<(rawFrame00Block3380[0]!).singletonWord
            have hs : rawFrame00Block3379.size=256 := beq_iff_eq.mp rawFrame00Block3379_size_checked
            have hh := of_decide_eq_true rawFrame00Block3380_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block3380[255]!).singletonWord<(rawFrame00Block3381[0]!).singletonWord
            have hs : rawFrame00Block3380.size=256 := beq_iff_eq.mp rawFrame00Block3380_size_checked
            have hh := of_decide_eq_true rawFrame00Block3381_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block3381[255]!).singletonWord<(rawFrame00Block3382[0]!).singletonWord
            have hs : rawFrame00Block3381.size=256 := beq_iff_eq.mp rawFrame00Block3381_size_checked
            have hh := of_decide_eq_true rawFrame00Block3382_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block3382[255]!).singletonWord<(rawFrame00Block3383[0]!).singletonWord
            have hs : rawFrame00Block3382.size=256 := beq_iff_eq.mp rawFrame00Block3382_size_checked
            have hh := of_decide_eq_true rawFrame00Block3383_boundary_checked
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
            change (rawFrame00Block3383[255]!).singletonWord<(rawFrame00Block3384[0]!).singletonWord
            have hs : rawFrame00Block3383.size=256 := beq_iff_eq.mp rawFrame00Block3383_size_checked
            have hh := of_decide_eq_true rawFrame00Block3384_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block3384[255]!).singletonWord<(rawFrame00Block3385[0]!).singletonWord
            have hs : rawFrame00Block3384.size=256 := beq_iff_eq.mp rawFrame00Block3384_size_checked
            have hh := of_decide_eq_true rawFrame00Block3385_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block3385[255]!).singletonWord<(rawFrame00Block3386[0]!).singletonWord
            have hs : rawFrame00Block3385.size=256 := beq_iff_eq.mp rawFrame00Block3385_size_checked
            have hh := of_decide_eq_true rawFrame00Block3386_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block3386[255]!).singletonWord<(rawFrame00Block3387[0]!).singletonWord
            have hs : rawFrame00Block3386.size=256 := beq_iff_eq.mp rawFrame00Block3386_size_checked
            have hh := of_decide_eq_true rawFrame00Block3387_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block3387[255]!).singletonWord<(rawFrame00Block3388[0]!).singletonWord
            have hs : rawFrame00Block3387.size=256 := beq_iff_eq.mp rawFrame00Block3387_size_checked
            have hh := of_decide_eq_true rawFrame00Block3388_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block3388[255]!).singletonWord<(rawFrame00Block3389[0]!).singletonWord
            have hs : rawFrame00Block3388.size=256 := beq_iff_eq.mp rawFrame00Block3388_size_checked
            have hh := of_decide_eq_true rawFrame00Block3389_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block3389[255]!).singletonWord<(rawFrame00Block3390[0]!).singletonWord
            have hs : rawFrame00Block3389.size=256 := beq_iff_eq.mp rawFrame00Block3389_size_checked
            have hh := of_decide_eq_true rawFrame00Block3390_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block3390[255]!).singletonWord<(rawFrame00Block3391[0]!).singletonWord
            have hs : rawFrame00Block3390.size=256 := beq_iff_eq.mp rawFrame00Block3390_size_checked
            have hh := of_decide_eq_true rawFrame00Block3391_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00105_checked
#print axioms RawPart00105_size
#print axioms RawPart00105_boundary

end TanukiP62.RawSyndromeCover.CertificateData

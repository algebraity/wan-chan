import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00017Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part017Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part016Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00017_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00017Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0544=true
              exact rawFrame00Block0544_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0545=true
              exact rawFrame00Block0545_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0546=true
              exact rawFrame00Block0546_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0547=true
              exact rawFrame00Block0547_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0548=true
              exact rawFrame00Block0548_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0549=true
              exact rawFrame00Block0549_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0550=true
              exact rawFrame00Block0550_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0551=true
              exact rawFrame00Block0551_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0552=true
              exact rawFrame00Block0552_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0553=true
              exact rawFrame00Block0553_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0554=true
              exact rawFrame00Block0554_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0555=true
              exact rawFrame00Block0555_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0556=true
              exact rawFrame00Block0556_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0557=true
              exact rawFrame00Block0557_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0558=true
              exact rawFrame00Block0558_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0559=true
              exact rawFrame00Block0559_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0560=true
              exact rawFrame00Block0560_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0561=true
              exact rawFrame00Block0561_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0562=true
              exact rawFrame00Block0562_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0563=true
              exact rawFrame00Block0563_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0564=true
              exact rawFrame00Block0564_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0565=true
              exact rawFrame00Block0565_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0566=true
              exact rawFrame00Block0566_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0567=true
              exact rawFrame00Block0567_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0568=true
              exact rawFrame00Block0568_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0569=true
              exact rawFrame00Block0569_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0570=true
              exact rawFrame00Block0570_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0571=true
              exact rawFrame00Block0571_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0572=true
              exact rawFrame00Block0572_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0573=true
              exact rawFrame00Block0573_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0574=true
              exact rawFrame00Block0574_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block0575=true
              exact rawFrame00Block0575_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00017Lookup b)=true
    rw [show rawPart00017Lookup b=#[] by simp only [rawPart00017Lookup,if_neg hc]]
    rfl

theorem RawPart00017_size (b : Nat) (hb : b<32) : (rawPart00017Lookup b).size=min 256 (1562275-256*(544+b)) := by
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
              change rawFrame00Block0544.size=min 256 (1562275-256*(544+0))
              have he : min 256 (1562275-256*(544+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0544_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block0545.size=min 256 (1562275-256*(544+1))
              have he : min 256 (1562275-256*(544+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0545_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block0546.size=min 256 (1562275-256*(544+2))
              have he : min 256 (1562275-256*(544+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0546_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block0547.size=min 256 (1562275-256*(544+3))
              have he : min 256 (1562275-256*(544+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0547_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block0548.size=min 256 (1562275-256*(544+4))
              have he : min 256 (1562275-256*(544+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0548_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block0549.size=min 256 (1562275-256*(544+5))
              have he : min 256 (1562275-256*(544+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0549_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block0550.size=min 256 (1562275-256*(544+6))
              have he : min 256 (1562275-256*(544+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0550_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block0551.size=min 256 (1562275-256*(544+7))
              have he : min 256 (1562275-256*(544+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0551_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block0552.size=min 256 (1562275-256*(544+8))
              have he : min 256 (1562275-256*(544+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0552_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block0553.size=min 256 (1562275-256*(544+9))
              have he : min 256 (1562275-256*(544+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0553_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block0554.size=min 256 (1562275-256*(544+10))
              have he : min 256 (1562275-256*(544+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0554_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block0555.size=min 256 (1562275-256*(544+11))
              have he : min 256 (1562275-256*(544+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0555_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block0556.size=min 256 (1562275-256*(544+12))
              have he : min 256 (1562275-256*(544+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0556_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block0557.size=min 256 (1562275-256*(544+13))
              have he : min 256 (1562275-256*(544+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0557_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block0558.size=min 256 (1562275-256*(544+14))
              have he : min 256 (1562275-256*(544+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0558_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block0559.size=min 256 (1562275-256*(544+15))
              have he : min 256 (1562275-256*(544+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0559_size_checked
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
              change rawFrame00Block0560.size=min 256 (1562275-256*(544+16))
              have he : min 256 (1562275-256*(544+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0560_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block0561.size=min 256 (1562275-256*(544+17))
              have he : min 256 (1562275-256*(544+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0561_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block0562.size=min 256 (1562275-256*(544+18))
              have he : min 256 (1562275-256*(544+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0562_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block0563.size=min 256 (1562275-256*(544+19))
              have he : min 256 (1562275-256*(544+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0563_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block0564.size=min 256 (1562275-256*(544+20))
              have he : min 256 (1562275-256*(544+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0564_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block0565.size=min 256 (1562275-256*(544+21))
              have he : min 256 (1562275-256*(544+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0565_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block0566.size=min 256 (1562275-256*(544+22))
              have he : min 256 (1562275-256*(544+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0566_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block0567.size=min 256 (1562275-256*(544+23))
              have he : min 256 (1562275-256*(544+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0567_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block0568.size=min 256 (1562275-256*(544+24))
              have he : min 256 (1562275-256*(544+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0568_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block0569.size=min 256 (1562275-256*(544+25))
              have he : min 256 (1562275-256*(544+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0569_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block0570.size=min 256 (1562275-256*(544+26))
              have he : min 256 (1562275-256*(544+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0570_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block0571.size=min 256 (1562275-256*(544+27))
              have he : min 256 (1562275-256*(544+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0571_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block0572.size=min 256 (1562275-256*(544+28))
              have he : min 256 (1562275-256*(544+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0572_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block0573.size=min 256 (1562275-256*(544+29))
              have he : min 256 (1562275-256*(544+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0573_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block0574.size=min 256 (1562275-256*(544+30))
              have he : min 256 (1562275-256*(544+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0574_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block0575.size=min 256 (1562275-256*(544+31))
              have he : min 256 (1562275-256*(544+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block0575_size_checked
  ·
    have he : 1562275≤256*(544+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00017Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00017_boundary (b : Nat) (hb : b<32) (hpos : 0<544+b) (hactive : 256*(544+b)<1562275) :
    ((if b=0 then rawPart00017Previous else rawPart00017Lookup (b-1))[255]!).singletonWord <
      ((rawPart00017Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block0543[255]!).singletonWord<(rawFrame00Block0544[0]!).singletonWord
            have hs : rawFrame00Block0543.size=256 := beq_iff_eq.mp rawFrame00Block0543_size_checked
            have hh := of_decide_eq_true rawFrame00Block0544_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block0544[255]!).singletonWord<(rawFrame00Block0545[0]!).singletonWord
            have hs : rawFrame00Block0544.size=256 := beq_iff_eq.mp rawFrame00Block0544_size_checked
            have hh := of_decide_eq_true rawFrame00Block0545_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block0545[255]!).singletonWord<(rawFrame00Block0546[0]!).singletonWord
            have hs : rawFrame00Block0545.size=256 := beq_iff_eq.mp rawFrame00Block0545_size_checked
            have hh := of_decide_eq_true rawFrame00Block0546_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block0546[255]!).singletonWord<(rawFrame00Block0547[0]!).singletonWord
            have hs : rawFrame00Block0546.size=256 := beq_iff_eq.mp rawFrame00Block0546_size_checked
            have hh := of_decide_eq_true rawFrame00Block0547_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block0547[255]!).singletonWord<(rawFrame00Block0548[0]!).singletonWord
            have hs : rawFrame00Block0547.size=256 := beq_iff_eq.mp rawFrame00Block0547_size_checked
            have hh := of_decide_eq_true rawFrame00Block0548_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block0548[255]!).singletonWord<(rawFrame00Block0549[0]!).singletonWord
            have hs : rawFrame00Block0548.size=256 := beq_iff_eq.mp rawFrame00Block0548_size_checked
            have hh := of_decide_eq_true rawFrame00Block0549_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block0549[255]!).singletonWord<(rawFrame00Block0550[0]!).singletonWord
            have hs : rawFrame00Block0549.size=256 := beq_iff_eq.mp rawFrame00Block0549_size_checked
            have hh := of_decide_eq_true rawFrame00Block0550_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block0550[255]!).singletonWord<(rawFrame00Block0551[0]!).singletonWord
            have hs : rawFrame00Block0550.size=256 := beq_iff_eq.mp rawFrame00Block0550_size_checked
            have hh := of_decide_eq_true rawFrame00Block0551_boundary_checked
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
            change (rawFrame00Block0551[255]!).singletonWord<(rawFrame00Block0552[0]!).singletonWord
            have hs : rawFrame00Block0551.size=256 := beq_iff_eq.mp rawFrame00Block0551_size_checked
            have hh := of_decide_eq_true rawFrame00Block0552_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block0552[255]!).singletonWord<(rawFrame00Block0553[0]!).singletonWord
            have hs : rawFrame00Block0552.size=256 := beq_iff_eq.mp rawFrame00Block0552_size_checked
            have hh := of_decide_eq_true rawFrame00Block0553_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block0553[255]!).singletonWord<(rawFrame00Block0554[0]!).singletonWord
            have hs : rawFrame00Block0553.size=256 := beq_iff_eq.mp rawFrame00Block0553_size_checked
            have hh := of_decide_eq_true rawFrame00Block0554_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block0554[255]!).singletonWord<(rawFrame00Block0555[0]!).singletonWord
            have hs : rawFrame00Block0554.size=256 := beq_iff_eq.mp rawFrame00Block0554_size_checked
            have hh := of_decide_eq_true rawFrame00Block0555_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block0555[255]!).singletonWord<(rawFrame00Block0556[0]!).singletonWord
            have hs : rawFrame00Block0555.size=256 := beq_iff_eq.mp rawFrame00Block0555_size_checked
            have hh := of_decide_eq_true rawFrame00Block0556_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block0556[255]!).singletonWord<(rawFrame00Block0557[0]!).singletonWord
            have hs : rawFrame00Block0556.size=256 := beq_iff_eq.mp rawFrame00Block0556_size_checked
            have hh := of_decide_eq_true rawFrame00Block0557_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block0557[255]!).singletonWord<(rawFrame00Block0558[0]!).singletonWord
            have hs : rawFrame00Block0557.size=256 := beq_iff_eq.mp rawFrame00Block0557_size_checked
            have hh := of_decide_eq_true rawFrame00Block0558_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block0558[255]!).singletonWord<(rawFrame00Block0559[0]!).singletonWord
            have hs : rawFrame00Block0558.size=256 := beq_iff_eq.mp rawFrame00Block0558_size_checked
            have hh := of_decide_eq_true rawFrame00Block0559_boundary_checked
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
            change (rawFrame00Block0559[255]!).singletonWord<(rawFrame00Block0560[0]!).singletonWord
            have hs : rawFrame00Block0559.size=256 := beq_iff_eq.mp rawFrame00Block0559_size_checked
            have hh := of_decide_eq_true rawFrame00Block0560_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block0560[255]!).singletonWord<(rawFrame00Block0561[0]!).singletonWord
            have hs : rawFrame00Block0560.size=256 := beq_iff_eq.mp rawFrame00Block0560_size_checked
            have hh := of_decide_eq_true rawFrame00Block0561_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block0561[255]!).singletonWord<(rawFrame00Block0562[0]!).singletonWord
            have hs : rawFrame00Block0561.size=256 := beq_iff_eq.mp rawFrame00Block0561_size_checked
            have hh := of_decide_eq_true rawFrame00Block0562_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block0562[255]!).singletonWord<(rawFrame00Block0563[0]!).singletonWord
            have hs : rawFrame00Block0562.size=256 := beq_iff_eq.mp rawFrame00Block0562_size_checked
            have hh := of_decide_eq_true rawFrame00Block0563_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block0563[255]!).singletonWord<(rawFrame00Block0564[0]!).singletonWord
            have hs : rawFrame00Block0563.size=256 := beq_iff_eq.mp rawFrame00Block0563_size_checked
            have hh := of_decide_eq_true rawFrame00Block0564_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block0564[255]!).singletonWord<(rawFrame00Block0565[0]!).singletonWord
            have hs : rawFrame00Block0564.size=256 := beq_iff_eq.mp rawFrame00Block0564_size_checked
            have hh := of_decide_eq_true rawFrame00Block0565_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block0565[255]!).singletonWord<(rawFrame00Block0566[0]!).singletonWord
            have hs : rawFrame00Block0565.size=256 := beq_iff_eq.mp rawFrame00Block0565_size_checked
            have hh := of_decide_eq_true rawFrame00Block0566_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block0566[255]!).singletonWord<(rawFrame00Block0567[0]!).singletonWord
            have hs : rawFrame00Block0566.size=256 := beq_iff_eq.mp rawFrame00Block0566_size_checked
            have hh := of_decide_eq_true rawFrame00Block0567_boundary_checked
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
            change (rawFrame00Block0567[255]!).singletonWord<(rawFrame00Block0568[0]!).singletonWord
            have hs : rawFrame00Block0567.size=256 := beq_iff_eq.mp rawFrame00Block0567_size_checked
            have hh := of_decide_eq_true rawFrame00Block0568_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block0568[255]!).singletonWord<(rawFrame00Block0569[0]!).singletonWord
            have hs : rawFrame00Block0568.size=256 := beq_iff_eq.mp rawFrame00Block0568_size_checked
            have hh := of_decide_eq_true rawFrame00Block0569_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block0569[255]!).singletonWord<(rawFrame00Block0570[0]!).singletonWord
            have hs : rawFrame00Block0569.size=256 := beq_iff_eq.mp rawFrame00Block0569_size_checked
            have hh := of_decide_eq_true rawFrame00Block0570_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block0570[255]!).singletonWord<(rawFrame00Block0571[0]!).singletonWord
            have hs : rawFrame00Block0570.size=256 := beq_iff_eq.mp rawFrame00Block0570_size_checked
            have hh := of_decide_eq_true rawFrame00Block0571_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block0571[255]!).singletonWord<(rawFrame00Block0572[0]!).singletonWord
            have hs : rawFrame00Block0571.size=256 := beq_iff_eq.mp rawFrame00Block0571_size_checked
            have hh := of_decide_eq_true rawFrame00Block0572_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block0572[255]!).singletonWord<(rawFrame00Block0573[0]!).singletonWord
            have hs : rawFrame00Block0572.size=256 := beq_iff_eq.mp rawFrame00Block0572_size_checked
            have hh := of_decide_eq_true rawFrame00Block0573_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block0573[255]!).singletonWord<(rawFrame00Block0574[0]!).singletonWord
            have hs : rawFrame00Block0573.size=256 := beq_iff_eq.mp rawFrame00Block0573_size_checked
            have hh := of_decide_eq_true rawFrame00Block0574_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block0574[255]!).singletonWord<(rawFrame00Block0575[0]!).singletonWord
            have hs : rawFrame00Block0574.size=256 := beq_iff_eq.mp rawFrame00Block0574_size_checked
            have hh := of_decide_eq_true rawFrame00Block0575_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00017_checked
#print axioms RawPart00017_size
#print axioms RawPart00017_boundary

end TanukiP62.RawSyndromeCover.CertificateData

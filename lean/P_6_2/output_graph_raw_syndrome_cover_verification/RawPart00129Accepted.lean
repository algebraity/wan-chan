import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00129Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part129Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part128Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00129_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00129Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4128=true
              exact rawFrame00Block4128_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4129=true
              exact rawFrame00Block4129_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4130=true
              exact rawFrame00Block4130_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4131=true
              exact rawFrame00Block4131_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4132=true
              exact rawFrame00Block4132_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4133=true
              exact rawFrame00Block4133_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4134=true
              exact rawFrame00Block4134_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4135=true
              exact rawFrame00Block4135_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4136=true
              exact rawFrame00Block4136_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4137=true
              exact rawFrame00Block4137_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4138=true
              exact rawFrame00Block4138_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4139=true
              exact rawFrame00Block4139_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4140=true
              exact rawFrame00Block4140_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4141=true
              exact rawFrame00Block4141_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4142=true
              exact rawFrame00Block4142_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4143=true
              exact rawFrame00Block4143_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4144=true
              exact rawFrame00Block4144_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4145=true
              exact rawFrame00Block4145_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4146=true
              exact rawFrame00Block4146_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4147=true
              exact rawFrame00Block4147_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4148=true
              exact rawFrame00Block4148_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4149=true
              exact rawFrame00Block4149_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4150=true
              exact rawFrame00Block4150_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4151=true
              exact rawFrame00Block4151_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4152=true
              exact rawFrame00Block4152_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4153=true
              exact rawFrame00Block4153_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4154=true
              exact rawFrame00Block4154_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4155=true
              exact rawFrame00Block4155_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4156=true
              exact rawFrame00Block4156_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4157=true
              exact rawFrame00Block4157_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4158=true
              exact rawFrame00Block4158_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block4159=true
              exact rawFrame00Block4159_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00129Lookup b)=true
    rw [show rawPart00129Lookup b=#[] by simp only [rawPart00129Lookup,if_neg hc]]
    rfl

theorem RawPart00129_size (b : Nat) (hb : b<32) : (rawPart00129Lookup b).size=min 256 (1562275-256*(4128+b)) := by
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
              change rawFrame00Block4128.size=min 256 (1562275-256*(4128+0))
              have he : min 256 (1562275-256*(4128+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4128_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block4129.size=min 256 (1562275-256*(4128+1))
              have he : min 256 (1562275-256*(4128+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4129_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block4130.size=min 256 (1562275-256*(4128+2))
              have he : min 256 (1562275-256*(4128+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4130_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block4131.size=min 256 (1562275-256*(4128+3))
              have he : min 256 (1562275-256*(4128+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4131_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block4132.size=min 256 (1562275-256*(4128+4))
              have he : min 256 (1562275-256*(4128+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4132_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block4133.size=min 256 (1562275-256*(4128+5))
              have he : min 256 (1562275-256*(4128+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4133_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block4134.size=min 256 (1562275-256*(4128+6))
              have he : min 256 (1562275-256*(4128+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4134_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block4135.size=min 256 (1562275-256*(4128+7))
              have he : min 256 (1562275-256*(4128+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4135_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block4136.size=min 256 (1562275-256*(4128+8))
              have he : min 256 (1562275-256*(4128+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4136_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block4137.size=min 256 (1562275-256*(4128+9))
              have he : min 256 (1562275-256*(4128+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4137_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block4138.size=min 256 (1562275-256*(4128+10))
              have he : min 256 (1562275-256*(4128+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4138_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block4139.size=min 256 (1562275-256*(4128+11))
              have he : min 256 (1562275-256*(4128+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4139_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block4140.size=min 256 (1562275-256*(4128+12))
              have he : min 256 (1562275-256*(4128+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4140_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block4141.size=min 256 (1562275-256*(4128+13))
              have he : min 256 (1562275-256*(4128+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4141_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block4142.size=min 256 (1562275-256*(4128+14))
              have he : min 256 (1562275-256*(4128+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4142_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block4143.size=min 256 (1562275-256*(4128+15))
              have he : min 256 (1562275-256*(4128+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4143_size_checked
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
              change rawFrame00Block4144.size=min 256 (1562275-256*(4128+16))
              have he : min 256 (1562275-256*(4128+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4144_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block4145.size=min 256 (1562275-256*(4128+17))
              have he : min 256 (1562275-256*(4128+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4145_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block4146.size=min 256 (1562275-256*(4128+18))
              have he : min 256 (1562275-256*(4128+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4146_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block4147.size=min 256 (1562275-256*(4128+19))
              have he : min 256 (1562275-256*(4128+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4147_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block4148.size=min 256 (1562275-256*(4128+20))
              have he : min 256 (1562275-256*(4128+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4148_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block4149.size=min 256 (1562275-256*(4128+21))
              have he : min 256 (1562275-256*(4128+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4149_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block4150.size=min 256 (1562275-256*(4128+22))
              have he : min 256 (1562275-256*(4128+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4150_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block4151.size=min 256 (1562275-256*(4128+23))
              have he : min 256 (1562275-256*(4128+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4151_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block4152.size=min 256 (1562275-256*(4128+24))
              have he : min 256 (1562275-256*(4128+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4152_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block4153.size=min 256 (1562275-256*(4128+25))
              have he : min 256 (1562275-256*(4128+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4153_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block4154.size=min 256 (1562275-256*(4128+26))
              have he : min 256 (1562275-256*(4128+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4154_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block4155.size=min 256 (1562275-256*(4128+27))
              have he : min 256 (1562275-256*(4128+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4155_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block4156.size=min 256 (1562275-256*(4128+28))
              have he : min 256 (1562275-256*(4128+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4156_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block4157.size=min 256 (1562275-256*(4128+29))
              have he : min 256 (1562275-256*(4128+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4157_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block4158.size=min 256 (1562275-256*(4128+30))
              have he : min 256 (1562275-256*(4128+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4158_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block4159.size=min 256 (1562275-256*(4128+31))
              have he : min 256 (1562275-256*(4128+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block4159_size_checked
  ·
    have he : 1562275≤256*(4128+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00129Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00129_boundary (b : Nat) (hb : b<32) (hpos : 0<4128+b) (hactive : 256*(4128+b)<1562275) :
    ((if b=0 then rawPart00129Previous else rawPart00129Lookup (b-1))[255]!).singletonWord <
      ((rawPart00129Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block4127[255]!).singletonWord<(rawFrame00Block4128[0]!).singletonWord
            have hs : rawFrame00Block4127.size=256 := beq_iff_eq.mp rawFrame00Block4127_size_checked
            have hh := of_decide_eq_true rawFrame00Block4128_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block4128[255]!).singletonWord<(rawFrame00Block4129[0]!).singletonWord
            have hs : rawFrame00Block4128.size=256 := beq_iff_eq.mp rawFrame00Block4128_size_checked
            have hh := of_decide_eq_true rawFrame00Block4129_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block4129[255]!).singletonWord<(rawFrame00Block4130[0]!).singletonWord
            have hs : rawFrame00Block4129.size=256 := beq_iff_eq.mp rawFrame00Block4129_size_checked
            have hh := of_decide_eq_true rawFrame00Block4130_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block4130[255]!).singletonWord<(rawFrame00Block4131[0]!).singletonWord
            have hs : rawFrame00Block4130.size=256 := beq_iff_eq.mp rawFrame00Block4130_size_checked
            have hh := of_decide_eq_true rawFrame00Block4131_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block4131[255]!).singletonWord<(rawFrame00Block4132[0]!).singletonWord
            have hs : rawFrame00Block4131.size=256 := beq_iff_eq.mp rawFrame00Block4131_size_checked
            have hh := of_decide_eq_true rawFrame00Block4132_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block4132[255]!).singletonWord<(rawFrame00Block4133[0]!).singletonWord
            have hs : rawFrame00Block4132.size=256 := beq_iff_eq.mp rawFrame00Block4132_size_checked
            have hh := of_decide_eq_true rawFrame00Block4133_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block4133[255]!).singletonWord<(rawFrame00Block4134[0]!).singletonWord
            have hs : rawFrame00Block4133.size=256 := beq_iff_eq.mp rawFrame00Block4133_size_checked
            have hh := of_decide_eq_true rawFrame00Block4134_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block4134[255]!).singletonWord<(rawFrame00Block4135[0]!).singletonWord
            have hs : rawFrame00Block4134.size=256 := beq_iff_eq.mp rawFrame00Block4134_size_checked
            have hh := of_decide_eq_true rawFrame00Block4135_boundary_checked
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
            change (rawFrame00Block4135[255]!).singletonWord<(rawFrame00Block4136[0]!).singletonWord
            have hs : rawFrame00Block4135.size=256 := beq_iff_eq.mp rawFrame00Block4135_size_checked
            have hh := of_decide_eq_true rawFrame00Block4136_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block4136[255]!).singletonWord<(rawFrame00Block4137[0]!).singletonWord
            have hs : rawFrame00Block4136.size=256 := beq_iff_eq.mp rawFrame00Block4136_size_checked
            have hh := of_decide_eq_true rawFrame00Block4137_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block4137[255]!).singletonWord<(rawFrame00Block4138[0]!).singletonWord
            have hs : rawFrame00Block4137.size=256 := beq_iff_eq.mp rawFrame00Block4137_size_checked
            have hh := of_decide_eq_true rawFrame00Block4138_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block4138[255]!).singletonWord<(rawFrame00Block4139[0]!).singletonWord
            have hs : rawFrame00Block4138.size=256 := beq_iff_eq.mp rawFrame00Block4138_size_checked
            have hh := of_decide_eq_true rawFrame00Block4139_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block4139[255]!).singletonWord<(rawFrame00Block4140[0]!).singletonWord
            have hs : rawFrame00Block4139.size=256 := beq_iff_eq.mp rawFrame00Block4139_size_checked
            have hh := of_decide_eq_true rawFrame00Block4140_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block4140[255]!).singletonWord<(rawFrame00Block4141[0]!).singletonWord
            have hs : rawFrame00Block4140.size=256 := beq_iff_eq.mp rawFrame00Block4140_size_checked
            have hh := of_decide_eq_true rawFrame00Block4141_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block4141[255]!).singletonWord<(rawFrame00Block4142[0]!).singletonWord
            have hs : rawFrame00Block4141.size=256 := beq_iff_eq.mp rawFrame00Block4141_size_checked
            have hh := of_decide_eq_true rawFrame00Block4142_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block4142[255]!).singletonWord<(rawFrame00Block4143[0]!).singletonWord
            have hs : rawFrame00Block4142.size=256 := beq_iff_eq.mp rawFrame00Block4142_size_checked
            have hh := of_decide_eq_true rawFrame00Block4143_boundary_checked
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
            change (rawFrame00Block4143[255]!).singletonWord<(rawFrame00Block4144[0]!).singletonWord
            have hs : rawFrame00Block4143.size=256 := beq_iff_eq.mp rawFrame00Block4143_size_checked
            have hh := of_decide_eq_true rawFrame00Block4144_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block4144[255]!).singletonWord<(rawFrame00Block4145[0]!).singletonWord
            have hs : rawFrame00Block4144.size=256 := beq_iff_eq.mp rawFrame00Block4144_size_checked
            have hh := of_decide_eq_true rawFrame00Block4145_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block4145[255]!).singletonWord<(rawFrame00Block4146[0]!).singletonWord
            have hs : rawFrame00Block4145.size=256 := beq_iff_eq.mp rawFrame00Block4145_size_checked
            have hh := of_decide_eq_true rawFrame00Block4146_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block4146[255]!).singletonWord<(rawFrame00Block4147[0]!).singletonWord
            have hs : rawFrame00Block4146.size=256 := beq_iff_eq.mp rawFrame00Block4146_size_checked
            have hh := of_decide_eq_true rawFrame00Block4147_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block4147[255]!).singletonWord<(rawFrame00Block4148[0]!).singletonWord
            have hs : rawFrame00Block4147.size=256 := beq_iff_eq.mp rawFrame00Block4147_size_checked
            have hh := of_decide_eq_true rawFrame00Block4148_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block4148[255]!).singletonWord<(rawFrame00Block4149[0]!).singletonWord
            have hs : rawFrame00Block4148.size=256 := beq_iff_eq.mp rawFrame00Block4148_size_checked
            have hh := of_decide_eq_true rawFrame00Block4149_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block4149[255]!).singletonWord<(rawFrame00Block4150[0]!).singletonWord
            have hs : rawFrame00Block4149.size=256 := beq_iff_eq.mp rawFrame00Block4149_size_checked
            have hh := of_decide_eq_true rawFrame00Block4150_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block4150[255]!).singletonWord<(rawFrame00Block4151[0]!).singletonWord
            have hs : rawFrame00Block4150.size=256 := beq_iff_eq.mp rawFrame00Block4150_size_checked
            have hh := of_decide_eq_true rawFrame00Block4151_boundary_checked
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
            change (rawFrame00Block4151[255]!).singletonWord<(rawFrame00Block4152[0]!).singletonWord
            have hs : rawFrame00Block4151.size=256 := beq_iff_eq.mp rawFrame00Block4151_size_checked
            have hh := of_decide_eq_true rawFrame00Block4152_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block4152[255]!).singletonWord<(rawFrame00Block4153[0]!).singletonWord
            have hs : rawFrame00Block4152.size=256 := beq_iff_eq.mp rawFrame00Block4152_size_checked
            have hh := of_decide_eq_true rawFrame00Block4153_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block4153[255]!).singletonWord<(rawFrame00Block4154[0]!).singletonWord
            have hs : rawFrame00Block4153.size=256 := beq_iff_eq.mp rawFrame00Block4153_size_checked
            have hh := of_decide_eq_true rawFrame00Block4154_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block4154[255]!).singletonWord<(rawFrame00Block4155[0]!).singletonWord
            have hs : rawFrame00Block4154.size=256 := beq_iff_eq.mp rawFrame00Block4154_size_checked
            have hh := of_decide_eq_true rawFrame00Block4155_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block4155[255]!).singletonWord<(rawFrame00Block4156[0]!).singletonWord
            have hs : rawFrame00Block4155.size=256 := beq_iff_eq.mp rawFrame00Block4155_size_checked
            have hh := of_decide_eq_true rawFrame00Block4156_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block4156[255]!).singletonWord<(rawFrame00Block4157[0]!).singletonWord
            have hs : rawFrame00Block4156.size=256 := beq_iff_eq.mp rawFrame00Block4156_size_checked
            have hh := of_decide_eq_true rawFrame00Block4157_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block4157[255]!).singletonWord<(rawFrame00Block4158[0]!).singletonWord
            have hs : rawFrame00Block4157.size=256 := beq_iff_eq.mp rawFrame00Block4157_size_checked
            have hh := of_decide_eq_true rawFrame00Block4158_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block4158[255]!).singletonWord<(rawFrame00Block4159[0]!).singletonWord
            have hs : rawFrame00Block4158.size=256 := beq_iff_eq.mp rawFrame00Block4158_size_checked
            have hh := of_decide_eq_true rawFrame00Block4159_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00129_checked
#print axioms RawPart00129_size
#print axioms RawPart00129_boundary

end TanukiP62.RawSyndromeCover.CertificateData

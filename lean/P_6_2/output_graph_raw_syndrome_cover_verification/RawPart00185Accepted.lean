import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00185Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part185Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part184Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00185_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00185Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5920=true
              exact rawFrame00Block5920_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5921=true
              exact rawFrame00Block5921_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5922=true
              exact rawFrame00Block5922_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5923=true
              exact rawFrame00Block5923_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5924=true
              exact rawFrame00Block5924_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5925=true
              exact rawFrame00Block5925_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5926=true
              exact rawFrame00Block5926_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5927=true
              exact rawFrame00Block5927_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5928=true
              exact rawFrame00Block5928_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5929=true
              exact rawFrame00Block5929_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5930=true
              exact rawFrame00Block5930_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5931=true
              exact rawFrame00Block5931_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5932=true
              exact rawFrame00Block5932_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5933=true
              exact rawFrame00Block5933_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5934=true
              exact rawFrame00Block5934_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5935=true
              exact rawFrame00Block5935_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5936=true
              exact rawFrame00Block5936_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5937=true
              exact rawFrame00Block5937_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5938=true
              exact rawFrame00Block5938_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5939=true
              exact rawFrame00Block5939_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5940=true
              exact rawFrame00Block5940_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5941=true
              exact rawFrame00Block5941_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5942=true
              exact rawFrame00Block5942_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5943=true
              exact rawFrame00Block5943_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5944=true
              exact rawFrame00Block5944_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5945=true
              exact rawFrame00Block5945_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5946=true
              exact rawFrame00Block5946_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5947=true
              exact rawFrame00Block5947_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5948=true
              exact rawFrame00Block5948_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5949=true
              exact rawFrame00Block5949_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5950=true
              exact rawFrame00Block5950_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block5951=true
              exact rawFrame00Block5951_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00185Lookup b)=true
    rw [show rawPart00185Lookup b=#[] by simp only [rawPart00185Lookup,if_neg hc]]
    rfl

theorem RawPart00185_size (b : Nat) (hb : b<32) : (rawPart00185Lookup b).size=min 256 (1562275-256*(5920+b)) := by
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
              change rawFrame00Block5920.size=min 256 (1562275-256*(5920+0))
              have he : min 256 (1562275-256*(5920+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5920_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block5921.size=min 256 (1562275-256*(5920+1))
              have he : min 256 (1562275-256*(5920+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5921_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block5922.size=min 256 (1562275-256*(5920+2))
              have he : min 256 (1562275-256*(5920+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5922_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block5923.size=min 256 (1562275-256*(5920+3))
              have he : min 256 (1562275-256*(5920+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5923_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block5924.size=min 256 (1562275-256*(5920+4))
              have he : min 256 (1562275-256*(5920+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5924_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block5925.size=min 256 (1562275-256*(5920+5))
              have he : min 256 (1562275-256*(5920+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5925_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block5926.size=min 256 (1562275-256*(5920+6))
              have he : min 256 (1562275-256*(5920+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5926_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block5927.size=min 256 (1562275-256*(5920+7))
              have he : min 256 (1562275-256*(5920+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5927_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block5928.size=min 256 (1562275-256*(5920+8))
              have he : min 256 (1562275-256*(5920+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5928_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block5929.size=min 256 (1562275-256*(5920+9))
              have he : min 256 (1562275-256*(5920+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5929_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block5930.size=min 256 (1562275-256*(5920+10))
              have he : min 256 (1562275-256*(5920+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5930_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block5931.size=min 256 (1562275-256*(5920+11))
              have he : min 256 (1562275-256*(5920+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5931_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block5932.size=min 256 (1562275-256*(5920+12))
              have he : min 256 (1562275-256*(5920+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5932_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block5933.size=min 256 (1562275-256*(5920+13))
              have he : min 256 (1562275-256*(5920+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5933_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block5934.size=min 256 (1562275-256*(5920+14))
              have he : min 256 (1562275-256*(5920+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5934_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block5935.size=min 256 (1562275-256*(5920+15))
              have he : min 256 (1562275-256*(5920+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5935_size_checked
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
              change rawFrame00Block5936.size=min 256 (1562275-256*(5920+16))
              have he : min 256 (1562275-256*(5920+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5936_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block5937.size=min 256 (1562275-256*(5920+17))
              have he : min 256 (1562275-256*(5920+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5937_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block5938.size=min 256 (1562275-256*(5920+18))
              have he : min 256 (1562275-256*(5920+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5938_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block5939.size=min 256 (1562275-256*(5920+19))
              have he : min 256 (1562275-256*(5920+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5939_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block5940.size=min 256 (1562275-256*(5920+20))
              have he : min 256 (1562275-256*(5920+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5940_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block5941.size=min 256 (1562275-256*(5920+21))
              have he : min 256 (1562275-256*(5920+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5941_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block5942.size=min 256 (1562275-256*(5920+22))
              have he : min 256 (1562275-256*(5920+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5942_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block5943.size=min 256 (1562275-256*(5920+23))
              have he : min 256 (1562275-256*(5920+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5943_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block5944.size=min 256 (1562275-256*(5920+24))
              have he : min 256 (1562275-256*(5920+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5944_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block5945.size=min 256 (1562275-256*(5920+25))
              have he : min 256 (1562275-256*(5920+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5945_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block5946.size=min 256 (1562275-256*(5920+26))
              have he : min 256 (1562275-256*(5920+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5946_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block5947.size=min 256 (1562275-256*(5920+27))
              have he : min 256 (1562275-256*(5920+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5947_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block5948.size=min 256 (1562275-256*(5920+28))
              have he : min 256 (1562275-256*(5920+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5948_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block5949.size=min 256 (1562275-256*(5920+29))
              have he : min 256 (1562275-256*(5920+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5949_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block5950.size=min 256 (1562275-256*(5920+30))
              have he : min 256 (1562275-256*(5920+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5950_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block5951.size=min 256 (1562275-256*(5920+31))
              have he : min 256 (1562275-256*(5920+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block5951_size_checked
  ·
    have he : 1562275≤256*(5920+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00185Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00185_boundary (b : Nat) (hb : b<32) (hpos : 0<5920+b) (hactive : 256*(5920+b)<1562275) :
    ((if b=0 then rawPart00185Previous else rawPart00185Lookup (b-1))[255]!).singletonWord <
      ((rawPart00185Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block5919[255]!).singletonWord<(rawFrame00Block5920[0]!).singletonWord
            have hs : rawFrame00Block5919.size=256 := beq_iff_eq.mp rawFrame00Block5919_size_checked
            have hh := of_decide_eq_true rawFrame00Block5920_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block5920[255]!).singletonWord<(rawFrame00Block5921[0]!).singletonWord
            have hs : rawFrame00Block5920.size=256 := beq_iff_eq.mp rawFrame00Block5920_size_checked
            have hh := of_decide_eq_true rawFrame00Block5921_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block5921[255]!).singletonWord<(rawFrame00Block5922[0]!).singletonWord
            have hs : rawFrame00Block5921.size=256 := beq_iff_eq.mp rawFrame00Block5921_size_checked
            have hh := of_decide_eq_true rawFrame00Block5922_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block5922[255]!).singletonWord<(rawFrame00Block5923[0]!).singletonWord
            have hs : rawFrame00Block5922.size=256 := beq_iff_eq.mp rawFrame00Block5922_size_checked
            have hh := of_decide_eq_true rawFrame00Block5923_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block5923[255]!).singletonWord<(rawFrame00Block5924[0]!).singletonWord
            have hs : rawFrame00Block5923.size=256 := beq_iff_eq.mp rawFrame00Block5923_size_checked
            have hh := of_decide_eq_true rawFrame00Block5924_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block5924[255]!).singletonWord<(rawFrame00Block5925[0]!).singletonWord
            have hs : rawFrame00Block5924.size=256 := beq_iff_eq.mp rawFrame00Block5924_size_checked
            have hh := of_decide_eq_true rawFrame00Block5925_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block5925[255]!).singletonWord<(rawFrame00Block5926[0]!).singletonWord
            have hs : rawFrame00Block5925.size=256 := beq_iff_eq.mp rawFrame00Block5925_size_checked
            have hh := of_decide_eq_true rawFrame00Block5926_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block5926[255]!).singletonWord<(rawFrame00Block5927[0]!).singletonWord
            have hs : rawFrame00Block5926.size=256 := beq_iff_eq.mp rawFrame00Block5926_size_checked
            have hh := of_decide_eq_true rawFrame00Block5927_boundary_checked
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
            change (rawFrame00Block5927[255]!).singletonWord<(rawFrame00Block5928[0]!).singletonWord
            have hs : rawFrame00Block5927.size=256 := beq_iff_eq.mp rawFrame00Block5927_size_checked
            have hh := of_decide_eq_true rawFrame00Block5928_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block5928[255]!).singletonWord<(rawFrame00Block5929[0]!).singletonWord
            have hs : rawFrame00Block5928.size=256 := beq_iff_eq.mp rawFrame00Block5928_size_checked
            have hh := of_decide_eq_true rawFrame00Block5929_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block5929[255]!).singletonWord<(rawFrame00Block5930[0]!).singletonWord
            have hs : rawFrame00Block5929.size=256 := beq_iff_eq.mp rawFrame00Block5929_size_checked
            have hh := of_decide_eq_true rawFrame00Block5930_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block5930[255]!).singletonWord<(rawFrame00Block5931[0]!).singletonWord
            have hs : rawFrame00Block5930.size=256 := beq_iff_eq.mp rawFrame00Block5930_size_checked
            have hh := of_decide_eq_true rawFrame00Block5931_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block5931[255]!).singletonWord<(rawFrame00Block5932[0]!).singletonWord
            have hs : rawFrame00Block5931.size=256 := beq_iff_eq.mp rawFrame00Block5931_size_checked
            have hh := of_decide_eq_true rawFrame00Block5932_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block5932[255]!).singletonWord<(rawFrame00Block5933[0]!).singletonWord
            have hs : rawFrame00Block5932.size=256 := beq_iff_eq.mp rawFrame00Block5932_size_checked
            have hh := of_decide_eq_true rawFrame00Block5933_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block5933[255]!).singletonWord<(rawFrame00Block5934[0]!).singletonWord
            have hs : rawFrame00Block5933.size=256 := beq_iff_eq.mp rawFrame00Block5933_size_checked
            have hh := of_decide_eq_true rawFrame00Block5934_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block5934[255]!).singletonWord<(rawFrame00Block5935[0]!).singletonWord
            have hs : rawFrame00Block5934.size=256 := beq_iff_eq.mp rawFrame00Block5934_size_checked
            have hh := of_decide_eq_true rawFrame00Block5935_boundary_checked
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
            change (rawFrame00Block5935[255]!).singletonWord<(rawFrame00Block5936[0]!).singletonWord
            have hs : rawFrame00Block5935.size=256 := beq_iff_eq.mp rawFrame00Block5935_size_checked
            have hh := of_decide_eq_true rawFrame00Block5936_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block5936[255]!).singletonWord<(rawFrame00Block5937[0]!).singletonWord
            have hs : rawFrame00Block5936.size=256 := beq_iff_eq.mp rawFrame00Block5936_size_checked
            have hh := of_decide_eq_true rawFrame00Block5937_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block5937[255]!).singletonWord<(rawFrame00Block5938[0]!).singletonWord
            have hs : rawFrame00Block5937.size=256 := beq_iff_eq.mp rawFrame00Block5937_size_checked
            have hh := of_decide_eq_true rawFrame00Block5938_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block5938[255]!).singletonWord<(rawFrame00Block5939[0]!).singletonWord
            have hs : rawFrame00Block5938.size=256 := beq_iff_eq.mp rawFrame00Block5938_size_checked
            have hh := of_decide_eq_true rawFrame00Block5939_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block5939[255]!).singletonWord<(rawFrame00Block5940[0]!).singletonWord
            have hs : rawFrame00Block5939.size=256 := beq_iff_eq.mp rawFrame00Block5939_size_checked
            have hh := of_decide_eq_true rawFrame00Block5940_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block5940[255]!).singletonWord<(rawFrame00Block5941[0]!).singletonWord
            have hs : rawFrame00Block5940.size=256 := beq_iff_eq.mp rawFrame00Block5940_size_checked
            have hh := of_decide_eq_true rawFrame00Block5941_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block5941[255]!).singletonWord<(rawFrame00Block5942[0]!).singletonWord
            have hs : rawFrame00Block5941.size=256 := beq_iff_eq.mp rawFrame00Block5941_size_checked
            have hh := of_decide_eq_true rawFrame00Block5942_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block5942[255]!).singletonWord<(rawFrame00Block5943[0]!).singletonWord
            have hs : rawFrame00Block5942.size=256 := beq_iff_eq.mp rawFrame00Block5942_size_checked
            have hh := of_decide_eq_true rawFrame00Block5943_boundary_checked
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
            change (rawFrame00Block5943[255]!).singletonWord<(rawFrame00Block5944[0]!).singletonWord
            have hs : rawFrame00Block5943.size=256 := beq_iff_eq.mp rawFrame00Block5943_size_checked
            have hh := of_decide_eq_true rawFrame00Block5944_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block5944[255]!).singletonWord<(rawFrame00Block5945[0]!).singletonWord
            have hs : rawFrame00Block5944.size=256 := beq_iff_eq.mp rawFrame00Block5944_size_checked
            have hh := of_decide_eq_true rawFrame00Block5945_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block5945[255]!).singletonWord<(rawFrame00Block5946[0]!).singletonWord
            have hs : rawFrame00Block5945.size=256 := beq_iff_eq.mp rawFrame00Block5945_size_checked
            have hh := of_decide_eq_true rawFrame00Block5946_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block5946[255]!).singletonWord<(rawFrame00Block5947[0]!).singletonWord
            have hs : rawFrame00Block5946.size=256 := beq_iff_eq.mp rawFrame00Block5946_size_checked
            have hh := of_decide_eq_true rawFrame00Block5947_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block5947[255]!).singletonWord<(rawFrame00Block5948[0]!).singletonWord
            have hs : rawFrame00Block5947.size=256 := beq_iff_eq.mp rawFrame00Block5947_size_checked
            have hh := of_decide_eq_true rawFrame00Block5948_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block5948[255]!).singletonWord<(rawFrame00Block5949[0]!).singletonWord
            have hs : rawFrame00Block5948.size=256 := beq_iff_eq.mp rawFrame00Block5948_size_checked
            have hh := of_decide_eq_true rawFrame00Block5949_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block5949[255]!).singletonWord<(rawFrame00Block5950[0]!).singletonWord
            have hs : rawFrame00Block5949.size=256 := beq_iff_eq.mp rawFrame00Block5949_size_checked
            have hh := of_decide_eq_true rawFrame00Block5950_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block5950[255]!).singletonWord<(rawFrame00Block5951[0]!).singletonWord
            have hs : rawFrame00Block5950.size=256 := beq_iff_eq.mp rawFrame00Block5950_size_checked
            have hh := of_decide_eq_true rawFrame00Block5951_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00185_checked
#print axioms RawPart00185_size
#print axioms RawPart00185_boundary

end TanukiP62.RawSyndromeCover.CertificateData

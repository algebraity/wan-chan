import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart00188Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part188Acceptance
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame00Part187Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart00188_checked (b : Nat) : blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00188Lookup b)=true := by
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6016=true
              exact rawFrame00Block6016_checked
            ·
              have he : b=1 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6017=true
              exact rawFrame00Block6017_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6018=true
              exact rawFrame00Block6018_checked
            ·
              have he : b=3 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6019=true
              exact rawFrame00Block6019_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6020=true
              exact rawFrame00Block6020_checked
            ·
              have he : b=5 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6021=true
              exact rawFrame00Block6021_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6022=true
              exact rawFrame00Block6022_checked
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6023=true
              exact rawFrame00Block6023_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6024=true
              exact rawFrame00Block6024_checked
            ·
              have he : b=9 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6025=true
              exact rawFrame00Block6025_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6026=true
              exact rawFrame00Block6026_checked
            ·
              have he : b=11 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6027=true
              exact rawFrame00Block6027_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6028=true
              exact rawFrame00Block6028_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6029=true
              exact rawFrame00Block6029_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6030=true
              exact rawFrame00Block6030_checked
            ·
              have he : b=15 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6031=true
              exact rawFrame00Block6031_checked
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
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6032=true
              exact rawFrame00Block6032_checked
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6033=true
              exact rawFrame00Block6033_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6034=true
              exact rawFrame00Block6034_checked
            ·
              have he : b=19 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6035=true
              exact rawFrame00Block6035_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6036=true
              exact rawFrame00Block6036_checked
            ·
              have he : b=21 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6037=true
              exact rawFrame00Block6037_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6038=true
              exact rawFrame00Block6038_checked
            ·
              have he : b=23 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6039=true
              exact rawFrame00Block6039_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6040=true
              exact rawFrame00Block6040_checked
            ·
              have he : b=25 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6041=true
              exact rawFrame00Block6041_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6042=true
              exact rawFrame00Block6042_checked
            ·
              have he : b=27 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6043=true
              exact rawFrame00Block6043_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6044=true
              exact rawFrame00Block6044_checked
            ·
              have he : b=29 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6045=true
              exact rawFrame00Block6045_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6046=true
              exact rawFrame00Block6046_checked
            ·
              have he : b=31 := by omega
              subst b
              change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) rawFrame00Block6047=true
              exact rawFrame00Block6047_checked
  ·
    change blockCheck (getRawFrame 0) targetLengths[0]! (getNormalizedTarget 0) (rawPart00188Lookup b)=true
    rw [show rawPart00188Lookup b=#[] by simp only [rawPart00188Lookup,if_neg hc]]
    rfl

theorem RawPart00188_size (b : Nat) (hb : b<32) : (rawPart00188Lookup b).size=min 256 (1562275-256*(6016+b)) := by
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
              change rawFrame00Block6016.size=min 256 (1562275-256*(6016+0))
              have he : min 256 (1562275-256*(6016+0))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6016_size_checked
            ·
              have he : b=1 := by omega
              subst b
              change rawFrame00Block6017.size=min 256 (1562275-256*(6016+1))
              have he : min 256 (1562275-256*(6016+1))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6017_size_checked
          ·
            by_cases h3 : b<3
            ·
              have he : b=2 := by omega
              subst b
              change rawFrame00Block6018.size=min 256 (1562275-256*(6016+2))
              have he : min 256 (1562275-256*(6016+2))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6018_size_checked
            ·
              have he : b=3 := by omega
              subst b
              change rawFrame00Block6019.size=min 256 (1562275-256*(6016+3))
              have he : min 256 (1562275-256*(6016+3))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6019_size_checked
        ·
          by_cases h6 : b<6
          ·
            by_cases h5 : b<5
            ·
              have he : b=4 := by omega
              subst b
              change rawFrame00Block6020.size=min 256 (1562275-256*(6016+4))
              have he : min 256 (1562275-256*(6016+4))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6020_size_checked
            ·
              have he : b=5 := by omega
              subst b
              change rawFrame00Block6021.size=min 256 (1562275-256*(6016+5))
              have he : min 256 (1562275-256*(6016+5))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6021_size_checked
          ·
            by_cases h7 : b<7
            ·
              have he : b=6 := by omega
              subst b
              change rawFrame00Block6022.size=min 256 (1562275-256*(6016+6))
              have he : min 256 (1562275-256*(6016+6))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6022_size_checked
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame00Block6023.size=min 256 (1562275-256*(6016+7))
              have he : min 256 (1562275-256*(6016+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6023_size_checked
      ·
        by_cases h12 : b<12
        ·
          by_cases h10 : b<10
          ·
            by_cases h9 : b<9
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame00Block6024.size=min 256 (1562275-256*(6016+8))
              have he : min 256 (1562275-256*(6016+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6024_size_checked
            ·
              have he : b=9 := by omega
              subst b
              change rawFrame00Block6025.size=min 256 (1562275-256*(6016+9))
              have he : min 256 (1562275-256*(6016+9))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6025_size_checked
          ·
            by_cases h11 : b<11
            ·
              have he : b=10 := by omega
              subst b
              change rawFrame00Block6026.size=min 256 (1562275-256*(6016+10))
              have he : min 256 (1562275-256*(6016+10))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6026_size_checked
            ·
              have he : b=11 := by omega
              subst b
              change rawFrame00Block6027.size=min 256 (1562275-256*(6016+11))
              have he : min 256 (1562275-256*(6016+11))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6027_size_checked
        ·
          by_cases h14 : b<14
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame00Block6028.size=min 256 (1562275-256*(6016+12))
              have he : min 256 (1562275-256*(6016+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6028_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame00Block6029.size=min 256 (1562275-256*(6016+13))
              have he : min 256 (1562275-256*(6016+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6029_size_checked
          ·
            by_cases h15 : b<15
            ·
              have he : b=14 := by omega
              subst b
              change rawFrame00Block6030.size=min 256 (1562275-256*(6016+14))
              have he : min 256 (1562275-256*(6016+14))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6030_size_checked
            ·
              have he : b=15 := by omega
              subst b
              change rawFrame00Block6031.size=min 256 (1562275-256*(6016+15))
              have he : min 256 (1562275-256*(6016+15))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6031_size_checked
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
              change rawFrame00Block6032.size=min 256 (1562275-256*(6016+16))
              have he : min 256 (1562275-256*(6016+16))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6032_size_checked
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame00Block6033.size=min 256 (1562275-256*(6016+17))
              have he : min 256 (1562275-256*(6016+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6033_size_checked
          ·
            by_cases h19 : b<19
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame00Block6034.size=min 256 (1562275-256*(6016+18))
              have he : min 256 (1562275-256*(6016+18))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6034_size_checked
            ·
              have he : b=19 := by omega
              subst b
              change rawFrame00Block6035.size=min 256 (1562275-256*(6016+19))
              have he : min 256 (1562275-256*(6016+19))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6035_size_checked
        ·
          by_cases h22 : b<22
          ·
            by_cases h21 : b<21
            ·
              have he : b=20 := by omega
              subst b
              change rawFrame00Block6036.size=min 256 (1562275-256*(6016+20))
              have he : min 256 (1562275-256*(6016+20))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6036_size_checked
            ·
              have he : b=21 := by omega
              subst b
              change rawFrame00Block6037.size=min 256 (1562275-256*(6016+21))
              have he : min 256 (1562275-256*(6016+21))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6037_size_checked
          ·
            by_cases h23 : b<23
            ·
              have he : b=22 := by omega
              subst b
              change rawFrame00Block6038.size=min 256 (1562275-256*(6016+22))
              have he : min 256 (1562275-256*(6016+22))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6038_size_checked
            ·
              have he : b=23 := by omega
              subst b
              change rawFrame00Block6039.size=min 256 (1562275-256*(6016+23))
              have he : min 256 (1562275-256*(6016+23))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6039_size_checked
      ·
        by_cases h28 : b<28
        ·
          by_cases h26 : b<26
          ·
            by_cases h25 : b<25
            ·
              have he : b=24 := by omega
              subst b
              change rawFrame00Block6040.size=min 256 (1562275-256*(6016+24))
              have he : min 256 (1562275-256*(6016+24))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6040_size_checked
            ·
              have he : b=25 := by omega
              subst b
              change rawFrame00Block6041.size=min 256 (1562275-256*(6016+25))
              have he : min 256 (1562275-256*(6016+25))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6041_size_checked
          ·
            by_cases h27 : b<27
            ·
              have he : b=26 := by omega
              subst b
              change rawFrame00Block6042.size=min 256 (1562275-256*(6016+26))
              have he : min 256 (1562275-256*(6016+26))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6042_size_checked
            ·
              have he : b=27 := by omega
              subst b
              change rawFrame00Block6043.size=min 256 (1562275-256*(6016+27))
              have he : min 256 (1562275-256*(6016+27))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6043_size_checked
        ·
          by_cases h30 : b<30
          ·
            by_cases h29 : b<29
            ·
              have he : b=28 := by omega
              subst b
              change rawFrame00Block6044.size=min 256 (1562275-256*(6016+28))
              have he : min 256 (1562275-256*(6016+28))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6044_size_checked
            ·
              have he : b=29 := by omega
              subst b
              change rawFrame00Block6045.size=min 256 (1562275-256*(6016+29))
              have he : min 256 (1562275-256*(6016+29))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6045_size_checked
          ·
            by_cases h31 : b<31
            ·
              have he : b=30 := by omega
              subst b
              change rawFrame00Block6046.size=min 256 (1562275-256*(6016+30))
              have he : min 256 (1562275-256*(6016+30))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6046_size_checked
            ·
              have he : b=31 := by omega
              subst b
              change rawFrame00Block6047.size=min 256 (1562275-256*(6016+31))
              have he : min 256 (1562275-256*(6016+31))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame00Block6047_size_checked
  ·
    have he : 1562275≤256*(6016+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart00188Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart00188_boundary (b : Nat) (hb : b<32) (hpos : 0<6016+b) (hactive : 256*(6016+b)<1562275) :
    ((if b=0 then rawPart00188Previous else rawPart00188Lookup (b-1))[255]!).singletonWord <
      ((rawPart00188Lookup b)[0]!).singletonWord := by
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
            change (rawFrame00Block6015[255]!).singletonWord<(rawFrame00Block6016[0]!).singletonWord
            have hs : rawFrame00Block6015.size=256 := beq_iff_eq.mp rawFrame00Block6015_size_checked
            have hh := of_decide_eq_true rawFrame00Block6016_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=1 := by omega
            subst b
            change (rawFrame00Block6016[255]!).singletonWord<(rawFrame00Block6017[0]!).singletonWord
            have hs : rawFrame00Block6016.size=256 := beq_iff_eq.mp rawFrame00Block6016_size_checked
            have hh := of_decide_eq_true rawFrame00Block6017_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change (rawFrame00Block6017[255]!).singletonWord<(rawFrame00Block6018[0]!).singletonWord
            have hs : rawFrame00Block6017.size=256 := beq_iff_eq.mp rawFrame00Block6017_size_checked
            have hh := of_decide_eq_true rawFrame00Block6018_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=3 := by omega
            subst b
            change (rawFrame00Block6018[255]!).singletonWord<(rawFrame00Block6019[0]!).singletonWord
            have hs : rawFrame00Block6018.size=256 := beq_iff_eq.mp rawFrame00Block6018_size_checked
            have hh := of_decide_eq_true rawFrame00Block6019_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change (rawFrame00Block6019[255]!).singletonWord<(rawFrame00Block6020[0]!).singletonWord
            have hs : rawFrame00Block6019.size=256 := beq_iff_eq.mp rawFrame00Block6019_size_checked
            have hh := of_decide_eq_true rawFrame00Block6020_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=5 := by omega
            subst b
            change (rawFrame00Block6020[255]!).singletonWord<(rawFrame00Block6021[0]!).singletonWord
            have hs : rawFrame00Block6020.size=256 := beq_iff_eq.mp rawFrame00Block6020_size_checked
            have hh := of_decide_eq_true rawFrame00Block6021_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change (rawFrame00Block6021[255]!).singletonWord<(rawFrame00Block6022[0]!).singletonWord
            have hs : rawFrame00Block6021.size=256 := beq_iff_eq.mp rawFrame00Block6021_size_checked
            have hh := of_decide_eq_true rawFrame00Block6022_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame00Block6022[255]!).singletonWord<(rawFrame00Block6023[0]!).singletonWord
            have hs : rawFrame00Block6022.size=256 := beq_iff_eq.mp rawFrame00Block6022_size_checked
            have hh := of_decide_eq_true rawFrame00Block6023_boundary_checked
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
            change (rawFrame00Block6023[255]!).singletonWord<(rawFrame00Block6024[0]!).singletonWord
            have hs : rawFrame00Block6023.size=256 := beq_iff_eq.mp rawFrame00Block6023_size_checked
            have hh := of_decide_eq_true rawFrame00Block6024_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=9 := by omega
            subst b
            change (rawFrame00Block6024[255]!).singletonWord<(rawFrame00Block6025[0]!).singletonWord
            have hs : rawFrame00Block6024.size=256 := beq_iff_eq.mp rawFrame00Block6024_size_checked
            have hh := of_decide_eq_true rawFrame00Block6025_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h11 : b<11
          ·
            have he : b=10 := by omega
            subst b
            change (rawFrame00Block6025[255]!).singletonWord<(rawFrame00Block6026[0]!).singletonWord
            have hs : rawFrame00Block6025.size=256 := beq_iff_eq.mp rawFrame00Block6025_size_checked
            have hh := of_decide_eq_true rawFrame00Block6026_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=11 := by omega
            subst b
            change (rawFrame00Block6026[255]!).singletonWord<(rawFrame00Block6027[0]!).singletonWord
            have hs : rawFrame00Block6026.size=256 := beq_iff_eq.mp rawFrame00Block6026_size_checked
            have hh := of_decide_eq_true rawFrame00Block6027_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h14 : b<14
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame00Block6027[255]!).singletonWord<(rawFrame00Block6028[0]!).singletonWord
            have hs : rawFrame00Block6027.size=256 := beq_iff_eq.mp rawFrame00Block6027_size_checked
            have hh := of_decide_eq_true rawFrame00Block6028_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame00Block6028[255]!).singletonWord<(rawFrame00Block6029[0]!).singletonWord
            have hs : rawFrame00Block6028.size=256 := beq_iff_eq.mp rawFrame00Block6028_size_checked
            have hh := of_decide_eq_true rawFrame00Block6029_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change (rawFrame00Block6029[255]!).singletonWord<(rawFrame00Block6030[0]!).singletonWord
            have hs : rawFrame00Block6029.size=256 := beq_iff_eq.mp rawFrame00Block6029_size_checked
            have hh := of_decide_eq_true rawFrame00Block6030_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=15 := by omega
            subst b
            change (rawFrame00Block6030[255]!).singletonWord<(rawFrame00Block6031[0]!).singletonWord
            have hs : rawFrame00Block6030.size=256 := beq_iff_eq.mp rawFrame00Block6030_size_checked
            have hh := of_decide_eq_true rawFrame00Block6031_boundary_checked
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
            change (rawFrame00Block6031[255]!).singletonWord<(rawFrame00Block6032[0]!).singletonWord
            have hs : rawFrame00Block6031.size=256 := beq_iff_eq.mp rawFrame00Block6031_size_checked
            have hh := of_decide_eq_true rawFrame00Block6032_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame00Block6032[255]!).singletonWord<(rawFrame00Block6033[0]!).singletonWord
            have hs : rawFrame00Block6032.size=256 := beq_iff_eq.mp rawFrame00Block6032_size_checked
            have hh := of_decide_eq_true rawFrame00Block6033_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h19 : b<19
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame00Block6033[255]!).singletonWord<(rawFrame00Block6034[0]!).singletonWord
            have hs : rawFrame00Block6033.size=256 := beq_iff_eq.mp rawFrame00Block6033_size_checked
            have hh := of_decide_eq_true rawFrame00Block6034_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=19 := by omega
            subst b
            change (rawFrame00Block6034[255]!).singletonWord<(rawFrame00Block6035[0]!).singletonWord
            have hs : rawFrame00Block6034.size=256 := beq_iff_eq.mp rawFrame00Block6034_size_checked
            have hh := of_decide_eq_true rawFrame00Block6035_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h22 : b<22
        ·
          by_cases h21 : b<21
          ·
            have he : b=20 := by omega
            subst b
            change (rawFrame00Block6035[255]!).singletonWord<(rawFrame00Block6036[0]!).singletonWord
            have hs : rawFrame00Block6035.size=256 := beq_iff_eq.mp rawFrame00Block6035_size_checked
            have hh := of_decide_eq_true rawFrame00Block6036_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=21 := by omega
            subst b
            change (rawFrame00Block6036[255]!).singletonWord<(rawFrame00Block6037[0]!).singletonWord
            have hs : rawFrame00Block6036.size=256 := beq_iff_eq.mp rawFrame00Block6036_size_checked
            have hh := of_decide_eq_true rawFrame00Block6037_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h23 : b<23
          ·
            have he : b=22 := by omega
            subst b
            change (rawFrame00Block6037[255]!).singletonWord<(rawFrame00Block6038[0]!).singletonWord
            have hs : rawFrame00Block6037.size=256 := beq_iff_eq.mp rawFrame00Block6037_size_checked
            have hh := of_decide_eq_true rawFrame00Block6038_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=23 := by omega
            subst b
            change (rawFrame00Block6038[255]!).singletonWord<(rawFrame00Block6039[0]!).singletonWord
            have hs : rawFrame00Block6038.size=256 := beq_iff_eq.mp rawFrame00Block6038_size_checked
            have hh := of_decide_eq_true rawFrame00Block6039_boundary_checked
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
            change (rawFrame00Block6039[255]!).singletonWord<(rawFrame00Block6040[0]!).singletonWord
            have hs : rawFrame00Block6039.size=256 := beq_iff_eq.mp rawFrame00Block6039_size_checked
            have hh := of_decide_eq_true rawFrame00Block6040_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=25 := by omega
            subst b
            change (rawFrame00Block6040[255]!).singletonWord<(rawFrame00Block6041[0]!).singletonWord
            have hs : rawFrame00Block6040.size=256 := beq_iff_eq.mp rawFrame00Block6040_size_checked
            have hh := of_decide_eq_true rawFrame00Block6041_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h27 : b<27
          ·
            have he : b=26 := by omega
            subst b
            change (rawFrame00Block6041[255]!).singletonWord<(rawFrame00Block6042[0]!).singletonWord
            have hs : rawFrame00Block6041.size=256 := beq_iff_eq.mp rawFrame00Block6041_size_checked
            have hh := of_decide_eq_true rawFrame00Block6042_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=27 := by omega
            subst b
            change (rawFrame00Block6042[255]!).singletonWord<(rawFrame00Block6043[0]!).singletonWord
            have hs : rawFrame00Block6042.size=256 := beq_iff_eq.mp rawFrame00Block6042_size_checked
            have hh := of_decide_eq_true rawFrame00Block6043_boundary_checked
            simpa only [hs] using hh
      ·
        by_cases h30 : b<30
        ·
          by_cases h29 : b<29
          ·
            have he : b=28 := by omega
            subst b
            change (rawFrame00Block6043[255]!).singletonWord<(rawFrame00Block6044[0]!).singletonWord
            have hs : rawFrame00Block6043.size=256 := beq_iff_eq.mp rawFrame00Block6043_size_checked
            have hh := of_decide_eq_true rawFrame00Block6044_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=29 := by omega
            subst b
            change (rawFrame00Block6044[255]!).singletonWord<(rawFrame00Block6045[0]!).singletonWord
            have hs : rawFrame00Block6044.size=256 := beq_iff_eq.mp rawFrame00Block6044_size_checked
            have hh := of_decide_eq_true rawFrame00Block6045_boundary_checked
            simpa only [hs] using hh
        ·
          by_cases h31 : b<31
          ·
            have he : b=30 := by omega
            subst b
            change (rawFrame00Block6045[255]!).singletonWord<(rawFrame00Block6046[0]!).singletonWord
            have hs : rawFrame00Block6045.size=256 := beq_iff_eq.mp rawFrame00Block6045_size_checked
            have hh := of_decide_eq_true rawFrame00Block6046_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=31 := by omega
            subst b
            change (rawFrame00Block6046[255]!).singletonWord<(rawFrame00Block6047[0]!).singletonWord
            have hs : rawFrame00Block6046.size=256 := beq_iff_eq.mp rawFrame00Block6046_size_checked
            have hh := of_decide_eq_true rawFrame00Block6047_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart00188_checked
#print axioms RawPart00188_size
#print axioms RawPart00188_boundary

end TanukiP62.RawSyndromeCover.CertificateData

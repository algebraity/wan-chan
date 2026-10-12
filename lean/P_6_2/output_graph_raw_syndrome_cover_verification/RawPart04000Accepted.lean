import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart04000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame04Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart04000_checked (b : Nat) : blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (rawPart04000Lookup b)=true := by
  by_cases hc : b<19
  ·
    by_cases h9 : b<9
    ·
      by_cases h4 : b<4
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0000=true
            exact rawFrame04Block0000_checked
          ·
            have he : b=1 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0001=true
            exact rawFrame04Block0001_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0002=true
            exact rawFrame04Block0002_checked
          ·
            have he : b=3 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0003=true
            exact rawFrame04Block0003_checked
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0004=true
            exact rawFrame04Block0004_checked
          ·
            have he : b=5 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0005=true
            exact rawFrame04Block0005_checked
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0006=true
            exact rawFrame04Block0006_checked
          ·
            by_cases h8 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0007=true
              exact rawFrame04Block0007_checked
            ·
              have he : b=8 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0008=true
              exact rawFrame04Block0008_checked
    ·
      by_cases h14 : b<14
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0009=true
            exact rawFrame04Block0009_checked
          ·
            have he : b=10 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0010=true
            exact rawFrame04Block0010_checked
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0011=true
            exact rawFrame04Block0011_checked
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0012=true
              exact rawFrame04Block0012_checked
            ·
              have he : b=13 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0013=true
              exact rawFrame04Block0013_checked
      ·
        by_cases h16 : b<16
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0014=true
            exact rawFrame04Block0014_checked
          ·
            have he : b=15 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0015=true
            exact rawFrame04Block0015_checked
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0016=true
            exact rawFrame04Block0016_checked
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0017=true
              exact rawFrame04Block0017_checked
            ·
              have he : b=18 := by omega
              subst b
              change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) rawFrame04Block0018=true
              exact rawFrame04Block0018_checked
  ·
    change blockCheck (getRawFrame 4) targetLengths[4]! (getNormalizedTarget 4) (rawPart04000Lookup b)=true
    rw [show rawPart04000Lookup b=#[] by simp only [rawPart04000Lookup,if_neg hc]]
    rfl

theorem RawPart04000_size (b : Nat) (hb : b<32) : (rawPart04000Lookup b).size=min 256 (4845-256*(0+b)) := by
  by_cases hc : b<19
  ·
    by_cases h9 : b<9
    ·
      by_cases h4 : b<4
      ·
        by_cases h2 : b<2
        ·
          by_cases h1 : b<1
          ·
            have he : b=0 := by omega
            subst b
            change rawFrame04Block0000.size=min 256 (4845-256*(0+0))
            have he : min 256 (4845-256*(0+0))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0000_size_checked
          ·
            have he : b=1 := by omega
            subst b
            change rawFrame04Block0001.size=min 256 (4845-256*(0+1))
            have he : min 256 (4845-256*(0+1))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0001_size_checked
        ·
          by_cases h3 : b<3
          ·
            have he : b=2 := by omega
            subst b
            change rawFrame04Block0002.size=min 256 (4845-256*(0+2))
            have he : min 256 (4845-256*(0+2))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0002_size_checked
          ·
            have he : b=3 := by omega
            subst b
            change rawFrame04Block0003.size=min 256 (4845-256*(0+3))
            have he : min 256 (4845-256*(0+3))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0003_size_checked
      ·
        by_cases h6 : b<6
        ·
          by_cases h5 : b<5
          ·
            have he : b=4 := by omega
            subst b
            change rawFrame04Block0004.size=min 256 (4845-256*(0+4))
            have he : min 256 (4845-256*(0+4))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0004_size_checked
          ·
            have he : b=5 := by omega
            subst b
            change rawFrame04Block0005.size=min 256 (4845-256*(0+5))
            have he : min 256 (4845-256*(0+5))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0005_size_checked
        ·
          by_cases h7 : b<7
          ·
            have he : b=6 := by omega
            subst b
            change rawFrame04Block0006.size=min 256 (4845-256*(0+6))
            have he : min 256 (4845-256*(0+6))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0006_size_checked
          ·
            by_cases h8 : b<8
            ·
              have he : b=7 := by omega
              subst b
              change rawFrame04Block0007.size=min 256 (4845-256*(0+7))
              have he : min 256 (4845-256*(0+7))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0007_size_checked
            ·
              have he : b=8 := by omega
              subst b
              change rawFrame04Block0008.size=min 256 (4845-256*(0+8))
              have he : min 256 (4845-256*(0+8))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0008_size_checked
    ·
      by_cases h14 : b<14
      ·
        by_cases h11 : b<11
        ·
          by_cases h10 : b<10
          ·
            have he : b=9 := by omega
            subst b
            change rawFrame04Block0009.size=min 256 (4845-256*(0+9))
            have he : min 256 (4845-256*(0+9))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0009_size_checked
          ·
            have he : b=10 := by omega
            subst b
            change rawFrame04Block0010.size=min 256 (4845-256*(0+10))
            have he : min 256 (4845-256*(0+10))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0010_size_checked
        ·
          by_cases h12 : b<12
          ·
            have he : b=11 := by omega
            subst b
            change rawFrame04Block0011.size=min 256 (4845-256*(0+11))
            have he : min 256 (4845-256*(0+11))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0011_size_checked
          ·
            by_cases h13 : b<13
            ·
              have he : b=12 := by omega
              subst b
              change rawFrame04Block0012.size=min 256 (4845-256*(0+12))
              have he : min 256 (4845-256*(0+12))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0012_size_checked
            ·
              have he : b=13 := by omega
              subst b
              change rawFrame04Block0013.size=min 256 (4845-256*(0+13))
              have he : min 256 (4845-256*(0+13))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0013_size_checked
      ·
        by_cases h16 : b<16
        ·
          by_cases h15 : b<15
          ·
            have he : b=14 := by omega
            subst b
            change rawFrame04Block0014.size=min 256 (4845-256*(0+14))
            have he : min 256 (4845-256*(0+14))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0014_size_checked
          ·
            have he : b=15 := by omega
            subst b
            change rawFrame04Block0015.size=min 256 (4845-256*(0+15))
            have he : min 256 (4845-256*(0+15))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0015_size_checked
        ·
          by_cases h17 : b<17
          ·
            have he : b=16 := by omega
            subst b
            change rawFrame04Block0016.size=min 256 (4845-256*(0+16))
            have he : min 256 (4845-256*(0+16))=256 := by decide +kernel
            rw [he]
            exact beq_iff_eq.mp rawFrame04Block0016_size_checked
          ·
            by_cases h18 : b<18
            ·
              have he : b=17 := by omega
              subst b
              change rawFrame04Block0017.size=min 256 (4845-256*(0+17))
              have he : min 256 (4845-256*(0+17))=256 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0017_size_checked
            ·
              have he : b=18 := by omega
              subst b
              change rawFrame04Block0018.size=min 256 (4845-256*(0+18))
              have he : min 256 (4845-256*(0+18))=237 := by decide +kernel
              rw [he]
              exact beq_iff_eq.mp rawFrame04Block0018_size_checked
  ·
    have he : 4845≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart04000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart04000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<4845) :
    ((if b=0 then rawPart04000Previous else rawPart04000Lookup (b-1))[255]!).singletonWord <
      ((rawPart04000Lookup b)[0]!).singletonWord := by
  have hc : b<19 := by omega
  by_cases h9 : b<9
  ·
    by_cases h4 : b<4
    ·
      by_cases h2 : b<2
      ·
        by_cases h1 : b<1
        ·
          have he : b=0 := by omega
          subst b
          omega
        ·
          have he : b=1 := by omega
          subst b
          change (rawFrame04Block0000[255]!).singletonWord<(rawFrame04Block0001[0]!).singletonWord
          have hs : rawFrame04Block0000.size=256 := beq_iff_eq.mp rawFrame04Block0000_size_checked
          have hh := of_decide_eq_true rawFrame04Block0001_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h3 : b<3
        ·
          have he : b=2 := by omega
          subst b
          change (rawFrame04Block0001[255]!).singletonWord<(rawFrame04Block0002[0]!).singletonWord
          have hs : rawFrame04Block0001.size=256 := beq_iff_eq.mp rawFrame04Block0001_size_checked
          have hh := of_decide_eq_true rawFrame04Block0002_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=3 := by omega
          subst b
          change (rawFrame04Block0002[255]!).singletonWord<(rawFrame04Block0003[0]!).singletonWord
          have hs : rawFrame04Block0002.size=256 := beq_iff_eq.mp rawFrame04Block0002_size_checked
          have hh := of_decide_eq_true rawFrame04Block0003_boundary_checked
          simpa only [hs] using hh
    ·
      by_cases h6 : b<6
      ·
        by_cases h5 : b<5
        ·
          have he : b=4 := by omega
          subst b
          change (rawFrame04Block0003[255]!).singletonWord<(rawFrame04Block0004[0]!).singletonWord
          have hs : rawFrame04Block0003.size=256 := beq_iff_eq.mp rawFrame04Block0003_size_checked
          have hh := of_decide_eq_true rawFrame04Block0004_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=5 := by omega
          subst b
          change (rawFrame04Block0004[255]!).singletonWord<(rawFrame04Block0005[0]!).singletonWord
          have hs : rawFrame04Block0004.size=256 := beq_iff_eq.mp rawFrame04Block0004_size_checked
          have hh := of_decide_eq_true rawFrame04Block0005_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h7 : b<7
        ·
          have he : b=6 := by omega
          subst b
          change (rawFrame04Block0005[255]!).singletonWord<(rawFrame04Block0006[0]!).singletonWord
          have hs : rawFrame04Block0005.size=256 := beq_iff_eq.mp rawFrame04Block0005_size_checked
          have hh := of_decide_eq_true rawFrame04Block0006_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h8 : b<8
          ·
            have he : b=7 := by omega
            subst b
            change (rawFrame04Block0006[255]!).singletonWord<(rawFrame04Block0007[0]!).singletonWord
            have hs : rawFrame04Block0006.size=256 := beq_iff_eq.mp rawFrame04Block0006_size_checked
            have hh := of_decide_eq_true rawFrame04Block0007_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=8 := by omega
            subst b
            change (rawFrame04Block0007[255]!).singletonWord<(rawFrame04Block0008[0]!).singletonWord
            have hs : rawFrame04Block0007.size=256 := beq_iff_eq.mp rawFrame04Block0007_size_checked
            have hh := of_decide_eq_true rawFrame04Block0008_boundary_checked
            simpa only [hs] using hh
  ·
    by_cases h14 : b<14
    ·
      by_cases h11 : b<11
      ·
        by_cases h10 : b<10
        ·
          have he : b=9 := by omega
          subst b
          change (rawFrame04Block0008[255]!).singletonWord<(rawFrame04Block0009[0]!).singletonWord
          have hs : rawFrame04Block0008.size=256 := beq_iff_eq.mp rawFrame04Block0008_size_checked
          have hh := of_decide_eq_true rawFrame04Block0009_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=10 := by omega
          subst b
          change (rawFrame04Block0009[255]!).singletonWord<(rawFrame04Block0010[0]!).singletonWord
          have hs : rawFrame04Block0009.size=256 := beq_iff_eq.mp rawFrame04Block0009_size_checked
          have hh := of_decide_eq_true rawFrame04Block0010_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h12 : b<12
        ·
          have he : b=11 := by omega
          subst b
          change (rawFrame04Block0010[255]!).singletonWord<(rawFrame04Block0011[0]!).singletonWord
          have hs : rawFrame04Block0010.size=256 := beq_iff_eq.mp rawFrame04Block0010_size_checked
          have hh := of_decide_eq_true rawFrame04Block0011_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h13 : b<13
          ·
            have he : b=12 := by omega
            subst b
            change (rawFrame04Block0011[255]!).singletonWord<(rawFrame04Block0012[0]!).singletonWord
            have hs : rawFrame04Block0011.size=256 := beq_iff_eq.mp rawFrame04Block0011_size_checked
            have hh := of_decide_eq_true rawFrame04Block0012_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=13 := by omega
            subst b
            change (rawFrame04Block0012[255]!).singletonWord<(rawFrame04Block0013[0]!).singletonWord
            have hs : rawFrame04Block0012.size=256 := beq_iff_eq.mp rawFrame04Block0012_size_checked
            have hh := of_decide_eq_true rawFrame04Block0013_boundary_checked
            simpa only [hs] using hh
    ·
      by_cases h16 : b<16
      ·
        by_cases h15 : b<15
        ·
          have he : b=14 := by omega
          subst b
          change (rawFrame04Block0013[255]!).singletonWord<(rawFrame04Block0014[0]!).singletonWord
          have hs : rawFrame04Block0013.size=256 := beq_iff_eq.mp rawFrame04Block0013_size_checked
          have hh := of_decide_eq_true rawFrame04Block0014_boundary_checked
          simpa only [hs] using hh
        ·
          have he : b=15 := by omega
          subst b
          change (rawFrame04Block0014[255]!).singletonWord<(rawFrame04Block0015[0]!).singletonWord
          have hs : rawFrame04Block0014.size=256 := beq_iff_eq.mp rawFrame04Block0014_size_checked
          have hh := of_decide_eq_true rawFrame04Block0015_boundary_checked
          simpa only [hs] using hh
      ·
        by_cases h17 : b<17
        ·
          have he : b=16 := by omega
          subst b
          change (rawFrame04Block0015[255]!).singletonWord<(rawFrame04Block0016[0]!).singletonWord
          have hs : rawFrame04Block0015.size=256 := beq_iff_eq.mp rawFrame04Block0015_size_checked
          have hh := of_decide_eq_true rawFrame04Block0016_boundary_checked
          simpa only [hs] using hh
        ·
          by_cases h18 : b<18
          ·
            have he : b=17 := by omega
            subst b
            change (rawFrame04Block0016[255]!).singletonWord<(rawFrame04Block0017[0]!).singletonWord
            have hs : rawFrame04Block0016.size=256 := beq_iff_eq.mp rawFrame04Block0016_size_checked
            have hh := of_decide_eq_true rawFrame04Block0017_boundary_checked
            simpa only [hs] using hh
          ·
            have he : b=18 := by omega
            subst b
            change (rawFrame04Block0017[255]!).singletonWord<(rawFrame04Block0018[0]!).singletonWord
            have hs : rawFrame04Block0017.size=256 := beq_iff_eq.mp rawFrame04Block0017_size_checked
            have hh := of_decide_eq_true rawFrame04Block0018_boundary_checked
            simpa only [hs] using hh
#print axioms RawPart04000_checked
#print axioms RawPart04000_size
#print axioms RawPart04000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

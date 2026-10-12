import P_6_2.output_graph_raw_syndrome_cover_verification.RawPart06000Lookup
import P_6_2.output_graph_raw_syndrome_cover_verification.Frame06Part000Acceptance

namespace TanukiP62.RawSyndromeCover.CertificateData
open Hierarchical FiniteCertificateBlocks
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem RawPart06000_checked (b : Nat) : blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (rawPart06000Lookup b)=true := by
  by_cases hc : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0000=true
      exact rawFrame06Block0000_checked
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0001=true
        exact rawFrame06Block0001_checked
      ·
        have he : b=2 := by omega
        subst b
        change blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) rawFrame06Block0002=true
        exact rawFrame06Block0002_checked
  ·
    change blockCheck (getRawFrame 6) targetLengths[6]! (getNormalizedTarget 6) (rawPart06000Lookup b)=true
    rw [show rawPart06000Lookup b=#[] by simp only [rawPart06000Lookup,if_neg hc]]
    rfl

theorem RawPart06000_size (b : Nat) (hb : b<32) : (rawPart06000Lookup b).size=min 256 (560-256*(0+b)) := by
  by_cases hc : b<3
  ·
    by_cases h1 : b<1
    ·
      have he : b=0 := by omega
      subst b
      change rawFrame06Block0000.size=min 256 (560-256*(0+0))
      have he : min 256 (560-256*(0+0))=256 := by decide +kernel
      rw [he]
      exact beq_iff_eq.mp rawFrame06Block0000_size_checked
    ·
      by_cases h2 : b<2
      ·
        have he : b=1 := by omega
        subst b
        change rawFrame06Block0001.size=min 256 (560-256*(0+1))
        have he : min 256 (560-256*(0+1))=256 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame06Block0001_size_checked
      ·
        have he : b=2 := by omega
        subst b
        change rawFrame06Block0002.size=min 256 (560-256*(0+2))
        have he : min 256 (560-256*(0+2))=48 := by decide +kernel
        rw [he]
        exact beq_iff_eq.mp rawFrame06Block0002_size_checked
  ·
    have he : 560≤256*(0+b) := by omega
    rw [Nat.sub_eq_zero_of_le he]
    simp only [rawPart06000Lookup,if_neg hc,Array.size_empty,Nat.min_zero]

theorem RawPart06000_boundary (b : Nat) (hb : b<32) (hpos : 0<0+b) (hactive : 256*(0+b)<560) :
    ((if b=0 then rawPart06000Previous else rawPart06000Lookup (b-1))[255]!).singletonWord <
      ((rawPart06000Lookup b)[0]!).singletonWord := by
  have hc : b<3 := by omega
  by_cases h1 : b<1
  ·
    have he : b=0 := by omega
    subst b
    omega
  ·
    by_cases h2 : b<2
    ·
      have he : b=1 := by omega
      subst b
      change (rawFrame06Block0000[255]!).singletonWord<(rawFrame06Block0001[0]!).singletonWord
      have hs : rawFrame06Block0000.size=256 := beq_iff_eq.mp rawFrame06Block0000_size_checked
      have hh := of_decide_eq_true rawFrame06Block0001_boundary_checked
      simpa only [hs] using hh
    ·
      have he : b=2 := by omega
      subst b
      change (rawFrame06Block0001[255]!).singletonWord<(rawFrame06Block0002[0]!).singletonWord
      have hs : rawFrame06Block0001.size=256 := beq_iff_eq.mp rawFrame06Block0001_size_checked
      have hh := of_decide_eq_true rawFrame06Block0002_boundary_checked
      simpa only [hs] using hh
#print axioms RawPart06000_checked
#print axioms RawPart06000_size
#print axioms RawPart06000_boundary

end TanukiP62.RawSyndromeCover.CertificateData

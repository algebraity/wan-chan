import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitData
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CompleteUniqueness

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 100000000
set_option maxRecDepth 200000

def CheckedPairTransport (i : Fin 40) (a c : Fin 27) : Prop :=
  (profileStabilizerMasks i).testBit (pairTransportStabilizer i a c).val=true ∧
  isRepresentativePair i (pairTransportLeft i a c) (pairTransportRight i a c)=true

def pairRawMap {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27) :=
  let s:=pairTransportStabilizer i a c
  let E:=(stabilizerMap D s).reindex ((pairProfilePerm i s).viaFintypeEmbedding e)
  if pairTransportSwap i a c then outerSwap E else E

/-- The exact finite symmetry data acts on the actual original decomposition,
using a full tensor automorphism, one whole-slot permutation, and optional full
outer-family swap. Every original full factor and lift is retained. -/
theorem pairRawMap_actual_representative_of_checked_transport {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=Sl3Rank.Sl3.tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c) (ht : CheckedPairTransport i a c) :
    (pairRawMap D e i a c).eval=Sl3Rank.Sl3.tau ∧
    isRepresentativePair i (pairTransportLeft i a c) (pairTransportRight i a c)=true ∧
    CanonicalOriginalRawCase (pairRawMap D e i a c) e i
      (pairTransportLeft i a c) (pairTransportRight i a c) := by
  let s:=pairTransportStabilizer i a c
  let E:=(stabilizerMap D s).reindex ((pairProfilePerm i s).viaFintypeEmbedding e)
  have hσ : ∀ t,profileAction s (representativeProfiles i (pairProfilePerm i s t))=
      representativeProfiles i t := pair_profile_stabilizers i s ht.1
  obtain ⟨hE,ho,hcase⟩:=canonical_original_raw_case_stabilizer_transport D hD e i a c hc s
    (pairProfilePerm i s) hσ
  by_cases hs : pairTransportSwap i a c=true
  · refine ⟨?_,ht.2,?_⟩
    · simpa only [pairRawMap,hs,ite_true] using outerSwap_actual E hE
    · simpa only [pairRawMap,pairTransportLeft,pairTransportRight,hs,ite_true] using
        canonical_original_raw_case_outer_swap E hE e i (pairAction s a) (pairAction s c) hcase
  · refine ⟨?_,ht.2,?_⟩
    · simpa [pairRawMap,hs] using hE
    · simpa [pairRawMap,pairTransportLeft,pairTransportRight,hs] using hcase

/-- Arbitrary actual SEM own-six/live-twelve completions reach an actual
literal representative, without an external profile or pair-normalization premise.
Obstruction of all representatives remains a separate theorem. -/
theorem original_any_SEM_point6_representative_pair_cover_of_checked_pair_cover {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=Sl3Rank.Sl3.tau)
    (x : ℕ) (hx : x∈Sl3Rank.Sl3.rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical Sl3Rank.Sl3.tau (Bits.vec 8 x))=12)
    (hk : D.wt2 (Bits.vec 8 x)=6)
    (hfinite : ∀ i a c,CheckedPairTransport i a c) :
    ∃ (E : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
      (i : Fin 40) (a c : Fin 27),
      E.eval=Sl3Rank.Sl3.tau ∧ isRepresentativePair i a c=true ∧ CanonicalOriginalRawCase E e i a c := by
  obtain ⟨f,s,i,e,ρ,a,c,hf,hE,hlE,hkE,hρ,hcase⟩:=
    original_any_SEM_point6_raw29160_cover hr D hD x hx hs hl hk
  let E:=(stabilizerMap (semFrameMap D f) s).reindex ρ
  have ht:=pairRawMap_actual_representative_of_checked_transport E hE e i a c hcase (hfinite i a c)
  exact ⟨pairRawMap E e i a c,e,i,pairTransportLeft i a c,pairTransportRight i a c,ht⟩

/-- The checked finite pair cover additionally yields every original support
and positivity witness for the exact resulting representative labels. -/
theorem original_any_SEM_point6_complete_representative_cover_of_checked_pair_cover {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=Sl3Rank.Sl3.tau)
    (x : ℕ) (hx : x∈Sl3Rank.Sl3.rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical Sl3Rank.Sl3.tau (Bits.vec 8 x))=12)
    (hk : D.wt2 (Bits.vec 8 x)=6)
    (hfinite : ∀ i a c,CheckedPairTransport i a c) :
    ∃ (E : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
      (i : Fin 40) (a c : Fin 27),
      E.eval=Sl3Rank.Sl3.tau ∧ isRepresentativePair i a c=true ∧
      CanonicalOriginalCompleteRawCase E e i a c := by
  obtain ⟨E,e,i,a,c,hE,hpair,hcase⟩:=
    original_any_SEM_point6_representative_pair_cover_of_checked_pair_cover hr D hD x hx hs hl hk hfinite
  exact ⟨E,e,i,a,c,hE,hpair,canonical_actual_raw_case_supplies_complete_witness hr E hE e i a c hcase⟩

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pairRawMap_actual_representative_of_checked_transport
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_any_SEM_point6_representative_pair_cover_of_checked_pair_cover
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_any_SEM_point6_complete_representative_cover_of_checked_pair_cover

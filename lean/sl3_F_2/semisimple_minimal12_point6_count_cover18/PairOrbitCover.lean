import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitApplication
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk00
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk01
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk02
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk03
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk04
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk05
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk06
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk07
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk08
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk09
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk10
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk11
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk12
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk13
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk14
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk15
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk16
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk17
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk18
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk19
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk20
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk21
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk22
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk23
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk24
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk25
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk26
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk27
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk28
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk29
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk30
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk31
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk32
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk33
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk34
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk35
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk36
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk37
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk38
import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairOrbitChunk39

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits
set_option maxHeartbeats 100000000
set_option maxRecDepth 200000

theorem all_raw_pair_transports_covered : ∀ i : Fin 40,∀ a c : Fin 27,
    CheckedPairTransport i a c := by
  intro i
  fin_cases i
  · exact pairOrbitChunk00
  · exact pairOrbitChunk01
  · exact pairOrbitChunk02
  · exact pairOrbitChunk03
  · exact pairOrbitChunk04
  · exact pairOrbitChunk05
  · exact pairOrbitChunk06
  · exact pairOrbitChunk07
  · exact pairOrbitChunk08
  · exact pairOrbitChunk09
  · exact pairOrbitChunk10
  · exact pairOrbitChunk11
  · exact pairOrbitChunk12
  · exact pairOrbitChunk13
  · exact pairOrbitChunk14
  · exact pairOrbitChunk15
  · exact pairOrbitChunk16
  · exact pairOrbitChunk17
  · exact pairOrbitChunk18
  · exact pairOrbitChunk19
  · exact pairOrbitChunk20
  · exact pairOrbitChunk21
  · exact pairOrbitChunk22
  · exact pairOrbitChunk23
  · exact pairOrbitChunk24
  · exact pairOrbitChunk25
  · exact pairOrbitChunk26
  · exact pairOrbitChunk27
  · exact pairOrbitChunk28
  · exact pairOrbitChunk29
  · exact pairOrbitChunk30
  · exact pairOrbitChunk31
  · exact pairOrbitChunk32
  · exact pairOrbitChunk33
  · exact pairOrbitChunk34
  · exact pairOrbitChunk35
  · exact pairOrbitChunk36
  · exact pairOrbitChunk37
  · exact pairOrbitChunk38
  · exact pairOrbitChunk39

theorem pairRawMap_actual_representative {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=Sl3Rank.Sl3.tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c) :
    (pairRawMap D e i a c).eval=Sl3Rank.Sl3.tau ∧
    isRepresentativePair i (pairTransportLeft i a c) (pairTransportRight i a c)=true ∧
    CanonicalOriginalRawCase (pairRawMap D e i a c) e i
      (pairTransportLeft i a c) (pairTransportRight i a c) :=
  pairRawMap_actual_representative_of_checked_transport D hD e i a c hc
    (all_raw_pair_transports_covered i a c)

/-- Complete actual finite pair-orbit coverage. Its finite data, physical
frames, counts, original slots, full factors, off-R supports and positive
witnesses are all supplied; representative contradictions remain separate. -/
theorem original_any_SEM_point6_complete_representative_pair_cover {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=Sl3Rank.Sl3.tau)
    (x : ℕ) (hx : x∈Sl3Rank.Sl3.rank4) (hs : x∉PC.flagsL)
    (hl : subspaceLive D.b (radical Sl3Rank.Sl3.tau (Bits.vec 8 x))=12)
    (hk : D.wt2 (Bits.vec 8 x)=6) :
    ∃ (E : Decomp (Fin 8) (Fin 8) (Fin 8) r) (e : Fin 12 ↪ Fin r)
      (i : Fin 40) (a c : Fin 27),
      E.eval=Sl3Rank.Sl3.tau ∧ isRepresentativePair i a c=true ∧
      CanonicalOriginalCompleteRawCase E e i a c :=
  original_any_SEM_point6_complete_representative_cover_of_checked_pair_cover hr D hD x hx hs hl hk
    all_raw_pair_transports_covered

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.all_raw_pair_transports_covered
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.pairRawMap_actual_representative
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.original_any_SEM_point6_complete_representative_pair_cover

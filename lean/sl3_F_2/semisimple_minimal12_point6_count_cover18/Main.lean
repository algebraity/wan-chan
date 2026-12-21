import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk00
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk01
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk02
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk03
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk04
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk05
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk06
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk07
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk08
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk09
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk10
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk11
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk12
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk13
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk14
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk15
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk16
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk17
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk18
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk19
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk20
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk21
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk22
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk23
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk24
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk25
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk26
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk27
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk28
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk29
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CountChunk30

namespace Sl3Rank.Sem12CountCover
set_option maxHeartbeats 90000000
set_option maxRecDepth 200000

def allOddChunks : List (List (List ℕ)) := [oddChunk00,oddChunk01,oddChunk02,oddChunk03,oddChunk04,oddChunk05,oddChunk06,oddChunk07,oddChunk08,oddChunk09,oddChunk10,oddChunk11,oddChunk12,oddChunk13,oddChunk14,oddChunk15,oddChunk16,oddChunk17,oddChunk18,oddChunk19,oddChunk20,oddChunk21,oddChunk22,oddChunk23,oddChunk24,oddChunk25,oddChunk26,oddChunk27,oddChunk28,oddChunk29,oddChunk30]

theorem odd_chunks_complete : allOddChunks.flatten=boundedCompositions oddCaps 6 := by
  decide +kernel

theorem all_odd_chunks_good : allOddChunks.all (fun chunk => chunk.all
    (fun a => (boundedCompositions evenCaps 6).all (goodCountPair a)))=true := by
  simp only [allOddChunks,List.all_cons,List.all_nil,countChunk00_good,countChunk01_good,countChunk02_good,countChunk03_good,countChunk04_good,countChunk05_good,countChunk06_good,countChunk07_good,countChunk08_good,countChunk09_good,countChunk10_good,countChunk11_good,countChunk12_good,countChunk13_good,countChunk14_good,countChunk15_good,countChunk16_good,countChunk17_good,countChunk18_good,countChunk19_good,countChunk20_good,countChunk21_good,countChunk22_good,countChunk23_good,countChunk24_good,countChunk25_good,countChunk26_good,countChunk27_good,countChunk28_good,countChunk29_good,countChunk30_good,Bool.true_and]

theorem finite_count_check : (boundedCompositions oddCaps 6).all
    (fun a => (boundedCompositions evenCaps 6).all (goodCountPair a))=true := by
  rw [← odd_chunks_complete,all_flatten_eq]
  exact all_odd_chunks_good

/-- Every natural count tuple satisfying the explicit point/pencil and
no-FLAG-five inequalities is one of the exact268 literal output tuples. -/
theorem necessary_noFlag_counts_cover268 (n : Fin 15 → ℕ)
    (hn : NecessaryCounts n) (hf : NoFlagFiveCounts n) :
    List.ofFn n∈literalCountRows268 := by
  have hc := necessary_counts_bounded_cover n hn
  have ho := List.all_eq_true.1 finite_count_check (oddCounts n) hc.1
  have he := List.all_eq_true.1 ho (evenCounts n) hc.2.1
  have ht : countTrie268.accepts (List.ofFn n)=true := by
    simpa only [goodCountPair,join_odd_even,if_pos (And.intro hn hf)] using he
  rw [← countTrie268_rows]
  exact CountTrie.accepts_mem_rows countTrie268 (List.ofFn n) ht

end Sl3Rank.Sem12CountCover
#print axioms Sl3Rank.Sem12CountCover.odd_chunks_complete
#print axioms Sl3Rank.Sem12CountCover.all_odd_chunks_good
#print axioms Sl3Rank.Sem12CountCover.finite_count_check
#print axioms Sl3Rank.Sem12CountCover.necessary_noFlag_counts_cover268

import sl3_F_2.radical_live_pairs_capacity18.Values

namespace Sl3Rank.Sat.RadicalLivePairsCapacity
open TC SharedCounters Sl3Rank.Sl3 Bits Matrix RadicalLivePairs
set_option maxHeartbeats 1400000

theorem bits_guards (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (p : Rec) (hp : p∈records) :
    (p.liveLower≤liveCount D 0 p ∨ p.liveLower≤liveCount D 1 p) ∧
    (p.liveLower≤liveCount D 0 p ∨ p.liveLower≤liveCount D 2 p) ∧
    (p.liveLower≤liveCount D 1 p ∨ p.liveLower≤liveCount D 2 p) := by
  have hh := p.pair_live hp (by omega) D hD
  simpa only [liveCount0,liveCount1,liveCount2] using hh

end Sl3Rank.Sat.RadicalLivePairsCapacity

import sl3_F_2.multiset_floor_chain.StateData
import sl3_F_2.terminal_fano_identity.Main
namespace Sl3Rank.Sl3
open Bits Matrix PC
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

theorem chain_terminal_impossible (hB : ChainBounds chainFl_126 chainEff_126)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 17) (hD : D.eval = T) : False := by
  have h0 : 7 ≤ wtF (famT D 0) (vec 8 104) :=
    (hB D hD 0).1 104 (by decide) (by decide)
  have h1 : 14 ≤ liveF (famT D 0) (vec 8 6) (vec 8 17) :=
    chain_plane_floor chainFl_126 chainEff_126 hB D hD 0 6 17 6048 (by decide) (by decide +kernel)
  have h2 : 16 ≤ liveF (famT D 0) (vec 8 6) (vec 8 121) :=
    chain_plane_floor chainFl_126 chainEff_126 hB D hD 0 6 121 11088 (by decide) (by decide +kernel)
  have h3 : 16 ≤ liveF (famT D 0) (vec 8 17) (vec 8 110) :=
    chain_plane_floor chainFl_126 chainEff_126 hB D hD 0 17 110 11120 (by decide) (by decide +kernel)
  have h4 : 16 ≤ liveF (famT D 0) (vec 8 23) (vec 8 110) :=
    chain_plane_floor chainFl_126 chainEff_126 hB D hD 0 23 110 11108 (by decide) (by decide +kernel)
  exact terminal_fano_impossible (famT D 0) h0 h1 h2 h3 h4
end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.chain_terminal_impossible

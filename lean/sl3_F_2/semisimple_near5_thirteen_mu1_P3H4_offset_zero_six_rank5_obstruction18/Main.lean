import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses0
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses1
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses2
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses3
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses4
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses5
import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_offset_zero_six_rank5_obstruction18.Witnesses6

namespace Sl3Rank.Sl3.OffsetZeroSixRankFive
open Matrix Finset Bits

def contexts : Fin 7 → Fin 84 → PhysicalWitness :=
  ![Chunk0.contexts,Chunk1.contexts,Chunk2.contexts,Chunk3.contexts,
    Chunk4.contexts,Chunk5.contexts,Chunk6.contexts]

theorem contexts_ready (i : Fin 7) (j : Fin 84) : (contexts i j).ready := by
  fin_cases i
  · exact Chunk0.contexts_ready j
  · exact Chunk1.contexts_ready j
  · exact Chunk2.contexts_ready j
  · exact Chunk3.contexts_ready j
  · exact Chunk4.contexts_ready j
  · exact Chunk5.contexts_ready j
  · exact Chunk6.contexts_ready j

/-- A conditional contradiction on every full original slot for each of
the 588 actual physical positive coefficient records. -/
theorem all588_original_cover_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 7) (j : Fin 84)
    (hcover : ∀ u,
      (∀ z : Fin 8 → F2,z∈radical tau (vec 8 (contexts i j).x) → D.b u ⬝ᵥ z=0) ∨
      D.b u ⬝ᵥ vec 8 (contexts i j).x=D.b u ⬝ᵥ vec 8 (contexts i j).t ∨
      D.a u∈(contexts i j).firstPlane) : False :=
  physical_witness_original_cover_impossible D hD (contexts i j) (contexts_ready i j) hcover

end Sl3Rank.Sl3.OffsetZeroSixRankFive
#print axioms Sl3Rank.Sl3.OffsetZeroSixRankFive.contexts_ready
#print axioms Sl3Rank.Sl3.OffsetZeroSixRankFive.all588_original_cover_impossible

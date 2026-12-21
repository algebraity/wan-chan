import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.DiagonalToQuadratic
import sl3_F_2.alternating_three_rank5_F2.Main

namespace Sl3Rank.AltThree.Sem12TightFour
open Matrix Finset
set_option maxHeartbeats 3000000

/-- The specified local target uses the same original projected columns;
the full third columns remain unchanged in the rank conclusion. -/
theorem full_third_rank_le_six_of_projected_volume
    {m : ℕ} (D : Decomp (Fin 3) (Fin 3) (Fin m) 8)
    (L : Matrix (Fin 3) (Fin m) F2)
    (hVolume : ((D.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) L).swap23.swap12).eval=AltThree.tensor)
    (hDiag : ∀ z : V3,∀ w : Fin m → F2,D.eval.form z z w=0) :
    Matrix.rank (fun k t=>D.c t k : Matrix (Fin m) (Fin 8) F2)≤6 := by
  have hAlt : altSpace≤productSpan D.a D.b := by
    have h:=tensor_alt_contained
      ((D.map (1 : Matrix (Fin 3) (Fin 3) F2)
        (1 : Matrix (Fin 3) (Fin 3) F2) L).swap23.swap12) hVolume
    simpa only [Decomp.swap12,Decomp.swap23,Decomp.map,Matrix.one_mulVec] using h
  apply eight_full_columns_rank_le_six_of_original_diagonal D.a D.b _ hAlt
  intro z k
  have h:=hDiag z (Pi.single k 1)
  rw [D.form_eval] at h
  simpa only [dotProduct_single,mul_one] using h

end Sl3Rank.AltThree.Sem12TightFour
#print axioms Sl3Rank.AltThree.Sem12TightFour.full_third_rank_le_six_of_projected_volume

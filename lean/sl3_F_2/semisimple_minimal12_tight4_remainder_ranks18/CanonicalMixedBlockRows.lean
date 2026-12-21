import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.MixedBlockRankThree
import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.CanonicalBothOuter

namespace Sl3Rank.Sl3.Sem12TightFourActual
open Matrix Finset Bits
set_option maxHeartbeats 10000000
set_option maxRecDepth 100000

def offRadicalRows : Matrix (Fin 4) (Fin 8) F2 :=
  fun i => vec 8 (![2,8,16,32] i)

theorem actual_quotient_quotient_offradical_zero :
    tau.map quotientRows quotientRows offRadicalRows=0 := by
  decide +kernel

theorem actual_canonical_tight4_original_third_offradical_rows_le_three {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt2 (vec 8 64)=4) (e : Fin 8 ≃ tightRemainder D) :
    Matrix.rank (fun i t => (offRadicalRows*ᵥD.c (e t)) i :
      Matrix (Fin 4) (Fin 8) F2)≤3 := by
  let F := AltThree.Sem12TightFour.originalEight D (tightRemainder D) e quotientRows
  have hF : F.eval=D.eval.map quotientRows quotientRows
      (1 : Matrix (Fin 8) (Fin 8) F2) :=
    AltThree.Sem12TightFour.original_eight_eval D (tightRemainder D) e quotientRows
      (outside_remainder_projection_zero D hD hw)
  have hMap (Z : Matrix (Fin 3) (Fin 8) F2) :
      (F.map (1 : Matrix (Fin 3) (Fin 3) F2)
        (1 : Matrix (Fin 3) (Fin 3) F2) Z).eval=tau.map quotientRows quotientRows Z := by
    rw [Decomp.eval_map, hF, Tensor3.map_map, hD]
    simp only [Matrix.one_mul, Matrix.mul_one]
  have hV : ((F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) reversedThirdRows).swap23.swap12).eval=
      AltThree.tensor := by
    rw [Decomp.eval_swap12, Decomp.eval_swap23, hMap]
    exact actual_quotient_volume
  have hZ : (F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) offRadicalRows).eval=0 := by
    rw [Decomp.eval_map, hF, Tensor3.map_map, hD]
    simp only [Matrix.one_mul, Matrix.mul_one]
    exact actual_quotient_quotient_offradical_zero
  exact AltThree.Sem12TightFour.eight_original_third_rows_rank_le_three_of_volume_and_zero_block
    F reversedThirdRows offRadicalRows hV hZ

/-- Both off-radical row matrices use the same eight original summands. -/
theorem actual_canonical_tight4_same_original_both_offradical_ranks_le_three {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 64))=12)
    (hw : D.wt2 (vec 8 64)=4) :
    ∃ e : Fin 8 ≃ tightRemainder D,
      Matrix.rank (fun i t => (offRadicalRows*ᵥD.a (e t)) i :
        Matrix (Fin 4) (Fin 8) F2)≤3 ∧
      Matrix.rank (fun i t => (offRadicalRows*ᵥD.c (e t)) i :
        Matrix (Fin 4) (Fin 8) F2)≤3 := by
  classical
  have hk := tight_remainder_card_eight D hl hw
  let e : Fin 8 ≃ tightRemainder D :=
    (Equiv.cast (congrArg Fin hk.symm)).trans (tightRemainder D).equivFin.symm
  have hc := actual_canonical_tight4_original_third_offradical_rows_le_three D hD hw e
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E, Decomp.eval_swap12, Decomp.eval_swap23, hD,
      tau_isSymm.swap12_eq, tau_isSymm.swap23_eq]
  have ha : Matrix.rank (fun i t => (offRadicalRows*ᵥD.a (e t)) i :
      Matrix (Fin 4) (Fin 8) F2)≤3 := by
    change Matrix.rank (fun i t => (offRadicalRows*ᵥE.c (e t)) i :
      Matrix (Fin 4) (Fin 8) F2)≤3
    exact actual_canonical_tight4_original_third_offradical_rows_le_three E hE hw e
  exact ⟨e,ha,hc⟩

end Sl3Rank.Sl3.Sem12TightFourActual
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_quotient_quotient_offradical_zero
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_original_third_offradical_rows_le_three
#print axioms Sl3Rank.Sl3.Sem12TightFourActual.actual_canonical_tight4_same_original_both_offradical_ranks_le_three

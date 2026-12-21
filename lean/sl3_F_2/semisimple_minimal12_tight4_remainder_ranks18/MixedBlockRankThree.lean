import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.ProjectedVolume

namespace Sl3Rank.AltThree.Sem12TightFour
open Matrix Finset
set_option maxHeartbeats 4000000

def suppliedPairRows (a b : Fin 8 → V3) : Matrix (Fin 8) (Fin 9) F2 :=
  fun t p => productVector (a t) (b t) p

def projectedThirdRows {m z : ℕ} (F : Decomp (Fin 3) (Fin 3) (Fin m) 8)
    (Z : Matrix (Fin z) (Fin m) F2) : Matrix (Fin z) (Fin 8) F2 :=
  fun i t => (Z*ᵥF.c t) i

theorem supplied_pair_rows_rank_ge_five (a b : Fin 8 → V3)
    (hAlt : altSpace≤productSpan a b) : 5≤(suppliedPairRows a b).rank := by
  rw [Matrix.rank_eq_finrank_span_row]
  change 5≤Module.finrank F2 (productSpan a b)
  exact productSpan_dim_ge_five a b hAlt

theorem projected_zero_tensor_gives_original_pair_zero_product {m z : ℕ}
    (F : Decomp (Fin 3) (Fin 3) (Fin m) 8) (Z : Matrix (Fin z) (Fin m) F2)
    (hZero : (F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) Z).eval=0) :
    projectedThirdRows F Z * suppliedPairRows F.a F.b=0 := by
  ext i p
  have h := congrFun (congrFun (congrFun hZero
    (Fin.ofNat 3 (p.val/3))) (Fin.ofNat 3 (p.val%3))) i
  have hs : (∑ t : Fin 8, F.a t (Fin.ofNat 3 (p.val/3)) *
      F.b t (Fin.ofNat 3 (p.val%3)) * (Z*ᵥF.c t) i)=0 := by
    simpa only [Decomp.eval, Decomp.map, Matrix.one_mulVec, Pi.zero_apply] using h
  change (∑ t : Fin 8, (Z*ᵥF.c t) i *
    (F.a t (Fin.ofNat 3 (p.val/3)) * F.b t (Fin.ofNat 3 (p.val%3))))=0
  calc
    _ = ∑ t : Fin 8, F.a t (Fin.ofNat 3 (p.val/3)) *
        F.b t (Fin.ofNat 3 (p.val%3)) * (Z*ᵥF.c t) i := by
      apply Finset.sum_congr rfl
      intro t _
      ring
    _ = 0 := hs

/-- Original off-block rows lie in an at-most-three-dimensional pair kernel.
No full-column-rank splitting or original rank-six premise is used. -/
theorem eight_original_third_rows_rank_le_three_of_volume_and_zero_block {m z : ℕ}
    (F : Decomp (Fin 3) (Fin 3) (Fin m) 8)
    (L : Matrix (Fin 3) (Fin m) F2) (Z : Matrix (Fin z) (Fin m) F2)
    (hVolume : ((F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) L).swap23.swap12).eval=AltThree.tensor)
    (hZero : (F.map (1 : Matrix (Fin 3) (Fin 3) F2)
      (1 : Matrix (Fin 3) (Fin 3) F2) Z).eval=0) :
    (projectedThirdRows F Z).rank≤3 := by
  have hAlt : altSpace≤productSpan F.a F.b := by
    have h := tensor_alt_contained
      ((F.map (1 : Matrix (Fin 3) (Fin 3) F2)
        (1 : Matrix (Fin 3) (Fin 3) F2) L).swap23.swap12) hVolume
    simpa only [Decomp.swap12, Decomp.swap23, Decomp.map, Matrix.one_mulVec] using h
  have h5 := supplied_pair_rows_rank_ge_five F.a F.b hAlt
  have hz := projected_zero_tensor_gives_original_pair_zero_product F Z hZero
  have hr := Matrix.rank_add_rank_le_card_of_mul_eq_zero hz
  simp only [Fintype.card_fin] at hr
  omega

end Sl3Rank.AltThree.Sem12TightFour
#print axioms Sl3Rank.AltThree.Sem12TightFour.supplied_pair_rows_rank_ge_five
#print axioms Sl3Rank.AltThree.Sem12TightFour.projected_zero_tensor_gives_original_pair_zero_product
#print axioms Sl3Rank.AltThree.Sem12TightFour.eight_original_third_rows_rank_le_three_of_volume_and_zero_block

import sl3_F_2.alternating_three_rank5_F2.Dimension

namespace Sl3Rank.AltThree.Sem12TightFour
open Matrix Finset
set_option maxHeartbeats 3000000

def quadraticColumns {r : ℕ} (a b : Fin r → V3) : Matrix (Fin 6) (Fin r) F2 :=
  fun j t=>sigma (productVector (a t) (b t)) j

/-- The formal quadratic coefficients of the same supplied original
products have rank at least two. Zero/repeated products are allowed. -/
theorem quadratic_columns_rank_ge_two {r : ℕ} (a b : Fin r → V3)
    (hAlt : altSpace≤productSpan a b) :
    2≤(quadraticColumns a b).rank := by
  let P:=productSpan a b
  let f:=sigma.domRestrict P
  have hk : LinearMap.ker f=altSpace.comap P.subtype := by
    change (LinearMap.ker sigma).comap P.subtype=altSpace.comap P.subtype
    rw [sigma_ker]
  have hkdim : Module.finrank F2 (LinearMap.ker f)=3 := by
    rw [hk,(Submodule.comapSubtypeEquivOfLe hAlt).finrank_eq,alt_dimension]
  have hp : 5≤Module.finrank F2 P:=productSpan_dim_ge_five a b hAlt
  have hn:=LinearMap.finrank_range_add_finrank_ker f
  have hf : 2≤Module.finrank F2 (LinearMap.range f) := by omega
  let Q:=quadraticColumns a b
  have hP : P≤(LinearMap.range Q.mulVecLin).comap sigma := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change sigma (productVector (a t) (b t))∈LinearMap.range Q.mulVecLin
    rw [Matrix.range_mulVecLin]
    exact Submodule.subset_span ⟨t,rfl⟩
  have hsub : LinearMap.range f≤LinearMap.range Q.mulVecLin := by
    rintro z ⟨u,rfl⟩
    exact hP u.property
  exact hf.trans (Submodule.finrank_mono hsub)

/-- A formal quadratic relation loses two dimensions in the unchanged
full column family. Every original supplied slot remains present. -/
theorem full_columns_rank_add_two_le_slots
    {r m : ℕ} (a b : Fin r → V3) (C : Matrix (Fin m) (Fin r) F2)
    (hAlt : altSpace≤productSpan a b)
    (hrel : quadraticColumns a b*Cᵀ=0) : C.rank+2≤r := by
  have hq:=quadratic_columns_rank_ge_two a b hAlt
  have h:=Matrix.rank_add_rank_le_card_of_mul_eq_zero hrel
  rw [Matrix.rank_transpose] at h
  simp only [Fintype.card_fin] at h
  omega

theorem eight_full_columns_rank_le_six
    {m : ℕ} (a b : Fin 8 → V3) (C : Matrix (Fin m) (Fin 8) F2)
    (hAlt : altSpace≤productSpan a b)
    (hrel : quadraticColumns a b*Cᵀ=0) : C.rank≤6 := by
  have h:=full_columns_rank_add_two_le_slots a b C hAlt hrel
  omega

end Sl3Rank.AltThree.Sem12TightFour
#print axioms Sl3Rank.AltThree.Sem12TightFour.quadratic_columns_rank_ge_two
#print axioms Sl3Rank.AltThree.Sem12TightFour.full_columns_rank_add_two_le_slots
#print axioms Sl3Rank.AltThree.Sem12TightFour.eight_full_columns_rank_le_six

import sl3_F_2.semisimple_near5_thirteen_mu1_P3H4_radical_pair_pencil_obstruction18.MinimalPairs

namespace Sl3Rank.Decomp
open Matrix Finset
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- A group sharing the same entire middle factor in a minimal ordinary
binary expression has independent full first factors. -/
theorem minimal_common_middle_first_independent
    {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}
    (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    (H : Finset (Fin r)) (b : ι₂ → F2) (hH : ∀ t∈H,D.b t=b) :
    LinearIndependent F2 (fun t : H=>D.a t) := by
  classical
  let L : (ι₁ → F2) →ₗ[F2] Matrix ι₁ ι₂ F2 :=
    { toFun := fun a=>vecMulVec a b
      map_add' := by intro a c;ext i j;simp [vecMulVec,add_mul]
      map_smul' := by intro k a;ext i j;simp [vecMulVec,mul_assoc] }
  apply LinearIndependent.of_comp L
  have hi := (D.pairColumns_linearIndependent_of_le_rank hmin).comp
    (fun t : H=>(t : Fin r)) Subtype.val_injective
  convert hi using 1
  funext t
  change vecMulVec (D.a t) b=vecMulVec (D.a t) (D.b t)
  rw [hH t t.property]

/-- The same original group also has independent full third factors. -/
theorem minimal_common_middle_third_independent
    {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}
    (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    (H : Finset (Fin r)) (b : ι₂ → F2) (hH : ∀ t∈H,D.b t=b) :
    LinearIndependent F2 (fun t : H=>D.c t) := by
  let E:=D.swap12.swap23.swap12
  have hE : r≤E.eval.rank := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,
      Tensor3.rank_swap12,Tensor3.rank_swap23]
    exact hmin
  exact E.minimal_common_middle_first_independent hE H b hH

/-- Any full linear domain containing a common-middle original group must
have dimension at least that group's full original cardinality. -/
theorem minimal_common_middle_domain_capacity
    {ι₁ ι₂ ι₃ : Type*} [Fintype ι₁] [Fintype ι₂] [Fintype ι₃] {r : ℕ}
    (D : Decomp ι₁ ι₂ ι₃ r) (hmin : r≤D.eval.rank)
    (H : Finset (Fin r)) (b : ι₂ → F2) (hH : ∀ t∈H,D.b t=b)
    (A : Submodule F2 (ι₁ → F2)) (C : Submodule F2 (ι₃ → F2))
    (hA : ∀ t∈H,D.a t∈A) (hC : ∀ t∈H,D.c t∈C) :
    H.card≤Module.finrank F2 A ∧ H.card≤Module.finrank F2 C := by
  classical
  have ha : LinearIndependent F2 (fun t : H=>(⟨D.a t,hA t t.property⟩ : A)) :=
    LinearIndependent.of_comp A.subtype (D.minimal_common_middle_first_independent hmin H b hH)
  have hc : LinearIndependent F2 (fun t : H=>(⟨D.c t,hC t t.property⟩ : C)) :=
    LinearIndependent.of_comp C.subtype (D.minimal_common_middle_third_independent hmin H b hH)
  simpa only [Fintype.card_coe] using
    And.intro ha.fintype_card_le_finrank hc.fintype_card_le_finrank

end Sl3Rank.Decomp
#print axioms Sl3Rank.Decomp.minimal_common_middle_first_independent
#print axioms Sl3Rank.Decomp.minimal_common_middle_third_independent
#print axioms Sl3Rank.Decomp.minimal_common_middle_domain_capacity

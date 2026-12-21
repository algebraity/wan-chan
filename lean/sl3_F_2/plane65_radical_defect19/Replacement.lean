import Sl3Rank.Pencil

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 800000

theorem tensor_rank_add_le {i j k : Type*} [Fintype i] [Fintype j] [Fintype k]
    (A B : Tensor3 i j k) : (A+B).rank≤A.rank+B.rank := by
  classical
  obtain ⟨DA,hA⟩ := Tensor3.hasRankLE_rank A
  obtain ⟨DB,hB⟩ := Tensor3.hasRankLE_rank B
  apply Tensor3.rank_le_of_hasRankLE
  refine ⟨⟨Fin.append DA.a DB.a,Fin.append DA.b DB.b,Fin.append DA.c DB.c⟩,?_⟩
  funext x y z
  simp only [Decomp.eval,Fin.sum_univ_add,Fin.append_left,Fin.append_right]
  change DA.eval x y z+DB.eval x y z=(A+B) x y z
  rw [hA,hB]
  rfl

theorem tensor_common_left_rank_le {i j k : Type*} [Fintype i] [Fintype j] [Fintype k]
    [DecidableEq j] [DecidableEq k] (a : i → F2) (N : Matrix j k F2) :
    Tensor3.rank (fun x y z => a x*N y z : Tensor3 i j k)≤N.rank := by
  classical
  obtain ⟨b,c,hN⟩ := exists_rank_one_sum N
  apply Tensor3.rank_le_of_hasRankLE
  refine ⟨⟨fun _ => a,b,c⟩,?_⟩
  funext x y z
  simp only [Decomp.eval,hN,Matrix.sum_apply,Matrix.vecMulVec_apply,mul_sum]
  exact sum_congr rfl (fun _ _ => mul_assoc _ _ _)

/-- A group with a common first factor can be replaced by a matrix-rank
decomposition, while all other live terms are retained individually. -/
theorem replace_common_first_group {i j k : Type*} [Fintype i] [Fintype j] [Fintype k]
    [DecidableEq j] [DecidableEq k] {r : ℕ} (D : Decomp i j k r)
    (G H : Finset (Fin r)) (hGH : Disjoint G H) (u : i → F2)
    (hH : ∀ t∈H,D.a t=u) (hzero : ∀ t,t∉G∪H → D.a t=0) :
    D.eval.rank≤G.card+(∑ t∈H,vecMulVec (D.b t) (D.c t)).rank := by
  classical
  let A : Tensor3 i j k := fun x y z => ∑ t∈G,D.a t x*D.b t y*D.c t z
  let N : Matrix j k F2 := ∑ t∈H,vecMulVec (D.b t) (D.c t)
  let B : Tensor3 i j k := fun x y z => u x*N y z
  have hA : A.rank≤G.card := Tensor3.rank_le_of_hasRankLE (Tensor3.hasRankLE_of_sum G D.a D.b D.c)
  have hB : B.rank≤N.rank := tensor_common_left_rank_le u N
  have hsum : D.eval=A+B := by
    funext x y z
    change (∑ t,D.a t x*D.b t y*D.c t z)=(A+B) x y z
    have hsub : (∑ t∈G∪H,D.a t x*D.b t y*D.c t z)=∑ t,D.a t x*D.b t y*D.c t z := by
      apply Finset.sum_subset (subset_univ _)
      intro t _ ht
      rw [hzero t ht]
      simp
    rw [← hsub,Finset.sum_union hGH]
    change (∑ t∈G,D.a t x*D.b t y*D.c t z)+(∑ t∈H,D.a t x*D.b t y*D.c t z)=
      (∑ t∈G,D.a t x*D.b t y*D.c t z)+u x*N y z
    congr 1
    simp only [N,Matrix.sum_apply,Matrix.vecMulVec_apply,mul_sum]
    exact sum_congr rfl (fun t ht => by rw [hH t ht];exact mul_assoc _ _ _)
  rw [hsum]
  exact (tensor_rank_add_le A B).trans (Nat.add_le_add hA hB)

end Sl3Rank
#print axioms Sl3Rank.tensor_rank_add_le
#print axioms Sl3Rank.replace_common_first_group

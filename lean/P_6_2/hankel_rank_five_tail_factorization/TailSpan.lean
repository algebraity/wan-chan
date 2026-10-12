import P_6_2.hankel_rank_five_tail_factorization.Matrices

open scoped BigOperators
namespace TanukiP62.HankelTail
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

def embedding : Matrix (Fin 11) (Fin 8) F2 := fun k j =>
  if k.val=j.val+1 then 1 else if k=9 then 1 else 0

theorem output_reconstruction (y : VecOut) (h : ∀ a : Fin 3, evaluation a y = 0) :
    embedding.mulVec (fun j => y (coordinate j)) = y := by
  have h0 : y 0=0 := by simpa only [evaluation_constant] using h 0
  have h10 : y 10=0 := by simpa only [evaluation_leading] using h 1
  have hm : middle y=0 := by rw [middle_from_evaluations,h 2,h0,h10];ring
  have h9 : (∑ j : Fin 8, y (coordinate j)) = y 9 := by
    apply (add_eq_zero_iff_equal _ _).mp
    simpa [middle,coordinate,Fin.sum_univ_succ,add_assoc] using hm
  ext k
  fin_cases k <;> simp [embedding,coordinate,Matrix.mulVec,dotProduct,Fin.sum_univ_succ,h0,h10]
  simpa [coordinate,Fin.sum_univ_succ] using h9

theorem embedding_zero_evaluations (x : Fin 8 → F2) :
    ∀ a : Fin 3, evaluation a (embedding.mulVec x)=0 := by
  intro a
  fin_cases a
  · simp [evaluation_constant,embedding,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
  · simp [evaluation_leading,embedding,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
  · change evaluation 2 (embedding.mulVec x)=0
    rw [evaluation_one]
    simp only [middle,embedding,Matrix.mulVec,dotProduct,Fin.sum_univ_succ]
    norm_num
    convert AlternatingMiddleOutput.double_zero (x 0+x 1+x 2+x 3+x 4+x 5+x 6+x 7) using 1 <;> ring

def evaluationMap : VecOut →ₗ[F2] (Fin 3 → F2) where
  toFun y := fun a => evaluation a y
  map_add' y z := by funext a;exact evaluation_add a y z
  map_smul' t y := by
    funext a
    change evaluation a (fun k => t*y k) = t*evaluation a y
    exact evaluation_scale a t y

def K : Submodule F2 VecOut := LinearMap.ker evaluationMap

theorem embedding_range : LinearMap.range embedding.mulVecLin = K := by
  apply le_antisymm
  · rintro y ⟨x,rfl⟩
    change evaluationMap (embedding.mulVec x)=0
    funext a
    exact embedding_zero_evaluations x a
  · intro y hy
    change evaluationMap y=0 at hy
    exact ⟨fun j => y (coordinate j),output_reconstruction y (fun a => congrFun hy a)⟩

theorem embedding_minor : embedding.submatrix coordinate id = (1 : Matrix (Fin 8) (Fin 8) F2) := by
  ext i j
  simp only [Matrix.submatrix_apply,Matrix.one_apply]
  revert i j
  unfold embedding coordinate
  decide +kernel

theorem embedding_rank : embedding.rank=8 := by
  have hl := Matrix.rank_submatrix_le embedding coordinate id
  rw [embedding_minor,Matrix.rank_one,Fintype.card_fin] at hl
  have hu := Matrix.rank_le_width embedding
  omega

theorem K_finrank : Module.finrank F2 K=8 := by
  rw [← embedding_range]
  exact embedding_rank

def OutputShape (w : Fin 16 → VecOut) : Prop :=
  ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0

theorem tail_zero_evaluations (w : Fin 16 → VecOut) (hs : OutputShape w) (s : Fin 13) :
    ∀ a : Fin 3, evaluation a (w (InputContraction.tail s))=0 := by
  intro a
  rw [hs]
  apply ite_eq_right
  intro heq
  have := congrArg Fin.val heq
  change s.val+1+1+1 = a.val at this
  omega

theorem tail_embedding (w : Fin 16 → VecOut) (hs : OutputShape w) : C w=embedding*C8 w := by
  ext k s
  have h := congrFun (output_reconstruction (w (InputContraction.tail s))
    (tail_zero_evaluations w hs s)) k
  exact h.symm

theorem tail_rank_eight (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hi : SelectedInputs u v) (ho : OutputShape w) : (C w).rank=8 := by
  have hl := tail_rank_at_least_eight u v w he hi
  have hu := Matrix.rank_mul_le_left embedding (C8 w)
  rw [← tail_embedding w ho,embedding_rank] at hu
  omega

theorem tail_range_K (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hi : SelectedInputs u v) (ho : OutputShape w) :
    LinearMap.range (C w).mulVecLin = K := by
  have hl : LinearMap.range (C w).mulVecLin ≤ K := by
    rw [tail_embedding w ho,Matrix.mulVecLin_mul,← embedding_range]
    exact LinearMap.range_comp_le_range _ _
  apply Submodule.eq_of_le_of_finrank_eq hl
  change (C w).rank = Module.finrank F2 K
  rw [tail_rank_eight u v w he hi ho,K_finrank]

#print axioms output_reconstruction
#print axioms K_finrank
#print axioms tail_rank_eight
#print axioms tail_range_K
end
end TanukiP62.HankelTail

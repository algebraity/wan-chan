import P_6_2.output_profile_witness_tensor_obstruction.Support
import P_6_2.hankel_output_parity_check_factorization.Quotient

open scoped BigOperators
namespace TanukiP62.PrefixRefinedCode
open ThreeEvaluation OutputQuotientSupport DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 0

/-- Eight actual coordinates inserted at positions 1 through 8. -/
def insert : Coeff →ₗ[F2] VecOut where
  toFun := OutputParityLines.liftCoefficients
  map_add' := OutputParityLines.lift_add
  map_smul' := by
    intro a q
    funext k
    simp only [OutputParityLines.liftCoefficients,Pi.smul_apply,smul_eq_mul]
    split <;> simp

/-- The fixed quotient projection kills all three evaluation covectors. -/
def projection : VecOut →ₗ[F2] Coeff where
  toFun := fun p i => p (OutputProfile.coordinate i)+p 9
  map_add' := by intro p q;funext i;simp;ring
  map_smul' := by intro a p;funext i;simp;ring

def prefixEvaluation (w : Outputs) : Coeff →ₗ[F2] (Fin 3 → F2) where
  toFun := fun q a => outputEval (insert q) (w (slot a))
  map_add' := by
    intro p q
    funext a
    simp [outputEval,map_add,Finset.sum_add_distrib,add_mul]
  map_smul' := by
    intro a q
    funext j
    simp [outputEval,map_smul,Finset.mul_sum,mul_assoc]

def graph (w : Outputs) : Coeff →ₗ[F2] VecOut where
  toFun := fun q k => insert q k+∑ a : Fin 3,prefixEvaluation w q a*weights a k
  map_add' := by
    intro p q
    funext k
    simp only [map_add,Pi.add_apply,add_mul,Finset.sum_add_distrib]
    ring
  map_smul' := by
    intro a q
    funext k
    simp only [map_smul,Pi.smul_apply,smul_eq_mul,mul_assoc,← Finset.mul_sum,RingHom.id_apply]
    ring

/-- Literal coordinate identities, independent of every tensor assumption. -/
theorem projection_covectors : ∀ a : Fin 3, projection (weights a)=0 := by
  decide +kernel

theorem projection_insert (q : Coeff) : projection (insert q)=q := by
  funext i
  simp [projection,insert,OutputParityLines.liftCoefficients,OutputProfile.coordinate]

theorem projection_graph (w : Outputs) (q : Coeff) : projection (graph w q)=q := by
  have he : graph w q=insert q+∑ a : Fin 3,prefixEvaluation w q a • weights a := by
    funext k
    simp [graph,Finset.sum_apply,smul_eq_mul]
  rw [he,map_add,map_sum]
  simp only [map_smul,projection_covectors,smul_zero,Finset.sum_const_zero,add_zero]
  exact projection_insert q

theorem graph_injective (w : Outputs) : Function.Injective (graph w) := by
  intro p q he
  have h := congrArg projection he
  simpa only [projection_graph] using h

theorem graph_of_label (w : Outputs) (a : Fin 255) :
    graph w (decodeWord (positiveWord a))=adjusted a (correction a w) := by
  funext k
  simp only [graph,insert,OutputParityLines.representative_lift,adjusted,prefixEvaluation,
    correction,outputEvaluation]
  rfl

/-- The contraction inequality retains the actual prefix graph and all
thirteen original coordinates. -/
def naturalWeight (y : Fin 13 → F2) : Nat := (Finset.univ.filter (fun s => y s≠0)).card

def actualMatrix (w : Outputs) : Matrix (Fin 13) (Fin 8) F2 :=
  fun s i => w (InputContraction.tail s) (OutputProfile.coordinate i)

theorem label_evaluation (w : Outputs) (a : Fin 255) :
    (actualMatrix w).mulVecLin (decodeWord (positiveWord a))=
      fun s => outputEvaluation a (w (InputContraction.tail s)) := by
  funext s
  unfold outputEvaluation
  rw [OutputParityLines.representative_lift]
  change (∑ j : Fin 8,w (InputContraction.tail s) (OutputProfile.coordinate j)*decodeWord (positiveWord a) j)=_
  simp [outputEval,OutputParityLines.liftCoefficients,OutputProfile.coordinate,Fin.sum_univ_succ]
  ring

theorem actual_rank_upper (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16,evaluation a (w s)=if s=slot a then 1 else 0)
    (q : Coeff) :
    (AlternatingMiddleOutput.contraction (graph w q)).rank≤naturalWeight ((actualMatrix w).mulVecLin q) := by
  by_cases hq : q=0
  · subst q
    have hz : AlternatingMiddleOutput.contraction (0 : VecOut)=0 := rfl
    rw [map_zero,hz,Matrix.rank_zero]
    exact Nat.zero_le _
  · obtain ⟨a,ha⟩ := nonzero_word_scope q hq
    rw [← ha,graph_of_label,label_evaluation]
    exact ProfileTensorObstruction.tail_rank_upper a u v w he hs

theorem graph_prefix (w : Outputs)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16,evaluation a (w s)=if s=slot a then 1 else 0)
    (q : Coeff) (j : Fin 3) : outputEval (graph w q) (w (slot j))=0 := by
  by_cases hq : q=0
  · subst q;simp [outputEval]
  · obtain ⟨a,ha⟩ := nonzero_word_scope q hq
    rw [← ha,graph_of_label]
    exact adjusted_prefix a w hs j

theorem graph_tail (w : Outputs)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16,evaluation a (w s)=if s=slot a then 1 else 0)
    (q : Coeff) (s : Fin 13) :
    outputEval (graph w q) (w (InputContraction.tail s))=(actualMatrix w).mulVecLin q s := by
  by_cases hq : q=0
  · subst q;simp [outputEval]
  · obtain ⟨a,ha⟩ := nonzero_word_scope q hq
    rw [← ha,graph_of_label,label_evaluation]
    exact adjusted_tail a w hs s

#print axioms projection_covectors
#print axioms projection_graph
#print axioms graph_injective
#print axioms actual_rank_upper
#print axioms graph_prefix
#print axioms graph_tail
end
end TanukiP62.PrefixRefinedCode

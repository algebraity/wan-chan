import P_6_2.output_profile_witness_tensor_obstruction.Finite

open scoped BigOperators
namespace TanukiP62.ProfileTensorObstruction
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

/-- The actual prefix-killing contraction rank is bounded above by the
actual active tail count, before minimizing over prefix evaluations. -/
theorem tail_rank_upper (i : Fin 255) (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0) :
    (AlternatingMiddleOutput.contraction (adjusted i (correction i w))).rank ≤ (activeTail i w).card := by
  have hf := tail_factorization i u v w he hs
  have hh := Matrix.rank_mul_le_left (tailFactor i u w).transpose (AlternatingMiddleOutput.tailSecond v)
  rw [← hf,Matrix.rank_transpose] at hh
  have hr : Function.support (tailFactor i u w).row ⊆ activeTail i w := by
    intro s hs'
    by_contra hn'
    apply hs'
    have hz : outputEvaluation i (w (InputContraction.tail s))=0 := by simpa [activeTail] using hn'
    funext j
    simp [Matrix.row,tailFactor,hz]
  exact hh.trans (Matrix.rank_le_card_of_support_subset _ _ hr)

theorem conditional_tail_support (i : Fin 3) (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0)
    (hz : correction (label i) w 0=0) : minorSize i ≤ (activeTail (label i) w).card := by
  have hc : correction (label i) w=![0,correction (label i) w 1,correction (label i) w 2] := by
    funext a
    fin_cases a
    · exact hz
    · rfl
    · rfl
  have hl := contraction_rank_lower i (correction (label i) w 1) (correction (label i) w 2)
  rw [← hc] at hl
  exact hl.trans (tail_rank_upper (label i) u v w he hs)

theorem projected_evaluation (w : OutputBits) (s : Fin 13) (a : Fin 255) :
    outputEvaluation a (fun k => value (w (InputContraction.tail s) k))=
      (OutputProfileCode.matrix (OutputProfile.project w)).mulVecLin
        (DistinctOutputProfile.decodeWord (DistinctOutputProfile.positiveWord a)) s := by
  unfold outputEvaluation
  change _ = ∑ j : Fin 8, value (w (InputContraction.tail s) (OutputProfile.coordinate j))*
    DistinctOutputProfile.decodeWord (DistinctOutputProfile.positiveWord a) j
  rw [OutputParityLines.representative_lift]
  simp [outputEval,OutputParityLines.liftCoefficients,OutputProfileCode.matrix,OutputProfileCode.rows,
    OutputProfile.project,OutputProfile.coordinate,Fin.sum_univ_succ]
  ring

theorem witness_active_weights (w : OutputBits) (hx : OutputProfile.project w=OutputProfileWitness.witnessRows)
    (i : Fin 3) : (activeTail (label i) (fun s k => value (w s k))).card=expectedWeight i := by
  rw [← witness_weights i]
  unfold activeTail OutputProfileWitness.weight
  apply congrArg Finset.card
  ext s
  simp only [Finset.mem_filter,Finset.mem_univ,true_and]
  rw [projected_evaluation,hx]
  exact field_nonzero_iff _

theorem prefix_evaluations_line (w : Fin 16 → VecOut) :
    correction (label 2) w 0=correction (label 0) w 0+correction (label 1) w 0 := by
  simp only [correction,outputEvaluation,representative_line,outputEval,Pi.add_apply,add_mul,
    Finset.sum_add_distrib]

#print axioms tail_rank_upper
#print axioms conditional_tail_support
#print axioms projected_evaluation
#print axioms witness_active_weights
#print axioms prefix_evaluations_line
end
end TanukiP62.ProfileTensorObstruction

import P_6_2.output_profile_parity_lines.Lines
import P_6_2.output_profile_distinct_rows.ProfileBounds

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
open BooleanField DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 400000

abbrev Coeff := Fin 8 → F2

def rows (x : OutputProfile.Rows) : Fin 13 → Coeff := fun s j => value (x s j)
def matrix (x : OutputProfile.Rows) : Matrix (Fin 13) (Fin 8) F2 := rows x

theorem actual_evaluation (x : OutputProfile.Rows) (s : Fin 13) (a : Fin 255) :
    OutputQuotientSupport.outputEvaluation a
      (AlternatingMiddleOutput.actualOutputs (OutputProfile.lift x) (InputContraction.tail s))=
      (matrix x).mulVecLin (decodeWord (positiveWord a)) s := by
  unfold OutputQuotientSupport.outputEvaluation
  change _ = ∑ j : Fin 8, (matrix x) s j * decodeWord (positiveWord a) j
  rw [OutputParityLines.representative_lift]
  simp [outputEval,OutputParityLines.liftCoefficients,
    AlternatingMiddleOutput.actualOutputs,OutputProfile.lift,InputContraction.tail,
    Matrix.mulVecLin_apply,Matrix.mulVec,dotProduct,matrix,rows,Fin.sum_univ_succ]
  ring

theorem atom_value (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (s : Fin 13) (a : Fin 255) :
    value (OutputProfile.atom x st s a)=(matrix x).mulVecLin (decodeWord (positiveWord a)) s := by
  rw [← OutputProfile.atom_lift]
  rw [OutputQuotientSupport.dag_sound _ _ hp.evaluation_gates,actual_evaluation]

/-- Every nonzero label has a nonzero actual thirteen-coordinate image. -/
theorem image_nonzero (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (c : Coeff) (hc : c≠0) : (matrix x).mulVecLin c≠0 := by
  obtain ⟨a,ha⟩ := nonzero_word_scope c hc
  intro hz
  have hs : ∀ s : Fin 13, OutputProfile.atom x st s a=false := by
    intro s
    apply value_injective
    have hv := atom_value x st hp s a
    rw [ha,hz] at hv
    exact hv
  have hactive : OutputProfileSorting.active x st a=∅ := by
    ext s
    simp [OutputProfileSorting.active,hs]
  have hb := profile_support_bound x st hp a
  rw [hactive,Finset.card_empty] at hb
  have hl := (OutputQuotientSupport.actual_record_scope a).2.2.2.1
  omega

/-- The exact profile map has rank eight, regardless of duplicate or zero rows. -/
theorem profile_injective (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : Function.Injective (matrix x).mulVecLin := by
  apply (LinearMap.ker_eq_bot).mp
  apply LinearMap.ker_eq_bot'.mpr
  intro c hc
  by_contra hn
  exact image_nonzero x st hp c hn hc

theorem profile_rank (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) : (matrix x).rank=8 := by
  rw [Matrix.rank,LinearMap.finrank_range_of_inj (profile_injective x st hp)]
  simp only [Module.finrank_fintype_fun_eq_card,Fintype.card_fin]

#print axioms actual_evaluation
#print axioms atom_value
#print axioms image_nonzero
#print axioms profile_injective
#print axioms profile_rank
end
end TanukiP62.OutputProfileCode

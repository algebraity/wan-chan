import P_6_2.output_profile_code_bridge.Compression

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
open BooleanField DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 0

def codeWeight (x : OutputProfile.Rows) (y : RowType x → F2) : Nat :=
  ∑ r : RowType x, multiplicity x r.val * (if y r=1 then 1 else 0)

theorem code_weight_evaluation (x : OutputProfile.Rows) (c : Coeff) :
    codeWeight x ((compressed x).mulVecLin c)=weighted x c := rfl

theorem actual_weight (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (a : Fin 255) :
    fullWeight x (decodeWord (positiveWord a))=(OutputProfileSorting.active x st a).card := by
  apply congrArg Finset.card
  ext s
  simp only [fullWeight,OutputProfileSorting.active,Finset.mem_filter,Finset.mem_univ,true_and]
  rw [← full_evaluation,← atom_value x st hp]
  cases OutputProfile.atom x st s a <;> simp [value]

theorem weighted_lower (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (a : Fin 255) :
    savedLower a ≤ weighted x (decodeWord (positiveWord a)) := by
  rw [compression_weight,actual_weight x st hp]
  exact saved_profile_support_bound x st hp a

theorem weighted_minimum (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (c : Coeff) (hc : c≠0) : 2 ≤ weighted x c := by
  obtain ⟨a,ha⟩ := nonzero_word_scope c hc
  rw [← ha]
  exact (lower_classes a).1.trans (weighted_lower x st hp a)

theorem singleton_weight (x : OutputProfile.Rows) (r : RowType x) :
    codeWeight x (Pi.single r 1)=multiplicity x r.val := by
  classical
  unfold codeWeight
  rw [Finset.sum_eq_single r]
  · simp
  · intro s _ hs
    simp [Pi.single_eq_of_ne hs]
  · simp

#print axioms actual_weight
#print axioms weighted_lower
#print axioms weighted_minimum
#print axioms singleton_weight
end
end TanukiP62.OutputProfileCode

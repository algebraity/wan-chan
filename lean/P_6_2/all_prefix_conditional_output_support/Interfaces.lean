import P_6_2.all_prefix_conditional_output_support.Data
import P_6_2.output_profile_witness_tensor_obstruction.Support

namespace TanukiP62.AllPrefixConditionalOutput
open ThreeEvaluation OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def record (i : Fin 342) := PrefixConditionalOutput.bound i
def label (i : Fin 342) : Fin 255 :=
  ⟨((record i).coordinateWord-1)%255,Nat.mod_lt _ (by decide)⟩
def prefixSlot (i : Fin 342) : Fin 3 := ⟨(record i).prefixSlot%3,Nat.mod_lt _ (by decide)⟩
def required (i : Fin 342) : F2 := ((record i).prefixEvaluation : F2)
def member (i : Fin 342) (a : Fin 4) := (record i).members[a.val]!

/-- The new certificate packs prefix slot j in bit j, rather than using
the reversed three-bit convention of the older unconditional certificate. -/
def prefixCoefficients (t : Nat) : Fin 3 → F2 := fun j => (bitNat t j.val : F2)
def coefficients (i : Fin 342) (a : Fin 4) : Fin 3 → F2 := prefixCoefficients (member i a).prefixEvaluationWord
def rows (i : Fin 342) (a : Fin 4) : Fin (record i).lower → Fin 6 := fun j =>
  ⟨(member i a).inputRows[j.val]!%6,Nat.mod_lt _ (by decide)⟩
def columns (i : Fin 342) (a : Fin 4) : Fin (record i).lower → Fin 6 := fun j =>
  ⟨(member i a).inputColumns[j.val]!%6,Nat.mod_lt _ (by decide)⟩
def actualMinorNat (i : Fin 342) (a : Fin 4) : Matrix (Fin (record i).lower) (Fin (record i).lower) Nat :=
  fun j k => bitNat (member i a).actualOutputWord ((rows i a j).val+(columns i a k).val)
def inverseNat (i : Fin 342) (a : Fin 4) : Matrix (Fin (record i).lower) (Fin (record i).lower) Nat :=
  fun j k => bitNat (member i a).inverseRows[j.val]! k.val

def NatValid (i : Fin 342) : Prop := ∀ a : Fin 4, NatProductIdentity (actualMinorNat i a) (inverseNat i a)
instance (i : Fin 342) : Decidable (NatValid i) := by unfold NatValid;infer_instance
def MaskValid (i : Fin 342) : Prop := ∀ a : Fin 4, ∀ k : Fin 11,
  adjusted (label i) (coefficients i a) k=(bitNat (member i a).actualOutputWord k.val : F2)
instance (i : Fin 342) : Decidable (MaskValid i) := by unfold MaskValid;infer_instance
def CoverValid (i : Fin 342) : Prop := ∀ c : Fin 3 → F2,
  c (prefixSlot i)=required i → ∃ a : Fin 4, coefficients i a=c
instance (i : Fin 342) : Decidable (CoverValid i) := by unfold CoverValid;infer_instance
def ScopeValid (i : Fin 342) : Prop :=
  (record i).prefixSlot<3 ∧ (record i).prefixEvaluation≤1 ∧
  0<(record i).coordinateWord ∧ (record i).coordinateWord≤255 ∧
  2≤(record i).lower ∧ (record i).lower≤6 ∧ (record i).members.size=4 ∧
  (record i).sourceLower=(OutputQuotientSupport.bound (label i)).lower ∧
  (record i).sourceLower<(record i).lower
instance (i : Fin 342) : Decidable (ScopeValid i) := by unfold ScopeValid;infer_instance

theorem minor_identity (i : Fin 342) (hn : NatValid i) (hm : MaskValid i) (a : Fin 4) :
    (AlternatingMiddleOutput.contraction (adjusted (label i) (coefficients i a))).submatrix
      (rows i a) (columns i a) * castMatrix (inverseNat i a)=1 := by
  have hi := nat_product_identity_sound _ _ (hn a)
  have he : castMatrix (actualMinorNat i a)=
      (AlternatingMiddleOutput.contraction (adjusted (label i) (coefficients i a))).submatrix
        (rows i a) (columns i a) := by
    ext j k
    exact (hm a ⟨(rows i a j).val+(columns i a k).val,by omega⟩).symm
  rw [he] at hi
  exact hi

theorem rank_lower (i : Fin 342) (hn : NatValid i) (hm : MaskValid i) (hc : CoverValid i)
    (c : Fin 3 → F2) (hv : c (prefixSlot i)=required i) :
    (record i).lower ≤ (AlternatingMiddleOutput.contraction (adjusted (label i) c)).rank := by
  obtain ⟨a,ha⟩ := hc c hv
  have hi := minor_identity i hn hm a
  rw [ha] at hi
  have hr := Matrix.rank_mul_le_left
    ((AlternatingMiddleOutput.contraction (adjusted (label i) c)).submatrix (rows i a) (columns i a))
    (castMatrix (inverseNat i a))
  rw [hi,Matrix.rank_one,Fintype.card_fin] at hr
  exact hr.trans (Matrix.rank_submatrix_le _ _ _)

theorem conditional_tail_support (i : Fin 342) (hn : NatValid i) (hm : MaskValid i) (hc : CoverValid i)
    (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0)
    (hv : correction (label i) w (prefixSlot i)=required i) :
    (record i).lower ≤ (activeTail (label i) w).card :=
  (rank_lower i hn hm hc _ hv).trans (ProfileTensorObstruction.tail_rank_upper (label i) u v w he hs)

#print axioms minor_identity
#print axioms rank_lower
#print axioms conditional_tail_support
end
end TanukiP62.AllPrefixConditionalOutput

import P_6_2.complete_prefix_conditional_output_support.Data
import P_6_2.all_prefix_conditional_output_support.DAG

namespace TanukiP62.CompletePrefixConditional
open ThreeEvaluation OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def record (i : Fin 2040) := minor i
def label (i : Fin 2040) : Fin 255 := ⟨((record i).coordinateWord-1)%255,Nat.mod_lt _ (by decide)⟩
def coefficients (i : Fin 2040) : Fin 3 → F2 :=
  AllPrefixConditionalOutput.prefixCoefficients (record i).prefixEvaluationWord

def rows (i : Fin 2040) : Fin (record i).lower → Fin 6 := fun j =>
  ⟨(record i).inputRows[j.val]!%6,Nat.mod_lt _ (by decide)⟩
def columns (i : Fin 2040) : Fin (record i).lower → Fin 6 := fun j =>
  ⟨(record i).inputColumns[j.val]!%6,Nat.mod_lt _ (by decide)⟩
def actualMinorNat (i : Fin 2040) : Matrix (Fin (record i).lower) (Fin (record i).lower) Nat :=
  fun j k => bitNat (record i).actualOutputWord ((rows i j).val+(columns i k).val)
def inverseNat (i : Fin 2040) : Matrix (Fin (record i).lower) (Fin (record i).lower) Nat :=
  fun j k => bitNat (record i).inverseRows[j.val]! k.val

def NatValid (i : Fin 2040) : Prop := NatProductIdentity (actualMinorNat i) (inverseNat i)
instance (i : Fin 2040) : Decidable (NatValid i) := by unfold NatValid;infer_instance
def MaskValid (i : Fin 2040) : Prop := ∀ k : Fin 11,
  adjusted (label i) (coefficients i) k=(bitNat (record i).actualOutputWord k.val : F2)
instance (i : Fin 2040) : Decidable (MaskValid i) := by unfold MaskValid;infer_instance
def ScopeValid (i : Fin 2040) : Prop :=
  (record i).coordinateWord=i.val/8+1 ∧ (record i).prefixEvaluationWord=i.val%8 ∧
  0<(record i).coordinateWord ∧ (record i).coordinateWord≤255 ∧
  2≤(record i).lower ∧ (record i).lower≤6
instance (i : Fin 2040) : Decidable (ScopeValid i) := by unfold ScopeValid;infer_instance

theorem minor_identity (i : Fin 2040) (hn : NatValid i) (hm : MaskValid i) :
    (AlternatingMiddleOutput.contraction (adjusted (label i) (coefficients i))).submatrix
      (rows i) (columns i) * castMatrix (inverseNat i)=1 := by
  have hi := nat_product_identity_sound _ _ hn
  have he : castMatrix (actualMinorNat i)=
      (AlternatingMiddleOutput.contraction (adjusted (label i) (coefficients i))).submatrix
        (rows i) (columns i) := by
    ext j k
    exact (hm ⟨(rows i j).val+(columns i k).val,by omega⟩).symm
  rw [he] at hi
  exact hi

theorem rank_lower (i : Fin 2040) (hn : NatValid i) (hm : MaskValid i)
    (c : Fin 3 → F2) (hc : c=coefficients i) :
    (record i).lower≤(AlternatingMiddleOutput.contraction (adjusted (label i) c)).rank := by
  subst c
  have hr := Matrix.rank_mul_le_left
    ((AlternatingMiddleOutput.contraction (adjusted (label i) (coefficients i))).submatrix (rows i) (columns i))
    (castMatrix (inverseNat i))
  rw [minor_identity i hn hm,Matrix.rank_one,Fintype.card_fin] at hr
  exact hr.trans (Matrix.rank_submatrix_le _ _ _)

theorem conditional_tail_support (i : Fin 2040) (hn : NatValid i) (hm : MaskValid i)
    (u v : ThreeEvaluation.Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16,evaluation a (w s)=if s=slot a then 1 else 0)
    (hc : correction (label i) w=coefficients i) :
    (record i).lower≤(activeTail (label i) w).card :=
  (rank_lower i hn hm _ hc).trans (ProfileTensorObstruction.tail_rank_upper (label i) u v w he hs)

#print axioms minor_identity
#print axioms rank_lower
#print axioms conditional_tail_support
end
end TanukiP62.CompletePrefixConditional

import P_6_2.output_quotient_tail_support.Data
import P_6_2.output_quotient_tail_support.NatMatrix
import P_6_2.six_rank_output_tail_support.Complete

open scoped BigOperators
namespace TanukiP62.OutputQuotientSupport
open ThreeEvaluation AlternatingMiddleOutput
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def bitNat (mask coordinate : Nat) : Nat := (mask / 2 ^ coordinate) % 2

def representative (i : Fin 255) : VecOut := fun k => (bitNat (2*(i.val+1)) k.val : F2)
def adjusted (i : Fin 255) (c : Fin 3 → F2) : VecOut := fun k =>
  representative i k + ∑ a : Fin 3,c a * weights a k

def coefficients (a : Fin 8) : Fin 3 → F2 := fun j => (bitNat a.val (2-j.val) : F2)
def minorRecord (i : Fin 255) (a : Fin 8) : RawOutputMinor := (bound i).members[a.val]!
def rows (i : Fin 255) (a : Fin 8) : Fin (bound i).lower → Fin 6 := fun j =>
  ⟨(minorRecord i a).inputRows[j.val]! % 6,Nat.mod_lt _ (by decide)⟩
def columns (i : Fin 255) (a : Fin 8) : Fin (bound i).lower → Fin 6 := fun j =>
  ⟨(minorRecord i a).inputColumns[j.val]! % 6,Nat.mod_lt _ (by decide)⟩
def actualMinorNat (i : Fin 255) (a : Fin 8) :
    Matrix (Fin (bound i).lower) (Fin (bound i).lower) Nat := fun j k =>
  bitNat (minorRecord i a).actualOutputWord ((rows i a j).val+(columns i a k).val)
def inverseNat (i : Fin 255) (a : Fin 8) :
    Matrix (Fin (bound i).lower) (Fin (bound i).lower) Nat := fun j k =>
  bitNat (minorRecord i a).inverseRows[j.val]! k.val

def NatValid (i : Fin 255) : Prop :=
  ∀ a : Fin 8,NatProductIdentity (actualMinorNat i a) (inverseNat i a)
instance (i : Fin 255) : Decidable (NatValid i) := by
  unfold NatValid
  infer_instance

def MaskValid (i : Fin 255) : Prop := ∀ a : Fin 8,∀ k : Fin 11,
  adjusted i (coefficients a) k = (bitNat (minorRecord i a).actualOutputWord k.val : F2)
instance (i : Fin 255) : Decidable (MaskValid i) := by unfold MaskValid; infer_instance

theorem coefficient_index_exact : ∀ c : Fin 3 → F2, coefficients (coefficientIndex c) = c := by
  unfold coefficients coefficientIndex bitNat
  decide +kernel

theorem minor_identity (i : Fin 255) (hn : NatValid i) (hm : MaskValid i) (a : Fin 8) :
    (contraction (adjusted i (coefficients a))).submatrix (rows i a) (columns i a) *
      castMatrix (inverseNat i a) = 1 := by
  have hh := nat_product_identity_sound _ _ (hn a)
  have hactual : castMatrix (actualMinorNat i a) =
      (contraction (adjusted i (coefficients a))).submatrix (rows i a) (columns i a) := by
    ext j k
    exact (hm a ⟨(rows i a j).val + (columns i a k).val,by omega⟩).symm
  rw [hactual] at hh
  exact hh

theorem rank_lower (i : Fin 255) (hn : NatValid i) (hm : MaskValid i) (c : Fin 3 → F2) :
    (bound i).lower ≤ (contraction (adjusted i c)).rank := by
  let a := coefficientIndex c
  have hi := minor_identity i hn hm a
  rw [coefficient_index_exact] at hi
  have hr := Matrix.rank_mul_le_left
    ((contraction (adjusted i c)).submatrix (rows i a) (columns i a)) (castMatrix (inverseNat i a))
  rw [hi,Matrix.rank_one,Fintype.card_fin] at hr
  exact hr.trans (Matrix.rank_submatrix_le _ _ _)

#print axioms coefficient_index_exact
#print axioms minor_identity
#print axioms rank_lower
end
end TanukiP62.OutputQuotientSupport

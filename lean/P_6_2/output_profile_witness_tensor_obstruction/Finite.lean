import P_6_2.output_profile_witness.Witness

namespace TanukiP62.ProfileTensorObstruction
open ThreeEvaluation OutputQuotientSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def label : Fin 3 → Fin 255 := ![47,87,103]
def expectedWeight (i : Fin 3) : Nat := if i=0 then 4 else 3
def minorSize (i : Fin 3) : Nat := if i=0 then 5 else 4
def minorRows (i : Fin 3) : Fin (minorSize i) → Fin 6 := fun j =>
  ⟨(if i=0 then j.val else if i=1 then (#[0,1,2,5] : Array Nat)[j.val]!
    else (#[0,1,2,4] : Array Nat)[j.val]!)%6,Nat.mod_lt _ (by decide)⟩
def minorColumns (i : Fin 3) (c : F2) : Fin (minorSize i) → Fin 6 := fun j =>
  ⟨(if i=0 then if c=1 then j.val else j.val+1
    else (#[0,2,3,4] : Array Nat)[j.val]!)%6,Nat.mod_lt _ (by decide)⟩
def inverseRows : Array (Array Nat) :=
  #[#[31,15,7,3,1],#[21,30,15,6,3],#[15,7,3,1],#[15,13,3,11],#[15,5,2,1],#[15,5,11,8]]
def inverse (i : Fin 3) (c : F2) : Matrix (Fin (minorSize i)) (Fin (minorSize i)) F2 :=
  fun j k => (bitNat ((inverseRows[2*i.val+(if c=1 then 1 else 0)]!)[j.val]!) k.val : F2)

/-- The six literal inverse minors cover all twelve actual b,c cases.
All products are in the actual binary field on actual input coordinates. -/
theorem all_inverse_identities : ∀ i : Fin 3, ∀ b c : F2,
    (AlternatingMiddleOutput.contraction (adjusted (label i) ![0,b,c])).submatrix
      (minorRows i) (minorColumns i c) * inverse i c = 1 := by
  unfold AlternatingMiddleOutput.contraction adjusted representative label minorRows minorColumns
    minorSize inverse inverseRows bitNat weights
  decide +kernel

theorem contraction_rank_lower (i : Fin 3) (b c : F2) :
    minorSize i ≤ (AlternatingMiddleOutput.contraction (adjusted (label i) ![0,b,c])).rank := by
  have hr := Matrix.rank_mul_le_left
    ((AlternatingMiddleOutput.contraction (adjusted (label i) ![0,b,c])).submatrix
      (minorRows i) (minorColumns i c)) (inverse i c)
  rw [all_inverse_identities,Matrix.rank_one,Fintype.card_fin] at hr
  exact hr.trans (Matrix.rank_submatrix_le _ _ _)

theorem witness_weights : ∀ i : Fin 3, OutputProfileWitness.weight (label i)=expectedWeight i := by
  unfold OutputProfileWitness.weight OutputProfileWitness.witnessRows OutputProfileWitness.rowWords
    OutputProfileCode.matrix OutputProfileCode.rows DistinctOutputProfile.decodeWord
    DistinctOutputProfile.positiveWord BooleanField.value label expectedWeight
  decide +kernel

theorem minor_size_gap (i : Fin 3) : expectedWeight i<minorSize i := by
  unfold expectedWeight minorSize
  split_ifs <;> omega

theorem representative_line : representative (label 2)=representative (label 0)+representative (label 1) := by
  unfold representative label bitNat
  decide +kernel

theorem field_nonzero_iff : ∀ z : F2, z≠0 ↔ z=1 := by decide +kernel

#print axioms all_inverse_identities
#print axioms contraction_rank_lower
#print axioms witness_weights
#print axioms representative_line
#print axioms field_nonzero_iff
end
end TanukiP62.ProfileTensorObstruction

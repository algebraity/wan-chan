import P_6_2.output_graph_six_symmetry_normalization.Words
import P_6_2.prefix_refined_output_code_bridge.Complete
import P_6_2.complete_prefix_conditional_output_support.Scope

open scoped BigOperators
namespace TanukiP62.OutputGraphSymmetry
open BooleanField ThreeEvaluation DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Actual polynomial-output coordinates of a packed vector. -/
def unpack : Packed →ₗ[F2] VecOut where
  toFun := fun x k =>
    if k=0 then x 0+x 2
    else if k=10 then x 1+x 2
    else if k=9 then x 2
    else x ⟨(k.val+2)%11,Nat.mod_lt _ (by decide)⟩+x 2
  map_add' := by
    intro x y
    funext k
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' := by
    intro a x
    funext k
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
    split_ifs <;> ring

/-- The three evaluation coordinates and the eight actual quotient coordinates. -/
def pack : VecOut →ₗ[F2] Packed where
  toFun := fun p i =>
    if i=0 then p 0+p 9
    else if i=1 then p 10+p 9
    else if i=2 then p 9
    else p ⟨i.val-2,by have := i.isLt;omega⟩+p 9
  map_add' := by
    intro p q
    funext i
    simp only [Pi.add_apply]
    split_ifs <;> ring
  map_smul' := by
    intro a p
    funext i
    simp only [Pi.smul_apply,smul_eq_mul,RingHom.id_apply]
    split_ifs <;> ring

private theorem twice_zero (a : F2) : a+a=0 := by
  revert a
  decide +kernel

theorem pack_unpack (x : Packed) : pack (unpack x)=x := by
  funext i
  fin_cases i <;> simp [pack,unpack,add_assoc,twice_zero]

theorem unpack_pack (p : VecOut) : unpack (pack p)=p := by
  funext i
  fin_cases i <;> simp [pack,unpack,add_assoc,twice_zero]

def packedEquiv : Packed ≃ₗ[F2] VecOut :=
  {unpack with invFun := pack,left_inv := pack_unpack,right_inv := unpack_pack}

def quotient : Packed →ₗ[F2] Coeff where
  toFun := fun x i => x ⟨i.val+3,by omega⟩
  map_add' := by intros;rfl
  map_smul' := by intros;rfl

theorem quotient_unpack (x : Packed) : projection (unpack x)=quotient x := by
  funext i
  fin_cases i <;> simp [projection,unpack,quotient,OutputProfile.coordinate,add_assoc,twice_zero]

/-- The first three packed coordinates are exactly the evaluation subspace. -/
def Evaluation (x : Packed) : Prop := quotient x=0

/-- Every saved nonzero packed record is the actual covector whose inverse
minor was already kernel checked. -/
theorem packed_adjusted : ∀ (a : Fin 255) (t : Fin 8),
    unpack (decode ⟨8*(a.val+1)+t.val,by omega⟩)=
      OutputQuotientSupport.adjusted a (AllPrefixConditionalOutput.prefixCoefficients t.val) := by
  unfold unpack decode OutputQuotientSupport.adjusted
    AllPrefixConditionalOutput.prefixCoefficients OutputQuotientSupport.representative
    OutputQuotientSupport.bitNat ThreeEvaluation.weights value
  decide +kernel

theorem record_unpack (i : Fin 2040) :
    unpack (decode ⟨i.val+8,by omega⟩)=
      OutputQuotientSupport.adjusted (CompletePrefixConditional.label i)
        (CompletePrefixConditional.coefficients i) := by
  have hs := (CompletePrefixConditional.all_certificates i).2.2
  have he : (CompletePrefixConditional.label i).val=i.val/8 := by
    simp only [CompletePrefixConditional.label,hs.1,Nat.add_sub_cancel]
    have h : i.val/8<255 := by have := i.isLt;omega
    exact Nat.mod_eq_of_lt h
  have ht : CompletePrefixConditional.coefficients i=
      AllPrefixConditionalOutput.prefixCoefficients (i.val%8) := by
    simp only [CompletePrefixConditional.coefficients,hs.2.1]
  rw [ht]
  have hv : (⟨i.val+8,by omega⟩ : Word)=
      ⟨8*((CompletePrefixConditional.label i).val+1)+(i.val%8),by omega⟩ := by
    apply Fin.ext
    change i.val+8=8*((CompletePrefixConditional.label i).val+1)+(i.val%8)
    omega
  rw [hv]
  exact packed_adjusted (CompletePrefixConditional.label i) ⟨i.val%8,Nat.mod_lt _ (by decide)⟩

#print axioms decode_encode
#print axioms encode_decode
#print axioms decode_xor
#print axioms pack_unpack
#print axioms unpack_pack
#print axioms quotient_unpack
#print axioms record_unpack
end
end TanukiP62.OutputGraphSymmetry

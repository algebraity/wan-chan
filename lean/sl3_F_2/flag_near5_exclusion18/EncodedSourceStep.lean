import sl3_F_2.flag_near5_exclusion18.SourceMinorStep
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def freeMaskList {n f : ℕ} (freeAt : Fin f → Fin n) (c : ℕ) : List (Fin f) → ℕ
  | [] => 0
  | j::js => if c.testBit j.val then (2^(freeAt j).val) ^^^ freeMaskList freeAt c js
    else freeMaskList freeAt c js

def freeMask {n f : ℕ} (freeAt : Fin f → Fin n) (c : ℕ) : ℕ :=
  freeMaskList freeAt c (List.finRange f)

theorem vec_two_pow_single {n : ℕ} (p : Fin n) : vec n (2^p.val)=Pi.single p 1 := by
  funext i
  by_cases h : p=i
  · subst i
    simp [vec,bitF,Nat.testBit_two_pow,Pi.single_apply]
  · have hv : p.val≠i.val := fun hh => h (Fin.ext hh)
    simp [vec,bitF,Nat.testBit_two_pow,Pi.single_apply,h,Ne.symm h,hv]

theorem vec_freeMaskList {n f : ℕ} (freeAt : Fin f → Fin n) (c : ℕ) (js : List (Fin f)) :
    vec n (freeMaskList freeAt c js)=
      (js.map fun j => Pi.single (freeAt j) (bitF c j.val)).sum := by
  induction js with
  | nil => simp [freeMaskList,vec_zero]
  | cons j js ih =>
    cases hc : c.testBit j.val with
    | false => simp [freeMaskList,hc,ih,bitF]
    | true => simp [freeMaskList,hc,vec_xor,vec_two_pow_single,ih,bitF]

theorem vec_freeMask {n f : ℕ} (freeAt : Fin f → Fin n) (c : ℕ) :
    vec n (freeMask freeAt c)=freeCoefficients freeAt (vec f c) := by
  rw [freeMask,vec_freeMaskList]
  unfold freeCoefficients
  rfl

/-- The same readout and polynomial checks with bit-mask arithmetic. The
proved scatter identity avoids re-evaluating a dense matrix of singleton sums. -/
def SourceMinorStep.encodedGood {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ) : Prop :=
  (∀ m r,((s.readouts m r).references.all (fun j => decide (j<rows.length)))=true ∧
    xorRows rows (s.readouts m r).references=(s.readouts m r).mask ^^^
      freeMask s.freeAt ((s.readouts m r).form >>> 1) ∧
    bitF (xorRows rhs (s.readouts m r).references) 0=bitF (s.readouts m r).form 0) ∧
  s.targetRow=freeMask s.freeAt (s.targetForm >>> 1) ∧
  bitF s.targetRhs 0=bitF s.targetForm 0 ∧
  normalize (combine s.polynomial (List.range s.count))=normalize s.targetTerm
instance instDecidableSourceMinorStepEncodedGood {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ) :
    Decidable (s.encodedGood rows rhs) := by unfold SourceMinorStep.encodedGood;infer_instance

theorem SourceMinorStep.good_of_encoded {n : ℕ} (s : SourceMinorStep n) (rows rhs : List ℕ)
    (h : s.encodedGood rows rhs) : s.good rows rhs := by
  refine ⟨?_,?_,h.2.2⟩
  · intro m r
    have hh := h.1 m r
    refine ⟨hh.1,?_,hh.2.2⟩
    rw [hh.2.1,vec_xor,vec_freeMask]
  · rw [h.2.1,vec_freeMask]
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.SourceMinorStep.good_of_encoded

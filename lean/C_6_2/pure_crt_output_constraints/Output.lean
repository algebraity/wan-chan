import C_6_2.pure_crt_factor_constraints.Exclusion

open scoped BigOperators

namespace TanukiC62.PureCRT.OutputSymmetry

noncomputable section

set_option maxRecDepth 10000
set_option maxHeartbeats 0

def rev (i : Fin 6) : Fin 6 := ⟨(6-i.val)%6, Nat.mod_lt _ (by decide)⟩

theorem rev_involution : ∀ i : Fin 6, rev (rev i) = i := by decide

theorem tensor_flip : ∀ i j k : Fin 6,
    tensor (rev k) j (rev i) = tensor i j k := by decide

/-- Swap the first and output slots, reversing both coordinate indexings. -/
theorem coefficient_flip {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    coefficientExact (fun s i => w s (rev i)) v (fun s k => u s (rev k)) := by
  intro i j k
  calc
    (∑ s : Fin r, w s (rev i) * v s j * u s (rev k)) =
        ∑ s : Fin r, u s (rev k) * v s j * w s (rev i) := by
          apply Finset.sum_congr rfl
          intro s _
          ac_rfl
    _ = tensor (rev k) j (rev i) := h (rev k) j (rev i)
    _ = tensor i j k := tensor_flip i j k

def maskVec (m : Fin 64) : Vec := Certificate.maskVector m.val

def reverseMask (m : Fin 64) : Fin 64 :=
  ⟨(∑ i : Fin 6, if m.val.testBit (rev i).val then 2^i.val else 0) % 64,
    Nat.mod_lt _ (by decide)⟩

theorem reverseMask_coordinates : ∀ (m : Fin 64) (i : Fin 6),
    maskVec (reverseMask m) i = maskVec m (rev i) := by decide

theorem reverseMask_involution : ∀ m : Fin 64, reverseMask (reverseMask m) = m := by decide

def pureMasks : List Nat := MaskTools.allowed

theorem pure_reversal_iff : ∀ m : Fin 64,
    (reverseMask m).val ∈ pureMasks ↔ m.val ∈ pureMasks := by decide

/-- The same symmetry expressed directly in SAT coefficient masks. -/
theorem mask_coefficient_flip {r : Nat} (a b c : Fin r → Fin 64)
    (h : coefficientExact (fun s => maskVec (a s)) (fun s => maskVec (b s))
      (fun s => maskVec (c s))) :
    coefficientExact (fun s => maskVec (reverseMask (c s)))
      (fun s => maskVec (b s)) (fun s => maskVec (reverseMask (a s))) := by
  have hh := coefficient_flip _ _ _ h
  intro i j k
  simpa only [reverseMask_coordinates] using hh i j k

/-- The output vector of every ordinary length11 formula also has a permitted mask. -/
theorem output_forms_allowed (u v w : Fin 11 → Vec) (h : coefficientExact u v w)
    (s : Fin 11) : ∃ m : Fin 64, m.val ∈ MaskTools.allowed ∧ w s = maskVec m := by
  obtain ⟨m,hm,hw⟩ := Exclusion.first_forms_allowed
    (fun t i => w t (rev i)) v (fun t k => u t (rev k))
    (coefficient_flip u v w h) s
  refine ⟨reverseMask m,(pure_reversal_iff m).mpr hm,?_⟩
  ext i
  have hi := congrFun hw (rev i)
  simp only [rev_involution] at hi
  exact hi.trans (reverseMask_coordinates m i).symm

/-- Exact production output-mask restriction, independent of the two input masks. -/
theorem output_masks_allowed (alpha beta gamma : Fin 11 → Fin 64)
    (h : coefficientExact (Exclusion.family alpha) (Exclusion.family beta)
      (Exclusion.family gamma)) :
    ∀ s : Fin 11, (gamma s).val ∈ MaskTools.allowed := by
  have hh := mask_coefficient_flip alpha beta gamma h
  have hf := Exclusion.first_masks_allowed (fun s => reverseMask (gamma s))
    (Exclusion.family beta) (Exclusion.family (fun s => reverseMask (alpha s))) hh
  intro s
  exact (pure_reversal_iff (gamma s)).mp (hf s)


#print axioms coefficient_flip
#print axioms mask_coefficient_flip
#print axioms pure_reversal_iff
#print axioms output_forms_allowed
#print axioms output_masks_allowed

end
end TanukiC62.PureCRT.OutputSymmetry

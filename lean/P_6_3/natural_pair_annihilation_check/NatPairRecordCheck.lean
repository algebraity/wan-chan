import P_6_3.same_color_pair_support.PairRecordSupport
import P_6_3.sparse_product_minor_check.SparseMinorCheck

open scoped BigOperators
namespace TanukiP63.Support
noncomputable section
set_option maxHeartbeats 0

/-- The actual input image uses natural arithmetic and one modulus per row. -/
def natInputImage (p : Matrix (Fin 6) (Fin 6) F3) (x : VecIn) : Fin 6 → Nat :=
  fun i => (∑ j : Fin 6, (p i j).val * (x j).val) % 3

theorem nat_input_image_cast (p : Matrix (Fin 6) (Fin 6) F3) (x : VecIn) (i : Fin 6) :
    (natInputImage p x i : F3) = (p.mulVec x) i := by
  have hd := nat_dot_mod_sound (fun j : Fin 6 => (p i j).val) (fun j => (x j).val)
    (natInputImage p x i) (by simp only [natInputImage,Nat.mod_mod])
  change (natInputImage p x i : F3) = ∑ j : Fin 6, p i j * x j
  simpa only [ZMod.natCast_zmod_val] using hd.symm

def NatImageAnnihilates (h : VecIn) (p : Matrix (Fin 6) (Fin 6) F3) (x : VecIn) : Prop :=
  (∑ i : Fin 6, (h i).val * natInputImage p x i) % 3 = 0

instance (h : VecIn) (p : Matrix (Fin 6) (Fin 6) F3) (x : VecIn) :
    Decidable (NatImageAnnihilates h p x) := by
  unfold NatImageAnnihilates
  infer_instance

/-- Two applications of the checked mod3 dot bridge give the exact original
field annihilation. No integer value is identified with F3 without a cast. -/
theorem nat_image_annihilation_sound (h : VecIn) (p : Matrix (Fin 6) (Fin 6) F3)
    (x : VecIn) (hz : NatImageAnnihilates h p x) : linearEval h (p.mulVec x) = 0 := by
  have hd := nat_dot_mod_sound (fun i : Fin 6 => (h i).val) (natInputImage p x) 0 hz
  simpa only [ZMod.natCast_zmod_val,nat_input_image_cast,linearEval,Nat.cast_zero] using hd

def PairRecordNatValid (z : SameColorSupportData.PairWitness) : Prop :=
  13 ≤ (SameColorSupportData.seeds z.seed).lower ∧
    (∀ a : Fin 4, NatImageAnnihilates (SameColorSupportData.projective (pairLeft z))
      (pairInput z) ((SameColorSupportData.seeds z.seed).basis a)) ∧
    (∀ a : Fin 4, NatImageAnnihilates (SameColorSupportData.projective (pairRight z))
      (pairInput z) ((SameColorSupportData.seeds z.seed).basis a))

instance (z : SameColorSupportData.PairWitness) : Decidable (PairRecordNatValid z) := by
  unfold PairRecordNatValid
  infer_instance

theorem pair_record_valid_of_nat_check (z : SameColorSupportData.PairWitness)
    (hz : PairRecordNatValid z) : PairRecordValid z := by
  refine ⟨hz.1,?_,?_⟩
  · intro a
    exact nat_image_annihilation_sound _ _ _ (hz.2.1 a)
  · intro a
    exact nat_image_annihilation_sound _ _ _ (hz.2.2 a)

#print axioms nat_input_image_cast
#print axioms nat_image_annihilation_sound
#print axioms pair_record_valid_of_nat_check
end
end TanukiP63.Support

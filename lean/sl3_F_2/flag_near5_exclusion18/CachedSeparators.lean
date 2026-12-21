import sl3_F_2.flag_near5_exclusion18.EncodedBilinear
namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits
set_option maxHeartbeats 4000000

structure SeparatorRows7 (n : ℕ) where
 mask : Fin n
 input : Fin 16
 rows : Fin 7 → ℕ

structure SeparatorFact7 (r b : ℕ) where
 row : Fin r
 left : Fin b
 right : Fin b

def SeparatorRows7.good {n : ℕ} (pool : Fin n → ℕ) (R : SeparatorRows7 n) : Prop :=
 ofRows 7 R.rows=separatorMatrix (pool R.mask) (vec 4 R.input.val)
instance {n : ℕ} (pool : Fin n → ℕ) (R : SeparatorRows7 n) : Decidable (R.good pool) := by
 unfold SeparatorRows7.good
 infer_instance

def SeparatorFact7.good {n r b : ℕ} (rows : Fin r → SeparatorRows7 n)
 (bases : Fin b → List ℕ) (F : SeparatorFact7 r b) : Prop :=
 (bases F.left).all (fun u => (bases F.right).all
   (fun v => !(bilinearCode7 (rows F.row).rows u v)))=true
instance {n r b : ℕ} (rows : Fin r → SeparatorRows7 n)
 (bases : Fin b → List ℕ) (F : SeparatorFact7 r b) : Decidable (F.good rows bases) := by
 unfold SeparatorFact7.good
 infer_instance

theorem SeparatorFact7.sound {n r b : ℕ} (pool : Fin n → ℕ)
 (rows : Fin r → SeparatorRows7 n) (bases : Fin b → List ℕ)
 (F : SeparatorFact7 r b) (hr : (rows F.row).good pool) (hf : F.good rows bases) :
 ∀ u∈bases F.left,∀ v∈bases F.right,
 vec 7 u ⬝ᵥ (separatorMatrix (pool (rows F.row).mask) (vec 4 (rows F.row).input.val)*ᵥ vec 7 v)=0 := by
 intro u hu v hv
 have h := List.all_eq_true.1 (List.all_eq_true.1 hf u hu) v hv
 apply bilinearCode7_separator_zero (rows F.row).rows _ _ _ _ hr
 exact Bool.eq_false_of_not_eq_true' h

/-- Shared literal matrix and basis-pair checks imply every original full
separator premise, while each occurrence retains its exact slot and domains. -/
theorem cached_separator_pairs {n r b f : ℕ} (pool : Fin n → ℕ)
 (rows : Fin r → SeparatorRows7 n) (bases : Fin b → List ℕ)
 (facts : Fin f → SeparatorFact7 r b)
 (hr : ∀ i,(rows i).good pool) (hf : ∀ i,(facts i).good rows bases)
 (mask : Fin n) (q : Fin 13 → Fin 16) (U V : Fin 13 → Fin b)
 (occ : Fin 13 → Fin f)
 (link : ∀ t,(rows (facts (occ t)).row).mask=mask ∧
   (rows (facts (occ t)).row).input=q t ∧
   (facts (occ t)).left=U t ∧ (facts (occ t)).right=V t) :
 ∀ t,∀ u∈bases (U t),∀ v∈bases (V t),
 vec 7 u ⬝ᵥ (separatorMatrix (pool mask) (vec 4 (q t).val)*ᵥ vec 7 v)=0 := by
 intro t
 have h := (facts (occ t)).sound pool rows bases (hr _) (hf _)
 rw [(link t).1,(link t).2.1,(link t).2.2.1,(link t).2.2.2] at h
 exact h
end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.SeparatorFact7.sound
#print axioms Sl3Rank.BinaryMinor.cached_separator_pairs

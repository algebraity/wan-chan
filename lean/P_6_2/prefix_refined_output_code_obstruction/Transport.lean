import P_6_2.prefix_refined_output_code_obstruction.FullModel
import P_6_2.thirteen_syndrome_normalization.Transports
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile ThirteenSyndrome OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

/-- One common permutation of all original positions, including repeated
syndrome columns and zero or repeated generator rows. -/
def slotPermutation (e : Equiv.Perm (Fin 13)) : Slots ≃ₗ[F2] Slots where
  toFun z := fun i => z (e.symm i)
  invFun z := fun i => z (e i)
  map_add' a b := rfl
  map_smul' a b := rfl
  left_inv z := by funext i;simp
  right_inv z := by funext i;simp

theorem permutation_weight (e : Equiv.Perm (Fin 13)) (z : Slots) :
    PrefixRefinedCode.naturalWeight (slotPermutation e z)=PrefixRefinedCode.naturalWeight z := by
  classical
  have h : (Finset.univ.filter (fun i => slotPermutation e z i≠0))=
      (Finset.univ.filter (fun i => z i≠0)).map e.toEmbedding := by
    ext i
    simp only [Finset.mem_filter,Finset.mem_univ,true_and,Finset.mem_map]
    constructor
    · intro hi
      exact ⟨e.symm i,hi,e.apply_symm_apply i⟩
    · rintro ⟨j,hj,he⟩
      change z (e.symm i)≠0
      change e j=i at he
      rw [← he,e.symm_apply_apply]
      exact hj
  change (Finset.univ.filter (fun i => slotPermutation e z i≠0)).card=
    (Finset.univ.filter (fun i => z i≠0)).card
  rw [h,Finset.card_map]

theorem permutation_slot_unit (e : Equiv.Perm (Fin 13)) (i : Fin 13) :
    slotPermutation e (slotUnit i)=slotUnit (e i) := by
  funext j
  by_cases hj : j=e i
  · subst j
    simp [slotPermutation,slotUnit]
  · have hn : e.symm j≠i := by
      intro he
      apply hj
      calc
        j = e (e.symm j) := (e.apply_symm_apply j).symm
        _ = e i := congrArg e he
    simp [slotPermutation,slotUnit,Pi.single_apply,hj,hn,Ne.symm hj,Ne.symm hn]

private theorem slot_expansion (z : Slots) : ∑ i : Fin 13,z i • slotUnit i=z := by
  funext j
  simp [Finset.sum_apply,slotUnit,Pi.single_apply]

/-- Equality of actual columns is extended linearly through the same common
position permutation, without deleting or independently moving coordinates. -/
theorem columns_transport (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome)
    (H : Slots →ₗ[F2] Syndrome) (e : Equiv.Perm (Fin 13))
    (hcols : ∀ i,H (slotUnit i)=T (column m (e i))) :
    H=T.toLinearMap.comp (m.syndrome.comp (slotPermutation e).toLinearMap) := by
  apply LinearMap.ext
  intro z
  have hb (i : Fin 13) : H (slotUnit i)=
      (T.toLinearMap.comp (m.syndrome.comp (slotPermutation e).toLinearMap)) (slotUnit i) := by
    change H (slotUnit i)=T (m.syndrome (slotPermutation e (slotUnit i)))
    rw [permutation_slot_unit]
    exact hcols i
  conv_lhs => rw [← slot_expansion z,map_sum]
  conv_rhs => rw [← slot_expansion z,map_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [map_smul,map_smul,hb]

/-- Only the checked zero-syndrome equation and injected generator are
needed for the final label transport; no native rank claim is accepted. -/
theorem representative_kernel_membership (m : Model) (T : Syndrome ≃ₗ[F2] Syndrome)
    (H : Slots →ₗ[F2] Syndrome) (e : Equiv.Perm (Fin 13))
    (hcols : ∀ i,H (slotUnit i)=T (column m (e i)))
    (G : Coeff →ₗ[F2] Slots) (hz : H.comp G=0) :
    ∀ q,slotPermutation e (G q) ∈ m.syndrome.ker := by
  intro q
  rw [LinearMap.mem_ker]
  apply T.injective
  rw [map_zero]
  have ht := columns_transport m T H e hcols
  have h := congrArg (fun f : Coeff →ₗ[F2] Syndrome => f q) hz
  change H (G q)=0 at h
  rw [ht] at h
  exact h

def originalKernelMap (m : Model) (S : Slots ≃ₗ[F2] Slots) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,S (G q) ∈ m.syndrome.ker) : Coeff →ₗ[F2] m.syndrome.ker :=
  (S.toLinearMap.comp G).codRestrict m.syndrome.ker hk

def labelTransfer (m : Model) (S : Slots ≃ₗ[F2] Slots) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,S (G q) ∈ m.syndrome.ker) : Coeff →ₗ[F2] Coeff :=
  (labels m).toLinearMap.comp (originalKernelMap m S G hk)

theorem transfer_image (m : Model) (S : Slots ≃ₗ[F2] Slots) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,S (G q) ∈ m.syndrome.ker) (q : Coeff) :
    m.phi (labelTransfer m S G hk q)=S (G q) :=
  phi_label m (originalKernelMap m S G hk q)

theorem transfer_injective (m : Model) (S : Slots ≃ₗ[F2] Slots) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,S (G q) ∈ m.syndrome.ker) (hG : Function.Injective G) :
    Function.Injective (labelTransfer m S G hk) := by
  intro q r he
  have hi := congrArg m.phi he
  rw [transfer_image,transfer_image] at hi
  exact hG (S.injective hi)

/-- Injectivity in the same actual eight-dimensional space gives a genuine
label equivalence; surjectivity of a saved native generator is not assumed. -/
def labelEquiv (m : Model) (S : Slots ≃ₗ[F2] Slots) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,S (G q) ∈ m.syndrome.ker) (hG : Function.Injective G) : Coeff ≃ₗ[F2] Coeff :=
  LinearEquiv.ofBijective (labelTransfer m S G hk)
    ⟨transfer_injective m S G hk hG,
      (LinearMap.injective_iff_surjective_of_finrank_eq_finrank rfl).mp
        (transfer_injective m S G hk hG)⟩

/-- A true representative code with its ordered domain basis gives exactly
the tree weight predicate after the common original-position permutation. -/
theorem transfer_necessary (m : Model) (F : Coeff →ₗ[F2] Packed)
    (hF : Necessary (fun q => PrefixRefinedCode.naturalWeight (m.phi (decodeWord q))) F)
    (e : Equiv.Perm (Fin 13)) (G : Coeff →ₗ[F2] Slots)
    (hk : ∀ q,slotPermutation e (G q) ∈ m.syndrome.ker) (hG : Function.Injective G) :
    Necessary (fun q => PrefixRefinedCode.naturalWeight (G (decodeWord q)))
      (F.comp (labelTransfer m (slotPermutation e) G hk)) := by
  constructor
  · rw [← LinearMap.comp_assoc]
    exact hF.quotient_injective.comp (transfer_injective m _ G hk hG)
  · intro q
    have h := hF.color_bound (encodeWord (labelTransfer m (slotPermutation e) G hk (decodeWord q)))
    rw [DistinctOutputProfile.decode_encode,transfer_image,permutation_weight] at h
    exact h

/-- This is the remaining join point for a complete finite syndrome cover.
Its hypothesis must be proved from accepted actual transports and true case
weights before an ordinary full-polynomial rank conclusion is released. -/
theorem no_ordinary_bound_of_complete_code_cover
    (hcover : ∀ m : Model,∃ (e : Equiv.Perm (Fin 13)) (G : Coeff →ₗ[F2] Slots),
      (∀ q,slotPermutation e (G q) ∈ m.syndrome.ker) ∧ Function.Injective G ∧
      ¬∃ F : Coeff →ₗ[F2] Packed,Necessary
        (fun q => PrefixRefinedCode.naturalWeight (G (decodeWord q))) F) :
    ¬ OutputProfile.OrdinaryBound := by
  intro ho
  obtain ⟨m,F,hF⟩ := ordinary_bound_implies_full_model ho
  obtain ⟨e,G,hk,hG,hno⟩ := hcover m
  exact hno ⟨F.comp (labelTransfer m (slotPermutation e) G hk),transfer_necessary m F hF e G hk hG⟩

#print axioms permutation_weight
#print axioms columns_transport
#print axioms representative_kernel_membership
#print axioms transfer_image
#print axioms labelEquiv
#print axioms transfer_necessary
#print axioms no_ordinary_bound_of_complete_code_cover
end
end TanukiP62.OutputCodeObstruction

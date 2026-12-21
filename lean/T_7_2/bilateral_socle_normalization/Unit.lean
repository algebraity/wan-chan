import T_7_2.contraction_support.Contraction
import T_7_2.encoding_semantics.Masks
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

open scoped BigOperators
open Module
namespace TanukiT72.UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

abbrev mask := Masks.mask
abbrev chooseMask := Masks.chooseMask

theorem masks_surjective : ∀ u : Vec, ∃ m : Fin 128, mask m = u := Masks.masks_surjective
theorem mask_injective : Function.Injective mask := Masks.mask_injective
theorem chooseMask_correct (u : Vec) : mask (chooseMask u) = u := Masks.chooseMask_correct u
theorem chooseMask_mask (m : Fin 128) : chooseMask (mask m) = m := Masks.chooseMask_mask m

def pairedMasks : Fin 64 → Fin 128 := ![1,65,33,97,17,81,49,113,9,73,41,105,25,89,57,121,5,69,37,101,21,85,53,117,13,77,45,109,29,93,61,125,3,67,35,99,19,83,51,115,11,75,43,107,27,91,59,123,7,71,39,103,23,87,55,119,15,79,47,111,31,95,63,127]
def inverseMasks : Fin 64 → Fin 128 := ![1,65,33,97,17,81,49,113,73,9,105,41,89,25,121,57,85,21,117,53,69,5,101,37,29,93,61,125,13,77,45,109,127,63,95,31,47,111,15,79,23,87,55,119,71,7,103,39,91,27,123,59,11,75,43,107,51,115,19,83,99,35,67,3]

def precompose (h : Fin 64) : Matrix (Fin 7) (Fin 7) F2 :=
  Contraction.matrix (mask (inverseMasks h))
def compensate (h : Fin 64) : Matrix (Fin 7) (Fin 7) F2 :=
  Contraction.matrix (mask (pairedMasks h))

theorem mask_top_active : ∀ m : Fin 128, mask m 6 = 1 →
    ∃ h : Fin 64, m.val = h.val + 64 := by decide +kernel

theorem normalize_covector : ∀ h : Fin 64,
    (precompose h).transpose.mulVec (mask ⟨h.val + 64, by omega⟩) = mask 64 := by
  decide +kernel

def oneVector : Vec := Pi.single 0 1

theorem mask_one : mask 1 = oneVector := by decide

theorem fromCoordinates_product (a b : Vec) :
    fromCoordinates (truncatedProduct a b) = fromCoordinates a * fromCoordinates b := by
  rw [← quotient_multiplication]
  exact coordinates.symm_apply_apply _

theorem fromCoordinates_one : fromCoordinates oneVector = 1 := by
  simp [fromCoordinates, coordinates, oneVector, Basis.equivFun_symm_apply,
    Pi.single_apply, basis_eq_power]

theorem product_assoc (a b c : Vec) :
    truncatedProduct (truncatedProduct a b) c = truncatedProduct a (truncatedProduct b c) := by
  apply fromCoordinates.injective
  simp_rw [fromCoordinates_product]
  exact mul_assoc _ _ _

theorem product_comm (a b : Vec) : truncatedProduct a b = truncatedProduct b a := by
  apply fromCoordinates.injective
  simp_rw [fromCoordinates_product]
  exact mul_comm _ _

theorem product_one_left (a : Vec) : truncatedProduct oneVector a = a := by
  apply fromCoordinates.injective
  rw [fromCoordinates_product, fromCoordinates_one, one_mul]

theorem inverse_product : ∀ h : Fin 64,
    truncatedProduct (mask (pairedMasks h)) (mask (inverseMasks h)) = mask 1 := by
  intro h
  fin_cases h <;> decide +kernel

#print axioms inverse_product

theorem compensation_inverse (h : Fin 64) (a : Vec) :
    (compensate h).mulVec ((precompose h).mulVec a) = a := by
  change (Contraction.matrix (mask (pairedMasks h))).mulVec
    ((Contraction.matrix (mask (inverseMasks h))).mulVec a) = a
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    ← product_assoc, inverse_product, mask_one, product_one_left]

theorem precomposition_inverse (h : Fin 64) (a : Vec) :
    (precompose h).mulVec ((compensate h).mulVec a) = a := by
  change (Contraction.matrix (mask (inverseMasks h))).mulVec
    ((Contraction.matrix (mask (pairedMasks h))).mulVec a) = a
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    ← product_assoc, product_comm (mask (inverseMasks h)), inverse_product,
    mask_one, product_one_left]

theorem normalization_inverse (h : Fin 64) :
    compensate h * precompose h = 1 ∧ precompose h * compensate h = 1 := by
  constructor
  · apply Matrix.mulVec_injective
    funext a
    rw [← Matrix.mulVec_mulVec, Matrix.one_mulVec]
    exact compensation_inverse h a
  · apply Matrix.mulVec_injective
    funext a
    rw [← Matrix.mulVec_mulVec, Matrix.one_mulVec]
    exact precomposition_inverse h a

theorem normalization_on_inputs (h : Fin 64) (a b : Vec) :
    (compensate h).mulVec (truncatedProduct ((precompose h).mulVec a) b) =
      truncatedProduct a b := by
  change (Contraction.matrix (mask (pairedMasks h))).mulVec
    (truncatedProduct ((Contraction.matrix (mask (inverseMasks h))).mulVec a) b) = _
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    product_assoc, ← product_assoc (mask (pairedMasks h)) (mask (inverseMasks h)),
    inverse_product, mask_one, product_one_left]

theorem product_right_basis (a : Vec) (j k : Fin 7) :
    truncatedProduct a (Pi.single j 1) k = ∑ i : Fin 7, a i * tensor i j k := by
  simp [truncatedProduct, Pi.single_apply, ite_mul, mul_ite]

theorem product_both_basis (i j k : Fin 7) :
    truncatedProduct (Pi.single i 1) (Pi.single j 1) k = tensor i j k := by
  simp [product_right_basis, Pi.single_apply, ite_mul]

theorem normalization_tensor_identity (h : Fin 64) (i j k : Fin 7) :
    (∑ p : Fin 7, ∑ o : Fin 7,
      precompose h p i * compensate h k o * tensor p j o) = tensor i j k := by
  have he := congrFun (normalization_on_inputs h (Pi.single i 1) (Pi.single j 1)) k
  rw [Matrix.mulVec_single_one] at he
  change (∑ o : Fin 7, compensate h k o *
    truncatedProduct (fun p => precompose h p i) (Pi.single j 1) o) = _ at he
  rw [product_both_basis] at he
  simp_rw [product_right_basis] at he
  simp_rw [Finset.mul_sum] at he
  rw [Finset.sum_comm] at he
  calc
    _ = ∑ p : Fin 7, ∑ o : Fin 7,
      compensate h k o * (precompose h p i * tensor p j o) := by
        apply Finset.sum_congr rfl
        intro p _
        apply Finset.sum_congr rfl
        intro o _
        ac_rfl
    _ = _ := he

-- Only the first input and output are transported; second covectors are arbitrary.
theorem transport_first {r : Nat}
    (D C : Matrix (Fin 7) (Fin 7) F2)
    (hc : ∀ i j k : Fin 7,
      (∑ p : Fin 7, ∑ o : Fin 7, D p i * C k o * tensor p j o) = tensor i j k)
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact (fun s => D.transpose.mulVec (u s)) v
      (fun s => C.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
    (∑ p : Fin 7, D p i * u s p) * v s j * (∑ o : Fin 7, C k o * w s o)) = _
  rw [← hc i j k]
  simp only [Finset.sum_mul, Finset.mul_sum]
  conv_rhs => rw [Finset.sum_comm]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro p _
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro o _
  rw [← h o j p, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro s _
  ac_rfl

theorem exact_reindexed {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) (e : Equiv.Perm (Fin r)) :
    coefficientExact (u ∘ e) (v ∘ e) (w ∘ e) := by
  intro i j k
  have hs := Equiv.sum_comp e (fun s => u s i * v s j * w s k)
  simpa only [Function.comp_apply] using hs.trans (h i j k)

theorem product_one_iff : ∀ a b c : F2,
    a * b * c = 1 ↔ a = 1 ∧ b = 1 ∧ c = 1 := by decide

theorem selected_product_one {r : Nat} (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    ∃ s, u s 6 = 1 ∧ v s 0 = 1 ∧ w s 6 = 1 := by
  classical
  have he : (∑ s : Fin r, u s 6 * v s 0 * w s 6) = 1 := by
    exact (h 6 0 6).trans (show tensor 6 0 6 = 1 by decide)
  by_contra hn
  have hz : ∀ s : Fin r, u s 6 * v s 0 * w s 6 = 0 := by
    intro s
    rcases Contraction.zero_or_one (u s 6 * v s 0 * w s 6) with hs | hs
    · exact hs
    · exact False.elim (hn ⟨s,(product_one_iff _ _ _).mp hs⟩)
  simpa only [hz, Finset.sum_const_zero, zero_ne_one] using he

/-- Every ordinary seventeen-term solution has a selected first covector mask64.
The selected second form still takes value one at1; its output remains nonzero. -/
theorem normalize_seventeen (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    ∃ u' v' w' : Fin 17 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 64 ∧ v' 0 0 = 1 ∧ w' 0 ≠ 0 := by
  obtain ⟨s,hsu,hsv,hsw⟩ := selected_product_one u v w h
  obtain ⟨m,hm⟩ := masks_surjective (u s)
  have hma : mask m 6 = 1 := by rw [hm];exact hsu
  obtain ⟨normalizer,hn⟩ := mask_top_active m hma
  have hm' : m = ⟨normalizer.val + 64, by omega⟩ := Fin.ext hn
  let un : Fin 17 → Vec := fun t => (precompose normalizer).transpose.mulVec (u t)
  let wn : Fin 17 → Vec := fun t => (compensate normalizer).mulVec (w t)
  have he : coefficientExact un v wn :=
    transport_first _ _ (normalization_tensor_identity normalizer) u v w h
  have hun : un s = mask 64 := by
    dsimp only [un]
    rw [← hm, hm']
    exact normalize_covector normalizer
  have hwn : wn s ≠ 0 := by
    intro hz
    have hez := congrArg (fun a => (precompose normalizer).mulVec a) hz
    change (precompose normalizer).mulVec ((compensate normalizer).mulVec (w s)) =
      (precompose normalizer).mulVec 0 at hez
    rw [Matrix.mulVec_mulVec, (normalization_inverse normalizer).2,
      Matrix.one_mulVec, Matrix.mulVec_zero] at hez
    have hzero := congrFun hez 6
    rw [hsw] at hzero
    exact one_ne_zero hzero
  let e : Equiv.Perm (Fin 17) := Equiv.swap 0 s
  have he0 : e 0 = s := Equiv.swap_apply_left 0 s
  refine ⟨un ∘ e,v ∘ e,wn ∘ e,exact_reindexed un v wn he e,?_,?_,?_⟩
  · simpa only [Function.comp_apply,he0] using hun
  · simpa only [Function.comp_apply,he0] using hsv
  · simpa only [Function.comp_apply,he0] using hwn

#print axioms masks_surjective
#print axioms normalization_inverse
#print axioms normalize_covector
#print axioms normalization_tensor_identity
#print axioms transport_first
#print axioms selected_product_one
#print axioms normalize_seventeen
end
end TanukiT72.UnitFirstForm

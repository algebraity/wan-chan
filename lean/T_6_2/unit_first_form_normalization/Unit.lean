import T_6_2.contraction_rank_constraints.Contraction
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases

open scoped BigOperators
open Module
namespace TanukiT62.UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def mask (m : Fin 64) : Vec := fun i => if m.val.testBit i.val then 1 else 0

theorem masks_surjective : ∀ u : Vec, ∃ m : Fin 64, mask m = u := by decide +kernel

theorem mask_injective : Function.Injective mask := by decide +kernel

def chooseMask (u : Vec) : Fin 64 := Classical.choose (masks_surjective u)

theorem chooseMask_correct (u : Vec) : mask (chooseMask u) = u :=
  Classical.choose_spec (masks_surjective u)

theorem chooseMask_mask (m : Fin 64) : chooseMask (mask m) = m :=
  mask_injective (chooseMask_correct (mask m))

def pairedMasks : Fin 32 → Fin 64 := ![1,33,17,49,9,41,25,57,5,37,21,53,13,45,29,61,3,35,19,51,11,43,27,59,7,39,23,55,15,47,31,63]
def inverseMasks : Fin 32 → Fin 64 := ![1,33,17,49,9,41,25,57,21,53,5,37,29,61,13,45,63,31,47,15,23,55,7,39,27,59,11,43,51,19,35,3]

def precompose (h : Fin 32) : Matrix (Fin 6) (Fin 6) F2 :=
  Contraction.matrix (mask (inverseMasks h))
def compensate (h : Fin 32) : Matrix (Fin 6) (Fin 6) F2 :=
  Contraction.matrix (mask (pairedMasks h))

theorem mask_top_active : ∀ m : Fin 64, mask m 5 = 1 →
    ∃ h : Fin 32, m.val = h.val + 32 := by decide +kernel

theorem normalize_covector : ∀ h : Fin 32,
    (precompose h).transpose.mulVec (mask ⟨h.val + 32, by omega⟩) = mask 32 := by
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

theorem inverse_product : ∀ h : Fin 32,
    truncatedProduct (mask (pairedMasks h)) (mask (inverseMasks h)) = mask 1 := by
  intro h
  fin_cases h <;> decide +kernel

#print axioms inverse_product

theorem compensation_inverse (h : Fin 32) (a : Vec) :
    (compensate h).mulVec ((precompose h).mulVec a) = a := by
  change (Contraction.matrix (mask (pairedMasks h))).mulVec
    ((Contraction.matrix (mask (inverseMasks h))).mulVec a) = a
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    ← product_assoc, inverse_product, mask_one, product_one_left]

theorem precomposition_inverse (h : Fin 32) (a : Vec) :
    (precompose h).mulVec ((compensate h).mulVec a) = a := by
  change (Contraction.matrix (mask (inverseMasks h))).mulVec
    ((Contraction.matrix (mask (pairedMasks h))).mulVec a) = a
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    ← product_assoc, product_comm (mask (inverseMasks h)), inverse_product,
    mask_one, product_one_left]

theorem normalization_inverse (h : Fin 32) :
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

theorem normalization_on_inputs (h : Fin 32) (a b : Vec) :
    (compensate h).mulVec (truncatedProduct ((precompose h).mulVec a) b) =
      truncatedProduct a b := by
  change (Contraction.matrix (mask (pairedMasks h))).mulVec
    (truncatedProduct ((Contraction.matrix (mask (inverseMasks h))).mulVec a) b) = _
  rw [Contraction.mulVec_is_truncatedProduct, Contraction.mulVec_is_truncatedProduct,
    product_assoc, ← product_assoc (mask (pairedMasks h)) (mask (inverseMasks h)),
    inverse_product, mask_one, product_one_left]

theorem product_right_basis (a : Vec) (j k : Fin 6) :
    truncatedProduct a (Pi.single j 1) k = ∑ i : Fin 6, a i * tensor i j k := by
  simp [truncatedProduct, Pi.single_apply, ite_mul, mul_ite]

theorem product_both_basis (i j k : Fin 6) :
    truncatedProduct (Pi.single i 1) (Pi.single j 1) k = tensor i j k := by
  simp [product_right_basis, Pi.single_apply, ite_mul]

theorem normalization_tensor_identity (h : Fin 32) (i j k : Fin 6) :
    (∑ p : Fin 6, ∑ o : Fin 6,
      precompose h p i * compensate h k o * tensor p j o) = tensor i j k := by
  have he := congrFun (normalization_on_inputs h (Pi.single i 1) (Pi.single j 1)) k
  rw [Matrix.mulVec_single_one] at he
  change (∑ o : Fin 6, compensate h k o *
    truncatedProduct (fun p => precompose h p i) (Pi.single j 1) o) = _ at he
  rw [product_both_basis] at he
  simp_rw [product_right_basis] at he
  simp_rw [Finset.mul_sum] at he
  rw [Finset.sum_comm] at he
  calc
    _ = ∑ p : Fin 6, ∑ o : Fin 6,
      compensate h k o * (precompose h p i * tensor p j o) := by
        apply Finset.sum_congr rfl
        intro p _
        apply Finset.sum_congr rfl
        intro o _
        ac_rfl
    _ = _ := he

-- Only the first input and output are transported; second covectors are arbitrary.
theorem transport_first {r : Nat}
    (D C : Matrix (Fin 6) (Fin 6) F2)
    (hc : ∀ i j k : Fin 6,
      (∑ p : Fin 6, ∑ o : Fin 6, D p i * C k o * tensor p j o) = tensor i j k)
    (u v w : Fin r → Vec) (h : coefficientExact u v w) :
    coefficientExact (fun s => D.transpose.mulVec (u s)) v
      (fun s => C.mulVec (w s)) := by
  intro i j k
  change (∑ s : Fin r,
    (∑ p : Fin 6, D p i * u s p) * v s j * (∑ o : Fin 6, C k o * w s o)) = _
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
    ∃ s, u s 5 = 1 ∧ v s 0 = 1 ∧ w s 5 = 1 := by
  classical
  have he : (∑ s : Fin r, u s 5 * v s 0 * w s 5) = 1 := by
    exact (h 5 0 5).trans (show tensor 5 0 5 = 1 by decide)
  by_contra hn
  have hz : ∀ s : Fin r, u s 5 * v s 0 * w s 5 = 0 := by
    intro s
    rcases Contraction.zero_or_one (u s 5 * v s 0 * w s 5) with hs | hs
    · exact hs
    · exact False.elim (hn ⟨s,(product_one_iff _ _ _).mp hs⟩)
  simpa only [hz, Finset.sum_const_zero, zero_ne_one] using he

/-- Every ordinary thirteen-term solution has a selected first covector mask32.
The selected second form still takes value one at1; its output remains nonzero. -/
theorem normalize_thirteen (u v w : Fin 13 → Vec) (h : coefficientExact u v w) :
    ∃ u' v' w' : Fin 13 → Vec, coefficientExact u' v' w' ∧
      u' 0 = mask 32 ∧ v' 0 0 = 1 ∧ w' 0 ≠ 0 := by
  obtain ⟨s,hsu,hsv,hsw⟩ := selected_product_one u v w h
  obtain ⟨m,hm⟩ := masks_surjective (u s)
  have hma : mask m 5 = 1 := by rw [hm];exact hsu
  obtain ⟨normalizer,hn⟩ := mask_top_active m hma
  have hm' : m = ⟨normalizer.val + 32, by omega⟩ := Fin.ext hn
  let un : Fin 13 → Vec := fun t => (precompose normalizer).transpose.mulVec (u t)
  let wn : Fin 13 → Vec := fun t => (compensate normalizer).mulVec (w t)
  have he : coefficientExact un v wn :=
    transport_first _ _ (normalization_tensor_identity normalizer) u v w h
  have hun : un s = mask 32 := by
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
    have hzero := congrFun hez 5
    rw [hsw] at hzero
    exact one_ne_zero hzero
  let e : Equiv.Perm (Fin 13) := Equiv.swap 0 s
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
#print axioms normalize_thirteen
end
end TanukiT62.UnitFirstForm

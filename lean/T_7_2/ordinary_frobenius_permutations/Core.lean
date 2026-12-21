import T_7_2.encoding_semantics.Masks
import Mathlib.Tactic

open scoped BigOperators
namespace TanukiT72.FrobeniusPermutations
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def reversal (v : Vec) : Vec := fun i => v i.rev

theorem reversal_involution (v : Vec) : reversal (reversal v) = v := by
  funext i
  simp only [reversal, Fin.rev_rev]

theorem reversal_injective : Function.Injective reversal := by
  intro v w h
  simpa only [reversal_involution] using congrArg reversal h

def symmetricTensor (i j l : Fin 7) : F2 := if i.val + j.val + l.val = 6 then 1 else 0

theorem actual_tensor_reversal : ∀ i j l : Fin 7,
    tensor i j l.rev = symmetricTensor i j l := by decide

def FrobeniusExact {r : Nat} (u v z : Fin r → Vec) : Prop :=
  ∀ i j l : Fin 7, (∑ s : Fin r, u s i * v s j * z s l) = symmetricTensor i j l

theorem coefficient_iff_frobenius {r : Nat} (u v w : Fin r → Vec) :
    coefficientExact u v w ↔ FrobeniusExact u v (fun s => reversal (w s)) := by
  constructor
  · intro h i j l
    exact (h i j l.rev).trans (actual_tensor_reversal i j l)
  · intro h i j k
    have hh := h i j k.rev
    simpa only [reversal, Fin.rev_rev, ← actual_tensor_reversal] using hh

/-- The lexicographic order of itertools.permutations(range(3)). -/
def slotIndex : Fin 6 → Fin 3 → Fin 3 :=
  ![![0,1,2], ![0,2,1], ![1,0,2], ![1,2,0], ![2,0,1], ![2,1,0]]

theorem six_are_permutations : ∀ n : Fin 6, Function.Bijective (slotIndex n) := by decide

theorem all_permutations_listed : ∀ p : Equiv.Perm (Fin 3),
    ∃ n : Fin 6, ∀ i : Fin 3, p i = slotIndex n i := by decide

def sourceSlot {r : Nat} (u v z : Fin r → Vec) (slot : Fin 3) : Fin r → Vec :=
  match slot.val with
  | 0 => u
  | 1 => v
  | _ => z

def permutedSlot {r : Nat} (n : Fin 6) (u v z : Fin r → Vec) (slot : Fin 3) : Fin r → Vec :=
  sourceSlot u v z (slotIndex n slot)

theorem frobenius_permutation {r : Nat} (n : Fin 6) (u v z : Fin r → Vec)
    (h : FrobeniusExact u v z) :
    FrobeniusExact (permutedSlot n u v z 0) (permutedSlot n u v z 1)
      (permutedSlot n u v z 2) := by
  intro i j l
  fin_cases n
  · exact h i j l
  · change (∑ s : Fin r, u s i * z s j * v s l) = symmetricTensor i j l
    calc
      _ = ∑ s : Fin r, u s i * v s l * z s j := by
        apply Finset.sum_congr rfl
        intro s _
        ac_rfl
      _ = symmetricTensor i l j := h i l j
      _ = symmetricTensor i j l := by simp [symmetricTensor, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  · change (∑ s : Fin r, v s i * u s j * z s l) = symmetricTensor i j l
    calc
      _ = ∑ s : Fin r, u s j * v s i * z s l := by
        apply Finset.sum_congr rfl
        intro s _
        ac_rfl
      _ = symmetricTensor j i l := h j i l
      _ = symmetricTensor i j l := by simp [symmetricTensor, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  · change (∑ s : Fin r, v s i * z s j * u s l) = symmetricTensor i j l
    calc
      _ = ∑ s : Fin r, u s l * v s i * z s j := by
        apply Finset.sum_congr rfl
        intro s _
        ac_rfl
      _ = symmetricTensor l i j := h l i j
      _ = symmetricTensor i j l := by simp [symmetricTensor, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  · change (∑ s : Fin r, z s i * u s j * v s l) = symmetricTensor i j l
    calc
      _ = ∑ s : Fin r, u s j * v s l * z s i := by
        apply Finset.sum_congr rfl
        intro s _
        ac_rfl
      _ = symmetricTensor j l i := h j l i
      _ = symmetricTensor i j l := by simp [symmetricTensor, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]
  · change (∑ s : Fin r, z s i * v s j * u s l) = symmetricTensor i j l
    calc
      _ = ∑ s : Fin r, u s l * v s j * z s i := by
        apply Finset.sum_congr rfl
        intro s _
        ac_rfl
      _ = symmetricTensor l j i := h l j i
      _ = symmetricTensor i j l := by simp [symmetricTensor, Nat.add_assoc, Nat.add_comm, Nat.add_left_comm]

def transformedFirst {r : Nat} (n : Fin 6) (u v w : Fin r → Vec) : Fin r → Vec :=
  permutedSlot n u v (fun s => reversal (w s)) 0
def transformedSecond {r : Nat} (n : Fin 6) (u v w : Fin r → Vec) : Fin r → Vec :=
  permutedSlot n u v (fun s => reversal (w s)) 1
def transformedOutput {r : Nat} (n : Fin 6) (u v w : Fin r → Vec) : Fin r → Vec :=
  fun s => reversal (permutedSlot n u v (fun t => reversal (w t)) 2 s)

theorem actual_coefficient_preservation {r : Nat} (n : Fin 6) (u v w : Fin r → Vec)
    (h : coefficientExact u v w) :
    coefficientExact (transformedFirst n u v w) (transformedSecond n u v w)
      (transformedOutput n u v w) := by
  apply (coefficient_iff_frobenius _ _ _).mpr
  have hh := frobenius_permutation n u v (fun s => reversal (w s))
    ((coefficient_iff_frobenius u v w).mp h)
  simpa only [transformedFirst, transformedSecond, transformedOutput, reversal_involution] using hh

theorem actual_quotient_preservation {r : Nat} (n : Fin 6) (u v w : Fin r → Vec)
    (h : ∀ a b : Vec, reconstructed u v w a b =
      coordinates (fromCoordinates a * fromCoordinates b)) :
    ∀ a b : Vec,
      reconstructed (transformedFirst n u v w) (transformedSecond n u v w)
        (transformedOutput n u v w) a b = coordinates (fromCoordinates a * fromCoordinates b) :=
  (genuine_quotient_iff _ _ _).mpr
    (actual_coefficient_preservation n u v w ((genuine_quotient_iff u v w).mp h))

#print axioms reversal_involution
#print axioms reversal_injective
#print axioms actual_tensor_reversal
#print axioms coefficient_iff_frobenius
#print axioms six_are_permutations
#print axioms all_permutations_listed
#print axioms frobenius_permutation
#print axioms actual_coefficient_preservation
#print axioms actual_quotient_preservation
end
end TanukiT72.FrobeniusPermutations

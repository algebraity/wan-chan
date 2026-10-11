import T_6_2.ker_a2_lower_bound.Induction
import T_6_2.monomial_slot_weights.Weights

namespace TanukiT62.KerA2Exclusions
open KerA2 UnitFirstForm
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def firstForbidden : Fin 5 → Fin 64 := ![0,4,5,6,7]
def outputForbidden : Fin 5 → Fin 64 := ![0,8,24,40,56]
def badNormalizer : Fin 5 → Fin 32 := ![0,0,10,22,31]
def normalizedBad : Fin 5 → Fin 64 := ![0,4,4,4,4]

theorem bad_normalizes : ∀ m : Fin 5,
    (precompose (badNormalizer m)).transpose.mulVec (mask (firstForbidden m)) =
      mask (normalizedBad m) := by decide +kernel

theorem bad_inactive : ∀ m : Fin 5, ¬ active (mask (normalizedBad m)) [1,2,8,16,32] := by decide

theorem support_le_length {r : Nat} (u : Fin r → Vec) : support u [1,2,8,16,32] ≤ r := by
  unfold support
  calc
    _ ≤ Fintype.card (Fin r) := Fintype.card_le_of_injective (fun s => s.val) Subtype.val_injective
    _ = r := Fintype.card_fin r

theorem ordinary_length_at_least_thirteen {r : Nat} (u v w : Fin r → Vec)
    (he : coefficientExact u v w) : 13 ≤ r :=
  (ker_a2_support_at_least_thirteen u v w he).trans (support_le_length u)

theorem no_first_forbidden (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (s : Fin 13) (m : Fin 5) : u s ≠ mask (firstForbidden m) := by
  intro hbad
  let ut : Fin 13 → Vec := fun t => (precompose (badNormalizer m)).transpose.mulVec (u t)
  let wt : Fin 13 → Vec := fun t => (compensate (badNormalizer m)).mulVec (w t)
  have het : coefficientExact ut v wt := transport_first _ _
    (normalization_tensor_identity (badNormalizer m)) u v w he
  have lower := ker_a2_support_at_least_thirteen ut v wt het
  have hs : ¬ active (ut s) [1,2,8,16,32] := by
    change ¬ active ((precompose (badNormalizer m)).transpose.mulVec (u s)) _
    rw [hbad,bad_normalizes]
    exact bad_inactive m
  have bound := RestrictionSupport.strict_support_count (fun _ : Fin 13 => True)
    (fun t => active (ut t) [1,2,8,16,32]) (fun _ _ => trivial) s trivial hs
  have hfull : Fintype.card {t : Fin 13 // True} = 13 := by simp
  change support ut [1,2,8,16,32] + 1 ≤ _ at bound
  rw [hfull] at bound
  omega

theorem no_second_forbidden (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (s : Fin 13) (m : Fin 5) : v s ≠ mask (firstForbidden m) :=
  no_first_forbidden v u w (MonomialWeights.swap_inputs u v w he) s m

def reversalIndex : Fin 5 → Fin 5 := ![0,1,3,2,4]

theorem reversal_bad : ∀ m : Fin 5,
    (fun i => mask (outputForbidden m) (MonomialWeights.rev i)) = mask (firstForbidden (reversalIndex m)) := by decide

theorem no_output_forbidden (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (s : Fin 13) (m : Fin 5) : w s ≠ mask (outputForbidden m) := by
  intro hbad
  have hh := no_first_forbidden _ _ _ (MonomialWeights.coefficient_flip u v w he) s (reversalIndex m)
  apply hh
  change (fun i => w s (MonomialWeights.rev i)) = mask (firstForbidden (reversalIndex m))
  rw [hbad,reversal_bad]

theorem mask_exclusions (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s))) :
    (∀ s m, a s ≠ firstForbidden m) ∧ (∀ s m, b s ≠ firstForbidden m) ∧
      (∀ s m, c s ≠ outputForbidden m) := by
  refine ⟨?_,?_,?_⟩
  · intro s m hm
    exact no_first_forbidden _ _ _ he s m (congrArg mask hm)
  · intro s m hm
    exact no_second_forbidden _ _ _ he s m (congrArg mask hm)
  · intro s m hm
    exact no_output_forbidden _ _ _ he s m (congrArg mask hm)

def differentWordClause (word forbidden : Fin 64) : Bool :=
  (List.ofFn (fun i : Fin 6 => if forbidden.val.testBit i.val
    then !(word.val.testBit i.val) else word.val.testBit i.val)).foldl Bool.or false

theorem differentWord_exact : ∀ word forbidden : Fin 64,
    differentWordClause word forbidden = true ↔ word ≠ forbidden := by decide +kernel

theorem packet_sound (a b c : Fin 13 → Fin 64)
    (he : coefficientExact (fun s => mask (a s)) (fun s => mask (b s)) (fun s => mask (c s))) :
    (∀ s m, differentWordClause (a s) (firstForbidden m) = true) ∧
    (∀ s m, differentWordClause (b s) (firstForbidden m) = true) ∧
    (∀ s m, differentWordClause (c s) (outputForbidden m) = true) := by
  have hh := mask_exclusions a b c he
  simp only [differentWord_exact]
  exact hh

#print axioms ordinary_length_at_least_thirteen
#print axioms bad_normalizes
#print axioms no_first_forbidden
#print axioms no_second_forbidden
#print axioms no_output_forbidden
#print axioms mask_exclusions
#print axioms differentWord_exact
#print axioms packet_sound
end
end TanukiT62.KerA2Exclusions

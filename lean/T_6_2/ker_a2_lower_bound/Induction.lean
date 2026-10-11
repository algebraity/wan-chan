import T_6_2.ker_a2_lower_bound.Rows
import T_6_2.ker_a2_lower_bound.BaseLower

open scoped BigOperators
namespace TanukiT62.KerA2
open Transport48 UnitFirstForm RestrictionSupport
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000
set_option synthInstance.maxSize 100000

def baseList : Fin 2 → List Nat := ![[1,2,8],[1,2,24]]
def parentBasis : Fin 4 → List Nat := ![[1,2,8,32],[1,2,24,32],[1,2,8,16],[1,2,8,16,32]]
def distinguishedCoordinate : Fin 4 → Fin 6 := ![5,5,4,4]
def distinguishedMask : Fin 4 → Nat := ![32,32,16,16]

def active (a : Vec) (basis : List Nat) : Prop :=
  basis.any (fun b => decide (linearEval a (natMask b) ≠ 0)) = true

instance activeDecidable (a : Vec) (basis : List Nat) : Decidable (active a basis) := by
  unfold active
  infer_instance

theorem active_iff (a : Vec) (basis : List Nat) : active a basis ↔
    ∃ b ∈ basis, linearEval a (natMask b) ≠ 0 := by
  simp [active,List.any_eq_true]

def support {r : Nat} (u : Fin r → Vec) (basis : List Nat) : Nat :=
  Fintype.card {s : Fin r // active (u s) basis}

theorem base_active : ∀ (z : Fin 2) (a : Vec), active a (baseList z) ↔
    ∃ i : Fin 3, linearEval a (mask (NativeBase.baseMask z i)) ≠ 0 := by
  intro z a
  obtain ⟨m,hm⟩ := masks_surjective a
  rw [← hm]
  clear hm a
  revert m
  fin_cases z <;> decide +kernel

theorem base_bound {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w) (z : Fin 2) :
    11 ≤ support u (baseList z) := by
  unfold support
  simp_rw [base_active]
  exact NativeBase.base_support_at_least_eleven u v w he z

theorem distinguished_member : ∀ p : Fin 4, distinguishedMask p ∈ parentBasis p := by decide

theorem distinguished_evaluation : ∀ (p : Fin 4) (a : Vec),
    linearEval a (natMask (distinguishedMask p)) = a (distinguishedCoordinate p) := by
  intro p a
  obtain ⟨m,hm⟩ := masks_surjective a
  rw [← hm]
  clear hm a
  revert m
  fin_cases p <;> decide +kernel

theorem distinguished_high : ∀ (p : Fin 4) (m : Fin 64),
    mask m (distinguishedCoordinate p) ≠ 0 → highActive p m = true := by decide +kernel

theorem parent_basis_metadata : ∀ (c : Fin 48) (p : Fin 4),
    (rows c).parentIndex = parentIndices p → (rows c).parentBasis = parentBasis p := by decide +kernel

theorem target_base_metadata : ∀ (c : Fin 48) (p : Fin 4),
    p.val < 3 → (rows c).parentIndex = parentIndices p →
      ∃ z : Fin 2, (rows c).targetBasis = baseList z := by decide +kernel

theorem target_four_metadata : ∀ c : Fin 48,
    (rows c).parentIndex = parentIndices 3 →
      ∃ p : Fin 3, (rows c).targetBasis = parentBasis p.castSucc := by decide +kernel

/-- Transported supports lower by L and omit one specified actual active term. -/
theorem lift_parent {r L : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (p : Fin 4)
    (hlower : ∀ c : Fin 48, (rows c).parentIndex = parentIndices p →
      ∀ ut vt wt : Fin r → Vec, coefficientExact ut vt wt → L ≤ support ut (rows c).targetBasis) :
    L+1 ≤ support u (parentBasis p) := by
  have ht : tensor (distinguishedCoordinate p) 0 (distinguishedCoordinate p) ≠ 0 := by
    have hh : ∀ i : Fin 6, tensor i 0 i ≠ 0 := by decide
    exact hh _
  obtain ⟨s,hs⟩ := coefficient_active_exists u v w he _ 0 _ ht
  obtain ⟨m,hm⟩ := masks_surjective (u s)
  have hhigh : highActive p m = true := by
    apply distinguished_high
    rw [hm]
    exact hs
  obtain ⟨c,hcp,hvanish⟩ := field_selected_cover p m hhigh
  let ut : Fin r → Vec := fun t => (unpack (rows c).first).transpose.mulVec (u t)
  let vt : Fin r → Vec := fun t => (unpack (rows c).second).transpose.mulVec (v t)
  let wt : Fin r → Vec := fun t => (unpack (rows c).output).mulVec (w t)
  have het : coefficientExact ut vt wt := transport_exact _ _ _ (rows_tensor_identity c) u v w he
  have hl : L ≤ support ut (rows c).targetBasis := hlower c hcp ut vt wt het
  let P : Fin r → Prop := fun t => active (u t) (parentBasis p)
  let Q : Fin r → Prop := fun t => active (ut t) (rows c).targetBasis
  have hsub : ∀ t, Q t → P t := by
    intro t ht
    rcases (active_iff _ _).mp ht with ⟨a,ha,hu⟩
    have hd : linearEval (u t) ((unpack (rows c).first).mulVec (natMask a)) ≠ 0 := by
      change linearEval ((unpack (rows c).first).transpose.mulVec (u t)) (natMask a) ≠ 0 at hu
      rw [transpose_eval] at hu
      exact hu
    have hp := field_support c (u t) ⟨a,ha,hd⟩
    rw [parent_basis_metadata c p hcp] at hp
    exact (active_iff _ _).mpr hp
  have hPs : P s := by
    apply (active_iff _ _).mpr
    refine ⟨distinguishedMask p,distinguished_member p,?_⟩
    rw [distinguished_evaluation]
    exact hs
  have hQs : ¬ Q s := by
    intro hq
    rcases (active_iff _ _).mp hq with ⟨a,ha,hu⟩
    have hv := hvanish a ha
    rw [hm] at hv
    change linearEval ((unpack (rows c).first).transpose.mulVec (u s)) (natMask a) ≠ 0 at hu
    rw [transpose_eval,hv] at hu
    exact hu rfl
  exact lift_support_bound P Q hsub s hPs hQs hl

theorem four_space_bound {r : Nat} (u v w : Fin r → Vec) (he : coefficientExact u v w)
    (p : Fin 3) : 12 ≤ support u (parentBasis p.castSucc) := by
  apply lift_parent u v w he p.castSucc
  intro c hc ut vt wt het
  obtain ⟨z,hz⟩ := target_base_metadata c p.castSucc (by exact p.isLt) hc
  rw [hz]
  exact base_bound ut vt wt het z

theorem ker_a2_support_at_least_thirteen {r : Nat} (u v w : Fin r → Vec)
    (he : coefficientExact u v w) : 13 ≤ support u [1,2,8,16,32] := by
  change 13 ≤ support u (parentBasis 3)
  apply lift_parent u v w he 3
  intro c hc ut vt wt het
  obtain ⟨p,hp⟩ := target_four_metadata c hc
  rw [hp]
  exact four_space_bound ut vt wt het p

#print axioms base_bound
#print axioms lift_parent
#print axioms four_space_bound
#print axioms ker_a2_support_at_least_thirteen
end
end TanukiT62.KerA2

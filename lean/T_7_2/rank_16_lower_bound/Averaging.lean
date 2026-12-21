import T_7_2.rank_16_lower_bound.Support

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

instance {n : Nat} (c h : Coordinates n) : Decidable (KernelActive c h) := by
  unfold KernelActive
  infer_instance

theorem card_as_sum {A : Type*} [Fintype A] (p : A → Prop) [DecidablePred p] :
    Fintype.card {s : A // p s} = ∑ s : A, if p s then 1 else 0 := by
  rw [Fintype.card_subtype, Finset.card_eq_sum_ones, Finset.sum_filter]

abbrev NonzeroCoordinates (n : Nat) := {h : Coordinates n // h ≠ 0}

theorem kernel_active_count {n : Nat} (c : Coordinates n) :
    (∑ h : NonzeroCoordinates n, if KernelActive c h.val then 1 else 0) =
      (2 ^ n - 2) * (if c ≠ 0 then 1 else 0) := by
  classical
  rw [← card_as_sum]
  by_cases hc : c = 0
  · simp [hc, KernelActive, dot]
  · let e : {h : NonzeroCoordinates n // KernelActive c h.val} ≃
        {h : Coordinates n // h ≠ 0 ∧ h ≠ c} :=
      { toFun := fun h => ⟨h.val.val,
          h.val.property, ((kernel_active_exact c h.val.val h.val.property).mp h.property).2.symm⟩
        invFun := fun h => ⟨⟨h.val, h.property.1⟩,
          (kernel_active_exact c h.val h.property.1).mpr ⟨hc, h.property.2.symm⟩⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    rw [Fintype.card_congr e, two_excluded_card c hc]
    simp only [hc, ne_eq, not_false_eq_true, ↓reduceIte, mul_one]

def coordinateSupport {n r : Nat} (c : Fin r → Coordinates n) : Nat :=
  Fintype.card {s : Fin r // c s ≠ 0}
def hyperplaneSupport {n r : Nat} (c : Fin r → Coordinates n) (h : NonzeroCoordinates n) : Nat :=
  Fintype.card {s : Fin r // KernelActive (c s) h.val}

theorem hyperplane_support_sum {n r : Nat} (c : Fin r → Coordinates n) :
    (∑ h : NonzeroCoordinates n, hyperplaneSupport c h) =
      (2 ^ n - 2) * coordinateSupport c := by
  classical
  simp only [hyperplaneSupport, coordinateSupport, card_as_sum]
  rw [Finset.sum_comm]
  simp_rw [kernel_active_count]
  rw [Finset.mul_sum]

theorem hyperplane_average {n r bound : Nat} (c : Fin r → Coordinates n)
    (lower : NonzeroCoordinates n → Nat)
    (hl : ∀ h, lower h ≤ hyperplaneSupport c h)
    (hb : (2 ^ n - 2) * (bound - 1) < ∑ h, lower h) :
    bound ≤ coordinateSupport c := by
  have hs := Finset.sum_le_sum (fun h (_ : h ∈ (Finset.univ : Finset (NonzeroCoordinates n))) => hl h)
  rw [hyperplane_support_sum] at hs
  by_contra hn
  have hx : coordinateSupport c ≤ bound - 1 := by omega
  have hm := Nat.mul_le_mul_left (2 ^ n - 2) hx
  omega

#print axioms kernel_active_count
#print axioms hyperplane_support_sum
#print axioms hyperplane_average
end
end TanukiT72.InternalRank16

import T_7_2.contraction_support.Minors
import T_6_2.square_zero_pencil_bound.Pencil

open scoped BigOperators
namespace TanukiT72.InternalRank16
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

abbrev Coordinates (n : Nat) := Fin n → F2
def dot {n : Nat} (c z : Coordinates n) : F2 := ∑ i : Fin n, c i * z i
def KernelActive {n : Nat} (c h : Coordinates n) : Prop :=
  ∃ z : Coordinates n, dot h z = 0 ∧ dot c z ≠ 0

theorem binary_values : ∀ a : F2, a = 0 ∨ a = 1 := by decide
theorem sum_zero_iff : ∀ a b : F2, a + b = 0 ↔ a = b := by decide
theorem double_zero : ∀ a : F2, a + a = 0 := by decide

theorem dot_add {n : Nat} (c x y : Coordinates n) : dot c (x + y) = dot c x + dot c y := by
  simp [dot, mul_add, Finset.sum_add_distrib]
theorem dot_smul {n : Nat} (c x : Coordinates n) (a : F2) : dot c (a • x) = a * dot c x := by
  simp only [dot, Pi.smul_apply, smul_eq_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  ac_rfl
theorem dot_single {n : Nat} (c : Coordinates n) (i : Fin n) : dot c (Pi.single i 1) = c i := by
  simp [dot, Pi.single_apply, mul_ite]

theorem annihilator_exact {n : Nat} (c h : Coordinates n) (hh : h ≠ 0) :
    (∀ z : Coordinates n, dot h z = 0 → dot c z = 0) ↔ c = 0 ∨ c = h := by
  constructor
  · intro hc
    have hj : ∃ j : Fin n, h j = 1 := by
      by_contra hn
      push_neg at hn
      apply hh
      funext i
      rcases binary_values (h i) with hz | ho
      · exact hz
      · exact False.elim (hn i ho)
    obtain ⟨j, hj⟩ := hj
    have hm : ∀ i : Fin n, c i = h i * c j := by
      intro i
      have hker : dot h (Pi.single i 1 + h i • Pi.single j 1) = 0 := by
        rw [dot_add, dot_single, dot_smul, dot_single, hj, mul_one]
        exact double_zero _
      have he := hc _ hker
      rw [dot_add, dot_single, dot_smul, dot_single] at he
      exact (sum_zero_iff _ _).mp he
    rcases binary_values (c j) with hz | ho
    · left
      funext i
      change c i = 0
      simpa only [hz, mul_zero] using hm i
    · right
      funext i
      simpa only [ho, mul_one] using hm i
  · rintro (rfl | rfl) z hz
    · simp [dot]
    · exact hz

theorem kernel_active_exact {n : Nat} (c h : Coordinates n) (hh : h ≠ 0) :
    KernelActive c h ↔ c ≠ 0 ∧ c ≠ h := by
  have he := annihilator_exact c h hh
  classical
  simpa only [KernelActive, not_or, not_forall, not_imp, not_not, exists_prop] using not_congr he

theorem coordinate_card (n : Nat) : Fintype.card (Coordinates n) = 2 ^ n := by
  simp [Coordinates, Fintype.card_fun, ZMod.card]

theorem two_excluded_card {n : Nat} (c : Coordinates n) (hc : c ≠ 0) :
    Fintype.card {h : Coordinates n // h ≠ 0 ∧ h ≠ c} = 2 ^ n - 2 := by
  classical
  rw [Fintype.card_subtype]
  have hf : Finset.univ.filter (fun h : Coordinates n => h ≠ 0 ∧ h ≠ c) =
      (Finset.univ.erase 0).erase c := by
    ext h
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_erase]
    tauto
  rw [hf, Finset.card_erase_of_mem (by simp [hc]),
    Finset.card_erase_of_mem (Finset.mem_univ 0), Finset.card_univ, coordinate_card]
  omega

#print axioms annihilator_exact
#print axioms kernel_active_exact
#print axioms coordinate_card
#print axioms two_excluded_card
end
end TanukiT72.InternalRank16

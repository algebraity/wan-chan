import T_7_2.bilateral_socle_normalization.Core

open scoped BigOperators
namespace TanukiT72.BilateralSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

def inactive (u v w : Fin 17 → Vec) (s : Fin 17) : Prop :=
  2 ≤ s.val ∧ (u s = 0 ∨ v s = 0 ∨ w s = 0)

instance inactiveDecidable (u v w : Fin 17 → Vec) (s : Fin 17) : Decidable (inactive u v w s) := by
  unfold inactive
  infer_instance

def cleanFirst (u v w : Fin 17 → Vec) (s : Fin 17) : Vec :=
  if inactive u v w s then mask 1 else u s
def cleanSecond (u v w : Fin 17 → Vec) (s : Fin 17) : Vec :=
  if inactive u v w s then mask 1 else v s
def cleanOutput (u v w : Fin 17 → Vec) (s : Fin 17) : Vec :=
  if inactive u v w s then 0 else w s

theorem clean_product (u v w : Fin 17 → Vec) (s : Fin 17) (i j k : Fin 7) :
    cleanFirst u v w s i * cleanSecond u v w s j * cleanOutput u v w s k =
      u s i * v s j * w s k := by
  by_cases h : inactive u v w s
  · rcases h.2 with hu | hv | hw
    · simp [cleanFirst, cleanSecond, cleanOutput, h, hu]
    · simp [cleanFirst, cleanSecond, cleanOutput, h, hv]
    · simp [cleanFirst, cleanSecond, cleanOutput, h, hw]
  · simp [cleanFirst, cleanSecond, cleanOutput, h]

theorem clean_exact (u v w : Fin 17 → Vec) (h : coefficientExact u v w) :
    coefficientExact (cleanFirst u v w) (cleanSecond u v w) (cleanOutput u v w) := by
  intro i j k
  simp_rw [clean_product]
  exact h i j k

theorem clean_fixed (u v w : Fin 17 → Vec) :
    cleanFirst u v w 0 = u 0 ∧ cleanSecond u v w 0 = v 0 ∧ cleanOutput u v w 0 = w 0 ∧
      cleanFirst u v w 1 = u 1 ∧ cleanSecond u v w 1 = v 1 ∧ cleanOutput u v w 1 = w 1 := by
  simp [cleanFirst, cleanSecond, cleanOutput, inactive]

theorem clean_tail (u v w : Fin 17 → Vec)
    (ht : ∀ s : Fin 15, u s.succ.succ 6 = 0 ∧ v s.succ.succ 6 = 0) :
    ∀ s : Fin 15,
      cleanFirst u v w s.succ.succ 6 = 0 ∧ cleanSecond u v w s.succ.succ 6 = 0 ∧
      cleanFirst u v w s.succ.succ ≠ 0 ∧ cleanSecond u v w s.succ.succ ≠ 0 := by
  intro s
  have hlo : 2 ≤ s.succ.succ.val := by simp
  have hm : mask 1 6 = 0 := by decide +kernel
  have hn : mask 1 ≠ 0 := by decide +kernel
  by_cases h : inactive u v w s.succ.succ
  · simp only [cleanFirst, cleanSecond, if_pos h, hm, hn, ne_eq, not_false_eq_true, and_self]
  · have hu : u s.succ.succ ≠ 0 := by
      intro hu
      exact h ⟨hlo, Or.inl hu⟩
    have hv : v s.succ.succ ≠ 0 := by
      intro hv
      exact h ⟨hlo, Or.inr (Or.inl hv)⟩
    simpa only [cleanFirst, cleanSecond, if_neg h] using
      And.intro (ht s).1 (And.intro (ht s).2 (And.intro hu hv))

#print axioms clean_exact
#print axioms clean_fixed
#print axioms clean_tail
end
end TanukiT72.BilateralSocle

import T_6_2.unit_first_form_normalization.Normalization

open scoped BigOperators
namespace TanukiT62.CanonicalSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

def dropTop (a : Vec) : Vec := fun i => if i = 5 then 0 else a i

def canonicalFirst (u : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (mask 32) (fun s : Fin 12 => dropTop (u s.succ))
def canonicalSecond (v : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (mask 1) (fun s : Fin 12 => v s.succ)
def canonicalOutput (w : Fin 13 → Vec) : Fin 13 → Vec :=
  Fin.cases (mask 32) (fun s : Fin 12 => w s.succ)

theorem mask32_low : ∀ i : Fin 6, i ≠ 5 → mask 32 i = 0 := by decide

theorem socle_slice : ∀ j k : Fin 6, mask 1 j * mask 32 k = tensor 5 j k := by decide

theorem canonical_exact (u v w : Fin 13 → Vec) (he : coefficientExact u v w)
    (h0 : u 0 = mask 32) :
    coefficientExact (canonicalFirst u) (canonicalSecond v) (canonicalOutput w) := by
  intro i j k
  rw [Fin.sum_univ_succ]
  by_cases hi : i = 5
  · subst i
    simp only [canonicalFirst, canonicalSecond, canonicalOutput, Fin.cases_zero,
      Fin.cases_succ, dropTop, ↓reduceIte, zero_mul, mul_zero, Finset.sum_const_zero,
      add_zero]
    have hm : mask 32 5 = 1 := by decide
    rw [hm,one_mul]
    exact socle_slice j k
  · have hh := he i j k
    rw [Fin.sum_univ_succ,h0,mask32_low i hi] at hh
    simpa only [canonicalFirst, canonicalSecond, canonicalOutput, Fin.cases_zero,
      Fin.cases_succ, dropTop, if_neg hi, mask32_low i hi, zero_mul, zero_add] using hh

theorem canonical_conditions (u v w : Fin 13 → Vec) :
    canonicalFirst u 0 = mask 32 ∧ canonicalSecond v 0 = mask 1 ∧
      canonicalOutput w 0 = mask 32 ∧ ∀ s : Fin 12, canonicalFirst u s.succ 5 = 0 := by
  simp [canonicalFirst,canonicalSecond,canonicalOutput,dropTop]

#print axioms canonical_exact
#print axioms canonical_conditions
end
end TanukiT62.CanonicalSocle

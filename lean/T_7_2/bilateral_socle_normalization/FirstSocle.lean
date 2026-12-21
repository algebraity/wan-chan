import T_7_2.bilateral_socle_normalization.Unit

open scoped BigOperators
namespace TanukiT72.CanonicalSocle
open UnitFirstForm
noncomputable section
set_option maxHeartbeats 0

def dropTop (a : Vec) : Vec := fun i => if i = 6 then 0 else a i

def canonicalFirst (u : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (mask 64) (fun s : Fin 16 => dropTop (u s.succ))
def canonicalSecond (v : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (mask 1) (fun s : Fin 16 => v s.succ)
def canonicalOutput (w : Fin 17 → Vec) : Fin 17 → Vec :=
  Fin.cases (mask 64) (fun s : Fin 16 => w s.succ)

theorem mask64_low : ∀ i : Fin 7, i ≠ 6 → mask 64 i = 0 := by decide

theorem socle_slice : ∀ j k : Fin 7, mask 1 j * mask 64 k = tensor 6 j k := by decide

theorem canonical_exact (u v w : Fin 17 → Vec) (he : coefficientExact u v w)
    (h0 : u 0 = mask 64) :
    coefficientExact (canonicalFirst u) (canonicalSecond v) (canonicalOutput w) := by
  intro i j k
  rw [Fin.sum_univ_succ]
  by_cases hi : i = 6
  · subst i
    simp only [canonicalFirst, canonicalSecond, canonicalOutput, Fin.cases_zero,
      Fin.cases_succ, dropTop, ↓reduceIte, zero_mul, mul_zero, Finset.sum_const_zero,
      add_zero]
    have hm : mask 64 6 = 1 := by decide
    rw [hm,one_mul]
    exact socle_slice j k
  · have hh := he i j k
    rw [Fin.sum_univ_succ,h0,mask64_low i hi] at hh
    simpa only [canonicalFirst, canonicalSecond, canonicalOutput, Fin.cases_zero,
      Fin.cases_succ, dropTop, if_neg hi, mask64_low i hi, zero_mul, zero_add] using hh

theorem canonical_conditions (u v w : Fin 17 → Vec) :
    canonicalFirst u 0 = mask 64 ∧ canonicalSecond v 0 = mask 1 ∧
      canonicalOutput w 0 = mask 64 ∧ ∀ s : Fin 16, canonicalFirst u s.succ 6 = 0 := by
  simp [canonicalFirst,canonicalSecond,canonicalOutput,dropTop]

#print axioms canonical_exact
#print axioms canonical_conditions
end
end TanukiT72.CanonicalSocle

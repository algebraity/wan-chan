import T_7_2.ordinary_slice_space_compression.Core

open scoped BigOperators
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]

/-- Replacing an exact subformula preserves the whole common coefficient array. -/
theorem replace_exact {r t m : Nat} (T P : A → B → C → F2)
    (a : Fin r → A → F2) (b : Fin r → B → F2) (c : Fin r → C → F2)
    (ar : Fin t → A → F2) (br : Fin t → B → F2) (cr : Fin t → C → F2)
    (an : Fin m → A → F2) (bn : Fin m → B → F2) (cn : Fin m → C → F2)
    (hf : Exact T (Fin.append a ar) (Fin.append b br) (Fin.append c cr))
    (hp : Exact P a b c) (hn : Exact P an bn cn) :
    Exact T (Fin.append an ar) (Fin.append bn br) (Fin.append cn cr) := by
  intro i j k
  have he := hf i j k
  rw [Fin.sum_univ_add] at he ⊢
  simp only [Fin.append_left,Fin.append_right] at he ⊢
  rw [hn i j k,← hp i j k]
  exact he

theorem compress_subformula {r t n : Nat} (T P : A → B → C → F2)
    (a : Fin r → A → F2) (b : Fin r → B → F2) (c : Fin r → C → F2)
    (ar : Fin t → A → F2) (br : Fin t → B → F2) (cr : Fin t → C → F2)
    (hf : Exact T (Fin.append a ar) (Fin.append b br) (Fin.append c cr))
    (hp : Exact P a b c) (hn : OrdinaryBound P n) : OrdinaryBound T (n+t) := by
  obtain ⟨m,hm,an,bn,cn,he⟩ := hn
  exact ⟨m+t,Nat.add_le_add_right hm t,_,_,_,
    replace_exact T P a b c ar br cr an bn cn hf hp he⟩

/-- For the actual multiplication tensor, the replacement still computes every
    product in the verified polynomial quotient. -/
theorem replace_genuine_quotient {r t m : Nat} (P : Fin 7 → Fin 7 → Fin 7 → F2)
    (a b c : Fin r → Vec) (ar br cr : Fin t → Vec) (an bn cn : Fin m → Vec)
    (hf : TanukiT72.coefficientExact (Fin.append a ar) (Fin.append b br) (Fin.append c cr))
    (hp : Exact P a b c) (hn : Exact P an bn cn) :
    TanukiT72.coefficientExact (Fin.append an ar) (Fin.append bn br) (Fin.append cn cr) ∧
      ∀ u v : Vec, reconstructed (Fin.append an ar) (Fin.append bn br) (Fin.append cn cr) u v=
        coordinates (fromCoordinates u*fromCoordinates v) := by
  have he := replace_exact TanukiT72.tensor P a b c ar br cr an bn cn hf hp hn
  refine ⟨he,?_⟩
  intro u v
  exact (coefficient_sound _ _ _ he u v).trans (quotient_multiplication u v).symm

#print axioms replace_exact
#print axioms compress_subformula
#print axioms replace_genuine_quotient
end
end TanukiT72.OrdinarySliceSpaceCompression

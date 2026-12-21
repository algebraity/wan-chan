import sl3_F_2.flag_near5_exclusion18.BooleanPolynomials

namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- A certified XOR pivot row recovers its actual coordinate from the
remaining coordinates. This is a necessary-direction statement. -/
theorem pivot_recovery {n : ℕ} (v : Fin n → F2) (rows rhs refs : List ℕ)
    (p : Fin n) (tail : Fin n → F2)
    (hrow : vec n (xorRows rows refs)=Pi.single p 1+tail)
    (h : ∀ i∈refs,rowEquation v (rows.getD i 0) (rhs.getD i 0)) :
    v p=bitF (xorRows rhs refs) 0+tail ⬝ᵥ v := by
  have he := combine_rows v rows rhs refs h
  unfold rowEquation at he
  rw [hrow,add_dotProduct,single_dotProduct,one_mul] at he
  have hf : ∀ a b c : F2,a+b=c → a=c+b := by decide +kernel
  exact hf _ _ _ he

def freeCoefficients {n f : ℕ} (freeAt : Fin f → Fin n) (c : Fin f → F2) : Fin n → F2 :=
  ∑ j,Pi.single (freeAt j) (c j)

theorem freeCoefficients_dot {n f : ℕ} (freeAt : Fin f → Fin n) (c : Fin f → F2) (v : Fin n → F2) :
    freeCoefficients freeAt c ⬝ᵥ v=∑ j,c j*v (freeAt j) := by
  rw [freeCoefficients,sum_dotProduct]
  apply sum_congr rfl
  intro j _
  exact single_dotProduct _ _ _

/-- Static source-XOR and coefficient identities suffice to express every
actual solution through its own free coordinates. No surjectivity, RREF
completeness or kernel enumeration is assumed. -/
theorem source_affine_recovery {n f : ℕ} (v : Fin n → F2)
    (rows rhs : List ℕ) (refs : Fin n → List ℕ) (freeAt : Fin f → Fin n)
    (base : Fin n → F2) (A : Matrix (Fin n) (Fin f) F2)
    (hrows : ∀ i,vec n (xorRows rows (refs i))=Pi.single i 1+freeCoefficients freeAt (A i))
    (hrhs : ∀ i,bitF (xorRows rhs (refs i)) 0=base i)
    (h : ∀ i,∀ j∈refs i,rowEquation v (rows.getD j 0) (rhs.getD j 0)) :
    v=base+A*ᵥ(fun j => v (freeAt j)) := by
  funext i
  have hv := pivot_recovery v rows rhs (refs i) i (freeCoefficients freeAt (A i)) (hrows i) (h i)
  rw [hrhs i,freeCoefficients_dot] at hv
  exact hv

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.source_affine_recovery

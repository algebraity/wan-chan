import sl3_F_2.flag_near5_exclusion18.MatrixMinors

namespace Sl3Rank.BinaryMinor
open Matrix Finset Bits CodeTightDomains
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Constant plus a finite list of binary linear monomials. -/
def linearTerms {n : ℕ} (a : Fin n → F2) (indices : List (Fin n)) : Terms n :=
  indices.flatMap fun i => if a i=0 then [] else [{i}]

def affineTerms {n : ℕ} (base : F2) (a : Fin n → F2) : Terms n :=
  (if base=0 then [] else [∅])++linearTerms a (List.finRange n)

theorem evaluate_linearTerms {n : ℕ} (a : Fin n → F2) (indices : List (Fin n)) (v : Fin n → F2) :
    evaluate (linearTerms a indices) v=(indices.map fun i => a i*v i).sum := by
  induction indices with
  | nil => rfl
  | cons i is ih =>
    have hf : ∀ c : F2,c≠0 → c=1 := by decide +kernel
    by_cases hz : a i=0
    · simpa [linearTerms,evaluate,monomial,hz] using ih
    · have hone := hf _ hz
      simpa [linearTerms,evaluate,monomial,hone] using congrArg (fun z : F2 => v i+z) ih

theorem evaluate_affineTerms {n : ℕ} (base : F2) (a : Fin n → F2) (v : Fin n → F2) :
    evaluate (affineTerms base a) v=base+a ⬝ᵥ v := by
  have hbase : evaluate (if base=0 then [] else [∅] : Terms n) v=base := by
    by_cases hz : base=0
    · simp [hz,evaluate]
    · have hf : ∀ c : F2,c≠0 → c=1 := by decide +kernel
      have ho := hf base hz
      simp [ho,evaluate,monomial]
  rw [affineTerms,evaluate_append,hbase,evaluate_linearTerms]
  congr 1

/-- A source-XOR certificate recovers an arbitrary linear readout, without
assuming all coordinates have already been normalized. -/
theorem readout_recovery {n : ℕ} (v : Fin n → F2) (rows rhs refs : List ℕ)
    (readout tail : Fin n → F2)
    (hrow : vec n (xorRows rows refs)=readout+tail)
    (h : ∀ i∈refs,rowEquation v (rows.getD i 0) (rhs.getD i 0)) :
    readout ⬝ᵥ v=bitF (xorRows rhs refs) 0+tail ⬝ᵥ v := by
  have he := combine_rows v rows rhs refs h
  unfold rowEquation at he
  rw [hrow,add_dotProduct] at he
  have hf : ∀ a b c : F2,a+b=c → a=c+b := by decide +kernel
  exact hf _ _ _ he

theorem affine_readout {n f : ℕ} (v : Fin n → F2) (rows rhs refs : List ℕ)
    (readout : Fin n → F2) (freeAt : Fin f → Fin n) (base : F2) (a : Fin f → F2)
    (hrow : vec n (xorRows rows refs)=readout+freeCoefficients freeAt a)
    (hrhs : bitF (xorRows rhs refs) 0=base)
    (h : ∀ i∈refs,rowEquation v (rows.getD i 0) (rhs.getD i 0)) :
    readout ⬝ᵥ v=evaluate (affineTerms base a) (fun j => v (freeAt j)) := by
  have he := readout_recovery v rows rhs refs readout (freeCoefficients freeAt a) hrow h
  rw [hrhs,freeCoefficients_dot] at he
  rw [evaluate_affineTerms]
  exact he

end Sl3Rank.BinaryMinor
#print axioms Sl3Rank.BinaryMinor.affine_readout

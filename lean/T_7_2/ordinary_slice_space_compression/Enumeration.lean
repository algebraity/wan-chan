import T_7_2.ordinary_slice_space_compression.Core
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators
open Module
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
variable {B C : Type*} [Fintype B] [Fintype C]

/-- The exact binary matrix rank-one census used by the finite test. -/
theorem rank_one_iff_rows (D : Mat B C) :
    RankOne D ↔ D≠0 ∧ ∃ c : C → F2, c≠0 ∧ ∀ j, D j=0 ∨ D j=c := by
  constructor
  · intro h
    obtain ⟨b,c,hb,hc,he⟩ := dyad_factors_nonzero h
    refine ⟨h.1,c,hc,?_⟩
    intro j
    rcases ResidualConstantSliceExtraction.binary_zero_or_one (b j) with hj|hj
    · left
      funext k
      simp [he,dyad,hj]
    · right
      funext k
      simp [he,dyad,hj]
  · rintro ⟨hn,c,hc,hr⟩
    let b : B → F2 := fun j => if D j=c then 1 else 0
    refine ⟨hn,b,c,?_⟩
    ext j k
    by_cases he : D j=c
    · simp [dyad,b,he]
    · have hz : D j=0 := (hr j).resolve_right he
      change D j k=(if D j=c then 1 else 0)*c k
      rw [if_neg he]
      simp [hz]

/-- All binary coefficient lists, at exactly the little-endian natural addresses. -/
def wordCoefficients {d : Nat} (z : Fin (2^d)) : Fin d → F2 :=
  fun i => (finFunctionFinEquiv.symm z) i

theorem word_bit {d : Nat} (z : Fin (2^d)) (i : Fin d) :
    wordCoefficients z i=(if z.val.testBit i.val then (1 : F2) else 0) := by
  change (⟨z.val / 2^i.val % 2, Nat.mod_lt _ (by decide)⟩ : Fin 2)=_
  rw [Nat.testBit_eq_decide_div_mod_eq]
  have ht := Nat.mod_lt (z.val / 2^i.val) (by decide : 0<2)
  by_cases h : z.val / 2^i.val % 2=1
  · simp [h]
  · have hz : z.val / 2^i.val % 2=0 := by omega
    simp [h,hz]

theorem words_exhaustive {d : Nat} (c : Fin d → F2) :
    ∃ z : Fin (2^d), wordCoefficients z=c := by
  refine ⟨finFunctionFinEquiv c,?_⟩
  exact finFunctionFinEquiv.symm_apply_apply c

theorem words_injective {d : Nat} : Function.Injective (@wordCoefficients d) := by
  intro z t h
  exact finFunctionFinEquiv.symm.injective h

def basisWord {d : Nat} {V : Type*} [AddCommGroup V] [Module F2 V]
    (b : Basis (Fin d) F2 V) (z : Fin (2^d)) : V := ∑ i, wordCoefficients z i • b i

theorem basis_words_exhaustive {d : Nat} {V : Type*} [AddCommGroup V] [Module F2 V]
    (b : Basis (Fin d) F2 V) (v : V) : ∃ z : Fin (2^d), basisWord b z=v := by
  obtain ⟨z,hz⟩ := words_exhaustive (fun i => b.repr v i)
  refine ⟨z,?_⟩
  simpa only [basisWord,hz] using b.sum_repr v

theorem basis_words_injective {d : Nat} {V : Type*} [AddCommGroup V] [Module F2 V]
    (b : Basis (Fin d) F2 V) : Function.Injective (basisWord b) := by
  intro z t h
  apply words_injective
  funext i
  have he := congrArg (fun v => b.repr v i) h
  simpa [basisWord,Finsupp.single_apply] using he

theorem basis_zero_word {d : Nat} {V : Type*} [AddCommGroup V] [Module F2 V]
    (b : Basis (Fin d) F2 V) : basisWord b 0=0 := by
  simp [basisWord,word_bit]

theorem basis_nonzero_word {d : Nat} {V : Type*} [AddCommGroup V] [Module F2 V]
    (b : Basis (Fin d) F2 V) (z : Fin (2^d)) : basisWord b z≠0 ↔ z≠0 := by
  rw [← basis_zero_word b]
  exact (basis_words_injective b).ne_iff

/-- The finite rank-one census has exactly the same span as the mathematical closure. -/
theorem census_closure {d : Nat} (X : Submodule F2 (Mat B C))
    (b : Basis (Fin d) F2 X) :
    Submodule.span F2 {D : Mat B C | ∃ z : Fin (2^d), z≠0 ∧
      (↑(basisWord b z) : Mat B C)=D ∧ RankOne D}=rankOneClosure X := by
  congr 1
  ext D
  constructor
  · rintro ⟨z,hz,he,hD⟩
    exact ⟨he ▸ (basisWord b z).property,hD⟩
  · rintro ⟨hX,hD⟩
    obtain ⟨z,hz⟩ := basis_words_exhaustive b ⟨D,hX⟩
    refine ⟨z,?_,congrArg Subtype.val hz,hD⟩
    apply (basis_nonzero_word b z).mp
    rw [hz]
    intro hd
    exact hD.1 (congrArg Subtype.val hd)

#print axioms rank_one_iff_rows
#print axioms word_bit
#print axioms words_exhaustive
#print axioms basis_words_exhaustive
#print axioms basis_words_injective
#print axioms census_closure
end
end TanukiT72.OrdinarySliceSpaceCompression

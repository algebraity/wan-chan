import T_7_2.residual_constant_slice_extraction.Extraction
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.StrongRankCondition
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Field.ZMod

open scoped BigOperators
open Module
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩

variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]
abbrev Mat (B C : Type*) := Matrix B C F2
def dyad (b : B → F2) (c : C → F2) : Mat B C := fun j k => b j*c k
def RankOne (D : Mat B C) : Prop := D≠0 ∧ ∃ b c, D=dyad b c
abbrev rankOneClosure (X : Submodule F2 (Mat B C)) : Submodule F2 (Mat B C) :=
  Submodule.span F2 {D | D∈X ∧ RankOne D}
def sliceSpace (T : A → B → C → F2) : Submodule F2 (Mat B C) :=
  Submodule.span F2 (Set.range T)
def dimension (T : A → B → C → F2) : Nat := finrank F2 (sliceSpace T)
def Exact {S : Type*} [Fintype S] (T : A → B → C → F2)
    (a : S → A → F2) (b : S → B → F2) (c : S → C → F2) : Prop :=
  ResidualConstantSliceExtraction.Exact T a b c
def OrdinaryBound (T : A → B → C → F2) (n : Nat) : Prop :=
  ∃ r : Nat, r≤n ∧ ∃ a : Fin r → A → F2, ∃ b : Fin r → B → F2,
    ∃ c : Fin r → C → F2, Exact T a b c
def formulaSpace {S : Type*} (b : S → B → F2) (c : S → C → F2) :
    Submodule F2 (Mat B C) := Submodule.span F2 (Set.range (fun s => dyad (b s) (c s)))

theorem closure_le (X : Submodule F2 (Mat B C)) : rankOneClosure X≤X := by
  apply Submodule.span_le.mpr
  intro D hD
  exact hD.1

theorem closure_mono {X Y : Submodule F2 (Mat B C)} (h : X≤Y) :
    rankOneClosure X≤rankOneClosure Y := by
  apply Submodule.span_mono
  intro D hD
  exact ⟨h hD.1,hD.2⟩

theorem dyad_factors_nonzero {D : Mat B C} (h : RankOne D) :
    ∃ b : B → F2, ∃ c : C → F2, b≠0 ∧ c≠0 ∧ D=dyad b c := by
  obtain ⟨b,c,he⟩ := h.2
  refine ⟨b,c,?_,?_,he⟩
  · intro hb
    apply h.1
    rw [he,hb]
    ext j k
    simp [dyad]
  · intro hc
    apply h.1
    rw [he,hc]
    ext j k
    simp [dyad]

theorem formula_space_closed {S : Type*} (b : S → B → F2) (c : S → C → F2) :
    rankOneClosure (formulaSpace b c)=formulaSpace b c := by
  apply le_antisymm (closure_le _)
  apply Submodule.span_le.mpr
  rintro D ⟨s,rfl⟩
  change dyad (b s) (c s)∈rankOneClosure (formulaSpace b c)
  by_cases hz : dyad (b s) (c s)=0
  · rw [hz]
    exact Submodule.zero_mem _
  · exact Submodule.subset_span ⟨Submodule.subset_span ⟨s,rfl⟩,hz,⟨b s,c s,rfl⟩⟩

theorem formula_contains_slices {S : Type*} [Fintype S]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) (h : Exact T a b c) : sliceSpace T≤formulaSpace b c := by
  apply Submodule.span_le.mpr
  rintro D ⟨i,rfl⟩
  have he : (∑ s, a s i • dyad (b s) (c s))=T i := by
    ext j k
    simpa only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, dyad, mul_assoc] using h i j k
  rw [← he]
  exact Submodule.sum_mem _ (fun s _ => Submodule.smul_mem _ _
    (Submodule.subset_span ⟨s,rfl⟩))

theorem formula_dimension_le {S : Type*} [Fintype S]
    (b : S → B → F2) (c : S → C → F2) :
    finrank F2 (formulaSpace b c)≤Fintype.card S := finrank_range_le_card _

theorem flattening_lower {r : Nat} (T : A → B → C → F2)
    (a : Fin r → A → F2) (b : Fin r → B → F2) (c : Fin r → C → F2)
    (h : Exact T a b c) : dimension T≤r := by
  exact (Submodule.finrank_mono (formula_contains_slices T a b c h)).trans
    (by simpa using formula_dimension_le b c)

/-- Extract a basis of actual nonzero dyads and reconstruct every slice in that
    basis. The first factors are the actual coefficients of these reconstructions. -/
theorem construct_from_closure (T : A → B → C → F2)
    (X : Submodule F2 (Mat B C)) (h : sliceSpace T≤rankOneClosure X) :
    OrdinaryBound T (finrank F2 (rankOneClosure X)) := by
  classical
  obtain ⟨D,hD,hspan,hli⟩ := Submodule.exists_fun_fin_finrank_span_eq F2
    {D : Mat B C | D∈X ∧ RankOne D}
  choose b c hbc using fun s => (hD s).2.2
  have hdc : ∀ s, D s=dyad (b s) (c s) := fun s => hbc s
  have hc : ∀ i : A, ∃ a : Fin (finrank F2 (rankOneClosure X)) → F2,
      (∑ s, a s • D s)=T i := by
    intro i
    apply (Submodule.mem_span_range_iff_exists_fun F2).mp
    rw [hspan]
    exact h (Submodule.subset_span ⟨i,rfl⟩)
  choose a ha using hc
  refine ⟨finrank F2 (rankOneClosure X),le_rfl,(fun s i => a i s),b,c,?_⟩
  intro i j k
  have he := congrFun (congrFun (ha i) j) k
  simp_rw [hdc] at he
  simpa only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, dyad, mul_assoc] using he

theorem construct_in_space (T : A → B → C → F2)
    (X : Submodule F2 (Mat B C)) (h : sliceSpace T≤rankOneClosure X) :
    OrdinaryBound T (finrank F2 X) := by
  obtain ⟨r,hr,a,b,c,he⟩ := construct_from_closure T X h
  exact ⟨r,hr.trans (Submodule.finrank_mono (closure_le X)),a,b,c,he⟩

#print axioms dyad_factors_nonzero
#print axioms formula_space_closed
#print axioms formula_contains_slices
#print axioms flattening_lower
#print axioms construct_from_closure
#print axioms construct_in_space
end
end TanukiT72.OrdinarySliceSpaceCompression

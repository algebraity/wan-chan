import T_7_2.ordinary_slice_space_compression.Criteria
import Mathlib.LinearAlgebra.Projection
import Mathlib.LinearAlgebra.Basis.VectorSpace

open scoped BigOperators
open Module
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
local instance : Fact (Nat.Prime 2) := ⟨by decide⟩
variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]

theorem exists_retraction {V : Type*} [AddCommGroup V] [Module F2 V]
    (X : Submodule F2 V) : ∃ P : V →ₗ[F2] V,
      (∀ v, P v∈X) ∧ ∀ v∈X, P v=v := by
  obtain ⟨Y,hY⟩ := X.exists_isCompl
  exact ⟨X.projection Y hY,Submodule.projection_apply_mem hY,
    fun _ hv => Submodule.projection_apply_of_mem_left hY hv⟩

/-- Apply the actual second- and third-factor linear retractions to matrices. -/
def matrixMap (P : (B → F2) →ₗ[F2] (B → F2))
    (Q : (C → F2) →ₗ[F2] (C → F2)) : Mat B C →ₗ[F2] Mat B C where
  toFun D := fun j k => P (fun i => Q (D i) k) j
  map_add' := by
    intro D E
    ext j k
    change P (fun i => Q (D i+E i) k) j=_
    simp_rw [map_add, Pi.add_apply]
    change P ((fun i => Q (D i) k)+(fun i => Q (E i) k)) j=_
    rw [map_add]
    rfl
  map_smul' := by
    intro x D
    ext j k
    change P (fun i => Q (x • D i) k) j=_
    simp_rw [map_smul, Pi.smul_apply]
    change P (x • (fun i => Q (D i) k)) j=_
    rw [map_smul]
    rfl

theorem matrix_map_dyad (P : (B → F2) →ₗ[F2] (B → F2))
    (Q : (C → F2) →ₗ[F2] (C → F2)) (b : B → F2) (c : C → F2) :
    matrixMap P Q (dyad b c)=dyad (P b) (Q c) := by
  ext j k
  change P (fun i => Q (fun o => b i*c o) k) j=P b j*Q c k
  have hQ : (fun i => Q (fun o => b i*c o) k)=(Q c k) • b := by
    funext i
    change Q (b i • c) k=Q c k*b i
    rw [map_smul]
    change b i*Q c k=Q c k*b i
    exact mul_comm _ _
  rw [hQ,map_smul]
  change Q c k*P b j=P b j*Q c k
  exact mul_comm _ _

theorem exact_matrix_sum {S : Type*} [Fintype S]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) (h : Exact T a b c) (i : A) :
    (∑ s, a s i • dyad (b s) (c s))=T i := by
  ext j k
  simpa only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, dyad, mul_assoc] using h i j k

theorem retract_any_formula {S R : Type*} [Fintype S] [Fintype R]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) (h : Exact T a b c)
    (P : (B → F2) →ₗ[F2] (B → F2)) (Q : (C → F2) →ₗ[F2] (C → F2))
    (hb : ∀ s, P (b s)=b s) (hc : ∀ s, Q (c s)=c s)
    (a' : R → A → F2) (b' : R → B → F2) (c' : R → C → F2)
    (h' : Exact T a' b' c') :
    Exact T a' (fun s => P (b' s)) (fun s => Q (c' s)) := by
  have hT : ∀ i, matrixMap P Q (T i)=T i := by
    intro i
    rw [← exact_matrix_sum T a b c h i, map_sum]
    simp_rw [map_smul, matrix_map_dyad, hb, hc]
  intro i j k
  have he := congrArg (matrixMap P Q) (exact_matrix_sum T a' b' c' h' i)
  simp only [map_sum, map_smul, matrix_map_dyad, hT] at he
  have he' := congrFun (congrFun he j) k
  simpa only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, dyad, mul_assoc] using he'

/-- Completeness of enumerating the extra direction inside the starting formula's
    actual second and third supports. No support premise restricts the new formula. -/
theorem supported_add_one_iff {S : Type*} [Fintype S]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) (h : Exact T a b c) :
    OrdinaryBound T (dimension T+1) ↔
      rankOneClosure (sliceSpace T)=sliceSpace T ∨
      ∃ b' : B → F2, ∃ c' : C → F2,
        b'∈Submodule.span F2 (Set.range b) ∧ c'∈Submodule.span F2 (Set.range c) ∧
        RankOne (dyad b' c') ∧ dyad b' c'∉sliceSpace T ∧
        sliceSpace T≤rankOneClosure (sliceSpace T ⊔ Submodule.span F2 {dyad b' c'}) := by
  constructor
  · rintro ⟨r,hr,a',b',c',he⟩
    obtain ⟨P,hP,hPf⟩ := exists_retraction (Submodule.span F2 (Set.range b))
    obtain ⟨Q,hQ,hQf⟩ := exists_retraction (Submodule.span F2 (Set.range c))
    have hbp : ∀ s, P (b s)=b s := fun s => hPf _ (Submodule.subset_span ⟨s,rfl⟩)
    have hcq : ∀ s, Q (c s)=c s := fun s => hQf _ (Submodule.subset_span ⟨s,rfl⟩)
    have hp := retract_any_formula T a b c h P Q hbp hcq a' b' c' he
    rcases formula_near_dimension T a' _ _ hp hr with hd|⟨s,hD,hout,hW⟩
    · exact Or.inl hd
    · exact Or.inr ⟨P (b' s),Q (c' s),hP _,hQ _,hD,hout,hW⟩
  · rintro (hd|⟨b',c',_,_,hD,hout,hW⟩)
    · exact (ordinary_dimension_add_one_iff T).mpr (Or.inl hd)
    · exact (ordinary_dimension_add_one_iff T).mpr (Or.inr ⟨_,hD,hout,hW⟩)

#print axioms exists_retraction
#print axioms matrix_map_dyad
#print axioms retract_any_formula
#print axioms supported_add_one_iff
end
end TanukiT72.OrdinarySliceSpaceCompression

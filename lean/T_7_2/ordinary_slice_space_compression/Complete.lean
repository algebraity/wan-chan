import T_7_2.ordinary_slice_space_compression.Supports
import T_7_2.ordinary_slice_space_compression.Enumeration
import T_7_2.ordinary_slice_space_compression.Slots
import T_7_2.ordinary_slice_space_compression.Replacement

open Module
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]

/-- A complete census of the 2^d binary words gives exactly the direct criterion. -/
theorem direct_census_iff (T : A → B → C → F2)
    (b : Basis (Fin (dimension T)) F2 (sliceSpace T)) :
    OrdinaryBound T (dimension T) ↔
      Submodule.span F2 {D : Mat B C | ∃ z : Fin (2^(dimension T)), z≠0 ∧
        (↑(basisWord b z) : Mat B C)=D ∧ RankOne D}=sliceSpace T := by
  rw [census_closure]
  exact ordinary_dimension_iff T

/-- Each finite extension census is equivalent to the exact inclusion required
    by the one-extra-term criterion. -/
theorem extension_census_iff {d : Nat} (T : A → B → C → F2)
    (D : Mat B C) (b : Basis (Fin d) F2
      (sliceSpace T ⊔ Submodule.span F2 {D} : Submodule F2 (Mat B C))) :
    (sliceSpace T≤Submodule.span F2 {E : Mat B C | ∃ z : Fin (2^d), z≠0 ∧
      (↑(basisWord b z) : Mat B C)=E ∧ RankOne E}) ↔
    sliceSpace T≤rankOneClosure (sliceSpace T ⊔ Submodule.span F2 {D}) := by
  rw [census_closure]

#print axioms direct_census_iff
#print axioms extension_census_iff
#print axioms construct_from_closure
#print axioms ordinary_dimension_iff
#print axioms ordinary_dimension_add_one_iff
#print axioms supported_add_one_iff
#print axioms rank_one_iff_rows
#print axioms word_bit
#print axioms basis_words_exhaustive
#print axioms basis_words_injective
#print axioms second_dimension_iff
#print axioms second_dimension_add_one_iff
#print axioms output_dimension_iff
#print axioms output_dimension_add_one_iff
#print axioms replace_exact
#print axioms compress_subformula
#print axioms replace_genuine_quotient
end
end TanukiT72.OrdinarySliceSpaceCompression

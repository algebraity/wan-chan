import T_7_2.ordinary_slice_space_compression.Criteria

open scoped BigOperators
namespace TanukiT72.OrdinarySliceSpaceCompression
noncomputable section
set_option maxHeartbeats 0
variable {A B C : Type*} [Fintype A] [Fintype B] [Fintype C]

def swapFirst (T : A → B → C → F2) : B → A → C → F2 := fun j i k => T i j k
def outputFirst (T : A → B → C → F2) : C → A → B → F2 := fun k i j => T i j k

theorem exact_swap {S : Type*} [Fintype S]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) : Exact (swapFirst T) b a c ↔ Exact T a b c := by
  constructor <;> intro h i j k
  · have he := h j i k
    simpa only [swapFirst,mul_comm (b _ j) (a _ i)] using he
  · have he := h j i k
    simpa only [swapFirst,mul_comm (b _ i) (a _ j)] using he

theorem exact_output_first {S : Type*} [Fintype S]
    (T : A → B → C → F2) (a : S → A → F2) (b : S → B → F2)
    (c : S → C → F2) : Exact (outputFirst T) c a b ↔ Exact T a b c := by
  constructor
  · intro h i j k
    calc
      _ = ∑ s, c s k*a s i*b s j := by
        apply Finset.sum_congr rfl
        intro s _
        ring
      _ = T i j k := h k i j
  · intro h k i j
    calc
      _ = ∑ s, a s i*b s j*c s k := by
        apply Finset.sum_congr rfl
        intro s _
        ring
      _ = T i j k := h i j k

theorem bound_swap (T : A → B → C → F2) (n : Nat) :
    OrdinaryBound (swapFirst T) n ↔ OrdinaryBound T n := by
  constructor
  · rintro ⟨r,hr,b,a,c,h⟩
    exact ⟨r,hr,a,b,c,(exact_swap T a b c).mp h⟩
  · rintro ⟨r,hr,a,b,c,h⟩
    exact ⟨r,hr,b,a,c,(exact_swap T a b c).mpr h⟩

theorem bound_output_first (T : A → B → C → F2) (n : Nat) :
    OrdinaryBound (outputFirst T) n ↔ OrdinaryBound T n := by
  constructor
  · rintro ⟨r,hr,c,a,b,h⟩
    exact ⟨r,hr,a,b,c,(exact_output_first T a b c).mp h⟩
  · rintro ⟨r,hr,a,b,c,h⟩
    exact ⟨r,hr,c,a,b,(exact_output_first T a b c).mpr h⟩

theorem second_dimension_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension (swapFirst T)) ↔
      rankOneClosure (sliceSpace (swapFirst T))=sliceSpace (swapFirst T) := by
  rw [← bound_swap]
  exact ordinary_dimension_iff _

theorem second_dimension_add_one_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension (swapFirst T)+1) ↔
      rankOneClosure (sliceSpace (swapFirst T))=sliceSpace (swapFirst T) ∨
      ∃ D : Mat A C, RankOne D ∧ D∉sliceSpace (swapFirst T) ∧
        sliceSpace (swapFirst T)≤rankOneClosure
          (sliceSpace (swapFirst T) ⊔ Submodule.span F2 {D}) := by
  rw [← bound_swap]
  exact ordinary_dimension_add_one_iff _

theorem output_dimension_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension (outputFirst T)) ↔
      rankOneClosure (sliceSpace (outputFirst T))=sliceSpace (outputFirst T) := by
  rw [← bound_output_first]
  exact ordinary_dimension_iff _

theorem output_dimension_add_one_iff (T : A → B → C → F2) :
    OrdinaryBound T (dimension (outputFirst T)+1) ↔
      rankOneClosure (sliceSpace (outputFirst T))=sliceSpace (outputFirst T) ∨
      ∃ D : Mat A B, RankOne D ∧ D∉sliceSpace (outputFirst T) ∧
        sliceSpace (outputFirst T)≤rankOneClosure
          (sliceSpace (outputFirst T) ⊔ Submodule.span F2 {D}) := by
  rw [← bound_output_first]
  exact ordinary_dimension_add_one_iff _

#print axioms exact_swap
#print axioms exact_output_first
#print axioms bound_swap
#print axioms bound_output_first
#print axioms second_dimension_iff
#print axioms second_dimension_add_one_iff
#print axioms output_dimension_iff
#print axioms output_dimension_add_one_iff
end
end TanukiT72.OrdinarySliceSpaceCompression

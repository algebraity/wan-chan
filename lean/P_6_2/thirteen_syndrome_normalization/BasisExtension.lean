import P_6_2.thirteen_syndrome_normalization.Classes
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

open scoped BigOperators
namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

theorem syndrome_surjective (m : Model) : Function.Surjective m.syndrome := by
  have hk : Module.finrank F2 m.syndrome.ker=8 := by
    rw [(labels m).finrank_eq]
    simp [Coeff,Module.finrank_pi]
  have hd : Module.finrank F2 Slots=13 := by simp [Slots,Module.finrank_pi]
  have hs : Module.finrank F2 Syndrome=5 := by simp [Syndrome,Module.finrank_pi]
  have hr := m.syndrome.finrank_range_add_finrank_ker
  rw [hk,hd] at hr
  apply LinearMap.range_eq_top.mp
  apply Submodule.eq_top_of_finrank_eq
  rw [hs]
  omega

private theorem slot_expansion (z : Slots) : ∑ i : Fin 13,z i • slotUnit i=z := by
  funext j
  simp [Finset.sum_apply,slotUnit,Pi.single_apply]

theorem occupied_spans (m : Model) : ⊤≤Submodule.span F2 (occupied m : Set Syndrome) := by
  intro p _
  obtain ⟨z,rfl⟩ := syndrome_surjective m p
  rw [← slot_expansion z,map_sum]
  apply Submodule.sum_mem
  intro i _
  rw [map_smul]
  apply Submodule.smul_mem
  apply Submodule.subset_span
  exact (mem_occupied m _).mpr ⟨i,rfl⟩

/-- Extend the independent heavy-coordinate units inside the ACTUAL occupied
syndrome points. Every added point lies outside their span, so it is singleton
whenever all heavy points lie in that span. -/
theorem occupied_basis_extension (m : Model) (old : Set Syndrome)
    (hi : LinearIndepOn F2 id old) (ho : old⊆(occupied m : Set Syndrome))
    (hh : (heavy m : Set Syndrome)⊆Submodule.span F2 old) :
    ∃ B : Set Syndrome,old⊆B ∧ B⊆(occupied m : Set Syndrome) ∧
      LinearIndepOn F2 id B ∧ Submodule.span F2 B=⊤ ∧
      ∀ p ∈ B,p ∉ old → (positions m p).card=1 := by
  let b := Module.Basis.extendLe hi ho (occupied_spans m)
  let B : Set Syndrome := Set.range b
  have hold : old⊆B := Module.Basis.subset_extendLe hi ho (occupied_spans m)
  have hocc : B⊆(occupied m : Set Syndrome) := Module.Basis.extendLe_subset hi ho (occupied_spans m)
  have hbind : LinearIndepOn F2 id B := b.linearIndependent.linearIndepOn_id
  refine ⟨B,hold,hocc,hbind,b.span_eq,?_⟩
  intro p hp hn
  have hout : p ∉ Submodule.span F2 old :=
    (hi.notMem_span_iff_id).mpr ⟨hbind.mono (Set.insert_subset_iff.mpr ⟨hp,hold⟩),hn⟩
  have hnh : p ∉ heavy m := by intro h;exact hout (hh h)
  have hoc : p ∈ occupied m := hocc hp
  have hzero : (positions m p).Nonempty := by
    obtain ⟨i,hi⟩ := (mem_occupied m p).mp hoc
    exact ⟨i,(mem_positions m p i).mpr hi⟩
  have hcpos : 0<(positions m p).card := Finset.card_pos.mpr hzero
  have hcsmall : ¬2≤(positions m p).card := by
    intro h;exact hnh ((mem_heavy m p).mpr ⟨hoc,h⟩)
  omega

#print axioms syndrome_surjective
#print axioms occupied_spans
#print axioms occupied_basis_extension
end
end TanukiP62.ThirteenSyndrome

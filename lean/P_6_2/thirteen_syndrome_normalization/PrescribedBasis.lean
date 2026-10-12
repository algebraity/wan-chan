import P_6_2.thirteen_syndrome_normalization.BasisExtension
import Mathlib.Logic.Equiv.Fintype

namespace TanukiP62.ThirteenSyndrome
open DistinctOutputProfile PrefixRefinedCode
noncomputable section
set_option maxHeartbeats 0

def initialIndex {r : Nat} (hr : r≤5) (i : Fin r) : Fin 5 := Fin.castLE hr i

/-- An occupied basis can preserve every prescribed heavy-coordinate unit
and use actual singleton syndrome points in all remaining coordinates. -/
theorem prescribed_occupied_basis (m : Model) (r : Nat) (hr : r≤5)
    (v : Fin r → Syndrome) (hv : LinearIndependent F2 v)
    (ho : Set.range v⊆(occupied m : Set Syndrome))
    (hh : (heavy m : Set Syndrome)⊆Submodule.span F2 (Set.range v)) :
    ∃ b : Module.Basis (Fin 5) F2 Syndrome,
      (∀ i : Fin r,b (initialIndex hr i)=v i) ∧
      (∀ j : Fin 5,b j ∈ occupied m) ∧
      (∀ j : Fin 5,r≤j.val → (positions m (b j)).card=1) := by
  classical
  let hi := hv.linearIndepOn_id
  let raw := Module.Basis.extendLe hi ho (occupied_spans m)
  let I := hi.extend ho
  letI : Fintype I := Fintype.ofFinite I
  have hcard : Fintype.card I=5 := by
    rw [← Module.finrank_eq_card_basis raw]
    simp [Syndrome]
  let e : I ≃ Fin 5 := Fintype.equivOfCardEq hcard
  let old (i : Fin r) : I := ⟨v i,hi.subset_extend ho ⟨i,rfl⟩⟩
  have hold : Function.Injective old := by
    intro i j h
    exact hv.injective (congrArg Subtype.val h)
  obtain ⟨σ,hσ⟩ := Equiv.Perm.exists_extending_pair (initialIndex hr) (fun i => e (old i))
    (by intro i j h;apply Fin.ext;exact congrArg (fun x : Fin 5 => x.val) h) (e.injective.comp hold)
  let idx : I ≃ Fin 5 := e.trans σ.symm
  let b := raw.reindex idx
  have hb (i : Fin r) : b (initialIndex hr i)=v i := by
    have hidx : idx (old i)=initialIndex hr i := by
      change σ.symm (e (old i))=initialIndex hr i
      rw [← hσ i,σ.symm_apply_apply]
    rw [← hidx]
    dsimp only [b]
    rw [Module.Basis.reindex_apply,idx.symm_apply_apply]
    exact Module.Basis.extendLe_apply_self hi ho (occupied_spans m) (old i)
  have hocc (j : Fin 5) : b j ∈ occupied m := by
    apply Module.Basis.extendLe_subset hi ho (occupied_spans m)
    refine ⟨idx.symm j,?_⟩
    exact (Module.Basis.reindex_apply raw idx j).symm
  refine ⟨b,hb,hocc,?_⟩
  intro j hj
  have hn : b j ∉ Set.range v := by
    rintro ⟨i,hi⟩
    have he : j=initialIndex hr i := b.injective (hi.symm.trans (hb i).symm)
    have hval : j.val=i.val := congrArg Fin.val he
    have := i.isLt
    omega
  have hbind := b.linearIndependent.linearIndepOn_id
  have hout : b j ∉ Submodule.span F2 (Set.range v) := by
    apply (hv.linearIndepOn_id.notMem_span_iff_id).mpr
    refine ⟨hbind.mono (Set.insert_subset_iff.mpr ⟨⟨j,rfl⟩,?_⟩),hn⟩
    rintro p ⟨i,rfl⟩
    exact ⟨initialIndex hr i,hb i⟩
  have hnh : b j ∉ heavy m := by intro h;exact hout (hh h)
  have hp : 0<(positions m (b j)).card := by
    obtain ⟨i,hi⟩ := (mem_occupied m _).mp (hocc j)
    exact Finset.card_pos.mpr ⟨i,(mem_positions m _ _).mpr hi⟩
  have hsmall : ¬2≤(positions m (b j)).card := by
    intro h;exact hnh ((mem_heavy m _).mpr ⟨hocc j,h⟩)
  omega

#print axioms prescribed_occupied_basis
end
end TanukiP62.ThirteenSyndrome

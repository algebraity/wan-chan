import sl3_F_2.alternating_three_rankone_superspaces_F2.Sorted

namespace Sl3Rank.AltThree.Superspaces
open Matrix Bits Finset Module
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- Any binary three-space has three distinct nonzero encoded basis vectors.
The spanning conclusion is expressed directly by submodule containment. -/
theorem encoded_basis (H : Submodule F2 V6) (hH : Module.finrank F2 H=3) :
    ∃ f : Fin 3 → Fin 64,(∀ i,0<(f i).val) ∧ Function.Injective f ∧
      ∀ U : Submodule F2 V6,(∀ i,vec 6 (f i).val∈U) → H≤U := by
  classical
  let b : Basis (Fin 3) F2 H := (Module.finBasis F2 H).reindex (finCongr hH)
  choose f hf hvec using fun i : Fin 3 => Sl3.exists_vec 6 (b i : V6)
  have hf64 (i : Fin 3) : f i<64 := hf i
  let g : Fin 3 → Fin 64 := fun i => ⟨f i,hf64 i⟩
  have hpos (i : Fin 3) : 0<(g i).val := by
    by_contra hn
    have he : f i=0 := by change ¬0<f i at hn;omega
    have hv : (b i : V6)=0 := by rw [← hvec i,he,vec_zero]
    exact b.ne_zero i (Subtype.ext hv)
  have hinj : Function.Injective g := by
    intro i j he
    apply b.injective
    apply Subtype.ext
    rw [← hvec i,← hvec j]
    exact congrArg (vec 6) (congrArg Fin.val he)
  refine ⟨g,hpos,hinj,?_⟩
  intro U hu v hv
  have he := congrArg H.subtype (b.sum_repr ⟨v,hv⟩)
  simp only [map_sum,map_smul,Submodule.subtype_apply] at he
  rw [← he]
  apply U.sum_mem
  intro i _
  apply U.smul_mem
  rw [← hvec i]
  exact hu i

end Sl3Rank.AltThree.Superspaces
#print axioms Sl3Rank.AltThree.Superspaces.encoded_basis

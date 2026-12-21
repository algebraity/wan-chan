import sl3_F_2.triangle_free_min6_lifts18.Normalization

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

theorem columns_eq_of_evals (a b : Fin 8 → F2) (h : ∀ x : Fin 8 → F2,a ⬝ᵥ x=b ⬝ᵥ x) : a=b := by
  funext j
  have hh := h (Pi.single j (1 : F2))
  simpa only [dotProduct_single,mul_one] using hh

variable {f : Fin 18 → Fin 8 → F2}

noncomputable def Frame.forms (F : Frame f) : Fin 5 → Fin 7 → F2 :=
  fun i => selectedForm f F.basis (F.support i.castSucc).val

theorem Frame.same_form_columns (F : Frame f) (i j : Fin 6)
    (he : selectedForm f F.basis (F.support i).val=selectedForm f F.basis (F.support j).val) :
    f (F.support i).val=f (F.support j).val := by
  apply columns_eq_of_evals
  intro x
  obtain ⟨p,rfl⟩ := F.basis.surjective x
  rcases p with ⟨a,u⟩
  rw [F.support_values,F.support_values,he]

theorem Frame.forms_nonzero (F : Frame f) (hf : Function.Injective f) : ∀ i,F.forms i≠0 := by
  intro i hz
  have he : selectedForm f F.basis (F.support i.castSucc).val=
      selectedForm f F.basis (F.support 5).val := hz.trans F.last_zero.symm
  have hc := F.same_form_columns i.castSucc 5 he
  have hi := F.support.injective (Subtype.ext (hf hc))
  have hh := congrArg Fin.val hi
  change i.val=5 at hh
  omega

theorem Frame.forms_injective (F : Frame f) (hf : Function.Injective f) : Function.Injective F.forms := by
  intro i j he
  have hc := F.same_form_columns i.castSucc j.castSucc he
  have hi := F.support.injective (Subtype.ext (hf hc))
  exact Fin.ext (congrArg (fun v : Fin 6 => v.val) hi)

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.forms_nonzero

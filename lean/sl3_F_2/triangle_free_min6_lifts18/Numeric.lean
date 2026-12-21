import sl3_F_2.triangle_free_min6_lifts18.Projective
import Mathlib.Data.Fin.Tuple.Sort

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem vector7_cover : ∀ x : Fin 7 → F2,∃ j : Fin 128,vec 7 j.val=x := by decide +kernel

theorem vector7_injective : ∀ i j : Fin 128,vec 7 i.val=vec 7 j.val → i=j := by decide +kernel

noncomputable def code7 (x : Fin 7 → F2) : Fin 128 := Classical.choose (vector7_cover x)

theorem vec_code7 (x : Fin 7 → F2) : vec 7 (code7 x).val=x := Classical.choose_spec (vector7_cover x)

theorem code7_injective : Function.Injective code7 := by
  intro x y he
  have hh := congrArg (fun j : Fin 128 => vec 7 j.val) he
  simpa only [vec_code7] using hh

theorem code7_nonzero {x : Fin 7 → F2} (hx : x≠0) : 0<(code7 x).val := by
  by_contra hn
  have hh : (code7 x).val=0 := by omega
  have he := vec_code7 x
  rw [hh,vec_zero] at he
  exact hx he.symm

variable {f : Fin 18 → Fin 8 → F2}

theorem sorted_forms_exists (F : Frame f) (hf : Function.Injective f) :
    ∃ p : Equiv.Perm (Fin 5),StrictMono (fun i : Fin 5 => (code7 (F.forms (p i))).val) ∧
      (∀ i,0<(code7 (F.forms (p i))).val) := by
  let key : Fin 5 → ℕ := fun i => (code7 (F.forms i)).val
  let p := Tuple.sort key
  have hmono := Tuple.monotone_sort key
  have hinj : Function.Injective (fun i : Fin 5 => key (p i)) :=
    (Fin.val_injective.comp (code7_injective.comp (F.forms_injective hf))).comp p.injective
  refine ⟨p,hmono.strictMono_of_injective hinj,?_⟩
  intro i
  exact code7_nonzero (F.forms_nonzero hf (p i))

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.sorted_forms_exists

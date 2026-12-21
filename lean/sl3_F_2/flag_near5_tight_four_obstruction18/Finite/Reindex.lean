import sl3_F_2.flag_near5_tight_four_obstruction18.Finite.EligibleBasic

namespace Sl3Rank.Sl3.FlagFour.Finite
open Sl3Rank.AltThree Sl3Rank.AltThree.Superspaces Bits
set_option maxHeartbeats 2000000

/-- A finite nine-column cover reorders whole terms into a prescribed order.
No independent ordering of the two factors is used. -/
theorem reindex_products (a c : Fin 9 → V3) (ms : Fin 9 → ℕ)
    (hinj : Function.Injective fun t => productVector (a t) (c t))
    (hcover : ∀ t,∃ j,productVector (a t) (c t)=vec 9 (ms j)) :
    ∃ π : Equiv.Perm (Fin 9),∀ t,productVector (a (π t)) (c (π t))=vec 9 (ms t) := by
  classical
  let f : Fin 9 → Fin 9 := fun t => Classical.choose (hcover t)
  have hf (t) : productVector (a t) (c t)=vec 9 (ms (f t)) := Classical.choose_spec (hcover t)
  have hi : Function.Injective f := by
    intro t u h
    apply hinj
    change productVector (a t) (c t)=productVector (a u) (c u)
    rw [hf t,hf u,h]
  let e : Equiv.Perm (Fin 9) := Equiv.ofBijective f ⟨hi,Finite.surjective_of_injective hi⟩
  refine ⟨e.symm,?_⟩
  intro t
  have h := hf (e.symm t)
  change productVector (a (e.symm t)) (c (e.symm t))=vec 9 (ms (e (e.symm t))) at h
  simpa only [Equiv.apply_symm_apply] using h

end Sl3Rank.Sl3.FlagFour.Finite
#print axioms Sl3Rank.Sl3.FlagFour.Finite.reindex_products

import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualRestriction

namespace Sl3Rank.Sl3.Sem12SevenEightSlots
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- The same original selected embedding gives every full target coefficient;
the equivalence to its image introduces no new slot or factor. -/
theorem original_embedding_full_restriction_equations {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (W : Fin 4 → Fin 8 → F2)
    (hout : ∀ t,t∉Set.range e → ∀ h,D.b t ⬝ᵥW h=0) :
    ∀ h : Fin 4,∀ i k : Fin 8,
      (∑ t : Fin 12,(D.b (e t) ⬝ᵥW h)*(D.a (e t) i*D.c (e t) k))=
        restrictionTarget W h i k := by
  classical
  let J : Finset (Fin r):=univ.image e
  let f : Fin 12 → J:=fun t=>⟨e t,Finset.mem_image.2 ⟨t,Finset.mem_univ _,rfl⟩⟩
  have hf : Function.Bijective f := by
    constructor
    · intro u v huv
      exact e.injective (congrArg Subtype.val huv)
    · intro j
      obtain ⟨t,_,ht⟩:=Finset.mem_image.1 j.property
      exact ⟨t,Subtype.ext ht⟩
  let E : Fin 12 ≃ J:=Equiv.ofBijective f hf
  have hE (t : Fin 12) : (E t).val=e t := rfl
  have hOutside : ∀ t,t∉J → ∀ h,D.b t ⬝ᵥW h=0 := by
    intro t ht
    apply hout t
    rintro ⟨u,hu⟩
    exact ht (Finset.mem_image.2 ⟨u,Finset.mem_univ _,hu⟩)
  intro h i k
  simpa only [hE] using original_selected_full_restriction_equations D hD W J E hOutside h i k

end Sl3Rank.Sl3.Sem12SevenEightSlots
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.original_embedding_full_restriction_equations

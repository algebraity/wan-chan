import P_6_2.output_graph_six_symmetry_normalization.Maps
import Mathlib.Order.PiLex
import Mathlib.Data.Finset.Max

namespace TanukiP62.OutputGraphSymmetry
open DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 0

/-- One simultaneous condition, for all eight possible search depths. -/
def Normalized (images : Fin 8 → Packed) : Prop := ∀ (d : Fin 8) (g : Fin 6),
  (∀ j : Fin 8,j<d → action g (images j)=images j) →
    encode (images d)≤encode (action g (images d))

/-- A finite global orbit minimum provides every pointwise-stabilizer rule.
No sequential or greedy normalization premise is used. -/
theorem orbit_normalization (images : Fin 8 → Packed) :
    ∃ g : Fin 6,Normalized (fun i => action g (images i)) := by
  let tuple (g : Fin 6) : Lex (Fin 8 → Word) := toLex (fun i => encode (action g (images i)))
  obtain ⟨g,hg,hmin⟩ := Finset.univ.exists_min_image tuple ⟨0,Finset.mem_univ 0⟩
  refine ⟨g,?_⟩
  intro d h hfix
  by_contra hn
  have hlt : encode (action h (action g (images d)))<encode (action g (images d)) := lt_of_not_ge hn
  have hs : tuple (composition h g)<tuple g := by
    change Pi.Lex (· < ·) (· < ·) _ _
    refine ⟨d,?_,?_⟩
    · intro j hj
      change encode (action (composition h g) (images j))=encode (action g (images j))
      rw [action_composition]
      exact congrArg encode (hfix j hj)
    · change encode (action (composition h g) (images d))<encode (action g (images d))
      simpa only [action_composition,LinearMap.comp_apply] using hlt
  exact (not_lt_of_ge (hmin (composition h g) (Finset.mem_univ _))) hs

/-- Postcomposition can normalize the ordered images of any actual linear map. -/
theorem map_orbit_normalization (F : Coeff →ₗ[F2] Packed) (basis : Fin 8 → Coeff) :
    ∃ g : Fin 6,Normalized (fun i => ((action g).comp F) (basis i)) :=
  orbit_normalization (fun i => F (basis i))

#print axioms orbit_normalization
#print axioms map_orbit_normalization
end
end TanukiP62.OutputGraphSymmetry

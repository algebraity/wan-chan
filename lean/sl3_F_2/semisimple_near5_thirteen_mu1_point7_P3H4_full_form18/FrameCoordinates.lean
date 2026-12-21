import sl3_F_2.semisimple_near5_thirteen_mu1_point7_P3H4_full_form18.Frame
import sl3_F_2.semisimple_near5_thirteen_mu1_point7_P3H4_full_form18.FullCoordinates

namespace Sl3Rank.Sl3.SemP3H4Frame
open Matrix Finset

/-- The full original outside matrix equation, rank-four span and original
circuit construct their own physical dual inputs and complete C_I formula. -/
theorem exists_original_full_outside_coordinates (M : Matrix (Fin 8) (Fin 8) F2)
    (B C : Fin 5 → V) (hM : M=∑ i,Matrix.vecMulVec (C i) (B i))
    (hc : B 4=B 2+B 3)
    (hr : Module.finrank F2 (Submodule.span F2 (Set.range B))=4) :
    ∃ d : Fin 4 → V,(∀ i j : Fin 4,B i.castSucc ⬝ᵥ d j=if i=j then 1 else 0) ∧
      C 0=M*ᵥd 0 ∧ C 1=M*ᵥd 1 ∧ C 2=C 4+M*ᵥd 2 ∧ C 3=C 4+M*ᵥd 3 := by
  obtain ⟨d,hd⟩ := exists_physical_dual_inputs B (first_four_independent B hc hr)
  exact ⟨d,hd,SemP3H4Coordinates.original_outside_C_formula M B C d hM hc hd⟩

end Sl3Rank.Sl3.SemP3H4Frame
#print axioms Sl3Rank.Sl3.SemP3H4Frame.exists_original_full_outside_coordinates

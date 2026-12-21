import T_7_2.residual_constant_slice_isotopies.Maps
import T_7_2.residual_constant_slice_extraction.Global

namespace TanukiT72.ResidualConstantSliceIsotopies
noncomputable section
set_option maxHeartbeats 0
open ResidualConstantSliceExtraction

/-- Forward transport of every actual ordinary formula, with independent inputs
    and no restriction on its finite summand type. -/
theorem forward_formula {S : Type*} [Fintype S] (z : Fin 64)
    (u v : S → Input) (w : S → Output)
    (h : DeformedExact (parameter (target z)) u v w) :
    DeformedExact (parameter z) (fun s => pull (firstMap z) (u s))
      (fun s => pull (firstMap z) (v s)) (fun s => pull (thirdMap z) (w s)) := by
  change Exact (caseTensor z) _ _ _
  rw [← literal_forward z]
  exact exact_transport _ _ _ _ u v w h

theorem backward_formula {S : Type*} [Fintype S] (z : Fin 64)
    (u v : S → Input) (w : S → Output) (h : DeformedExact (parameter z) u v w) :
    DeformedExact (parameter (target z)) (fun s => pull (firstInverse z) (u s))
      (fun s => pull (firstInverse z) (v s))
      (fun s => pull (thirdInverse z) (w s)) := by
  change Exact (caseTensor (target z)) _ _ _
  rw [← literal_backward z]
  exact exact_transport _ _ _ _ u v w h

theorem exact_length_iff (z : Fin 64) (r : Nat) :
    (∃ u v : Fin r → Input, ∃ w : Fin r → Output, DeformedExact (parameter z) u v w) ↔
      ∃ u v : Fin r → Input, ∃ w : Fin r → Output,
        DeformedExact (parameter (target z)) u v w := by
  constructor
  · rintro ⟨u,v,w,h⟩
    exact ⟨_,_,_,backward_formula z u v w h⟩
  · rintro ⟨u,v,w,h⟩
    exact ⟨_,_,_,forward_formula z u v w h⟩

theorem case_bound_iff_target (z : Fin 64) (n : Nat) :
    CaseBound z n ↔ CaseBound (target z) n := by
  constructor
  · rintro ⟨r,hr,u,v,w,h⟩
    exact ⟨r,hr,_,_,_,backward_formula z u v w h⟩
  · rintro ⟨r,hr,u,v,w,h⟩
    exact ⟨r,hr,_,_,_,forward_formula z u v w h⟩

/-- The ten displayed representatives are sufficient; no orbit-disjointness or
    classification under all linear isotopies is required. -/
theorem sixty_four_iff_ten (n : Nat) :
    (∃ z : Fin 64, CaseBound z n) ↔ ∃ t : Fin 10, CaseBound (representatives t) n := by
  constructor
  · rintro ⟨z,h⟩
    exact ⟨targetIndex z,(case_bound_iff_target z n).mp h⟩
  · rintro ⟨t,h⟩
    exact ⟨representatives t,h⟩

/-- The exact global question for the genuine multiplication tensor reduces to
    the ten actual representative tensors at ordinary length fourteen. -/
theorem ordinary_seventeen_iff_ten_fourteen :
    OrdinaryBound 17 ↔ ∃ t : Fin 10, CaseBound (representatives t) 14 := by
  rw [ordinary_seventeen_iff_sixty_four_fourteen]
  exact sixty_four_iff_ten 14

theorem target_witness_quotient {z : Fin 64} {r : Nat}
    (u v : Fin r → Input) (w : Fin r → Output)
    (h : DeformedExact (parameter (target z)) u v w) :
    ∃ u' v' w' : Fin (r+3) → Vec, TanukiT72.coefficientExact u' v' w' ∧
      ∀ a b : Vec, reconstructed u' v' w' a b=
        coordinates (fromCoordinates a*fromCoordinates b) :=
  case_witness_quotient _ _ _ (forward_formula z u v w h)

#print axioms forward_formula
#print axioms backward_formula
#print axioms exact_length_iff
#print axioms case_bound_iff_target
#print axioms sixty_four_iff_ten
#print axioms ordinary_seventeen_iff_ten_fourteen
#print axioms target_witness_quotient
end
end TanukiT72.ResidualConstantSliceIsotopies

import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.FullDomainFactorization
import sl3_F_2.minimal_restriction_live18.Basis
import sl3_F_2.multiset_floor_chain.SpanChecks

namespace Sl3Rank.Sl3.Sem12DerivedFullDomains
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- Verified row reduction certifies an actual full row lies in the span of
the original zero-evaluation rows. -/
theorem zero_evaluation_of_original_constraint_span
    (raw : List ℕ) (v : Fin 8 → F2)
    (hraw : ∀ row∈raw,v ⬝ᵥvec 8 row=0) (row : ℕ)
    (hrow : reduce (echelon 8 raw) row=0) : v ⬝ᵥvec 8 row=0 := by
  exact (MinimalLive.vanish_spanL_iff v raw).2 hraw _
    (vec_mem_spanL_of_reduce_zero raw row hrow)

/-- The same full original factor enters the displayed full column domain;
the reduction witnesses and full I=BL+RC identity remain explicit. -/
theorem full_original_factor_mem_derived_domain
    (B : Matrix (Fin 8) (Fin 7) F2) (L : Matrix (Fin 7) (Fin 8) F2)
    (R : Matrix (Fin 8) (Fin 8) F2) (crow : Fin 8 → ℕ)
    (hI : (1 : Matrix (Fin 8) (Fin 8) F2)=B*L+R*ofRows 8 crow)
    (raw : List ℕ) (hrows : ∀ i,reduce (echelon 8 raw) (crow i)=0)
    (v : Fin 8 → F2) (hraw : ∀ row∈raw,v ⬝ᵥvec 8 row=0) :
    v∈Submodule.span F2 (Set.range fun j=>Bᵀ j) := by
  apply Sl3Rank.Sem12FullDomainFactorization.mem_column_span_of_zero_evaluations
    B L R (ofRows 8 crow) hI v
  ext i
  change vec 8 (crow i) ⬝ᵥv=0
  rw [dotProduct_comm]
  exact zero_evaluation_of_original_constraint_span raw v hraw (crow i) (hrows i)

end Sl3Rank.Sl3.Sem12DerivedFullDomains
#print axioms Sl3Rank.Sl3.Sem12DerivedFullDomains.zero_evaluation_of_original_constraint_span
#print axioms Sl3Rank.Sl3.Sem12DerivedFullDomains.full_original_factor_mem_derived_domain

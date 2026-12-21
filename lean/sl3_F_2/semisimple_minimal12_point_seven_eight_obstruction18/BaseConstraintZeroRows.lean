import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.BaseDomainChecks
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.DomainLiveBounds

namespace Sl3Rank.Sl3.Sem12SevenEightBaseDomains
open Matrix Finset Bits
set_option maxHeartbeats 60000000
set_option maxRecDepth 200000

theorem base_constraints_zero_block00 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 0 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 0 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block01 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 1 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 1 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block02 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 2 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 2 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block03 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 3 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 3 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block04 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 4 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 4 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block05 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 5 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 5 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block06 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 6 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 6 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block07 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 7 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 7 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block08 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 8 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 8 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block09 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 9 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 9 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block10 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 10 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 10 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block11 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 11 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 11 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block12 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 12 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 12 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block13 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 13 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 13 k) j)=0 := by decide +kernel
theorem base_constraints_zero_block14 : ∀ (k : Fin 10) (a : Fin 7) (j : Fin 8),
    vec 8 (basisRows (boundedDomainId 14 k) a) ⬝ᵥvec 8 (constraintsRows (boundedDomainId 14 k) j)=0 := by decide +kernel

theorem all150_base_constraint_pairings (d : Fin 150) (a : Fin 7) (j : Fin 8) :
    vec 8 (basisRows d a) ⬝ᵥvec 8 (constraintsRows d j)=0 := by
  have hd : d=boundedDomainId (d.val/10) ⟨d.val%10,by omega⟩ := by
    apply Fin.ext
    simp only [boundedDomainId]
    omega
  have hq : d.val/10≤14 := by omega
  rw [hd]
  interval_cases h : d.val/10
  all_goals first
    | exact base_constraints_zero_block00 _ a j
    | exact base_constraints_zero_block01 _ a j
    | exact base_constraints_zero_block02 _ a j
    | exact base_constraints_zero_block03 _ a j
    | exact base_constraints_zero_block04 _ a j
    | exact base_constraints_zero_block05 _ a j
    | exact base_constraints_zero_block06 _ a j
    | exact base_constraints_zero_block07 _ a j
    | exact base_constraints_zero_block08 _ a j
    | exact base_constraints_zero_block09 _ a j
    | exact base_constraints_zero_block10 _ a j
    | exact base_constraints_zero_block11 _ a j
    | exact base_constraints_zero_block12 _ a j
    | exact base_constraints_zero_block13 _ a j
    | exact base_constraints_zero_block14 _ a j

/-- No factor is replaced: original full base membership gives its original
eight scalar zero-evaluation rows. -/
theorem full_base_factor_constraint_rows_zero (d : Fin 150) (v : Fin 8 → F2)
    (hv : v∈Submodule.span F2 (Set.range fun a=>vec 8 (basisRows d a))) :
    ∀ j,v ⬝ᵥvec 8 (constraintsRows d j)=0 := by
  intro j
  exact Sl3Rank.Sem12DomainLiveBounds.pairing_zero_of_mem_full_span
    (fun a=>vec 8 (basisRows d a)) _ v (fun a=>all150_base_constraint_pairings d a j) hv

end Sl3Rank.Sl3.Sem12SevenEightBaseDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.all150_base_constraint_pairings
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.full_base_factor_constraint_rows_zero
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block00
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block01
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block02
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block03
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block04
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block05
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block06
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block07
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block08
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block09
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block10
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block11
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block12
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block13
#print axioms Sl3Rank.Sl3.Sem12SevenEightBaseDomains.base_constraints_zero_block14

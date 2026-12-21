import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.LinearTargets
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualRestriction

namespace Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear
open Matrix Finset Bits BinaryMinor CodeTightDomains
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

def checkedTarget : OriginalLinearTarget where
  profiles := ![2,2,4,4,5,5,11,11,12,12,13,13]
  left := ![![2,32,128,0,0,0,0],![2,32,128,0,0,0,0],![4,8,48,0,0,0,0],![4,8,48,0,0,0,0],![10,16,133,0,0,0,0],![10,16,133,0,0,0,0],![2,32,128,0,0,0,0],![2,32,128,0,0,0,0],![4,10,16,0,0,0,0],![4,10,16,0,0,0,0],![8,48,133,0,0,0,0],![8,48,133,0,0,0,0]]
  right := ![![2,32,128,0,0,0,0],![2,32,128,0,0,0,0],![4,8,48,0,0,0,0],![4,8,48,0,0,0,0],![10,16,133,0,0,0,0],![10,16,133,0,0,0,0],![2,32,128,0,0,0,0],![2,32,128,0,0,0,0],![4,10,16,0,0,0,0],![4,10,16,0,0,0,0],![8,48,133,0,0,0,0],![8,48,133,0,0,0,0]]
  target := 53920330446557727972496746269886785195386758843810436950984899952640
  references := [225, 227, 235]

theorem checkedTarget_good : checkedTarget.good := by decide +kernel

def canonicalW : Fin 4 → Fin 8 → F2 := fun h => vec 8 (![1,4,64,128] h)

theorem checkedTarget_matches_actual : ∀ h i k,
    literalTarget256 checkedTarget.target h i k=restrictionTarget canonicalW h i k := by
  decide +kernel

theorem checkedTarget_ordinary_impossible (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h i k,∑ t,vec 4 (checkedTarget.profiles t) h*(af t i*cf t k)=
      literalTarget256 checkedTarget.target h i k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.right t j))) : False :=
  checkedTarget.ordinary_impossible checkedTarget_good af cf hT hA hC

theorem checkedTarget_actual_original_impossible {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (J : Finset (Fin r)) (e : Fin 12 ≃ J)
    (hOutside : ∀ t,t∉J → ∀ h : Fin 4,D.b t ⬝ᵥ canonicalW h=0)
    (hProfiles : ∀ t h,vec 4 (checkedTarget.profiles t) h=D.b (e t) ⬝ᵥ canonicalW h)
    (hA : ∀ t,D.a (e t)∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.left t j)))
    (hC : ∀ t,D.c (e t)∈Submodule.span F2 (Set.range fun j : Fin 7 => vec 8 (checkedTarget.right t j))) : False := by
  apply checkedTarget_ordinary_impossible (fun t => D.a (e t)) (fun t => D.c (e t)) ?_ hA hC
  intro h i k
  simp_rw [hProfiles]
  rw [original_selected_full_restriction_equations D hD canonicalW J e hOutside,
    checkedTarget_matches_actual]

end Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_good
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_matches_actual
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_ordinary_impossible
#print axioms Sl3Rank.Sl3.Sem12SevenEightSlots.FirstLinear.checkedTarget_actual_original_impossible

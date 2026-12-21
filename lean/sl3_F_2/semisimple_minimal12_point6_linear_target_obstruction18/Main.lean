import sl3_F_2.semisimple_minimal12_point6_plain_linear_targets18.Main
import sl3_F_2.semisimple_minimal12_point6_extra_linear_targets18.Main

namespace Sl3Rank.Sl3.Sem12SlotMinors
open Matrix Finset Bits
set_option maxHeartbeats 4000000

/-- The first block contains the 942 unflagged linear records and the second
the 76 flagged records whose witnesses also use only the original 256 rows. -/
def allLinearTargetCases (i : Fin 1018) : CheckedPlainLinearCase :=
  if h : i.val<942 then checkedPlainLinearCases ⟨i.val,h⟩
  else
    let j : Fin 76 := ⟨i.val-942,by omega⟩
    let s := checkedExtraLinearCases j
    ⟨s.key,s.leaf,s.good,s.target_eq⟩

theorem all_linear_target_good (i : Fin 1018) : (allLinearTargetCases i).leaf.good :=
  (allLinearTargetCases i).good

/-- Every literal linear record excludes ordinary full factors for the actual
canonical restriction. Geometric normalization and transport remain separate. -/
theorem all_linear_target_ordinary_impossible (i : Fin 1018)
    (af cf : Fin 12 → Fin 8 → F2)
    (hT : ∀ h j k,∑ t,vec 4 ((allLinearTargetCases i).leaf.profiles t) h*(af t j*cf t k)=
      restrictionTarget canonicalW h j k)
    (hA : ∀ t,af t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((allLinearTargetCases i).leaf.left t j)))
    (hC : ∀ t,cf t∈Submodule.span F2 (Set.range fun j : Fin 5 =>
      vec 8 ((allLinearTargetCases i).leaf.right t j))) : False := by
  apply (allLinearTargetCases i).leaf.ordinary_impossible (all_linear_target_good i) af cf
  · intro h j k
    change _=literalTarget256 (allLinearTargetCases i).leaf.target h j k
    rw [(allLinearTargetCases i).target_eq,← canonical_target_eq]
    exact hT h j k
  · exact hA
  · exact hC

end Sl3Rank.Sl3.Sem12SlotMinors
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_linear_target_good
#print axioms Sl3Rank.Sl3.Sem12SlotMinors.all_linear_target_ordinary_impossible

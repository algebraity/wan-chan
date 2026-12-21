import sl3_F_2.multiset_floor_chain.PointData
import sl3_F_2.multiset_floor_chain.C3Local
namespace Sl3Rank.Sl3
open Sl3Rank.Sat
/-- All 26 precise finite multiset refutations, discharged in the RAM-only final replay. -/
def ChainPointUnsats : Prop :=
  ∀ i : Fin 26,
    let p := chainPointProjections.getD i ⟨0,0,0,0,[],[],[]⟩
    (toCNF (Point.encode 6 p.slots p.constraints)).Unsat
end Sl3Rank.Sl3

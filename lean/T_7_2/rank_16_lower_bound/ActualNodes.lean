import T_7_2.rank_16_lower_bound.NumericNodes
import T_7_2.rank_16_lower_bound.Data
namespace TanukiT72.InternalRank16
open InternalRank16Data
set_option maxHeartbeats 0
set_option maxRecDepth 100000
noncomputable section
def actualNodes (i : Fin 200) : SupportNode := decodedNode (getNode i.val)
def actualChild (a : RawSupportNode) (position : Nat) : Fin 200 :=
  let e := a.children.getD position default
  if h : e.child < 200 then ⟨e.child, h⟩ else ⟨0, by decide⟩
end
end TanukiT72.InternalRank16

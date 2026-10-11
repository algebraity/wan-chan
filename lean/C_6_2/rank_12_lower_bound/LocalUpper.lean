import C_6_2.local_hyperplane_rank_8_direct.Native

namespace TanukiC62.LocalNineWitness
open LocalGeneric LocalB
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

-- Tensor product of the rank-three F4 and dual-number Karatsuba formulas.
def firstMasks : Fin 9 → Nat := ![1,4,5,2,8,10,3,12,15]
def outputMasks : Fin 9 → Nat := ![15,12,12,5,4,4,10,8,8]
def inputs (s : Fin 9) : V4 := mask (firstMasks s)
def outputs (s : Fin 9) : V4 := mask (outputMasks s)

theorem exact_native : Exact bTensor inputs inputs outputs := by
  unfold Exact
  decide

#print axioms exact_native
end
end TanukiC62.LocalNineWitness

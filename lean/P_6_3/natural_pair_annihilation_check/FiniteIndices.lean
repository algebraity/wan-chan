import P_6_3.finite_certificate_chunking.CheckInterfaces
namespace TanukiP63.Support.PairFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def pairIndex (b : Fin 64) (k : Fin 256) : Fin 16218 :=
  ⟨(256*b.val+k.val)%16218,Nat.mod_lt _ (by decide)⟩

theorem pair_block_complete (i : Fin 16218) : ∃ b k, pairIndex b k = i := by
  let b : Fin 64 := ⟨i.val/256,by omega⟩
  let k : Fin 256 := ⟨i.val%256,Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [pairIndex,b,k]
  have h : 256*(i.val/256)+i.val%256=i.val := by omega
  rw [h,Nat.mod_eq_of_lt i.isLt]
#print axioms pair_block_complete
end
end TanukiP63.Support.PairFinite

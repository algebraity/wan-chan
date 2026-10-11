import P_6_3.plane_support_orbit_cover.Interfaces

namespace TanukiP63.Support.PlaneFinite
noncomputable section
set_option maxHeartbeats 0

def representativeIndex (b : Fin 17) (k : Fin 32) : Fin 526 :=
  ⟨(32*b.val+k.val)%526, Nat.mod_lt _ (by decide)⟩

def compactTargetIndex (b : Fin 4) (k : Fin 256) : Fin 946 :=
  ⟨(256*b.val+k.val)%946, Nat.mod_lt _ (by decide)⟩

def sameColorTargetIndex (b : Fin 42) (k : Fin 256) : Fin 10706 :=
  ⟨(256*b.val+k.val)%10706, Nat.mod_lt _ (by decide)⟩

theorem representative_block_complete (i : Fin 526) :
    ∃ b k, representativeIndex b k = i := by
  let b : Fin 17 := ⟨i.val / 32, by omega⟩
  let k : Fin 32 := ⟨i.val % 32, Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [representativeIndex,b,k]
  have he : 32*(i.val/32)+i.val%32=i.val := by omega
  rw [he, Nat.mod_eq_of_lt i.isLt]

theorem compact_block_complete (i : Fin 946) :
    ∃ b k, compactTargetIndex b k = i := by
  let b : Fin 4 := ⟨i.val / 256, by omega⟩
  let k : Fin 256 := ⟨i.val % 256, Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [compactTargetIndex,b,k]
  have he : 256*(i.val/256)+i.val%256=i.val := by omega
  rw [he, Nat.mod_eq_of_lt i.isLt]

theorem same_color_block_complete (i : Fin 10706) :
    ∃ b k, sameColorTargetIndex b k = i := by
  let b : Fin 42 := ⟨i.val / 256, by omega⟩
  let k : Fin 256 := ⟨i.val % 256, Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [sameColorTargetIndex,b,k]
  have he : 256*(i.val/256)+i.val%256=i.val := by omega
  rw [he, Nat.mod_eq_of_lt i.isLt]

#print axioms representative_block_complete
#print axioms compact_block_complete
#print axioms same_color_block_complete
end
end TanukiP63.Support.PlaneFinite

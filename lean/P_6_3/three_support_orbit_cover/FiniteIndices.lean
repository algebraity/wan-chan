import P_6_3.three_support_orbit_cover.Interfaces
import P_6_3.d_family_activity_alignment.CanonicalScope

namespace TanukiP63.Support.ThreeFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sourceIndex (b : Fin 48) (k : Fin 32) : Fin 1510 :=
  ⟨(32*b.val+k.val)%1510, Nat.mod_lt _ (by decide)⟩

def targetIndex (b : Fin 54) (k : Fin 256) : Fin 13800 :=
  ⟨(256*b.val+k.val)%13800, Nat.mod_lt _ (by decide)⟩

theorem source_block_complete (i : Fin 1510) : ∃ b k, sourceIndex b k = i := by
  let b : Fin 48 := ⟨i.val/32,by omega⟩
  let k : Fin 32 := ⟨i.val%32,Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [sourceIndex,b,k]
  have he : 32*(i.val/32)+i.val%32=i.val := by omega
  rw [he,Nat.mod_eq_of_lt i.isLt]

theorem target_block_complete (i : Fin 13800) : ∃ b k, targetIndex b k = i := by
  let b : Fin 54 := ⟨i.val/256,by omega⟩
  let k : Fin 256 := ⟨i.val%256,Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [targetIndex,b,k]
  have he : 256*(i.val/256)+i.val%256=i.val := by omega
  rw [he,Nat.mod_eq_of_lt i.isLt]

def SelectedSourceValid (i : Fin 1510) : Prop :=
  SameColorThreeEmbeddingNatValid (SameColorSupportData.threes (ThreeCoverData.representatives i)) ∧
    SameColorThreeThreshold (SameColorSupportData.threes (ThreeCoverData.representatives i))

instance (i : Fin 1510) : Decidable (SelectedSourceValid i) := by
  unfold SelectedSourceValid SameColorThreeEmbeddingNatValid SameColorThreeThreshold
  infer_instance

theorem selected_source_activity_cap (i : Fin 1510) :
    ActivityCap (SameColorSupportData.threes (ThreeCoverData.representatives i)).embeddings 12 :=
  DScope.all_original_d_activity (ThreeCoverData.representatives i)

#print axioms source_block_complete
#print axioms target_block_complete
#print axioms selected_source_activity_cap
end
end TanukiP63.Support.ThreeFinite

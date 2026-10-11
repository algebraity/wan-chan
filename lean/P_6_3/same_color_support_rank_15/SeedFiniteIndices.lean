import P_6_3.same_color_support_rank_15.CFamilyActivity
import P_6_3.same_color_support_rank_15.SameColorAveraging

namespace TanukiP63.Support.SameColorFinite
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def seedIndex (b : Fin 62) (k : Fin 8) : Fin 492 :=
  ⟨(8*b.val+k.val)%492, Nat.mod_lt _ (by decide)⟩

theorem seed_block_complete (i : Fin 492) : ∃ b k, seedIndex b k = i := by
  let b : Fin 62 := ⟨i.val/8,by omega⟩
  let k : Fin 8 := ⟨i.val%8,Nat.mod_lt _ (by decide)⟩
  refine ⟨b,k,?_⟩
  apply Fin.ext
  dsimp [seedIndex,b,k]
  have he : 8*(i.val/8)+i.val%8=i.val := by omega
  rw [he,Nat.mod_eq_of_lt i.isLt]

def SeedValid (i : Fin 492) : Prop := CFamilyNatValid i ∧
  SameColorSeedEmbeddingNatValid (SameColorSupportData.seeds i) ∧
    SameColorSeedThreshold (SameColorSupportData.seeds i) ∧
      13 ≤ (SameColorSupportData.seeds i).lower

instance (i : Fin 492) : Decidable (SeedValid i) := by
  unfold SeedValid SameColorSeedEmbeddingNatValid SameColorSeedThreshold
  infer_instance

theorem seed_activity_cap (i : Fin 492) (h : SeedValid i) :
    ActivityCap (SameColorSupportData.seeds i).embeddings 39 :=
  c_family_activity_cap i h.1

#print axioms seed_block_complete
#print axioms seed_activity_cap
end
end TanukiP63.Support.SameColorFinite

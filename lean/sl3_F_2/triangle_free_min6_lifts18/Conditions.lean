import sl3_F_2.triangle_free_min6_lifts18.Messages
import sl3_F_2.triangle_free_min6_lifts18.Numeric

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual Bits
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
variable {f : Fin 18 → Fin 8 → F2}

theorem Frame.firstCount_le (F : Frame f) (u : Fin 7 → F2) : F.firstCount u≤5 := by
  exact (card_le_card (filter_subset _ _)).trans (by simp)

theorem residual_zero (k : Fin 2) : residualCount k 0=0 := by simp [residualCount,supportWeight,map_zero]

theorem Frame.weight4_count (F : Frame f)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (u : Fin 7 → F2) (h4 : residualCount F.kind u=4) : 2≤F.firstCount u ∧ F.firstCount u≤4 := by
  have hu : u≠0 := by intro he;rw [he,residual_zero] at h4;omega
  have h0 : F.basis (0,u)≠0 := by
    intro he
    have hh := F.basis.injective (he.trans F.basis.map_zero.symm)
    exact hu (congrArg Prod.snd hh)
  have h1 : F.basis (1,u)≠0 := by
    intro he
    have hh := F.basis.injective (he.trans F.basis.map_zero.symm)
    have hf := congrArg Prod.fst hh
    exact (by decide : (1 : F2)≠0) hf
  have hlo := hmin _ h0
  have hhi := hmin _ h1
  have hw0 := F.weight_zero u
  have hw1 := F.weight_one u
  omega

theorem Frame.flags_weight4 (F : Frame f) (u : Fin 7 → F2) (h4 : residualCount F.kind u=4) :
    (weight f (F.basis (0,u))=6 ↔ F.firstCount u=2) ∧
      (weight f (F.basis (1,u))=6 ↔ F.firstCount u=4) := by
  have h0 := F.weight_zero u
  have h1 := F.weight_one u
  omega

theorem Frame.flags_weight6 (F : Frame f) (u : Fin 7 → F2) (h6 : residualCount F.kind u=6) :
    (weight f (F.basis (0,u))=6 ↔ F.firstCount u=0) ∧ weight f (F.basis (1,u))≠6 := by
  have h0 := F.weight_zero u
  have h1 := F.weight_one u
  have hc := F.firstCount_le u
  omega

theorem Frame.flags_weight_high (F : Frame f) (u : Fin 7 → F2) (hh : 8≤residualCount F.kind u) :
    weight f (F.basis (0,u))≠6 ∧ weight f (F.basis (1,u))≠6 := by
  have h0 := F.weight_zero u
  have h1 := F.weight_one u
  have hc := F.firstCount_le u
  omega

theorem residual_weight_cases : ∀ (k : Fin 2) (u : Fin 7 → F2),
    residualCount k u=0 ∨ residualCount k u=4 ∨ residualCount k u=6 ∨
      residualCount k u=8 ∨ residualCount k u=10 ∨ residualCount k u=12 := by decide +kernel

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.weight4_count
#print axioms Sl3Rank.TriangleFreeLifts.Frame.flags_weight6

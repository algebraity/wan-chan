import sl3_F_2.triangle_free_min6_lifts18.Coordinates

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
variable {f : Fin 18 → Fin 8 → F2}

noncomputable def Frame.firstCount (F : Frame f) (u : Fin 7 → F2) : ℕ :=
  (univ.filter fun i : Fin 5 => F.forms i ⬝ᵥ u=1).card

def residualCount (k : Fin 2) (u : Fin 7 → F2) : ℕ := supportWeight (Canonical.generatorMap k u)

theorem Frame.outside_count (F : Frame f) (s : F2) (u : Fin 7 → F2) :
    (univ.filter fun j : Fin 12 => f (F.outside (F.permutation j)).val ⬝ᵥ F.basis (s,u)=1).card=
      residualCount F.kind u := by
  unfold residualCount supportWeight
  congr 1
  ext j
  simp only [mem_filter,mem_univ,true_and]
  rw [F.outside_values]

theorem Frame.support_count_zero (F : Frame f) (u : Fin 7 → F2) :
    (univ.filter fun i : Fin 6 => f (F.support i).val ⬝ᵥ F.basis (0,u)=1).card=F.firstCount u := by
  simp only [card_filter]
  rw [Fin.sum_univ_castSucc,show (Fin.last 5 : Fin 6)=5 from by decide +kernel]
  have hl : (if f (F.support 5).val ⬝ᵥ F.basis (0,u)=1 then (1 : ℕ) else 0)=0 := by
    rw [F.support_values,F.last_zero,zero_dotProduct]
    simp
  rw [hl,add_zero]
  unfold Frame.firstCount
  rw [card_filter]
  apply sum_congr rfl
  intro i _
  rw [F.support_values,zero_add]
  rfl

theorem Frame.support_count_one (F : Frame f) (u : Fin 7 → F2) :
    (univ.filter fun i : Fin 6 => f (F.support i).val ⬝ᵥ F.basis (1,u)=1).card+F.firstCount u=6 := by
  simp only [card_filter]
  rw [Fin.sum_univ_castSucc,show (Fin.last 5 : Fin 6)=5 from by decide +kernel]
  have hl : (if f (F.support 5).val ⬝ᵥ F.basis (1,u)=1 then (1 : ℕ) else 0)=1 := by
    rw [F.support_values,F.last_zero,zero_dotProduct]
    simp
  rw [hl]
  have he : (∑ i : Fin 5,if f (F.support i.castSucc).val ⬝ᵥ F.basis (1,u)=1 then (1 : ℕ) else 0)=
      (univ.filter fun i : Fin 5 => ¬F.forms i ⬝ᵥ u=1).card := by
    rw [card_filter]
    apply sum_congr rfl
    intro i _
    rw [F.support_values]
    have hb := (by decide +kernel : ∀ a : F2,1+a=1 ↔ ¬a=1) (F.forms i ⬝ᵥ u)
    change (if 1+F.forms i ⬝ᵥ u=1 then (1 : ℕ) else 0)=(if ¬F.forms i ⬝ᵥ u=1 then 1 else 0)
    simp only [hb]
  rw [he]
  have hc := card_filter_add_card_filter_not (s := (univ : Finset (Fin 5)))
    (fun i => F.forms i ⬝ᵥ u=1)
  change F.firstCount u+_=5 at hc
  omega

theorem Frame.weight_zero (F : Frame f) (u : Fin 7 → F2) :
    weight f (F.basis (0,u))=residualCount F.kind u+F.firstCount u := by
  rw [F.weight_blocks,F.outside_count,F.support_count_zero,Nat.add_comm]

theorem Frame.weight_one (F : Frame f) (u : Fin 7 → F2) :
    weight f (F.basis (1,u))+F.firstCount u=residualCount F.kind u+6 := by
  have hh := F.weight_blocks (F.basis (1,u))
  rw [F.outside_count] at hh
  have hc := F.support_count_one u
  omega

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.weight_zero
#print axioms Sl3Rank.TriangleFreeLifts.Frame.weight_one

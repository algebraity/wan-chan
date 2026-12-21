import sl3_F_2.triangle_free_min6_lifts18.Conditions

namespace Sl3Rank.TriangleFreeLifts
open Finset Matrix LowWeightDirections TriangleFreeResidual
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000
variable {f : Fin 18 → Fin 8 → F2}

def parityForm (f : Fin 18 → Fin 8 → F2) : (Fin 8 → F2) →ₗ[F2] F2 := dotForm (∑ t,f t)

theorem parity_weight (f : Fin 18 → Fin 8 → F2) (x : Fin 8 → F2) :
    parityForm f x=(weight f x : F2) := by
  change (∑ t,f t) ⬝ᵥ x=(weight f x : F2)
  rw [sum_dotProduct]
  unfold weight suppY
  rw [card_filter,Nat.cast_sum]
  apply sum_congr rfl
  intro t _
  simp only [Nat.cast_ite,Nat.cast_one,Nat.cast_zero]
  exact (by decide +kernel : ∀ a : F2,a=(if a=1 then 1 else 0)) _

theorem even_iff_parity_zero (f : Fin 18 → Fin 8 → F2) (x : Fin 8 → F2) :
    weight f x%2=0 ↔ parityForm f x=0 := by
  rw [parity_weight,ZMod.natCast_eq_zero_iff,Nat.dvd_iff_mod_eq_zero]

theorem residual_sum_zero : ∀ (k : Fin 2) (u : Fin 7 → F2),
    ∑ j : Fin 12,Canonical.generatorMap k u j=0 := by decide +kernel

theorem Frame.sum_blocks (F : Frame f) (x : Fin 8 → F2) :
    (∑ t : Fin 18,f t ⬝ᵥ x)=(∑ i : Fin 6,f (F.support i).val ⬝ᵥ x)+
      (∑ j : Fin 12,f (F.outside (F.permutation j)).val ⬝ᵥ x) := by
  rw [← Equiv.sum_comp F.coordinates,Fintype.sum_sum_type]
  rfl

theorem Frame.parity_support_sum (F : Frame f) (s : F2) (u : Fin 7 → F2) :
    (∑ i : Fin 6,f (F.support i).val ⬝ᵥ F.basis (s,u))=∑ i : Fin 5,F.forms i ⬝ᵥ u := by
  simp_rw [F.support_values]
  rw [sum_add_distrib]
  have hs : (∑ i : Fin 6,s)=0 := by
    simp [sum_const,nsmul_eq_mul,show (6 : F2)=0 from by decide +kernel]
  rw [hs,zero_add,Fin.sum_univ_castSucc,show (Fin.last 5 : Fin 6)=5 from by decide +kernel,
    F.last_zero,zero_dotProduct,add_zero]
  rfl

theorem Frame.parity_basis (F : Frame f) (s : F2) (u : Fin 7 → F2) :
    parityForm f (F.basis (s,u))=(∑ i : Fin 5,F.forms i) ⬝ᵥ u := by
  change (∑ t,f t) ⬝ᵥ F.basis (s,u)=_
  rw [sum_dotProduct,F.sum_blocks,F.parity_support_sum]
  have ho : (∑ j : Fin 12,f (F.outside (F.permutation j)).val ⬝ᵥ F.basis (s,u))=0 := by
    simp_rw [F.outside_values]
    exact residual_sum_zero F.kind u
  rw [ho,add_zero,sum_dotProduct]

theorem Frame.odd_row_exists (F : Frame f) (hnz : ∀ t,f t≠0)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    ∃ j : Fin 7,(∑ i : Fin 5,F.forms i j)=1 := by
  classical
  by_contra hn
  push Not at hn
  have hs : (∑ i : Fin 5,F.forms i)=0 := by
    funext j
    simp only [Finset.sum_apply]
    exact (by decide +kernel : ∀ a : F2,a≠1 → a=0) _ (hn j)
  obtain ⟨x,hodd⟩ := triangle_free_has_odd_word f hnz hmin hno
  obtain ⟨p,rfl⟩ := F.basis.surjective x
  rcases p with ⟨s,u⟩
  have heven : weight f (F.basis (s,u))%2=0 := by
    apply (even_iff_parity_zero f _).2
    rw [F.parity_basis,hs,zero_dotProduct]
  omega

end Sl3Rank.TriangleFreeLifts
#print axioms Sl3Rank.TriangleFreeLifts.Frame.odd_row_exists

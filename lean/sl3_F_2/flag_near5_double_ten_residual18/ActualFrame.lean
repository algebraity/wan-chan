import sl3_F_2.flag_near5_double_ten_residual18.FrameLifts

namespace Sl3Rank.Sl3.FlagDoubleTen
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

/-- All full five-frame necessities, derived from the same actual factors.
In particular neither opposite family is assumed to lie in the image. -/
theorem frame_facts (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈flagsL) (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) :
    let I := activeSlots D.a (vec 8 x)
    let A := colMat (fun t : I => D.a t)
    let B := colMat (fun t : I => D.b t)
    let C := colMat (fun t : I => D.c t)
    Fintype.card I=5 ∧ B.rank=4 ∧ B*ᵥ (fun _ => 1)=0 ∧
      B*Cᵀ=tau.contract1 (vec 8 x) ∧ A*Bᵀ=tau.contract1 (vec 8 x) ∧
      (∀ t : I,∀ w∈radical tau (vec 8 x),D.b t ⬝ᵥ w=0) := by
  classical
  dsimp only
  let I := activeSlots D.a (vec 8 x)
  let A := colMat (fun t : I => D.a t)
  let B := colMat (fun t : I => D.b t)
  let C := colMat (fun t : I => D.c t)
  have hI : Fintype.card I=5 := by rw [Fintype.card_coe];exact ha
  have hs := shared_five_block D hD x hx ha hc
  have hann (t : I) (w : V8) (hw : w∈radical tau (vec 8 x)) : D.b t ⬝ᵥ w=0 := by
    have ht : (t : Fin 18)∈zeroSlots D.b (radical tau (vec 8 x)) := by rw [← hs.1];exact t.2
    exact (mem_filter.1 ht).2 w hw
  have hBC : B*Cᵀ=tau.contract1 (vec 8 x) := by
    rw [show B*Cᵀ=∑ t : I,vecMulVec (D.b t) (D.c t) from colMat_mul_transpose _ _]
    rw [Finset.sum_coe_sort I (fun t : Fin 18 => vecMulVec (D.b t) (D.c t))]
    rw [← hD,Decomp.contract1_eval_active]
    rfl
  have hAB : A*Bᵀ=tau.contract1 (vec 8 x) := by
    let E := D.swap23.swap12
    have hE : E.eval=tau := by rw [Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap23_eq,tau_isSymm.swap12_eq]
    have hm := E.contract1_eval_active (vec 8 x)
    rw [hE] at hm
    change tau.contract1 (vec 8 x)=∑ t∈activeSlots D.c (vec 8 x),vecMulVec (D.a t) (D.b t) at hm
    rw [← FlagCross.support_first_third_equal D hD x hx ha hc] at hm
    rw [show A*Bᵀ=∑ t : I,vecMulVec (D.a t) (D.b t) from colMat_mul_transpose _ _]
    rw [Finset.sum_coe_sort I (fun t : Fin 18 => vecMulVec (D.a t) (D.b t))]
    exact hm.symm
  have hlo : 4≤B.rank := (FlagFive.rank_floor x hx).trans (hBC ▸ Matrix.rank_mul_le_left B Cᵀ)
  obtain ⟨p,hp,hpx⟩ := FlagTen.geometries_cover x hx
  have hpg := p.good_of_ready (List.all_eq_true.1 FlagTen.geometries_ready p hp)
  have hRB : p.R*B=0 := by
    ext i t
    change p.R i ⬝ᵥ D.b t=0
    rw [dotProduct_comm]
    apply hann
    rw [← hpx]
    exact p.rows_mem hpg i
  have hhi := Matrix.rank_add_rank_le_card_of_mul_eq_zero hRB
  rw [p.R_rank hpg,Fintype.card_fin] at hhi
  have hBrank : B.rank=4 := by omega
  have hone : B*ᵥ (fun _ => 1)=0 := by
    funext i
    have hz := congrFun (FlagTen.frame_middle_sum_zero D hD x hx ha hc) i
    rw [← Finset.sum_coe_sort I (fun t : Fin 18 => D.b t)] at hz
    simpa only [B,colMat,Matrix.of_apply,Matrix.mulVec,dotProduct,mul_one,Finset.sum_apply,Pi.zero_apply] using hz
  exact ⟨hI,hBrank,hone,hBC,hAB,hann⟩

end Sl3Rank.Sl3.FlagDoubleTen
#print axioms Sl3Rank.Sl3.FlagDoubleTen.frame_facts

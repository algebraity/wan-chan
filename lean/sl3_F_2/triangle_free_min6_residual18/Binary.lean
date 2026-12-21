import sl3_F_2.triangle_free_min6_residual18.Family

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix LowWeightDirections
set_option maxHeartbeats 2400000

noncomputable def codeWord (f : Fin 18 → Fin 8 → F2) (x : Fin 8 → F2) : Fin 18 → Bool :=
  fun t => decide (f t ⬝ᵥ x=1)

def NoSixTriple (f : Fin 18 → Fin 8 → F2) : Prop :=
  ∀ x y : Fin 8 → F2,x≠y → weight f x=6 → weight f y=6 → weight f (x+y)≠6

theorem codeWord_weight (f : Fin 18 → Fin 8 → F2) (x : Fin 8 → F2) :
    bitWeight (codeWord f x)=weight f x := by
  classical
  unfold bitWeight codeWord weight suppY
  simp only [decide_eq_true_eq]

theorem codeWord_distance (f : Fin 18 → Fin 8 → F2) (x y : Fin 8 → F2) :
    bitDistance (codeWord f x) (codeWord f y)=weight f (x+y) := by
  classical
  unfold bitDistance codeWord weight suppY
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and,dotProduct_add]
  exact (by decide +kernel : ∀ a b : F2,decide (a=1)≠decide (b=1) ↔ a+b=1) _ _

theorem binary_distance_intersection {n : ℕ} (a b : Fin n → Bool) :
    bitDistance a b+2*(univ.filter fun j => a j=true ∧ b j=true).card=bitWeight a+bitWeight b := by
  unfold bitDistance bitWeight
  simp only [card_filter]
  rw [mul_sum,← sum_add_distrib,← sum_add_distrib]
  apply sum_congr rfl
  intro j _
  exact (by decide +kernel : ∀ a b : Bool,
    (if a≠b then (1 : ℕ) else 0)+2*(if a=true ∧ b=true then 1 else 0)=
      (if a=true then 1 else 0)+(if b=true then 1 else 0)) (a j) (b j)

theorem short_eq_weight_six (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) :
    shortDirections f=univ.filter fun x => weight f x=6 := by
  classical
  ext x
  simp only [shortDirections,mem_filter,mem_univ,true_and]
  constructor
  · intro ⟨hx,hw⟩
    have hh := hmin x hx;omega
  · intro hw
    refine ⟨?_,by omega⟩
    intro hx
    subst x
    have hz : weight f 0=0 := by simp [weight,suppY,dotProduct_zero]
    omega

theorem triangle_free_short_le24 (f : Fin 18 → Fin 8 → F2)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) (hno : NoSixTriple f) :
    (shortDirections f).card≤24 := by
  classical
  rw [short_eq_weight_six f hmin]
  apply weight_six_distance_eight_card_le24 _ (codeWord f)
  · intro x hx
    rw [codeWord_weight]
    exact (mem_filter.1 hx).2
  · intro x hx y hy hxy
    have h6x := (mem_filter.1 hx).2
    have h6y := (mem_filter.1 hy).2
    have hn := hno x y hxy h6x h6y
    have hsum : x+y≠0 := by
      intro hz
      apply hxy
      have hh := congrArg (fun z : Fin 8 → F2 => z+y) hz
      have hyy : y+y=0 := by funext i;exact F2.add_self _
      simpa only [add_assoc,hyy,add_zero,zero_add] using hh
    have hlo := hmin (x+y) hsum
    have he := binary_distance_intersection (codeWord f x) (codeWord f y)
    rw [codeWord_distance,codeWord_weight,codeWord_weight,h6x,h6y] at he
    rw [codeWord_distance]
    omega

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.triangle_free_short_le24

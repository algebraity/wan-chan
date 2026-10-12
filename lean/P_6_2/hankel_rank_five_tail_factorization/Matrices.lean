import P_6_2.six_rank_output_tail_support.Support

open scoped BigOperators
namespace TanukiP62.HankelTail
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def degree (i j : Fin 6) : Fin 11 := ⟨i.val+j.val,by omega⟩
def base : Fin 11 → Fin 6 × Fin 6 :=
  ![(0,0),(0,1),(0,2),(0,3),(0,4),(0,5),(5,1),(5,2),(5,3),(5,4),(5,5)]
def rowPair : Fin 25 → Fin 6 × Fin 6 :=
  ![(1,0),(1,1),(1,2),(1,3),(1,4),(1,5),
    (2,0),(2,1),(2,2),(2,3),(2,4),(2,5),
    (3,0),(3,1),(3,2),(3,3),(3,4),(3,5),
    (4,0),(4,1),(4,2),(4,3),(4,4),(4,5),(5,0)]
def rowBase (r : Fin 25) : Fin 6 × Fin 6 := base (degree (rowPair r).1 (rowPair r).2)

theorem degree_base : ∀ k : Fin 11, degree (base k).1 (base k).2 = k := by
  unfold degree base
  decide +kernel

theorem row_scope : Function.Injective rowPair ∧ Function.Injective base ∧
    (∀ r : Fin 25, rowPair r ≠ rowBase r) ∧
    (∀ i j : Fin 6, (i,j) = base (degree i j) ∨ ∃ r : Fin 25, rowPair r = (i,j)) := by
  unfold Function.Injective rowPair rowBase base degree
  decide +kernel

theorem add_eq_zero_iff_equal : ∀ x y : F2, x+y=0 ↔ x=y := by
  decide +kernel

def quotient (M : Matrix (Fin 6) (Fin 6) F2) : Fin 25 → F2 := fun r =>
  M (rowPair r).1 (rowPair r).2 + M (rowBase r).1 (rowBase r).2

def IsHankel (M : Matrix (Fin 6) (Fin 6) F2) : Prop :=
  ∀ i j : Fin 6, M i j = M (base (degree i j)).1 (base (degree i j)).2

theorem quotient_zero_iff (M : Matrix (Fin 6) (Fin 6) F2) : quotient M = 0 ↔ IsHankel M := by
  constructor
  · intro h i j
    rcases row_scope.2.2.2 i j with hb | ⟨r,hr⟩
    · exact congrArg (fun p : Fin 6 × Fin 6 => M p.1 p.2) hb
    · have hz := congrFun h r
      change M (rowPair r).1 (rowPair r).2 + M (rowBase r).1 (rowBase r).2 = 0 at hz
      apply (add_eq_zero_iff_equal _ _).mp
      simpa only [rowBase,hr] using hz
  · intro h
    funext r
    exact (add_eq_zero_iff_equal _ _).mpr (h (rowPair r).1 (rowPair r).2)

def pairProduct (u v : Fin 16 → VecIn) (s : Fin 16) (p : Fin 6 × Fin 6) : F2 :=
  u s p.1 * v s p.2
def difference (u v : Fin 16 → VecIn) (s : Fin 16) (r : Fin 25) : F2 :=
  pairProduct u v s (rowPair r) + pairProduct u v s (rowBase r)
def C (w : Fin 16 → VecOut) : Matrix (Fin 11) (Fin 13) F2 :=
  fun k s => w (InputContraction.tail s) k
def D (u v : Fin 16 → VecIn) : Matrix (Fin 25) (Fin 13) F2 :=
  fun r s => difference u v (InputContraction.tail s) r

def SelectedInputs (u v : Fin 16 → VecIn) : Prop :=
  ∀ a : Fin 3, u (slot a) = selected a ∧ v (slot a) = selected a

theorem selected_difference : ∀ a : Fin 3, ∀ r : Fin 25,
    selected a (rowPair r).1 * selected a (rowPair r).2 +
      selected a (rowBase r).1 * selected a (rowBase r).2 = 0 := by
  unfold selected rowPair rowBase base degree
  decide +kernel

theorem prefix_difference_zero (u v : Fin 16 → VecIn) (hs : SelectedInputs u v)
    (a : Fin 3) (r : Fin 25) : difference u v (slot a) r = 0 := by
  unfold difference pairProduct
  rw [(hs a).1,(hs a).2]
  exact selected_difference a r

theorem difference_sum_zero (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (r : Fin 25) (k : Fin 11) :
    (∑ s : Fin 16, difference u v s r * w s k) = 0 := by
  simp only [difference,pairProduct,add_mul,Finset.sum_add_distrib]
  rw [he,he]
  have hb := degree_base (degree (rowPair r).1 (rowPair r).2)
  have hv := congrArg Fin.val hb
  change (rowBase r).1.val + (rowBase r).2.val =
    (rowPair r).1.val + (rowPair r).2.val at hv
  unfold tensor
  rw [hv]
  exact (add_eq_zero_iff_equal _ _).mpr rfl

theorem annihilation (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hs : SelectedInputs u v) : D u v * (C w).transpose = 0 := by
  ext r k
  have hh := difference_sum_zero u v w he r k
  rw [Fin.sum_univ_add (a := 3) (b := 13)] at hh
  have hz : (∑ a : Fin 3, difference u v (a.castAdd 13) r * w (a.castAdd 13) k) = 0 := by
    apply Finset.sum_eq_zero
    intro a _
    have ha : a.castAdd 13 = slot a := Fin.ext rfl
    rw [ha,prefix_difference_zero u v hs,zero_mul]
  rw [hz,zero_add] at hh
  have htail : ∀ s : Fin 13, s.natAdd 3 = InputContraction.tail s := by
    intro s
    exact Fin.ext (by simp [InputContraction.tail];omega)
  simpa only [Matrix.mul_apply,Matrix.transpose_apply,D,C,htail,Matrix.zero_apply] using hh

def coordinate (j : Fin 8) : Fin 11 := ⟨j.val+1,by omega⟩
def C8 (w : Fin 16 → VecOut) : Matrix (Fin 8) (Fin 13) F2 :=
  (C w).submatrix coordinate id
def recovery (u v : Fin 16 → VecIn) : Matrix (Fin 13) (Fin 8) F2 := fun s j =>
  pairProduct u v (InputContraction.tail s) (base (coordinate j)) +
    pairProduct u v (InputContraction.tail s) (base 9)

theorem prefix_recovery_zero : ∀ a : Fin 3, ∀ j : Fin 8,
    selected a (base (coordinate j)).1 * selected a (base (coordinate j)).2 +
      selected a (base 9).1 * selected a (base 9).2 = 0 := by
  unfold selected base coordinate
  decide +kernel

theorem recovery_full (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (j : Fin 8) (k : Fin 11) :
    (∑ s : Fin 16, (pairProduct u v s (base (coordinate j)) + pairProduct u v s (base 9)) * w s k) =
      tensor (base (coordinate j)).1 (base (coordinate j)).2 k + tensor (base 9).1 (base 9).2 k := by
  simp only [pairProduct,add_mul,Finset.sum_add_distrib]
  rw [he,he]

theorem recovery_target : ∀ i j : Fin 8,
    tensor (base (coordinate j)).1 (base (coordinate j)).2 (coordinate i) +
      tensor (base 9).1 (base 9).2 (coordinate i) = (1 : Matrix (Fin 8) (Fin 8) F2) i j := by
  simp only [Matrix.one_apply]
  unfold base coordinate tensor
  decide +kernel

theorem recovery_identity (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hs : SelectedInputs u v) : C8 w * recovery u v = 1 := by
  ext i j
  have hh := recovery_full u v w he j (coordinate i)
  rw [Fin.sum_univ_add (a := 3) (b := 13)] at hh
  have hz : (∑ a : Fin 3,
      (pairProduct u v (a.castAdd 13) (base (coordinate j)) + pairProduct u v (a.castAdd 13) (base 9)) *
        w (a.castAdd 13) (coordinate i)) = 0 := by
    apply Finset.sum_eq_zero
    intro a _
    have ha : a.castAdd 13 = slot a := Fin.ext rfl
    simp only [ha,pairProduct,(hs a).1,(hs a).2,prefix_recovery_zero,zero_mul]
  rw [hz,zero_add] at hh
  rw [recovery_target] at hh
  change (∑ s : Fin 13, w (InputContraction.tail s) (coordinate i) *
    (pairProduct u v (InputContraction.tail s) (base (coordinate j)) +
      pairProduct u v (InputContraction.tail s) (base 9))) = _
  rw [← hh]
  apply Finset.sum_congr rfl
  intro s _
  have htail : s.natAdd 3 = InputContraction.tail s := Fin.ext (by simp [InputContraction.tail];omega)
  rw [htail]
  ring

theorem tail_rank_at_least_eight (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hs : SelectedInputs u v) : 8 ≤ (C w).rank := by
  have hh := Matrix.rank_mul_le_left (C8 w) (recovery u v)
  rw [recovery_identity u v w he hs,Matrix.rank_one,Fintype.card_fin] at hh
  exact hh.trans (Matrix.rank_submatrix_le (C w) coordinate id)

theorem rank_at_most_five (u v : Fin 16 → VecIn) (w : Fin 16 → VecOut)
    (he : coefficientExact u v w) (hs : SelectedInputs u v) : (D u v).rank ≤ 5 := by
  have hsum := Matrix.rank_add_rank_le_card_of_mul_eq_zero (annihilation u v w he hs)
  rw [Matrix.rank_transpose,Fintype.card_fin] at hsum
  have hr := tail_rank_at_least_eight u v w he hs
  omega

#print axioms row_scope
#print axioms quotient_zero_iff
#print axioms annihilation
#print axioms recovery_identity
#print axioms tail_rank_at_least_eight
#print axioms rank_at_most_five
end
end TanukiP62.HankelTail

import sl3_F_2.plane65_radical_defect19.Replacement

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 800000

def planeOtherGroup {ι : Type*} [Fintype ι] {r : ℕ}
    (D : Decomp ι ι ι r) (x y : ι → F2) : Finset (Fin r) :=
  univ.filter (fun t => D.a t ⬝ᵥ x=0 ∧ D.a t ⬝ᵥ y=1)

/-- Keep all x-active terms and replace the remaining nonzero plane color by
its matrix rank. This is an ordinary decomposition of the restricted tensor. -/
theorem plane_common_group_rank_bound {ι : Type*} [Fintype ι] [DecidableEq ι] {r : ℕ}
    (D : Decomp ι ι ι r) (x y : ι → F2) :
    D.eval.rrank (plane x y) ⊤ ⊤ ≤ D.wt1 x+
      (∑ t∈planeOtherGroup D x y,vecMulVec (D.b t) (D.c t)).rank := by
  classical
  let G := univ.filter (fun t => D.a t ⬝ᵥ x=1)
  let H := planeOtherGroup D x y
  let E := D.map (Matrix.of ![x,y]) (1 : Matrix ι ι F2) (1 : Matrix ι ι F2)
  have hE0 : ∀ t,E.a t 0=D.a t ⬝ᵥ x := by
    intro t
    change x ⬝ᵥ D.a t=D.a t ⬝ᵥ x
    exact dotProduct_comm _ _
  have hE1 : ∀ t,E.a t 1=D.a t ⬝ᵥ y := by
    intro t
    change y ⬝ᵥ D.a t=D.a t ⬝ᵥ y
    exact dotProduct_comm _ _
  have hGH : Disjoint G H := by
    rw [disjoint_left]
    intro t htG htH
    have hg := (mem_filter.1 htG).2
    have hh := (mem_filter.1 htH).2.1
    rw [hg] at hh
    exact one_ne_zero hh
  have hH : ∀ t∈H,E.a t=![0,1] := by
    intro t ht
    obtain ⟨hx,hy⟩ := (mem_filter.1 ht).2
    ext i
    fin_cases i
    · change E.a t 0=0
      rw [hE0,hx]
    · change E.a t 1=1
      rw [hE1,hy]
  have hzero : ∀ t,t∉G∪H → E.a t=0 := by
    intro t ht
    have hx : D.a t ⬝ᵥ x=0 := by
      rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with hx | hx
      · exact hx
      · exact False.elim (ht (mem_union_left H (mem_filter.2 ⟨mem_univ t,hx⟩)))
    have hy : D.a t ⬝ᵥ y=0 := by
      rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ y) with hy | hy
      · exact hy
      · exact False.elim (ht (mem_union_right G (mem_filter.2 ⟨mem_univ t,hx,hy⟩)))
    ext i
    fin_cases i
    · change E.a t 0=0
      rw [hE0,hx]
    · change E.a t 1=0
      rw [hE1,hy]
  have hb := replace_common_first_group E G H hGH ![0,1] hH hzero
  have hEp : E.eval=pencilT (D.eval.contract1 x) (D.eval.contract1 y) := by
    rw [Decomp.eval_map,map_rows2]
  have hN : (∑ t∈H,vecMulVec (E.b t) (E.c t))=
      ∑ t∈H,vecMulVec (D.b t) (D.c t) := by
    simp only [E,Decomp.map,Matrix.one_mulVec]
  rw [hEp,hN] at hb
  rw [rrank_plane_eq]
  exact hb

end Sl3Rank
#print axioms Sl3Rank.plane_common_group_rank_bound

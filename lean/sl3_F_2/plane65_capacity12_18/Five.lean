import sl3_F_2.plane65_capacity12_18.Geometry

namespace Sl3Rank
open Matrix Finset
set_option maxHeartbeats 1000000

/-- Finite-set form of the five-column binary radical obstruction. -/
theorem five_radical_sum_impossible {n t : Type*} [Fintype n] [DecidableEq n]
    (S : Finset t) (b c : t → n → F2) (L : Matrix (Fin 2) n F2)
    (hS : S.card=5)
    (hleft : L*(∑ s∈S,vecMulVec (b s) (c s))=0)
    (hright : (∑ s∈S,vecMulVec (b s) (c s))*Lᵀ=0)
    (hB : ∀ s∈S,L*ᵥ b s≠0) (hC : ∀ s∈S,L*ᵥ c s≠0)
    (hN : 3≤(∑ s∈S,vecMulVec (b s) (c s)).rank) : False := by
  classical
  let B := columnMatrix S b
  let C := columnMatrix S c
  have hm : B*Cᵀ=∑ s∈S,vecMulVec (b s) (c s) := columnMatrix_mul_transpose S b c
  have hcolB : ∀ s : S,(fun i => (L*B) i s)=L*ᵥ b s := by
    intro s
    rfl
  have hcolC : ∀ s : S,(fun i => (L*C) i s)=L*ᵥ c s := by
    intro s
    rfl
  have hBn : ∀ s : S,(fun i => (L*B) i s)≠0 := by
    intro s;rw [hcolB];exact hB s s.property
  have hCn : ∀ s : S,(fun i => (L*C) i s)≠0 := by
    intro s;rw [hcolC];exact hC s s.property
  have hnS : S.Nonempty := card_pos.1 (by omega)
  obtain ⟨s,hs⟩ := hnS
  let q : S := ⟨s,hs⟩
  have hd := matrix_radical_defect B C L (by rwa [hm]) (by rwa [hm])
  rw [hm,Fintype.card_coe,hS] at hd
  have hbpos := matrix_rank_positive_column (L*B) q (hBn q)
  have hcpos := matrix_rank_positive_column (L*C) q (hCn q)
  have hb : ∀ p : S,(fun i => (L*B) i p)=(fun i => (L*B) i q) :=
    fun p => binary_rank_one_columns_equal (L*B) (by omega) p q (hBn p) (hBn q)
  have hc : ∀ p : S,(fun i => (L*C) i p)=(fun i => (L*C) i q) :=
    fun p => binary_rank_one_columns_equal (L*C) (by omega) p q (hCn p) (hCn q)
  have hp : (L*B)*(L*C)ᵀ=∑ _ : S,vecMulVec (fun i => (L*B) i q) (fun i => (L*C) i q) := by
    ext i j
    simp only [Matrix.mul_apply,Matrix.transpose_apply,Matrix.sum_apply,Matrix.vecMulVec_apply]
    apply sum_congr rfl
    intro p _
    change (L*B) i p*(L*C) j p=(L*B) i q*(L*C) j q
    rw [congrFun (hb p) i,congrFun (hc p) j]
  have hz : (L*B)*(L*C)ᵀ=0 := by
    rw [Matrix.transpose_mul,Matrix.mul_assoc,← Matrix.mul_assoc B Cᵀ Lᵀ,hm,hright,Matrix.mul_zero]
  have hne := binary_five_outer_nonzero _ _ (hBn q) (hCn q)
  rw [sum_const,card_univ,Fintype.card_fin] at hne
  rw [hp,sum_const,card_univ,Fintype.card_coe,hS] at hz
  exact hne hz

noncomputable def planeRows {n : Type*} (x y : n → F2) : Matrix (Fin 2) n F2 := Matrix.of ![x,y]

theorem planeRows_mulVec {n : Type*} [Fintype n] (x y b : n → F2) :
    planeRows x y*ᵥ b=![b ⬝ᵥ x,b ⬝ᵥ y] := by
  ext i
  fin_cases i <;> simp [planeRows,Matrix.mulVec,dotProduct_comm]

theorem planeRows_radical {n : Type*} [Fintype n]
    (M : Matrix n n F2) (x y : n → F2) (hM : Mᵀ=M)
    (hx : M*ᵥ x=0) (hy : M*ᵥ y=0) :
    planeRows x y*M=0 ∧ M*(planeRows x y)ᵀ=0 := by
  have hr : M*(planeRows x y)ᵀ=0 := by
    ext i j
    fin_cases j
    · exact congrFun hx i
    · exact congrFun hy i
  have hl := congrArg Matrix.transpose hr
  simpa only [Matrix.transpose_mul,Matrix.transpose_transpose,hM,Matrix.transpose_zero] using And.intro hl hr

namespace PlaneSix
variable {ι : Type*} [Fintype ι] [DecidableEq ι]
  {τ : Tensor3 ι ι ι} {x y : ι → F2} (C : PlaneSix τ x y)
include C

/-- Once a point is tight, every term outside its support has nonzero opposite
plane restrictions if the opposite live lower bounds are twelve. -/
theorem tight_outside_nonzero (D : Decomp ι ι ι 18) (hD : D.eval=τ)
    (i : Fin 3) (hw : binaryWeight (planeColor D.a x y) i=6)
    (hB : 12≤binaryLive (planeColor D.b x y)) (hC : 12≤binaryLive (planeColor D.c x y)) :
    ∀ t,t∉binaryActive (planeColor D.a x y) i →
      planeColor D.b x y t≠0 ∧ planeColor D.c x y t≠0 := by
  classical
  obtain ⟨hb,hc⟩ := C.tight_colors D hD i hw
  have hzB := binaryZero_card (planeColor D.b x y)
  have hzC := binaryZero_card (planeColor D.c x y)
  have heB : binaryActive (planeColor D.a x y) i=binaryZero (planeColor D.b x y) :=
    eq_of_subset_of_card_le hb (by change _≤binaryWeight (planeColor D.a x y) i;omega)
  have heC : binaryActive (planeColor D.a x y) i=binaryZero (planeColor D.c x y) :=
    eq_of_subset_of_card_le hc (by change _≤binaryWeight (planeColor D.a x y) i;omega)
  intro t ht
  constructor
  · intro he
    exact ht (heB ▸ mem_filter.2 ⟨mem_univ t,he⟩)
  · intro he
    exact ht (heC ▸ mem_filter.2 ⟨mem_univ t,he⟩)

/-- The common-color H contribution annihilates the radical on both sides. -/
theorem other_group_radical {r : ℕ} (D : Decomp ι ι ι r) (hD : D.eval=τ)
    (hw : D.wt1 x=6) :
    planeRows x y*(∑ t∈planeOtherGroup D x y,vecMulVec (D.b t) (D.c t))=0 ∧
    (∑ t∈planeOtherGroup D x y,vecMulVec (D.b t) (D.c t))*(planeRows x y)ᵀ=0 := by
  classical
  let G := univ.filter fun t => D.a t ⬝ᵥ x=1 ∧ D.a t ⬝ᵥ y=1
  let H := planeOtherGroup D x y
  have hs : D.eval.contract1 y=(∑ t∈G,vecMulVec (D.b t) (D.c t))+
      (∑ t∈H,vecMulVec (D.b t) (D.c t)) := by
    rw [Decomp.contract1_eval_active]
    have hd : Disjoint G H := by
      rw [disjoint_left]
      intro t ht hu
      have hx := (mem_filter.1 ht).2.1
      have hh := (mem_filter.1 hu).2.1
      exact one_ne_zero (hx.symm.trans hh)
    have hu : (univ.filter fun t => D.a t ⬝ᵥ y=1)=G∪H := by
      ext t
      simp only [G,H,planeOtherGroup,mem_filter,mem_union,mem_univ,true_and]
      rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ x) with hx | hx <;> simp [hx]
    rw [hu,sum_union hd]
  have hv : ∀ t∈G,planeRows x y*ᵥ D.b t=0 ∧ planeRows x y*ᵥ D.c t=0 := by
    intro t ht
    have hh := D.tight_slice x (hD ▸ C.symm.contract1_symm x)
      (by rw [hD,hw];exact C.rank_x) t (mem_filter.1 ht).2.1
    have hxW : x∈plane x y := Submodule.subset_span (by simp)
    have hyW : y∈plane x y := Submodule.subset_span (by simp)
    have hx := hh x (hD ▸ mem_radical.1 (C.radical_x hxW))
    have hy := hh y (hD ▸ mem_radical.1 (C.radical_x hyW))
    simp only [planeRows_mulVec,hx,hy]
    exact ⟨by ext i;fin_cases i <;> rfl,by ext i;fin_cases i <;> rfl⟩
  have hgL : planeRows x y*(∑ t∈G,vecMulVec (D.b t) (D.c t))=0 := by
    rw [Matrix.mul_sum]
    apply sum_eq_zero
    intro t ht
    rw [Matrix.mul_vecMulVec,(hv t ht).1]
    simp
  have hgR : (∑ t∈G,vecMulVec (D.b t) (D.c t))*(planeRows x y)ᵀ=0 := by
    rw [Matrix.sum_mul]
    apply sum_eq_zero
    intro t ht
    rw [Matrix.vecMulVec_mul,Matrix.vecMul_transpose,(hv t ht).2]
    ext i j
    exact mul_zero _
  have hxW : x∈plane x y := Submodule.subset_span (by simp)
  have hyW : y∈plane x y := Submodule.subset_span (by simp)
  obtain ⟨hL,hR⟩ := planeRows_radical (D.eval.contract1 y) x y
    (hD ▸ C.symm.contract1_symm y)
    (hD ▸ mem_radical.1 (C.radical_y hxW)) (hD ▸ mem_radical.1 (C.radical_y hyW))
  rw [hs,Matrix.mul_add,hgL,zero_add] at hL
  rw [hs,Matrix.add_mul,hgR,zero_add] at hR
  exact ⟨hL,hR⟩

end PlaneSix
end Sl3Rank
#print axioms Sl3Rank.five_radical_sum_impossible
#print axioms Sl3Rank.PlaneSix.other_group_radical

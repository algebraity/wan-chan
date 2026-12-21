import sl3_F_2.flag_near5_cross_trigger18.Evaluations
import sl3_F_2.flag_near5_cross_trigger18.Geometry

namespace Sl3Rank.Sl3.FlagCross
open Matrix Finset Bits PC FlagFour
set_option maxHeartbeats 3600000
set_option maxRecDepth 100000

/-- Binary activity on a sum is set difference when the second support
is contained in the first. -/
theorem active_add_of_subset {r : ℕ} (f : Fin r → V8) (x y : V8)
    (hsub : activeSlots f y⊆activeSlots f x) :
    activeSlots f (x+y)=activeSlots f x\activeSlots f y := by
  classical
  ext t
  have hsub' : f t ⬝ᵥ y=1 → f t ⬝ᵥ x=1 := by
    intro hy
    exact (mem_filter.1 (hsub (mem_filter.2 ⟨mem_univ _,hy⟩))).2
  simp only [activeSlots,mem_filter,mem_sdiff,mem_univ,true_and,dotProduct_add]
  rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ x) with hx | hx <;>
    rcases F2.eq_zero_or_eq_one (f t ⬝ᵥ y) with hy | hy
  all_goals simp_all

/-- The three five-slot supports and the three-slot remainder are forced by
the actual two commuting triggers, without any full-factor ansatz. -/
theorem cross_block_sets (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (x y : ℕ) (hx : x∈flagsL) (hy : y∈flagsL) (hxy : x≠y)
    (hyW : vec 8 y∈radical tau (vec 8 x))
    (ha : D.wt1 (vec 8 x)=5) (hc : D.wt3 (vec 8 x)=5) (hay : D.wt1 (vec 8 y)=5) :
    let I := activeSlots D.a (vec 8 x)
    let J := activeSlots D.a (vec 8 y)
    let Z := activeSlots D.b (vec 8 x+vec 8 y)
    I.card=5 ∧ J.card=5 ∧ Z.card=5 ∧ Disjoint I J ∧ Disjoint I Z ∧ Disjoint J Z ∧
      activeSlots D.b (vec 8 y)=J ∧ activeSlots D.c (vec 8 x)=I ∧
      activeSlots D.b (vec 8 x)=J∪Z ∧ activeSlots D.c (vec 8 y)=I∪Z ∧
      (univ\(I∪J∪Z)).card=3 := by
  classical
  dsimp only
  let I := activeSlots D.a (vec 8 x)
  let J := activeSlots D.a (vec 8 y)
  let Z := activeSlots D.b (vec 8 x+vec 8 y)
  have hp := switched_profile D hD x y hx hy hxy hyW ha hc hay
  have hz := cross_sum_profile D hD x y hx hy hxy hyW ha hc hay
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hby : activeSlots D.b (vec 8 y)=J := (support_first_third_equal D.swap23 h23 y hy hay hp.1).symm
  have hcx : activeSlots D.c (vec 8 x)=I := (support_first_third_equal D hD x hx ha hc).symm
  have hzflag := commuting_sum_flag x y hx hy hxy hyW
  have hcz : activeSlots D.c (vec 8 x+vec 8 y)=Z := by
    have h := support_first_third_equal D.swap12 h12 (x ^^^ y) hzflag
      (by change D.wt2 (vec 8 (x ^^^ y))=5;rw [vec_xor];exact hz.2.1)
      (by change D.wt3 (vec 8 (x ^^^ y))=5;rw [vec_xor];exact hz.2.2)
    change activeSlots D.b (vec 8 (x ^^^ y))=activeSlots D.c (vec 8 (x ^^^ y)) at h
    rw [vec_xor] at h
    exact h.symm
  have hBsub : J⊆activeSlots D.b (vec 8 x) := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ _,cross_middle_active D hD x y hx hy hxy hyW ha hc hay t ht⟩
  have hCsub : I⊆activeSlots D.c (vec 8 y) := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ _,cross_middle_active D.swap23 h23 y x hy hx (Ne.symm hxy)
      (FlagStrict.commuting_radical hyW) hay hp.1 ha t ht⟩
  have hBz : Z=activeSlots D.b (vec 8 x)\J := by
    dsimp only [Z]
    rw [active_add_of_subset D.b _ _ (hby ▸ hBsub),hby]
  have hCz : Z=activeSlots D.c (vec 8 y)\I := by
    rw [← hcz,add_comm (vec 8 x),active_add_of_subset D.c _ _ (hcx ▸ hCsub),hcx]
  have hBx : activeSlots D.b (vec 8 x)=J∪Z := by
    rw [hBz,union_sdiff_of_subset hBsub]
  have hCy : activeSlots D.c (vec 8 y)=I∪Z := by
    rw [hCz,union_sdiff_of_subset hCsub]
  have hIJ : Disjoint I J := FlagMinimalPair.two_trigger_supports_disjoint D hD x y hx hy hxy hyW ha hc hay
  have hIZ : Disjoint I Z := by rw [hCz];exact disjoint_sdiff_self_right
  have hJZ : Disjoint J Z := by rw [hBz];exact disjoint_sdiff_self_right
  have hI : I.card=5 := ha
  have hJ : J.card=5 := hay
  have hZ : Z.card=5 := hz.2.1
  have hR : (univ\(I∪J∪Z)).card=3 := by
    rw [card_sdiff_of_subset (subset_univ _),card_union_of_disjoint (disjoint_union_left.2 ⟨hIZ,hJZ⟩),
      card_union_of_disjoint hIJ,hI,hJ,hZ,card_univ,Fintype.card_fin]
  exact ⟨hI,hJ,hZ,hIJ,hIZ,hJZ,hby,hcx,hBx,hCy,hR⟩

end Sl3Rank.Sl3.FlagCross
#print axioms Sl3Rank.Sl3.FlagCross.cross_block_sets

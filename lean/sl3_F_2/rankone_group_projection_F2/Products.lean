import sl3_F_2.rankone_group_projection_F2.Sums

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Finset
set_option maxHeartbeats 2000000

theorem product_entry (a b : V3) (i j : Fin 3) :
    productVector a b (Fin.ofNat 9 (3*i.val+j.val))=a i*b j := by
  fin_cases i <;> fin_cases j <;> rfl

/-- A nonzero binary rank-one matrix determines its two ordered factors. -/
theorem product_factors_unique {a b c d : V3} (hab : productVector a b≠0)
    (he : productVector a b=productVector c d) : a=c ∧ b=d := by
  have ha : a≠0 := by
    intro ha
    apply hab
    rw [ha]
    funext i
    simp [productVector]
  have hb : b≠0 := by
    intro hb
    apply hab
    rw [hb]
    funext i
    simp [productVector]
  have hi : ∃ i,a i≠0 := by
    by_contra hn
    push Not at hn
    exact ha (funext hn)
  have hj : ∃ j,b j≠0 := by
    by_contra hn
    push Not at hn
    exact hb (funext hn)
  obtain ⟨i,hi⟩ := hi
  obtain ⟨j,hj⟩ := hj
  have hai : a i=1 := (F2.eq_zero_or_eq_one (a i)).resolve_left hi
  have hbj : b j=1 := (F2.eq_zero_or_eq_one (b j)).resolve_left hj
  have hcd : c i*d j=1 := by
    have hh := congrFun he (Fin.ofNat 9 (3*i.val+j.val))
    rw [product_entry,product_entry,hai,hbj,one_mul] at hh
    exact hh.symm
  have hci : c i=1 := by
    rcases F2.eq_zero_or_eq_one (c i) with hh | hh
    · simp [hh] at hcd
    · exact hh
  have hdj : d j=1 := by
    simpa [hci] using hcd
  constructor
  · funext k
    have hh := congrFun he (Fin.ofNat 9 (3*k.val+j.val))
    simpa only [product_entry,hbj,hdj,mul_one] using hh
  · funext k
    have hh := congrFun he (Fin.ofNat 9 (3*i.val+k.val))
    simpa only [product_entry,hai,hci,one_mul] using hh

/-- Every linear projection killing the group-sum span kills each group
sum, so its product columns lose one possible dimension per group. -/
theorem projected_product_span_bound {ι κ : Type*} [Fintype ι] [Fintype κ] [DecidableEq κ]
    (f : ι → κ) (hf : Function.Surjective f) (a : κ → V3) (b : ι → V3)
    (q : V3 →ₗ[F2] V3)
    (hq : Submodule.span F2 (Set.range (groupSums f b))≤LinearMap.ker q) :
    Module.finrank F2 (Submodule.span F2 (Set.range fun t => productVector (a (f t)) (q (b t))))+
      Fintype.card κ≤Fintype.card ι := by
  apply product_span_bound f hf a (fun t => q (b t))
  intro g
  rw [← map_sum]
  exact hq (Submodule.subset_span ⟨g,rfl⟩)

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.product_factors_unique
#print axioms Sl3Rank.AltThree.GroupProjection.projected_product_span_bound

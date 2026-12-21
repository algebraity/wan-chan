import sl3_F_2.flag_near5_nine_obstruction18.SixCompression

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem six_extra_impossible {n : ℕ} (hn : n≤4) (u w v : Fin n → V3) (d : Fin 6 → V3)
    (a : Fin 7)
    (hAlt : altSpace≤productSpan (Fin.append u (halfLeft a)) (Fin.append v halfRight))
    (hW : Module.finrank F2 (Submodule.span F2 (Set.range w))=3)
    (hzero : (Decomp.mk (Fin.append w d) (Fin.append u (halfLeft a))
      (Fin.append v halfRight)).eval=0) : False := by
  let U := Fin.append u (halfLeft a)
  let W := Fin.append w d
  let V := Fin.append v halfRight
  let E : Decomp (Fin 3) (Fin 3) (Fin 3) (n+6) := ⟨W,U,V⟩
  have hdim := slot_pair_rank_bound (fun t => productVector (U t) (V t)) W
    (FlagLine.append_span_three w d hW) (FlagLine.zero_pair E hzero)
  have hu : Module.finrank F2 (productSpan U V)≤7 := by
    change Module.finrank F2 (productSpan U V)+3≤n+6 at hdim
    omega
  have ht : halfSpace a≤productSpan U V := by
    rw [← half_family_span]
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    apply Submodule.subset_span
    exact ⟨Fin.natAdd n t,by simp only [U,V,Fin.append_right]⟩
  have hs : spanL 9 (altCodes++halfCodes a)≤productSpan U V := by
    rw [spanL_append]
    exact sup_le hAlt ht
  have hl := Submodule.finrank_mono hs
  rw [(half_dim a).2] at hl
  have hbad : 8≤7 := hl.trans hu
  omega

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.six_extra_impossible

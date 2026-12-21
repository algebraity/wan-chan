import sl3_F_2.flag_near5_eight_obstruction18.FourCompression

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits GroupProjection
set_option maxHeartbeats 2600000
set_option maxRecDepth 100000

theorem four_extra_impossible {n : ℕ} (hn : n≤5) (u w v : Fin n → V3) (d : Fin 4 → V3)
    (a b : Fin 7)
    (hAlt : altSpace≤productSpan (Fin.append u (tensorLeft a)) (Fin.append v (tensorRight b)))
    (hW : Module.finrank F2 (Submodule.span F2 (Set.range w))=3)
    (hzero : (Decomp.mk (Fin.append w d) (Fin.append u (tensorLeft a))
      (Fin.append v (tensorRight b))).eval=0) : False := by
  let U := Fin.append u (tensorLeft a)
  let W := Fin.append w d
  let V := Fin.append v (tensorRight b)
  let E : Decomp (Fin 3) (Fin 3) (Fin 3) (n+4) := ⟨W,U,V⟩
  have hdim := slot_pair_rank_bound (fun t => productVector (U t) (V t)) W
    (FlagLine.append_span_three w d hW) (FlagLine.zero_pair E hzero)
  have hu : Module.finrank F2 (productSpan U V)≤6 := by
    change Module.finrank F2 (productSpan U V)+3≤n+4 at hdim
    omega
  have ht : tensorSpace a b≤productSpan U V := by
    rw [← tensor_family_span]
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    apply Submodule.subset_span
    exact ⟨Fin.natAdd n t,by simp only [U,V,Fin.append_right]⟩
  exact rankone_sup_impossible U V a b hAlt ht hu

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.four_extra_impossible

import sl3_F_2.flag_near5_eight_obstruction18.PlaneProducts

namespace Sl3Rank.AltThree.PlaneGeometry
open Matrix Finset Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

/-- No rank-one-generated space of dimension at most six contains both
Alt3 and the complete tensor product of two binary planes. -/
theorem rankone_sup_impossible {r : ℕ} (u v : Fin r → V3) (a b : Fin 7)
    (hAlt : altSpace≤productSpan u v) (hTensor : tensorSpace a b≤productSpan u v)
    (hdim : Module.finrank F2 (productSpan u v)≤6) : False := by
  let E := productSpan u v
  have hs : bigSpace a b≤E := by
    rw [big_sup]
    exact sup_le hAlt hTensor
  have hl := Submodule.finrank_mono hs
  rw [big_dim] at hl
  have hab : a=b := by
    by_contra hn
    rw [if_neg hn] at hl
    change Module.finrank F2 E≤6 at hdim
    omega
  subst b
  have heq : bigSpace a a=E := Submodule.eq_of_le_of_finrank_eq hs (by
    rw [big_dim,if_pos rfl]
    change Module.finrank F2 E≤6 at hdim
    rw [if_pos rfl] at hl
    omega)
  have he : E≤tensorSpace a a := by
    apply Submodule.span_le.2
    rintro z ⟨t,rfl⟩
    change productVector (u t) (v t)∈tensorSpace a a
    have ht : productVector (u t) (v t)∈bigSpace a a := by
      rw [heq]
      exact Submodule.subset_span ⟨t,rfl⟩
    rcases same_plane_product a (u t) (v t) ht with hu | hv | hh
    · rw [hu]
      have hz : productVector 0 (v t)=0 := by funext i;exact zero_mul _
      rw [hz]
      exact Submodule.zero_mem _
    · rw [hv]
      have hz : productVector (u t) 0=0 := by funext i;exact mul_zero _
      rw [hz]
      exact Submodule.zero_mem _
    · exact product_mem a a (u t) (v t) hh.1 hh.2
  have hu := Submodule.finrank_mono he
  rw [tensor_dim] at hu
  rw [← heq,big_dim,if_pos rfl] at hu
  omega

end Sl3Rank.AltThree.PlaneGeometry
#print axioms Sl3Rank.AltThree.PlaneGeometry.rankone_sup_impossible

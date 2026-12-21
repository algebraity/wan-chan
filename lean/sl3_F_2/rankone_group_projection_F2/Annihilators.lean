import sl3_F_2.rankone_group_projection_F2.Projections
import Mathlib.LinearAlgebra.Matrix.Dual

namespace Sl3Rank.AltThree.GroupProjection
open Matrix Bits Finset
set_option maxHeartbeats 1600000

theorem two_annihilating_rows_checked : ∀ v : Fin 8,∃ a b : Fin 8,
    0<a.val ∧ 0<b.val ∧ a.val≠b.val ∧
    vec 3 a.val ⬝ᵥ vec 3 v.val=0 ∧ vec 3 b.val ⬝ᵥ vec 3 v.val=0 := by
  decide +kernel

/-- Any binary subspace of dimension at most one can be killed by two
independent, explicitly encoded rows. -/
theorem two_annihilating_rows (H : Submodule F2 V3) (hH : Module.finrank F2 H≤1) :
    ∃ a b : Fin 8,0<a.val ∧ 0<b.val ∧ a.val≠b.val ∧
      H≤LinearMap.ker (twoFactors (vec 3 a.val) (vec 3 b.val)) := by
  obtain ⟨v,hv⟩ := (finrank_le_one_iff (K := F2) (V := H)).1 hH
  obtain ⟨code,hcode,hcodev⟩ := Sl3.exists_vec 3 (v : V3)
  obtain ⟨a,b,ha,hb,hab,hav,hbv⟩ := two_annihilating_rows_checked ⟨code,hcode⟩
  refine ⟨a,b,ha,hb,hab,?_⟩
  have hz : twoFactors (vec 3 a.val) (vec 3 b.val) (v : V3)=0 := by
    rw [← hcodev]
    funext i
    fin_cases i <;> simp [twoFactors,hav,hbv]
  intro w hw
  obtain ⟨c,hc⟩ := hv ⟨w,hw⟩
  have hc' : c • (v : V3)=w := congrArg Subtype.val hc
  change twoFactors (vec 3 a.val) (vec 3 b.val) w=0
  rw [← hc',map_smul,hz,smul_zero]

/-- A proper binary subspace of the three-dimensional coordinate space has
a nonzero annihilating row. -/
theorem one_annihilating_row (H : Submodule F2 V3) (hH : Module.finrank F2 H≤2) :
    ∃ a : Fin 8,0<a.val ∧ H≤LinearMap.ker (oneFactor (vec 3 a.val)) := by
  have hne : H≠⊤ := by
    intro he
    rw [he,finrank_top,Module.finrank_pi] at hH
    norm_num at hH
  obtain ⟨f,hf,hHf⟩ := H.exists_le_ker_of_lt_top (lt_top_iff_ne_top.2 hne)
  obtain ⟨v,hv⟩ := (dotProductEquiv F2 (Fin 3)).surjective f
  have hv0 : v≠0 := by
    intro hv0
    rw [hv0,map_zero] at hv
    exact hf hv.symm
  obtain ⟨a,ha,rfl⟩ := Sl3.exists_vec 3 v
  have ha0 : 0<a := by
    by_contra hn
    have he : a=0 := by omega
    exact hv0 (by rw [he,Bits.vec_zero])
  refine ⟨⟨a,ha⟩,ha0,?_⟩
  have he : oneFactor (vec 3 a)=f := hv
  rwa [he]

end Sl3Rank.AltThree.GroupProjection
#print axioms Sl3Rank.AltThree.GroupProjection.two_annihilating_rows
#print axioms Sl3Rank.AltThree.GroupProjection.one_annihilating_row

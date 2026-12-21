import sl3_F_2.alternating_three_projection_span_floors_F2.Maps

namespace Sl3Rank.AltThree.ProjectedSpanFloors
open Matrix Bits Finset Sat
set_option maxHeartbeats 2000000
set_option maxRecDepth 100000

theorem two_productSpan_map {r : ℕ} (a b : V3) (u v : Fin r → V3) :
    (productSpan u v).map (twoRowMap a b)=
      ProjectionTwo.productSpan (fun t => ![a ⬝ᵥ u t,b ⬝ᵥ u t]) v := by
  simp only [productSpan,ProjectionTwo.productSpan,Submodule.map_span]
  congr 1
  ext z
  constructor
  · rintro ⟨w,⟨t,rfl⟩,rfl⟩
    exact ⟨t,(twoRowMap_product a b (u t) (v t)).symm⟩
  · rintro ⟨t,rfl⟩
    exact ⟨productVector (u t) (v t),⟨t,rfl⟩,twoRowMap_product a b (u t) (v t)⟩

theorem two_slice_mem_image (a b : ℕ) (ha : a<8) (hb : b<8) (i : Fin 3) :
    ProjectionTwo.slice (ProjectionTwo.projectedTensor a b) i∈
      altSpace.map (twoRowMap (vec 3 a) (vec 3 b)) := by
  refine ⟨vec 9 (sliceCodes i),slice_mem_alt i,?_⟩
  exact two_slices_checked ⟨a,ha⟩ ⟨b,hb⟩ i

/-- A rank-two row projection of a rank-one generated matrix space containing
Alt3 has dimension at least four. -/
theorem two_row_floor {r : ℕ} (a b : ℕ) (ha0 : 0<a) (ha : a<8)
    (hb0 : 0<b) (hb : b<8) (hab : a≠b) (u v : Fin r → V3)
    (hAlt : altSpace≤productSpan u v) :
    4≤Module.finrank F2 ((productSpan u v).map (twoRowMap (vec 3 a) (vec 3 b))) := by
  have hh := ProjectionTwo.records_cover ⟨a,ha⟩ ⟨b,hb⟩ ha0 hb0 hab
  obtain ⟨p,hp,heq⟩ := List.any_eq_true.1 hh
  have heq := of_decide_eq_true heq
  have hg := p.good_of_ready (List.all_eq_true.1 ProjectionTwo.records_ready p hp)
  rw [two_productSpan_map]
  apply two_of_record p hg
  apply spanL_le_iff.2
  intro m hm
  obtain ⟨i,hi⟩ := List.mem_iff_get.1 hm
  have hi3 : i.val<3 := by simpa only [hg.2.2.2.1] using i.isLt
  have hs := hg.2.2.2.2.2.2.2.1 (⟨i.val,hi3⟩ : Fin 3)
  have hget : p.slices.getD i.val 0=m := by
    rw [getD_of_lt p.slices 0 i.isLt]
    simpa only [List.get_eq_getElem] using hi
  rw [hget,heq.1,heq.2] at hs
  rw [← hs,← two_productSpan_map]
  exact Submodule.map_mono hAlt (two_slice_mem_image a b ha hb ⟨i.val,hi3⟩)

/-- Even an arbitrary matrix space containing the one-row image of Alt3
has dimension at least two. No rank-one generation premise is needed. -/
theorem one_row_floor (a : ℕ) (ha0 : 0<a) (ha : a<8) (Q : Submodule F2 V9)
    (hAlt : altSpace≤Q) :
    2≤Module.finrank F2 (Q.map (oneRowMap (vec 3 a))) := by
  let S := spanL 3 (List.ofFn (ProjectionOne.contractionRows a))
  have hSdim : Module.finrank F2 S=2 := by
    let i : Fin 7 := ⟨a-1,by omega⟩
    have he : i.val+1=a := by dsimp [i];omega
    have hr := ProjectionOne.rank_checked i
    rw [he] at hr
    change Module.finrank F2 (spanL 3 (List.ofFn (ProjectionOne.contractionRows a)))=2
    rw [← rankRows_eq,hr]
  have hSQ : S≤Q.map (oneRowMap (vec 3 a)) := by
    apply spanL_le_iff.2
    intro m hm
    obtain ⟨i,hi⟩ := List.mem_ofFn.1 hm
    rw [← hi,← one_slices_checked ⟨a,ha⟩ i]
    exact ⟨vec 9 (sliceCodes i),hAlt (slice_mem_alt i),rfl⟩
  have hh := Submodule.finrank_mono hSQ
  rwa [hSdim] at hh

end Sl3Rank.AltThree.ProjectedSpanFloors
#print axioms Sl3Rank.AltThree.ProjectedSpanFloors.two_row_floor
#print axioms Sl3Rank.AltThree.ProjectedSpanFloors.one_row_floor

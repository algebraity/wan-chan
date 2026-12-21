import sl3_F_2.multiset_floor_chain.PointLocal
import sl3_F_2.multiset_floor_chain.PointLinear

namespace Sl3Rank.Sl3
open Finset Matrix Bits Sl3Rank.Sat
set_option maxHeartbeats 8000000
set_option maxRecDepth 100000

theorem pointProjection_excludes_live (f : Fin 17 → Fin 8 → F2) (hnz : ∀ t, f t ≠ 0)
    (p : PointProjection) (hok : pointProjectionOK p = true) (L : ℕ)
    (hL : liveF f (vec 8 p.x) (vec 8 p.y) = L) (hslots : p.slots + L = 17)
    (hU : ∀ c ∈ p.covers, L+c.floor ≤ live3F f (vec 8 c.a) (vec 8 c.b) (vec 8 c.c))
    (hUnsat : (toCNF (Point.encode 6 p.slots p.constraints)).Unsat) : False := by
  let S := planeRetained f (vec 8 p.x) (vec 8 p.y)
  have hcard : S.card = p.slots := by
    have h := planeRetained_card f (vec 8 p.x) (vec 8 p.y)
    rw [hL] at h
    change S.card + L = 17 at h
    omega
  let e : Fin p.slots ≃ ↥S := (S.equivFinOfCardEq hcard).symm
  let E := projectionDecomp f S e p.M
  have he : ∀ t, f (e t).val ⬝ᵥ vec 8 p.x = 0 ∧ f (e t).val ⬝ᵥ vec 8 p.y = 0 := by
    intro t
    exact (mem_filter.1 (e t).property).2
  have hEnz : ∀ t, E.a t ≠ 0 := by
    intro t ht
    have hi := pointProjection_inverse p hok (f (e t).val) (he t).1 (he t).2
    change p.M *ᵥ f (e t).val = 0 at ht
    rw [ht,Matrix.mulVec_zero] at hi
    exact hnz _ hi.symm
  have hweight : ∀ c ∈ p.covers,
      E.wt1 (vec 6 c.mask) = (suppY f S (vec 8 c.y)).card := by
    intro c hc
    apply projection_weight f S e p.M
    intro t
    have ht := (mem_filter.1 t.property).2
    exact pointProjection_evaluation p hok c hc _ ht.1 ht.2
  have hcover := hok
  simp only [pointProjectionOK,Bool.and_eq_true] at hcover
  have hfloors : ∀ c ∈ p.constraints, c.2 ≤ E.wt1 (vec 6 c.1) := by
    intro c hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hc
    have hu := hU v hv
    have hg := List.all_eq_true.1 hcover.2 v hv
    simp only [Bool.and_eq_true] at hg
    rw [live3_eq_of_span_check f _ _ _ p.x p.y v.y hg.2,live3_retained,hL] at hu
    rw [hweight v hv]
    change L+v.floor ≤ L+(suppY f S (vec 8 v.y)).card at hu
    omega
  have hmasks : ∀ c ∈ p.constraints, 0 < c.1 ∧ c.1 < 2^6 := by
    intro c hc
    obtain ⟨v,hv,rfl⟩ := List.mem_map.1 hc
    have hg := List.all_eq_true.1 hcover.2 v hv
    simp only [Bool.and_eq_true] at hg
    exact of_decide_eq_true hg.1.1
  obtain ⟨σ,hσ⟩ := Point.encode_sat E hEnz p.constraints hmasks hfloors
  have h := hUnsat σ
  rw [hσ] at h
  exact Bool.noConfusion h
end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.pointProjection_excludes_live

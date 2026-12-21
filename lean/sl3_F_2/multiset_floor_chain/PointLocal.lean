import sl3_F_2.multiset_floor_chain.PointCNF
import sl3_F_2.multiset_floor_chain.SpanChecks
import sl3_F_2.plane65_capacity18.Local

namespace Sl3Rank.Sl3
open Finset Matrix Bits Sl3Rank.Sat
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def projectionDecomp {slots : ℕ} (f : Fin 17 → Fin 8 → F2) (S : Finset (Fin 17))
    (e : Fin slots ≃ ↥S) (M : Matrix (Fin 6) (Fin 8) F2) : Decomp (Fin 6) (Fin 0) (Fin 0) slots :=
  ⟨fun t => M *ᵥ f (e t).val,fun _ => 0,fun _ => 0⟩

theorem projection_weight {slots : ℕ} (f : Fin 17 → Fin 8 → F2) (S : Finset (Fin 17))
    (e : Fin slots ≃ ↥S) (M : Matrix (Fin 6) (Fin 8) F2) (x : Fin 6 → F2) (y : Fin 8 → F2)
    (heval : ∀ t : ↥S, (M *ᵥ f t.val) ⬝ᵥ x = f t.val ⬝ᵥ y) :
    (projectionDecomp f S e M).wt1 x = (suppY f S y).card := by
  unfold projectionDecomp Decomp.wt1 suppY
  apply card_bij (fun t _ => (e t).val)
  · intro t ht
    refine mem_filter.2 ⟨(e t).property,?_⟩
    have hw := (mem_filter.1 ht).2
    rw [heval (e t)] at hw
    exact hw
  · intro a ha b hb hab
    exact e.injective (Subtype.ext hab)
  · intro t ht
    let v : ↥S := ⟨t,(mem_filter.1 ht).1⟩
    refine ⟨e.symm v,?_,?_⟩
    · refine mem_filter.2 ⟨mem_univ _,?_⟩
      change (M *ᵥ f (e (e.symm v)).val) ⬝ᵥ x = 1
      rw [e.apply_symm_apply,heval v]
      exact (mem_filter.1 ht).2
    · exact congrArg Subtype.val (e.apply_symm_apply v)

theorem point_excludes_live (f : Fin 17 → Fin 8 → F2) (hnz : ∀ t, f t ≠ 0)
    (x y L slots : ℕ) (M : Matrix (Fin 6) (Fin 8) F2) (N : Matrix (Fin 8) (Fin 6) F2)
    (cs : List (ℕ × ℕ)) (coverVector : ℕ → ℕ) (basis : ℕ → ℕ × ℕ × ℕ)
    (hL : liveF f (vec 8 x) (vec 8 y) = L) (hslots : slots + L = 17)
    (hInv : ∀ g : Fin 8 → F2, g ⬝ᵥ vec 8 x = 0 → g ⬝ᵥ vec 8 y = 0 → N *ᵥ (M *ᵥ g) = g)
    (hEval : ∀ c ∈ cs, ∀ g : Fin 8 → F2, g ⬝ᵥ vec 8 x = 0 → g ⬝ᵥ vec 8 y = 0 →
      (M *ᵥ g) ⬝ᵥ vec 6 c.1 = g ⬝ᵥ vec 8 (coverVector c.1))
    (hMasks : ∀ c ∈ cs, 0 < c.1 ∧ c.1 < 2^6)
    (hGeom : ∀ c ∈ cs, spanEqOK [(basis c.1).1,(basis c.1).2.1,(basis c.1).2.2]
      [x,y,coverVector c.1] = true)
    (hU : ∀ c ∈ cs, L + c.2 ≤
      live3F f (vec 8 (basis c.1).1) (vec 8 (basis c.1).2.1) (vec 8 (basis c.1).2.2))
    (hUnsat : (toCNF (Point.encode 6 slots cs)).Unsat) : False := by
  let S := planeRetained f (vec 8 x) (vec 8 y)
  have hcard : S.card = slots := by
    have h := planeRetained_card f (vec 8 x) (vec 8 y)
    rw [hL] at h
    change S.card + L = 17 at h
    omega
  let e : Fin slots ≃ ↥S := (S.equivFinOfCardEq hcard).symm
  let E := projectionDecomp f S e M
  have he : ∀ t, f (e t).val ⬝ᵥ vec 8 x = 0 ∧ f (e t).val ⬝ᵥ vec 8 y = 0 := by
    intro t
    exact (mem_filter.1 (e t).property).2
  have hEnz : ∀ t, E.a t ≠ 0 := by
    intro t ht
    have hi := hInv (f (e t).val) (he t).1 (he t).2
    change M *ᵥ f (e t).val = 0 at ht
    rw [ht,Matrix.mulVec_zero] at hi
    exact hnz _ hi.symm
  have hweight : ∀ c ∈ cs,
      E.wt1 (vec 6 c.1) = (suppY f S (vec 8 (coverVector c.1))).card := by
    intro c hc
    apply projection_weight f S e M
    intro t
    have ht := (mem_filter.1 t.property).2
    exact hEval c hc _ ht.1 ht.2
  have hfloors : ∀ c ∈ cs, c.2 ≤ E.wt1 (vec 6 c.1) := by
    intro c hc
    have hu := hU c hc
    rw [live3_eq_of_span_check f _ _ _ x y (coverVector c.1) (hGeom c hc),live3_retained,hL] at hu
    rw [hweight c hc]
    change L+c.2 ≤ L+(suppY f S (vec 8 (coverVector c.1))).card at hu
    omega
  obtain ⟨σ,hσ⟩ := Point.encode_sat E hEnz cs hMasks hfloors
  have h := hUnsat σ
  rw [hσ] at h
  exact Bool.noConfusion h

end Sl3Rank.Sl3
#print axioms Sl3Rank.Sl3.point_excludes_live

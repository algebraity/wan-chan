import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.ActualPointDomains
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalSelection
import sl3_F_2.semisimple_minimal12_point6_count_cover18.CanonicalPoints
import sl3_F_2.semisimple_minimal12_exclusion18.SelectedNonzero

namespace Sl3Rank.Sl3.Sem12SevenEightPointDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12Actual
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

def pointFloor (u : Fin 15) : ℕ := ![4,4,6,4,6,6,4,4,4,4,6,4,4,4,6] u

theorem canonical_point_floor (u : Fin 15) :
    pointFloor u≤(tau.contract1 (canonicalPoint (u.val+1))).rank := by
  fin_cases u
  · change 4≤(tau.contract1 (canonicalPoint 1)).rank
    exact point_lower_00
  · change 4≤(tau.contract1 (canonicalPoint 2)).rank
    exact point_lower_01
  · change 6≤(tau.contract1 (canonicalPoint 3)).rank
    exact point_lower_02
  · change 4≤(tau.contract1 (canonicalPoint 4)).rank
    exact point_lower_03
  · change 6≤(tau.contract1 (canonicalPoint 5)).rank
    exact point_lower_04
  · change 6≤(tau.contract1 (canonicalPoint 6)).rank
    exact point_lower_05
  · change 4≤(tau.contract1 (canonicalPoint 7)).rank
    exact point_lower_06
  · change 4≤(tau.contract1 (canonicalPoint 8)).rank
    exact point_lower_07
  · change 4≤(tau.contract1 (canonicalPoint 9)).rank
    exact point_lower_08
  · change 4≤(tau.contract1 (canonicalPoint 10)).rank
    exact point_lower_09
  · change 6≤(tau.contract1 (canonicalPoint 11)).rank
    exact point_lower_10
  · change 4≤(tau.contract1 (canonicalPoint 12)).rank
    exact point_lower_11
  · change 4≤(tau.contract1 (canonicalPoint 13)).rank
    exact point_lower_12
  · change 4≤(tau.contract1 (canonicalPoint 14)).rank
    exact point_lower_13
  · change 6≤(tau.contract1 (canonicalPoint 15)).rank
    exact point_lower_14

/-- Complete full-factor base conditions before any finite orientation or
domain catalogue is selected. The side for each near point is global. -/
structure OriginalBaseConditions (q : Fin 12 → Fin 15)
    (af cf : Fin 12 → Fin 8 → F2) : Prop where
  point_zero : ∀ t, af t ⬝ᵥ vec 8 64=0 ∧ cf t ⬝ᵥ vec 8 64=0
  full_nonzero : ∀ t, af t≠0 ∧ cf t≠0
  tight : ∀ u : Fin 15,
    countWeight (multiplicity q) (u.val+1)≤pointFloor u →
      ∀ t, vec 4 ((q t).val+1) ⬝ᵥ vec 4 (u.val+1)=1 →
        ∀ z∈radical tau (canonicalPoint (u.val+1)),
          af t ⬝ᵥ z=0 ∧ cf t ⬝ᵥ z=0
  near : ∃ side : Fin 15 → Bool, ∀ u : Fin 15,
    countWeight (multiplicity q) (u.val+1)≤pointFloor u+1 →
      ∀ t, vec 4 ((q t).val+1) ⬝ᵥ vec 4 (u.val+1)=1 →
        ∀ z∈radical tau (canonicalPoint (u.val+1)),
          (if side u then af t else cf t) ⬝ᵥ z=0

theorem original_selected_base_conditions {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0) :
    OriginalBaseConditions q (fun t=>D.a (e t)) (fun t=>D.c (e t)) := by
  classical
  have hl := canonical_profiles_live12 D e q hq hout
  have hx : 64∈rank4 := by decide +kernel
  have hsel (t : Fin 12) : e t∈selected D 64 := by
    rw [canonical_selected_eq_image D e q hq hout]
    exact Finset.mem_image.2 ⟨t,Finset.mem_univ t,rfl⟩
  have hz := actual_live12_selected_opposites_point_zero D hD 64 hx hl
  have hn := actual_live12_original_selected_full_factors_ne_zero D hD 64 hx hl
  refine ⟨fun t=>hz (e t) (hsel t),fun t=>⟨(hn (e t) (hsel t)).1,(hn (e t) (hsel t)).2.2⟩,?_,?_⟩
  · intro u hu
    exact original_tight_point_domains D hD e q hq hout (u.val+1)
      (hu.trans (canonical_point_floor u))
  · have hside (u : Fin 15) : ∃ b : Bool,
        countWeight (multiplicity q) (u.val+1)≤pointFloor u+1 →
          ∀ t, vec 4 ((q t).val+1) ⬝ᵥ vec 4 (u.val+1)=1 →
            ∀ z∈radical tau (canonicalPoint (u.val+1)),
              (if b then D.a (e t) else D.c (e t)) ⬝ᵥ z=0 := by
      by_cases hu : countWeight (multiplicity q) (u.val+1)≤pointFloor u+1
      · have hw := hu.trans (Nat.add_le_add_right (canonical_point_floor u) 1)
        rcases original_near_point_domains D hD e q hq hout (u.val+1) hw with hA | hC
        · exact ⟨true,fun _=>by simpa using hA⟩
        · exact ⟨false,fun _=>by simpa using hC⟩
      · exact ⟨true,fun hh=>(hu hh).elim⟩
    choose side hs using hside
    exact ⟨side,hs⟩

end Sl3Rank.Sl3.Sem12SevenEightPointDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.canonical_point_floor
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_selected_base_conditions

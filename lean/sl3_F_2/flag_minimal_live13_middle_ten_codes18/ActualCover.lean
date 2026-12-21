import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Cover
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.FourCaps
import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualBounds
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- The actual selected histogram belongs to the complete sixty-four list.
The same whole-term correspondence supplies every point and pencil premise. -/
theorem extracted_count_cover (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (e : Fin 13 ≃ selected D)
    (ha : ∀ t,E.a t=R*ᵥ D.b (e t)) (hn : ∀ t,E.a t≠0) :
    ∃ i : Fin 64,multiplicity E=survivors.getD i (fun _ => 0) := by
  have hw (u : Fin 16) : incidence (multiplicity E) u=D.wt2 (vec 8 (physical u)) := by
    rw [← fastIncidence_eq,fast_multiplicity_weight,extracted_mask_weight D E e ha]
  have hp := canonical_profile D hD hl
  have h1 : incidence (multiplicity E) 1=10 := by rw [hw];exact hp.2.1
  have h6 : incidence (multiplicity E) 6=8 := by rw [hw];exact hp.2.2.2.1
  have h7 : incidence (multiplicity E) 7=8 := by rw [hw];exact hp.2.2.2.2.1
  have hz := multiplicity_zero E hn
  have ht := multiplicity_total E
  have hplanes := actual_pencil_bounds D hD E e ha hn
  obtain ⟨hc1,hc2,hc3,hc4⟩ := four_capacities (multiplicity E) hz ht h1 h6 h7 hplanes
  exact complete_count_cover (multiplicity E) hz ht h1 h6 h7 hc1 hc2 hc3 hc4
    ⟨actual_point_bounds D hD E e ha,hplanes,actual_neighbor_bounds D hD hl E e ha⟩

/-- Unconditional actual canonical restriction and its sixty-four-case count
cover. Every opposite factor is the projection of the original full factor. -/
theorem actual_sixty_four_histograms
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ E : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
      E.eval=tau.map R Q Q ∧ (∀ t,E.a t≠0) ∧
      (∃ i : Fin 64,multiplicity E=survivors.getD i (fun _ => 0)) ∧
      ∃ e : Fin 13 ≃ selected D,∀ t,
        E.a t=R*ᵥ D.b (e t) ∧ E.b t=Q*ᵥ D.a (e t) ∧ E.c t=Q*ᵥ D.c (e t) ∧
        D.a (e t) ⬝ᵥ vec 8 1=0 ∧ D.c (e t) ⬝ᵥ vec 8 1=0 := by
  obtain ⟨E,hE,hn,e,he⟩ := extract_restriction D hD hl
  exact ⟨E,hE,hn,extracted_count_cover D hD hl E e (fun t => (he t).1) hn,e,he⟩
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.extracted_count_cover
#print axioms Sl3Rank.Sl3.FlagTenCodes.actual_sixty_four_histograms

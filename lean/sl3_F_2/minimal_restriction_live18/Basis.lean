import sl3_F_2.minimal_restriction_live18.Records

namespace Sl3Rank.Sl3.MinimalLive
open Matrix Bits Sat PC Finset
set_option maxHeartbeats 1400000

theorem vanish_spanL_iff (f : Fin 8 → F2) (rows : List ℕ) :
    (∀ w∈spanL 8 rows,f ⬝ᵥ w=0) ↔ ∀ y∈rows,f ⬝ᵥ vec 8 y=0 := by
  constructor
  · intro h y hy;exact h _ (vec_mem_spanL hy)
  · intro h w hw
    induction hw using Submodule.span_induction with
    | mem v hv => obtain ⟨y,hy,rfl⟩ := hv;exact h y hy
    | zero => simp
    | add u v _ _ hu hv => rw [dotProduct_add,hu,hv,add_zero]
    | smul a u _ hu => rw [dotProduct_smul,hu,smul_zero]

theorem FlagRec.vanish_iff (p : FlagRec) (hp : p∈flagRecords) (f : Fin 8 → F2) :
    (∀ w∈radical tau (vec 8 p.x),f ⬝ᵥ w=0) ↔ ∀ y∈p.rows,f ⬝ᵥ vec 8 y=0 := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  rw [← hf.2.2.2]
  exact vanish_spanL_iff f p.rows

noncomputable def listLive {r : ℕ} (f : Fin r → Fin 8 → F2) (p : FlagRec) : ℕ := by
  classical
  exact (univ.filter fun t => ∃ y∈p.rows,f t ⬝ᵥ vec 8 y≠0).card

theorem FlagRec.live_eq {r : ℕ} (p : FlagRec) (hp : p∈flagRecords) (f : Fin r → Fin 8 → F2) :
    listLive f p=subspaceLive f (radical tau (vec 8 p.x)) := by
  classical
  unfold listLive subspaceLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and,p.vanish_iff hp]
  push Not
  rfl

theorem FlagRec.high_guard {r : ℕ} (p : FlagRec) (hp : p∈flagRecords) (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    D.wt1 (vec 8 p.x)≤5 ∨ (14≤listLive D.b p ∧ 14≤listLive D.c p) := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  by_cases hw : D.wt1 (vec 8 p.x)≤5
  · exact Or.inl hw
  obtain ⟨hb,hc⟩ := flag_weight_ge_six_live_fourteen hr D hD p.x hf.1 (by omega)
  exact Or.inr ⟨by rwa [p.live_eq hp],by rwa [p.live_eq hp]⟩

theorem FlagRec.tight_slot_guard (p : FlagRec) (hp : p∈flagRecords)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau) (t : Fin 18) :
    5≤D.wt1 (vec 8 p.x) ∨ D.a t ⬝ᵥ vec 8 p.x=1 ∨
      ((∃ y∈p.rows,D.b t ⬝ᵥ vec 8 y≠0) ∧ (∃ y∈p.rows,D.c t ⬝ᵥ vec 8 y≠0)) := by
  have hf := p.facts (List.all_eq_true.1 flagRecords_ready p hp)
  by_cases hw : 5≤D.wt1 (vec 8 p.x)
  · exact Or.inl hw
  by_cases ht : D.a t ⬝ᵥ vec 8 p.x=1
  · exact Or.inr (Or.inl ht)
  have hb := flag_input_bounds p.x hf.1
  have hfloor : 4≤D.wt1 (vec 8 p.x) :=
    (rank_contract_ge_four _ (vec_ne_zero (by norm_num;omega) hb.2)).trans
      (hD ▸ D.rank_contract1_le_wt1 _)
  obtain ⟨hvB,hvC⟩ := flag_tight_four_slot_live D hD p.x hf.1 (by omega) t ht
  rw [p.vanish_iff hp] at hvB hvC
  push Not at hvB hvC
  exact Or.inr (Or.inr ⟨hvB,hvC⟩)

end Sl3Rank.Sl3.MinimalLive
#print axioms Sl3Rank.Sl3.MinimalLive.FlagRec.high_guard
#print axioms Sl3Rank.Sl3.MinimalLive.FlagRec.tight_slot_guard

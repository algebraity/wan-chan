import sl3_F_2.regular_tight_live18.Records

namespace Sl3Rank.Sl3.RegularTightLive
open Matrix Bits Sat PC Finset
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

theorem Rec.rows_nonempty (p : Rec) (hp : p∈records) : p.rows≠[] := by
  have hs := (p.ready_parts (List.all_eq_true.1 records_ready p hp)).2
  by_cases hb : p.regular=true
  · have hf : (p.rows.length=2 ∧ p.x∉rank4) ∧ p.pencil.geometryOK=true := by
      simpa only [hb,↓reduceIte,Bool.and_eq_true,decide_eq_true_eq] using hs
    intro hz;rw [hz] at hf;simp at hf
  · have hn : p.regular=false := Bool.eq_false_iff.2 hb
    have hf : p.rows.length=4 ∧ p.x∈rank4 ∧ p.x∉flagsL := by simpa [hn] using hs
    intro hz;rw [hz] at hf;simp at hf

theorem Rec.vanish_iff (p : Rec) (hp : p∈records) (f : Fin 8 → F2) :
    (∀ w∈radical tau (vec 8 p.x),f ⬝ᵥ w=0) ↔ ∀ y∈p.rows,f ⬝ᵥ vec 8 y=0 := by
  have hf := p.geometry (p.geometry_ready (List.all_eq_true.1 records_ready p hp))
  rw [← hf.2.2.2]
  exact MinimalLive.vanish_spanL_iff f p.rows

noncomputable def listLive {r : ℕ} (f : Fin r → Fin 8 → F2) (p : Rec) : ℕ := by
  classical
  exact (univ.filter fun t => ∃ y∈p.rows,f t ⬝ᵥ vec 8 y≠0).card

theorem Rec.live_eq {r : ℕ} (p : Rec) (hp : p∈records) (f : Fin r → Fin 8 → F2) :
    listLive f p=subspaceLive f (radical tau (vec 8 p.x)) := by
  classical
  unfold listLive subspaceLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and,p.vanish_iff hp]
  push Not
  rfl

/-- Every selected regular6/sem4 input has a strict opposite actual radical
live floor when its first weight is tight, uniformly at ordinary r≤19. -/
theorem Rec.tight_live {r : ℕ} (p : Rec) (hp : p∈records) (hr : r≤19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (hw : D.wt1 (vec 8 p.x)=p.d) :
    p.liveLower≤listLive D.b p ∧ p.liveLower≤listLive D.c p := by
  have hready := List.all_eq_true.1 records_ready p hp
  have hcrit : r<p.rho+2*p.d := by cases h : p.regular <;> simp [Rec.rho,Rec.d,h] <;> omega
  obtain ⟨hb,hc⟩ := strict_tight_live tau_isSymm D hD (vec 8 p.x)
    (radical tau (vec 8 p.x)) le_rfl (self_mem_radical tau_isSymm tau_alt _)
    (p.restriction_floor hready) (p.rank_floor hready) hw hcrit
  exact ⟨by rwa [p.live_eq hp],by rwa [p.live_eq hp]⟩

theorem Rec.positive_guard {r : ℕ} (p : Rec) (hp : p∈records) (hr : r≤19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    p.d+1≤D.wt1 (vec 8 p.x) ∨
      (p.liveLower≤listLive D.b p ∧ p.liveLower≤listLive D.c p) := by
  by_cases hw : p.d+1≤D.wt1 (vec 8 p.x)
  · exact Or.inl hw
  have hf : p.d≤D.wt1 (vec 8 p.x) :=
    (p.rank_floor (List.all_eq_true.1 records_ready p hp)).trans (hD ▸ D.rank_contract1_le_wt1 _)
  exact Or.inr (p.tight_live hp hr D hD (by omega))

end Sl3Rank.Sl3.RegularTightLive
#print axioms Sl3Rank.Sl3.RegularTightLive.Rec.tight_live
#print axioms Sl3Rank.Sl3.RegularTightLive.Rec.positive_guard

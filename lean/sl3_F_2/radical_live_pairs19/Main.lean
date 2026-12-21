import sl3_F_2.radical_live_pairs19.Records
import sl3_F_2.radical_live_pairs19.Floors
import sl3_F_2.radical_live_pairs19.Pairs

namespace Sl3Rank.Sl3.RadicalLivePairs
open Matrix Bits Sat PC Finset SharedCounters
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

theorem Rec.rows_nonempty (p : Rec) (hp : p∈records) : p.rows≠[] :=
  p.rows_nonempty_ready (List.all_eq_true.1 records_ready p hp)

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

/-- Every actual listed radical has all three positive pair guards for
ordinary length at most19. This covers arbitrary zero and repeated factors. -/
theorem Rec.pair_live {r : ℕ} (p : Rec) (hp : p∈records) (hr : r≤19)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau) :
    (p.liveLower≤listLive D.a p ∨ p.liveLower≤listLive D.b p) ∧
    (p.liveLower≤listLive D.a p ∨ p.liveLower≤listLive D.c p) ∧
    (p.liveLower≤listLive D.b p ∨ p.liveLower≤listLive D.c p) := by
  have hready := List.all_eq_true.1 records_ready p hp
  have hcrit : r<p.rho+2*p.d := by have hh := p.room hready;omega
  have hh := radical_live_all_pairs_strict tau_isSymm D hD (vec 8 p.x)
    (radical tau (vec 8 p.x)) le_rfl (self_mem_radical tau_isSymm tau_alt _)
    (p.restriction_floor hready) (p.rank_floor hready) hcrit
  simpa only [Rec.liveLower,p.live_eq hp] using hh

end Sl3Rank.Sl3.RadicalLivePairs
#print axioms Sl3Rank.Sl3.RadicalLivePairs.Rec.pair_live

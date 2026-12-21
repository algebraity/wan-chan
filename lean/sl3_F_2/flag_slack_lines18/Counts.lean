import sl3_F_2.minimal_restriction_live18.Rows
import sl3_F_2.plane65_radical_defect19.FiniteSum
import sl3_F_2.minimal_restriction_live18.Basis

namespace Sl3Rank.Sl3.FlagSlack
open Matrix Finset Bits
set_option maxHeartbeats 2400000
set_option maxRecDepth 100000

noncomputable def rowLive {r k : ℕ} (L : Matrix (Fin k) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) : ℕ := by
  classical
  exact (univ.filter fun t => L*ᵥ f t≠0).card

noncomputable def activeLive {r k : ℕ} (L : Matrix (Fin k) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (S : Finset (Fin r)) : Finset (Fin r) := by
  classical
  exact S.filter fun t => L*ᵥ f t≠0

theorem rowLive_eq {r k : ℕ} (L : Matrix (Fin k) (Fin 8) F2) (f : Fin r → Fin 8 → F2)
    (W : Submodule F2 (Fin 8 → F2))
    (hL : ∀ v,L*ᵥ v=0 ↔ ∀ w∈W,v ⬝ᵥ w=0) : rowLive L f=subspaceLive f W := by
  classical
  unfold rowLive subspaceLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  exact not_congr (hL (f t))

theorem active_live_count {r k : ℕ} (L : Matrix (Fin k) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (S : Finset (Fin r)) :
    S.card+rowLive L f≤r+(activeLive L f S).card := by
  classical
  let Z := univ.filter fun t => L*ᵥ f t=0
  have hZbase := card_filter_add_card_filter_not (s := (univ : Finset (Fin r)))
    (p := fun t => L*ᵥ f t=0)
  have hZ : Z.card+rowLive L f=r := by
    simpa only [Z,rowLive,card_univ,Fintype.card_fin] using hZbase
  have hsplit := card_filter_add_card_filter_not (s := S) (p := fun t => L*ᵥ f t≠0)
  have hsub : (S.filter fun t => ¬ L*ᵥ f t≠0)⊆Z := by
    intro t ht
    exact mem_filter.2 ⟨mem_univ _,not_not.1 (mem_filter.1 ht).2⟩
  have hcard := card_le_card hsub
  change (activeLive L f S).card+(S.filter fun t => ¬ L*ᵥ f t≠0).card=S.card at hsplit
  omega

theorem active_live_lower {r k : ℕ} (hr : r≤18) (L : Matrix (Fin k) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (S : Finset (Fin r)) (hl : 14≤rowLive L f) :
    S.card≤(activeLive L f S).card+4 := by
  have h := active_live_count L f S
  omega

theorem active_rank_positive {r k : ℕ} (L : Matrix (Fin k) (Fin 8) F2)
    (f : Fin r → Fin 8 → F2) (S : Finset (Fin r))
    (hpos : 0<(activeLive L f S).card) : 1≤(L*columnMatrix S f).rank := by
  classical
  obtain ⟨t,ht⟩ := Finset.card_pos.1 hpos
  have hts : t∈S := (mem_filter.1 ht).1
  have hn : L*ᵥ f t≠0 := (mem_filter.1 ht).2
  exact matrix_rank_positive_column (L*columnMatrix S f) ⟨t,hts⟩ hn

end Sl3Rank.Sl3.FlagSlack
#print axioms Sl3Rank.Sl3.FlagSlack.active_live_lower
#print axioms Sl3Rank.Sl3.FlagSlack.active_rank_positive

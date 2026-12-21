import sl3_F_2.low_weight_directions18.Certificates

namespace Sl3Rank.LowWeightDirections
open Matrix Finset
set_option maxHeartbeats 1800000

def weight (f : Fin 18 → Fin 8 → F2) (x : Fin 8 → F2) : ℕ := (suppY f univ x).card
def shortDirections (f : Fin 18 → Fin 8 → F2) : Finset (Fin 8 → F2) :=
  univ.filter fun x => x≠0 ∧ weight f x≤6

theorem prefix_bounds (f : Fin 18 → Fin 8 → F2) (d ceiling : ℕ)
    (hmin : ∀ x : Fin 8 → F2,x≠0 → d≤weight f x)
    (hshort : (shortDirections f).card≤ceiling) :
    ∀ k≤18,((univ.filter fun x : Fin 8 → F2 => weight f x≤k).card : ℤ)≤lowPrefix d ceiling k := by
  classical
  intro k hk
  unfold lowPrefix
  split_ifs with hsmall hlow
  · have hs : (univ.filter fun x : Fin 8 → F2 => weight f x≤k)⊆{0} := by
      intro x hx
      have hw := (mem_filter.1 hx).2
      by_cases hz : x=0
      · exact mem_singleton.2 hz
      · have hh := hmin x hz;omega
    have hh := card_le_card hs
    simp only [card_singleton] at hh
    exact_mod_cast hh
  · have hs : (univ.filter fun x : Fin 8 → F2 => weight f x≤k)⊆insert 0 (shortDirections f) := by
      intro x hx
      have hw := (mem_filter.1 hx).2
      by_cases hz : x=0
      · exact mem_insert.2 (Or.inl hz)
      · exact mem_insert.2 (Or.inr (mem_filter.2 ⟨mem_univ _,hz,by omega⟩))
    have hh := card_le_card hs
    have hc := card_insert_le 0 (shortDirections f)
    have hb : (univ.filter fun x : Fin 8 → F2 => weight f x≤k).card≤ceiling+1 := by omega
    exact_mod_cast hb
  · have hh := card_le_card (filter_subset (fun x : Fin 8 → F2 => weight f x≤k) univ)
    have hc : (univ : Finset (Fin 8 → F2)).card=256 := by simp [ZMod.card]
    rw [hc] at hh
    exact_mod_cast hh

/-- A frozen full-domain integer certificate gives a generic low-direction
bound. The first moment is zero because every factor is nonzero; all higher
moments are nonnegative without a distinctness premise. -/
theorem short_bound (f : Fin 18 → Fin 8 → F2) (d bound : ℕ)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → d≤weight f x)
    (lam mu : ℕ → ℤ) (hpositive : 0<bound)
    (hc : farkasOK 19 37 2 (domainUbC 18)
      (domainUbR 18 0 (lowPrefix d (bound-1))) (domainEqC 18) (domainEqR 8) lam mu=true) :
    bound≤(shortDirections f).card := by
  classical
  by_contra hn
  have hshort : (shortDirections f).card≤bound-1 := by omega
  have hp := prefix_bounds f d (bound-1) hmin hshort
  apply domain_macwilliams_excludes f univ 0 (lowPrefix d (bound-1)) lam mu
    (fun t ht => hnz t) (fullHistogram_nonneg f univ 0)
  · intro k hk
    change k≤18 at hk
    exact hp k hk
  · simpa [domainOffset] using hc

theorem minimum_four_short_ge_four (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 4≤weight f x) :
    4≤(shortDirections f).card :=
  short_bound f 4 4 hnz hmin (fun i => lambda4.getD i 0) (fun i => mu4.getD i 0)
    (by omega) certificate4

theorem minimum_five_short_ge_twelve (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 5≤weight f x) :
    12≤(shortDirections f).card :=
  short_bound f 5 12 hnz hmin (fun i => lambda5.getD i 0) (fun i => mu5.getD i 0)
    (by omega) certificate5

theorem minimum_six_short_ge_sixteen (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) :
    16≤(shortDirections f).card :=
  short_bound f 6 16 hnz hmin (fun i => lambda6.getD i 0) (fun i => mu6.getD i 0)
    (by omega) certificate6

theorem minimum_six_weight_six_exists (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x) :
    ∃ x : Fin 8 → F2,x≠0 ∧ weight f x=6 := by
  classical
  have hh := minimum_six_short_ge_sixteen f hnz hmin
  obtain ⟨x,hx⟩ := card_pos.1 (by omega : 0<(shortDirections f).card)
  obtain ⟨_,h0,hw⟩ := mem_filter.1 hx
  exact ⟨x,h0,by have hl := hmin x h0;omega⟩

end Sl3Rank.LowWeightDirections
#print axioms Sl3Rank.LowWeightDirections.minimum_six_weight_six_exists

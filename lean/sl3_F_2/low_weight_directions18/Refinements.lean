import sl3_F_2.low_weight_directions18.RefinementCertificates

namespace Sl3Rank.LowWeightDirections
open Matrix Finset
set_option maxHeartbeats 1800000

abbrev histogram (f : Fin 18 → Fin 8 → F2) := fullHistogram f univ

theorem histogram_equalities (f : Fin 18 → Fin 8 → F2) (hnz : ∀ t,f t≠0) :
    ∀ e<2,lsum 19 (fun i => domainEqC 18 e i*histogram f i)=domainEqR 8 e := by
  intro e he
  rw [lsum_eq]
  unfold domainEqC domainEqR
  split_ifs with h0
  · simp only [one_mul]
    simpa only [card_univ,Fintype.card_fin] using fullHistogram_total f univ
  · simpa only [card_univ,Fintype.card_fin] using
      fullHistogram_one f univ (fun t ht => hnz t)

theorem moment_upper (f : Fin 18 → Fin 8 → F2) (j : ℕ) (lower : ℤ)
    (h : lower≤∑ i∈range 19,Kr 18 j i*histogram f i) :
    lsum 19 (fun i => -Kr 18 j i*histogram f i)≤-lower := by
  rw [lsum_eq]
  simpa only [neg_mul,sum_neg_distrib] using neg_le_neg h

theorem moment_nonneg (f : Fin 18 → Fin 8 → F2) (j : ℕ) :
    0≤∑ i∈range 19,Kr 18 j i*histogram f i := by
  simpa only [card_univ,Fintype.card_fin] using fullHistogram_moment f univ j

theorem histogram_odd_zero (f : Fin 18 → Fin 8 → F2)
    (heven : ∀ x : Fin 8 → F2,weight f x%2=0) (i : ℕ) (hi : i%2=1) : histogram f i=0 := by
  classical
  have hh : (univ.filter fun x : Fin 8 → F2 => (suppY f univ x).card=i)=∅ := by
    apply filter_eq_empty_iff.2
    intro x hx hw
    have hp := heven x
    change weight f x=i at hw
    rw [hw] at hp
    omega
  unfold histogram fullHistogram
  rw [hh]
  simp

theorem even_minimum_six_short_ge_thirty_six (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (heven : ∀ x : Fin 8 → F2,weight f x%2=0) : 36≤(shortDirections f).card := by
  classical
  by_contra hn
  have hshort : (shortDirections f).card≤35 := by omega
  have hp := prefix_bounds f 6 35 hmin hshort
  apply farkas_sound even_certificate (histogram f) (fun i hi => fullHistogram_nonneg f univ i)
  · intro r hr
    interval_cases r
    · change lsum 19 (fun i => -Kr 18 2 i*histogram f i)≤0
      exact moment_upper f 2 0 (moment_nonneg f 2)
    · change lsum 19 (fun i => -Kr 18 3 i*histogram f i)≤0
      exact moment_upper f 3 0 (moment_nonneg f 3)
    · change lsum 19 (fun i => (if i≤5 then 1 else 0)*histogram f i)≤1
      rw [lsum_eq,show 19=(univ : Finset (Fin 18)).card+1 from rfl,fullHistogram_prefix]
      have hh := hp 5 (by omega)
      change ((univ.filter fun x : Fin 8 → F2 => weight f x≤5).card : ℤ)≤1 at hh
      have he : (univ.filter fun x : Fin 8 → F2 => (suppY f univ x).card≤5)=
          (univ.filter fun x : Fin 8 → F2 => weight f x≤5) := by
        ext x
        constructor <;> intro hx <;> exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 hx).2⟩
      rw [he]
      exact hh
    · change lsum 19 (fun i => (if i≤6 then 1 else 0)*histogram f i)≤36
      rw [lsum_eq,show 19=(univ : Finset (Fin 18)).card+1 from rfl,fullHistogram_prefix]
      have hh := hp 6 (by omega)
      change ((univ.filter fun x : Fin 8 → F2 => weight f x≤6).card : ℤ)≤36 at hh
      have he : (univ.filter fun x : Fin 8 → F2 => (suppY f univ x).card≤6)=
          (univ.filter fun x : Fin 8 → F2 => weight f x≤6) := by
        ext x
        constructor <;> intro hx <;> exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 hx).2⟩
      rw [he]
      exact hh
    · change lsum 19 (fun i => (if i%2=1 then 1 else 0)*histogram f i)≤0
      apply le_of_eq
      rw [lsum_eq]
      apply sum_eq_zero
      intro i hi
      split_ifs with hOdd
      · rw [one_mul,histogram_odd_zero f heven i hOdd]
      · rw [zero_mul]
  · exact histogram_equalities f hnz

/-- One repeated unordered pair contributes one zero-sum two-subset. -/
theorem repeated_second_moment (f : Fin 18 → Fin 8 → F2) (s t : Fin 18)
    (hst : s≠t) (heq : f s=f t) :
    256≤∑ i∈range 19,Kr 18 2 i*histogram f i := by
  classical
  let C := ((univ : Finset (Fin 18)).powersetCard 2).filter (fun U => ∑ u∈U,f u=0)
  have hmem : ({s,t} : Finset (Fin 18))∈C := by
    apply mem_filter.2
    constructor
    · exact mem_powersetCard.2 ⟨subset_univ _,card_pair hst⟩
    · rw [sum_pair hst,heq]
      funext i
      exact F2.add_self _
  have hc : 0<C.card := card_pos.2 ⟨{s,t},hmem⟩
  have hcz : 1≤(C.card : ℤ) := by exact_mod_cast hc
  have hh := macwilliams f univ 2
  rw [fullHistogram_group] at hh
  have hId : (∑ i∈range 19,Kr 18 2 i*histogram f i)=256*(C.card : ℤ) := by
    simpa only [card_univ,Fintype.card_fin,mul_comm,show (2 : ℤ)^8=256 from rfl] using hh
  rw [hId]
  omega

theorem repeated_minimum_six_short_ge_twenty_seven (f : Fin 18 → Fin 8 → F2)
    (hnz : ∀ t,f t≠0) (hmin : ∀ x : Fin 8 → F2,x≠0 → 6≤weight f x)
    (s t : Fin 18) (hst : s≠t) (heq : f s=f t) : 27≤(shortDirections f).card := by
  classical
  by_contra hn
  have hshort : (shortDirections f).card≤26 := by omega
  have hp := prefix_bounds f 6 26 hmin hshort
  have hm2 := repeated_second_moment f s t hst heq
  apply farkas_sound repeated_certificate (histogram f) (fun i hi => fullHistogram_nonneg f univ i)
  · intro r hr
    interval_cases r
    · change lsum 19 (fun i => -Kr 18 2 i*histogram f i)≤-256
      exact moment_upper f 2 256 hm2
    · change lsum 19 (fun i => -Kr 18 3 i*histogram f i)≤0
      exact moment_upper f 3 0 (moment_nonneg f 3)
    · change lsum 19 (fun i => -Kr 18 4 i*histogram f i)≤0
      exact moment_upper f 4 0 (moment_nonneg f 4)
    · change lsum 19 (fun i => -Kr 18 15 i*histogram f i)≤0
      exact moment_upper f 15 0 (moment_nonneg f 15)
    · change lsum 19 (fun i => -Kr 18 17 i*histogram f i)≤0
      exact moment_upper f 17 0 (moment_nonneg f 17)
    · change lsum 19 (fun i => -Kr 18 18 i*histogram f i)≤0
      exact moment_upper f 18 0 (moment_nonneg f 18)
    · change lsum 19 (fun i => (if i≤5 then 1 else 0)*histogram f i)≤1
      rw [lsum_eq,show 19=(univ : Finset (Fin 18)).card+1 from rfl,fullHistogram_prefix]
      have hh := hp 5 (by omega)
      change ((univ.filter fun x : Fin 8 → F2 => weight f x≤5).card : ℤ)≤1 at hh
      have he : (univ.filter fun x : Fin 8 → F2 => (suppY f univ x).card≤5)=
          (univ.filter fun x : Fin 8 → F2 => weight f x≤5) := by
        ext x
        constructor <;> intro hx <;> exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 hx).2⟩
      rw [he]
      exact hh
    · change lsum 19 (fun i => (if i≤6 then 1 else 0)*histogram f i)≤27
      rw [lsum_eq,show 19=(univ : Finset (Fin 18)).card+1 from rfl,fullHistogram_prefix]
      have hh := hp 6 (by omega)
      change ((univ.filter fun x : Fin 8 → F2 => weight f x≤6).card : ℤ)≤27 at hh
      have he : (univ.filter fun x : Fin 8 → F2 => (suppY f univ x).card≤6)=
          (univ.filter fun x : Fin 8 → F2 => weight f x≤6) := by
        ext x
        constructor <;> intro hx <;> exact mem_filter.2 ⟨mem_univ _,(mem_filter.1 hx).2⟩
      rw [he]
      exact hh
  · exact histogram_equalities f hnz

end Sl3Rank.LowWeightDirections
#print axioms Sl3Rank.LowWeightDirections.even_minimum_six_short_ge_thirty_six
#print axioms Sl3Rank.LowWeightDirections.repeated_minimum_six_short_ge_twenty_seven

import sl3_F_2.semisimple_minimal12_point5_obstruction18.OutsideKernel

namespace Sl3Rank.Sl3.Sem12Point5
open Matrix Finset Bits Sem12Actual
set_option maxHeartbeats 2400000

noncomputable def pointActive {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) : Finset (Fin r) := by
  classical
  exact univ.filter fun i => D.b i ⬝ᵥ vec 8 x=1

theorem pointActive_subset_selected {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (x : ℕ) :
    pointActive D x⊆selected D x := by
  classical
  intro i hi
  apply Finset.mem_filter.2
  refine ⟨mem_univ _,?_⟩
  intro hz
  have h1 := (Finset.mem_filter.1 hi).2
  have h0 := hz _ (self_mem_radical tau_isSymm tau_alt _)
  rw [h1] at h0
  exact one_ne_zero h0

/-- For the actual original support partition, the five point-active
slots and all outside slots vanish on U, leaving exactly seven terms. -/
theorem original_seven_survivor_bound {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : D.wt2 (vec 8 x)=5) (U : Submodule F2 V)
    (hU : U≤outsideFirstKernel D x) (hUW : U≤radical tau (vec 8 x))
    (hzero : ∀ i,D.b i ⬝ᵥ vec 8 x=1 → ∀ w∈radical tau (vec 8 x),D.a i ⬝ᵥ w=0) :
    tau.rrank U ⊤ ⊤≤7 := by
  classical
  let S := selected D x\pointActive D x
  have hc : S.card=7 := by
    rw [Finset.card_sdiff_of_subset (pointActive_subset_selected D x)]
    change (selected D x).card-(pointActive D x).card=7
    have hs : (selected D x).card=12 := hl
    have hk : (pointActive D x).card=5 := hw
    omega
  have hh := Tensor3.rrank_le_card_of_vanish1 D U ⊤ ⊤ S (by
    intro i hi w hwU
    by_cases hj : i∈selected D x
    · have hk : i∈pointActive D x := by
        by_contra hn
        exact hi (Finset.mem_sdiff.2 ⟨hj,hn⟩)
      exact hzero i (Finset.mem_filter.1 hk).2 w (hUW hwU)
    · exact (mem_outsideFirstKernel D x w).1 (hU hwU) i
        (Finset.mem_sdiff.2 ⟨mem_univ _,hj⟩))
  rwa [hD,hc] at hh

/-- Once the actual avoiding-plane rank-eight geometry is supplied, the
entire oriented original-factor branch contradicts the seven survivors. -/
theorem actual_oriented_live12_point5_impossible {r : ℕ} (hr : r≤18)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hl : subspaceLive D.b (radical tau (vec 8 x))=12)
    (hw : D.wt2 (vec 8 x)=5)
    (hzero : ∀ i,D.b i ⬝ᵥ vec 8 x=1 → ∀ w∈radical tau (vec 8 x),D.a i ⬝ᵥ w=0)
    (hplane : ∀ U : Submodule F2 V,Module.finrank F2 U=2 →
      U≤radical tau (vec 8 x) → vec 8 x∉U → 8≤tau.rrank U ⊤ ⊤) : False := by
  obtain ⟨U,hd,hU,hW,hn⟩ := actual_live12_exists_original_kernel_two_plane hr D hD x hx hl
  have hu := original_seven_survivor_bound D hD x hl hw U hU hW hzero
  have hlower := hplane U hd hW hn
  omega

end Sl3Rank.Sl3.Sem12Point5
#print axioms Sl3Rank.Sl3.Sem12Point5.pointActive_subset_selected
#print axioms Sl3Rank.Sl3.Sem12Point5.original_seven_survivor_bound
#print axioms Sl3Rank.Sl3.Sem12Point5.actual_oriented_live12_point5_impossible

import sl3_F_2.semisimple_minimal12_point6_count_cover18.PairGeometry

namespace Sl3Rank.Sl3.Sem12ProfileCounts
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12SlotMinors
set_option maxHeartbeats 12000000
set_option maxRecDepth 200000

theorem canonical_original_raw_case_stabilizer_transport {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c) (s : Fin 12)
    (σ : Equiv.Perm (Fin 12))
    (hσ : ∀ t,profileAction s (representativeProfiles i (σ t))=representativeProfiles i t) :
    let ρ:=σ.viaFintypeEmbedding e
    let E:=(stabilizerMap D s).reindex ρ
    E.eval=tau ∧ (∀ j,j∉Set.range e → ρ j=j) ∧
      CanonicalOriginalRawCase E e i (pairAction s a) (pairAction s c) := by
  classical
  let ρ:=σ.viaFintypeEmbedding e
  let E:=(stabilizerMap D s).reindex ρ
  have he (t : Fin 12) : ρ (e t)=e (σ t) :=
    Equiv.Perm.viaFintypeEmbedding_apply_image σ e t
  have ho (j : Fin r) (hj : j∉Set.range e) : ρ j=j :=
    Equiv.Perm.viaFintypeEmbedding_apply_notMem_range σ e hj
  have hE : E.eval=tau := by rw [Decomp.eval_reindex];exact stabilizerMap_actual D hD s
  have hq0 : ∀ t h,D.b (e t) ⬝ᵥ canonicalW h=bitF ((representativeProfiles i t).val+1) h.val := hc.1
  have hq : ∀ t h,E.b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val := by
    intro t h
    change (stabilizerMap D s).b (ρ (e t)) ⬝ᵥ canonicalW h=_
    rw [he,stabilizerMap_profiles D e (representativeProfiles i) hq0,hσ]
    rfl
  have hout : ∀ j,j∉Set.range e → ∀ h,E.b j ⬝ᵥ canonicalW h=0 := by
    intro j hj h
    change (stabilizerMap D s).b (ρ j) ⬝ᵥ canonicalW h=0
    rw [ho j hj]
    exact stabilizerMap_outside D e hc.2.1 s j hj h
  have hbit (t : Fin 12) : bitF (canonicalProfile i (σ t)) 2=bitF (canonicalProfile i t) 2 := by
    calc
      _=bitF ((profileAction s (representativeProfiles i (σ t))).val+1) 2 :=
        (pair_action_own_bit s (representativeProfiles i (σ t))).symm
      _=_ := by rw [hσ];rfl
  refine ⟨hE,ho,hq,hout,?_,?_,?_,?_⟩
  · intro t
    change stabilizerMatrix s*ᵥ D.a (ρ (e t))∈_
    rw [he]
    by_cases ht : bitF (canonicalProfile i t) 2=1
    · have hts : bitF (canonicalProfile i (σ t)) 2=1 := (hbit t).trans ht
      have hh := hc.2.2.1 (σ t)
      simp only [canonicalLayoutLeft,if_pos hts] at hh
      simpa only [canonicalLayoutLeft,if_pos ht] using stabilizer_active_domain_image s a _ hh
    · have hts : ¬bitF (canonicalProfile i (σ t)) 2=1 := by rw [hbit];exact ht
      have hh := hc.2.2.1 (σ t)
      simp only [canonicalLayoutLeft,if_neg hts] at hh
      simpa only [canonicalLayoutLeft,if_neg ht] using stabilizer_remainder_domain_image s c _ hh
  · intro t
    change stabilizerMatrix s*ᵥ D.c (ρ (e t))∈_
    rw [he]
    by_cases ht : bitF (canonicalProfile i t) 2=1
    · have hts : bitF (canonicalProfile i (σ t)) 2=1 := (hbit t).trans ht
      have hh := hc.2.2.2.1 (σ t)
      simp only [canonicalLayoutRight,if_pos hts] at hh
      simpa only [canonicalLayoutRight,if_pos ht] using stabilizer_active_domain_image s c _ hh
    · have hts : ¬bitF (canonicalProfile i (σ t)) 2=1 := by rw [hbit];exact ht
      have hh := hc.2.2.2.1 (σ t)
      simp only [canonicalLayoutRight,if_neg hts] at hh
      simpa only [canonicalLayoutRight,if_neg ht] using stabilizer_remainder_domain_image s a _ hh
  · intro t
    change stabilizerMatrix s*ᵥ D.a (ρ (e t))≠0 ∧ stabilizerMatrix s*ᵥ D.b (ρ (e t))≠0 ∧
      stabilizerMatrix s*ᵥ D.c (ρ (e t))≠0
    rw [he]
    have hn := hc.2.2.2.2.1 (σ t)
    exact ⟨stabilizer_full_factor_nonzero s _ hn.1,
      stabilizer_full_factor_nonzero s _ hn.2.1,stabilizer_full_factor_nonzero s _ hn.2.2⟩
  · have hh := canonical_original_coefficient_equations E hE e i hq hout
    rw [canonical_target_eq] at hh
    exact hh

def outerSwap {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) := D.swap12.swap23.swap12

theorem outerSwap_actual {r : ℕ} (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (hD : D.eval=tau) : (outerSwap D).eval=tau := by
  simp only [outerSwap,Decomp.eval_swap12,Decomp.eval_swap23,hD,
    tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]

theorem canonical_original_raw_case_outer_swap {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (i : Fin 40) (a c : Fin 27)
    (hc : CanonicalOriginalRawCase D e i a c) :
    CanonicalOriginalRawCase (outerSwap D) e i c a := by
  have hq : ∀ t h,(outerSwap D).b (e t) ⬝ᵥ canonicalW h=bitF (canonicalProfile i t) h.val := hc.1
  have hout : ∀ j,j∉Set.range e → ∀ h,(outerSwap D).b j ⬝ᵥ canonicalW h=0 := hc.2.1
  refine ⟨hq,hout,?_,?_,?_,?_⟩
  · exact hc.2.2.2.1
  · exact hc.2.2.1
  · intro t
    have hn:=hc.2.2.2.2.1 t
    exact ⟨hn.2.2,hn.2.1,hn.1⟩
  · have hh := canonical_original_coefficient_equations (outerSwap D) (outerSwap_actual D hD) e i hq hout
    rw [canonical_target_eq] at hh
    exact hh

end Sl3Rank.Sl3.Sem12ProfileCounts
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_raw_case_stabilizer_transport
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.outerSwap_actual
#print axioms Sl3Rank.Sl3.Sem12ProfileCounts.canonical_original_raw_case_outer_swap

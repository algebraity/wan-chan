import sl3_F_2.semisimple_minimal12_six_completion_query18.PairChecks

namespace Sl3Rank.Sl3.Sem12CompletionCover
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains Sem12NineRemainderDomains
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem coupled_labels_pairwise_distinct (i : Fin 28) :
    Function.Injective (fun p : Fin 27 => ((pairContexts i p).line,(pairContexts i p).domain)) := by
  intro p q he
  by_contra hn
  have hh := pair_distinct i p q hn
  have hleft := congrArg Prod.fst he
  have hright := congrArg Prod.snd he
  exact hh.elim (fun h => h hleft) (fun h => h hright)

theorem zero_profile_vanishes_on_actual_radical (i : Fin 28) (a : ℕ) (ha : a<256)
    (hp : fullProfile i a=0) :
    ∀ z∈radical tau (vec 8 (semContexts i).x),vec 8 a ⬝ᵥ z=0 := by
  intro z hz
  obtain ⟨j,hj⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) z hz
  rw [hj]
  exact (bitDot_false_iff _ _).1 (pair_zeroProfile i ⟨a,ha⟩ hp j)

/-- Actual original full active columns and the opposite original R6
span choose a coupled pair. Every full active lift is represented. -/
theorem actual_sem_point6_oriented_original_coupled_cover_at_context
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 28) (hs : (semContexts i).x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12)
    (hk : D.wt2 (vec 8 (semContexts i).x)=6) :
    ∃ p : Fin 27,
      (∀ t : pointActive D (semContexts i).x,D.a t∈spanL 8 (pairContexts i p).activeBasis5) ∧
      Submodule.span F2 (Set.range fun t :
        ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.c t)=
          spanL 8 (nineContexts i (pairContexts i p).domain).basis5 ∧
      (∃ t : pointActive D (semContexts i).x,
        ∃ z∈radical tau (vec 8 (semContexts i).x),D.a t ⬝ᵥ z≠0) ∧
      ∀ t,t∉selected D (semContexts i).x\pointActive D (semContexts i).x →
        D.a t ⬝ᵥ vec 8 (nineContexts i (pairContexts i p).domain).y=0 := by
  classical
  let x := (semContexts i).x
  have hx : x∈rank4 := (sem_contexts_ready i).1.1
  obtain ⟨t0,hx0,hn,hprofiles⟩ := actual_sem_point6_original_common_active_profile hr D hD x hx hs hl hk
  obtain ⟨k,hC,hvan⟩ := actual_sem_point6_third_remainder_nine_cover_at_context hr D hD i hs hl hk
  obtain ⟨a,ha,hae⟩ := exists_vec 8 (D.a t0)
  have ha256 : a<256 := by norm_num at ha;exact ha
  have hax : bitDot a x=false := (bitDot_false_iff _ _).2 (by rwa [hae])
  obtain ⟨z,hz,haz⟩ := hn
  obtain ⟨j,hj⟩ := (semContexts i).actual_radical_cover (sem_contexts_ready i) z hz
  have haj : bitDot a ((semContexts i).codes j)=true := by
    apply (bitDot_true_iff _ _).2
    apply (F2.eq_zero_or_eq_one _).resolve_left
    simpa only [hae,← hj] using haz
  have ht0 : (t0 : Fin r)∉selected D x\pointActive D x := by
    intro h
    exact (Finset.mem_sdiff.1 h).2 t0.property
  have hay : bitDot a (nineContexts i k).y=false :=
    (bitDot_false_iff _ _).2 (by rw [hae];exact hvan t0 ht0)
  obtain ⟨p,hpk,hline⟩ := pair_cover i ⟨a,ha256⟩ hax ⟨j,haj⟩ k hay
  have hactive := original_active_columns_in_full_domain D i t0 a hae hprofiles
    (pairContexts i) (pair_Wbasis i) (pair_membership i) p hline
  refine ⟨p,hactive,?_,⟨t0,z,hz,haz⟩,?_⟩
  · rw [hpk]
    exact hC
  · rw [hpk]
    exact hvan

/-- Both opposite original active/remainder blocks choose separate
coupled pairs, with the source line determining the opposite R domain. -/
theorem actual_sem_point6_both_original_coupled_full_domain_cover
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (x : ℕ) (hx : x∈rank4) (hs : x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 x))=12) (hk : D.wt2 (vec 8 x)=6) :
    ∃ i : Fin 28,(semContexts i).x=x ∧ ∃ a c : Fin 27,
      (∀ t : pointActive D x,D.a t∈spanL 8 (pairContexts i a).activeBasis5) ∧
      (∀ t : pointActive D x,D.c t∈spanL 8 (pairContexts i c).activeBasis5) ∧
      Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.a t)=
        spanL 8 (nineContexts i (pairContexts i c).domain).basis5 ∧
      Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t)=
        spanL 8 (nineContexts i (pairContexts i a).domain).basis5 ∧
      (∃ t : pointActive D x,∃ z∈radical tau (vec 8 x),D.a t ⬝ᵥ z≠0) ∧
      (∃ t : pointActive D x,∃ z∈radical tau (vec 8 x),D.c t ⬝ᵥ z≠0) ∧
      (∀ t,t∉selected D x\pointActive D x →
        D.a t ⬝ᵥ vec 8 (nineContexts i (pairContexts i a).domain).y=0) ∧
      (∀ t,t∉selected D x\pointActive D x →
        D.c t ⬝ᵥ vec 8 (nineContexts i (pairContexts i c).domain).y=0) := by
  obtain ⟨i,hi⟩ := actual_sem_context_exists x hx hs
  have hsi : (semContexts i).x∉flagsL := by rwa [hi]
  have hli : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12 := by rwa [hi]
  have hki : D.wt2 (vec 8 (semContexts i).x)=6 := by rwa [hi]
  obtain ⟨a,hAa,hCa,hAn,hAv⟩ := actual_sem_point6_oriented_original_coupled_cover_at_context hr D hD i hsi hli hki
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by
    simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  obtain ⟨c,hCc,hAc,hCn,hCv⟩ := actual_sem_point6_oriented_original_coupled_cover_at_context hr E hE i hsi hli hki
  change (∀ t : pointActive D (semContexts i).x,D.c t∈spanL 8 (pairContexts i c).activeBasis5) at hCc
  change Submodule.span F2 (Set.range fun t :
    ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.a t)=_ at hAc
  change (∃ t : pointActive D (semContexts i).x,
    ∃ z∈radical tau (vec 8 (semContexts i).x),D.c t ⬝ᵥ z≠0) at hCn
  change ∀ t,t∉selected D (semContexts i).x\pointActive D (semContexts i).x →
    D.c t ⬝ᵥ vec 8 (nineContexts i (pairContexts i c).domain).y=0 at hCv
  rw [hi] at hAa hCa hAn hAv hCc hAc hCn hCv
  exact ⟨i,hi,a,c,hAa,hCc,hAc,hCa,hAn,hCn,hAv,hCv⟩

end Sl3Rank.Sl3.Sem12CompletionCover
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.coupled_labels_pairwise_distinct
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.zero_profile_vanishes_on_actual_radical
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.actual_sem_point6_oriented_original_coupled_cover_at_context
#print axioms Sl3Rank.Sl3.Sem12CompletionCover.actual_sem_point6_both_original_coupled_full_domain_cover

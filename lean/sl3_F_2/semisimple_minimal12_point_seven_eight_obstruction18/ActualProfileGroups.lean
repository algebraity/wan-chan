import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.SelectedBaseDomains
import sl3_F_2.semisimple_minimal12_point_seven_eight_obstruction18.MinimalProfileGroups

namespace Sl3Rank.Sl3.Sem12SevenEightPointDomains
open Matrix Finset Bits Sem12ProfileCounts Sem12Actual
set_option maxHeartbeats 8000000
set_option maxRecDepth 200000

theorem original_profile_evals_agree_on_full_radical {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (t u : Fin 12) (hqu : q t=q u) :
    ∀ v∈radical tau (vec 8 64),D.b (e t) ⬝ᵥ v=D.b (e u) ⬝ᵥ v := by
  intro v hv
  obtain ⟨z,rfl⟩:=canonical_radical_cover v hv
  rw [original_profile_point_eval D e q hq z.val t,
    original_profile_point_eval D e q hq z.val u,hqu]

/-- The already verified original minimal restriction preserves full A/C.
Equal complete W profiles therefore permit the whole-middle capacity lemma. -/
theorem original_common_profile_full_domain_capacity {r : ℕ}
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (e : Fin 12 ↪ Fin r) (q : Fin 12 → Fin 15)
    (hq : ∀ t h,D.b (e t) ⬝ᵥ Sem12SlotMinors.canonicalW h=bitF ((q t).val+1) h.val)
    (hout : ∀ j,j∉Set.range e → ∀ h,D.b j ⬝ᵥ Sem12SlotMinors.canonicalW h=0)
    (H : Finset (Fin 12)) (q0 : Fin 15) (hH : ∀ t∈H,q t=q0)
    (A C : Submodule F2 (Fin 8 → F2))
    (hA : ∀ t∈H,D.a (e t)∈A) (hC : ∀ t∈H,D.c (e t)∈C) :
    H.card≤Module.finrank F2 A ∧ H.card≤Module.finrank F2 C := by
  classical
  by_cases hempty : H=∅
  · simp only [hempty,Finset.card_empty,Nat.zero_le,and_self]
  obtain ⟨u,hu⟩:=Finset.nonempty_iff_ne_empty.2 hempty
  have hl:=canonical_profiles_live12 D e q hq hout
  have hx : 64∈rank4 := by decide +kernel
  obtain ⟨f,E,hE,hterms⟩:=actual_selected_twelve_term_restriction D hD 64 hx hl
  have hmin : 12≤E.eval.rank := by
    rw [hE,rrank_snd_eq,tau_isSymm.rrank_eq_12]
    exact rrank_radical_ge_12 64 hx
  have hsel (t : Fin 12) : e t∈selected D 64 := by
    rw [canonical_selected_eq_image D e q hq hout]
    exact Finset.mem_image.2 ⟨t,Finset.mem_univ _,rfl⟩
  let s : Fin 12 → selected D 64:=fun t=>⟨e t,hsel t⟩
  let σ : Fin 12 ↪ Fin 12:=
    ⟨fun t=>f.symm (s t),by
      intro t v h
      exact e.injective (congrArg Subtype.val (f.symm.injective h))⟩
  have he (t : Fin 12) : (f (σ t) : Fin r)=e t := by
    change (f (f.symm (s t)) : Fin r)=e t
    simp only [Equiv.apply_symm_apply,s]
  let Q:=Tensor3.basisRows (radical tau (vec 8 64))
  have ha (t : Fin 12) : E.a (σ t)=D.a (e t) := by
    rw [(hterms (σ t)).1,he t]
  have hc (t : Fin 12) : E.c (σ t)=D.c (e t) := by
    rw [(hterms (σ t)).2.2.1,he t]
  have hb (t : Fin 12) : E.b (σ t)=Q*ᵥD.b (e t) := by
    rw [(hterms (σ t)).2.1,he t]
  let K:=H.image σ
  have hcommon (j : Fin 12) (hj : j∈K) : E.b j=E.b (σ u) := by
    obtain ⟨t,ht,rfl⟩:=Finset.mem_image.1 hj
    rw [hb t,hb u]
    funext n
    have hn : Q n∈radical tau (vec 8 64) :=
      (Module.finBasis F2 (radical tau (vec 8 64)) n).property
    change Q n ⬝ᵥ D.b (e t)=Q n ⬝ᵥ D.b (e u)
    calc
      _=D.b (e t) ⬝ᵥ Q n := dotProduct_comm _ _
      _=D.b (e u) ⬝ᵥ Q n := original_profile_evals_agree_on_full_radical D e q hq t u
        ((hH t ht).trans (hH u hu).symm) _ hn
      _=_ := dotProduct_comm _ _
  have hKA (j : Fin 12) (hj : j∈K) : E.a j∈A := by
    obtain ⟨t,ht,rfl⟩:=Finset.mem_image.1 hj
    rw [ha t]
    exact hA t ht
  have hKC (j : Fin 12) (hj : j∈K) : E.c j∈C := by
    obtain ⟨t,ht,rfl⟩:=Finset.mem_image.1 hj
    rw [hc t]
    exact hC t ht
  have hcard : K.card=H.card:=Finset.card_image_iff.2 (fun _ _ _ _ h=>σ.injective h)
  have hcap:=E.minimal_common_middle_domain_capacity hmin K (E.b (σ u)) hcommon A C hKA hKC
  rw [hcard] at hcap
  exact hcap

end Sl3Rank.Sl3.Sem12SevenEightPointDomains
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_profile_evals_agree_on_full_radical
#print axioms Sl3Rank.Sl3.Sem12SevenEightPointDomains.original_common_profile_full_domain_capacity

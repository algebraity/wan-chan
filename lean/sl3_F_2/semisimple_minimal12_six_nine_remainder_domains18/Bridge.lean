import sl3_F_2.semisimple_minimal12_six_remainders_exact5_18.Main

namespace Sl3Rank.Sl3.Sem12NineRemainderDomains
open Matrix Finset Bits PC Sem12Actual Sem12Point5 Sem12Active Sem12RemainderActual
open Sem12RemainderDomains Sem12ExactRemainder Sem12ExactRemainderActual
set_option maxHeartbeats 3500000
set_option maxRecDepth 100000

structure NineRecord where
  y : ℕ
  basis5 : List ℕ

def NineCover (i : Fin 28) (c : Fin 9 → NineRecord) : Prop :=
  ∀ a : Fin 256,a.val≠0 → a.val≠(semContexts i).x →
    kernel8 (semContexts i).x a.val=true →
    rankRows 8 (List.ofFn (contrRows a.val))=4 → ∃ k : Fin 9,(c k).y=a.val

def NineGeometry (i : Fin 28) (c : Fin 9 → NineRecord) : Prop :=
  ∀ k : Fin 9,
    spanEqOK ((imageContexts i).basis3++List.ofFn (contrRows (c k).y)) (c k).basis5=true ∧
    rankRows 8 (c k).basis5=5

theorem actual_point_row_space_encoded (y : ℕ) :
    Submodule.span F2 (Set.range (tau.contract1 (vec 8 y)).row)=
      spanL 8 (List.ofFn (contrRows y)) := by
  rw [contract1_vec]
  congr 1
  ext v
  simp only [Set.mem_range,Set.mem_setOf_eq,List.mem_ofFn]
  constructor
  · rintro ⟨i,rfl⟩
    exact ⟨contrRows y i,⟨i,rfl⟩,rfl⟩
  · rintro ⟨q,⟨i,rfl⟩,rfl⟩
    exact ⟨i,rfl⟩

/-- The finite list is applied to the physical point extracted from
the original outside/active kernel. It does not choose individual factors. -/
theorem original_third_remainder_exact_nine_cover_at_context
    {r : ℕ} (hr : r≤18) (D : Decomp (Fin 8) (Fin 8) (Fin 8) r) (hD : D.eval=tau)
    (i : Fin 28) (hs : (semContexts i).x∉flagsL)
    (hl : subspaceLive D.b (radical tau (vec 8 (semContexts i).x))=12)
    (hk : D.wt2 (vec 8 (semContexts i).x)=6)
    (c : Fin 9 → NineRecord) (hcover : NineCover i c) (hgeometry : NineGeometry i c) :
    ∃ k : Fin 9,
      Submodule.span F2 (Set.range fun t :
        ↥(selected D (semContexts i).x\pointActive D (semContexts i).x) => D.c t)=spanL 8 (c k).basis5 ∧
      ∀ t,t∉selected D (semContexts i).x\pointActive D (semContexts i).x →
        D.a t ⬝ᵥ vec 8 (c k).y=0 := by
  classical
  let x := (semContexts i).x
  have hx : x∈rank4 := (sem_contexts_ready i).1.1
  obtain ⟨y,hy0,hyW,hyx,hvan,hpoint,hS⟩ :=
    actual_sem_point6_third_remainder_exact_five_with_physical_witness hr D hD x hx hs hl hk
  obtain ⟨a,ha,hae⟩ := exists_vec 8 y
  have ha256 : a<256 := by norm_num at ha;exact ha
  have ha0 : a≠0 := by intro he;apply hy0;rw [← hae,he,vec_zero]
  have hax : a≠x := by intro he;apply hyx;rw [← hae,he]
  have hky : kernel8 x a=true := kernel8_complete _ _ (by rwa [hae])
  have harank : rankRows 8 (List.ofFn (contrRows a))=4 := by
    rw [← rank_contract1_vec,hae]
    exact hpoint
  obtain ⟨k,hka⟩ := hcover ⟨a,ha256⟩ ha0 hax hky harank
  change (c k).y=a at hka
  let S := Submodule.span F2 (Set.range fun t : ↥(selected D x\pointActive D x) => D.c t)
  have hrows : spanL 8 (List.ofFn (contrRows (c k).y))≤S := by
    rw [hka,← actual_point_row_space_encoded,hae,← hD]
    exact original_point_row_span_le D (selected D x\pointActive D x) y hvan
  have himage : spanL 8 (imageContexts i).basis3≤S := by
    rw [actual_context_image_eq]
    exact actual_sem_point6_third_remainder_contains_actual_image hr D hD x hx hs hl hk
  have hdomain : spanL 8 (c k).basis5≤S := by
    rw [← spanL_eq_of_span_check _ _ (hgeometry k).1,spanL_append]
    exact sup_le himage hrows
  have hdim : Module.finrank F2 (spanL 8 (c k).basis5)=5 := by
    rw [← rankRows_eq]
    exact (hgeometry k).2
  refine ⟨k,(Submodule.eq_of_le_of_finrank_eq hdomain (hdim.trans hS.symm)).symm,?_⟩
  intro t ht
  rw [hka,hae]
  exact hvan t ht

end Sl3Rank.Sl3.Sem12NineRemainderDomains
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.actual_point_row_space_encoded
#print axioms Sl3Rank.Sl3.Sem12NineRemainderDomains.original_third_remainder_exact_nine_cover_at_context

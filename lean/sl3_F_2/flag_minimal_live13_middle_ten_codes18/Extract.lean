import sl3_F_2.flag_minimal_live13_middle_ten_codes18.Actual

namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits PC FlagFour MinimalLive
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def R : Matrix (Fin 4) (Fin 8) F2 := ofRows 8 ![1,2,32,64]
def Q : Matrix (Fin 7) (Fin 8) F2 := ofRows 8 ![2,4,8,16,32,64,128]

theorem R_span : Submodule.span F2 (Set.range R)=radical tau (vec 8 1) := by
  let p : FlagRec := ⟨1,[1,2,32,64]⟩
  have hp : p.ready=true := by decide +kernel
  have hh := (p.facts hp).2.2.2
  have hset : Set.range R={v | ∃ r∈[1,2,32,64],v=vec 8 r} := by
    ext v
    simp only [Set.mem_range,Set.mem_setOf_eq]
    constructor
    · rintro ⟨i,rfl⟩
      refine ⟨(![1,2,32,64] : Fin 4 → ℕ) i,?_,rfl⟩
      fin_cases i <;> simp
    · rintro ⟨r,hr,rfl⟩
      simp only [List.mem_cons,List.not_mem_nil,or_false] at hr
      rcases hr with rfl | rfl | rfl | rfl
      · exact ⟨0,rfl⟩
      · exact ⟨1,rfl⟩
      · exact ⟨2,rfl⟩
      · exact ⟨3,rfl⟩
  rw [hset]
  exact hh

theorem R_zero_iff (v : Fin 8 → F2) : R*ᵥ v=0 ↔ ∀ w∈radical tau (vec 8 1),v ⬝ᵥ w=0 := by
  constructor
  · intro hz w hw
    rw [← R_span] at hw
    induction hw using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨i,rfl⟩ := hy
      have hh := congrFun hz i
      change R i ⬝ᵥ v=0 at hh
      rwa [dotProduct_comm] at hh
    | zero => simp
    | add u w _ _ hu hw => rw [dotProduct_add,hu,hw,add_zero]
    | smul a w _ hw => rw [dotProduct_smul,hw,smul_zero]
  · intro h
    funext i
    change R i ⬝ᵥ v=0
    rw [dotProduct_comm]
    exact h _ (R_span ▸ Submodule.subset_span ⟨i,rfl⟩)

noncomputable def selected (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) : Finset (Fin 18) :=
  univ.filter fun t => R*ᵥ D.b t≠0

theorem selected_card (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) : (selected D).card=13 := by
  classical
  simpa only [selected,ne_eq,R_zero_iff,subspaceLive] using hl

/-- Full opposite factors on every selected live slot annihilate the FLAG.
This is the entire seven-coordinate premise, derived from actual minimality. -/
theorem selected_annihilate (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∀ t∈selected D,D.a t ⬝ᵥ vec 8 1=0 ∧ D.c t ⬝ᵥ vec 8 1=0 := by
  classical
  have hx : 1∈flagsL := by decide +kernel
  have hA := minimal_live_active_vanish tau_isSymm D hD (vec 8 1) (radical tau (vec 8 1)) le_rfl
    (rrank_radical_flag_ge_13 1 hx) hl
  have h23 : D.swap23.eval=tau := by rw [Decomp.eval_swap23,hD,tau_isSymm.swap23_eq]
  -- Reverse the first and third modes while keeping the selected family second.
  let E := D.swap12.swap23.swap12
  have hE : E.eval=tau := by simp only [E,Decomp.eval_swap12,Decomp.eval_swap23,hD,tau_isSymm.swap12_eq,tau_isSymm.swap23_eq]
  have hC := minimal_live_active_vanish tau_isSymm E hE (vec 8 1) (radical tau (vec 8 1)) le_rfl
    (rrank_radical_flag_ge_13 1 hx) hl
  intro t ht
  have hn : R*ᵥ D.b t≠0 := (mem_filter.1 ht).2
  constructor
  · rcases F2.eq_zero_or_eq_one (D.a t ⬝ᵥ vec 8 1) with h | h
    · exact h
    · exact False.elim (hn ((R_zero_iff _).2 (hA t h)))
  · rcases F2.eq_zero_or_eq_one (D.c t ⬝ᵥ vec 8 1) with h | h
    · exact h
    · exact False.elim (hn ((R_zero_iff _).2 (hC t h)))

/-- Exact ordinary thirteen-term restriction, with nonzero selected first
covectors and all full opposite Ann(x) lifts retained before projection. -/
theorem extract_restriction (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=tau)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    ∃ E : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
      E.eval=tau.map R Q Q ∧ (∀ t,E.a t≠0) ∧
      ∃ e : Fin 13 ≃ selected D,∀ t,
        E.a t=R*ᵥ D.b (e t) ∧ E.b t=Q*ᵥ D.a (e t) ∧ E.c t=Q*ᵥ D.c (e t) ∧
        D.a (e t) ⬝ᵥ vec 8 1=0 ∧ D.c (e t) ⬝ᵥ vec 8 1=0 := by
  classical
  have hcard : Fintype.card (selected D)=13 := by rw [Fintype.card_coe,selected_card D hl]
  let e : Fin 13 ≃ selected D := (Fintype.equivFinOfCardEq hcard).symm
  let E : Decomp (Fin 4) (Fin 7) (Fin 7) 13 :=
    ⟨fun t => R*ᵥ D.b (e t),fun t => Q*ᵥ D.a (e t),fun t => Q*ᵥ D.c (e t)⟩
  have h12 : D.swap12.eval=tau := by rw [Decomp.eval_swap12,hD,tau_isSymm.swap12_eq]
  have hm := D.swap12.eval_map R Q Q
  rw [h12] at hm
  have hE : E.eval=tau.map R Q Q := by
    funext i j k
    rw [← hm]
    change (∑ t : Fin 13,(R*ᵥ D.b (e t)) i*(Q*ᵥ D.a (e t)) j*(Q*ᵥ D.c (e t)) k)=
      ∑ t : Fin 18,(R*ᵥ D.b t) i*(Q*ᵥ D.a t) j*(Q*ᵥ D.c t) k
    calc
      _ = ∑ t : selected D,(R*ᵥ D.b t) i*(Q*ᵥ D.a t) j*(Q*ᵥ D.c t) k :=
        Equiv.sum_comp e _
      _ = ∑ t∈selected D,(R*ᵥ D.b t) i*(Q*ᵥ D.a t) j*(Q*ᵥ D.c t) k :=
        Finset.sum_coe_sort (selected D) (fun t : Fin 18 => (R*ᵥ D.b t) i*(Q*ᵥ D.a t) j*(Q*ᵥ D.c t) k)
      _ = _ := sum_subset (subset_univ _) (by
        intro t _ ht
        have hz : R*ᵥ D.b t=0 := by simpa only [selected,mem_filter,mem_univ,true_and,not_not] using ht
        rw [hz];simp)
  refine ⟨E,hE,?_,e,?_⟩
  · intro t
    exact (mem_filter.1 (e t).property).2
  · intro t
    have h := selected_annihilate D hD hl (e t) (e t).property
    exact ⟨rfl,rfl,rfl,h⟩

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.extract_restriction

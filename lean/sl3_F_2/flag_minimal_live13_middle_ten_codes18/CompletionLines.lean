import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionPoints
import sl3_F_2.flag_slack_lines18.Main
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits MinimalLive FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Every term active on a radical point is one of the selected live terms. -/
theorem active_mem_selected (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (u : Fin 16) (t : Fin 18) (ht : T.b t ⬝ᵥ vec 8 (physical u)=1) : t∈selected T := by
  classical
  apply mem_filter.2
  refine ⟨mem_univ _,?_⟩
  intro hz
  have hh : (R*ᵥ T.b t) ⬝ᵥ vec 4 u.val=T.b t ⬝ᵥ vec 8 (physical u) := by
    rw [← physical_checked u]
    calc
      _ = vec 4 u.val ⬝ᵥ (R*ᵥ T.b t) := dotProduct_comm _ _
      _ = (vec 4 u.val ᵥ* R) ⬝ᵥ T.b t := dotProduct_mulVec _ _ _
      _ = _ := dotProduct_comm _ _
  rw [hz,zero_dotProduct,ht] at hh
  exact zero_ne_one hh

/-- Full active support counts transfer through the selected whole-term
bijection. No active factor or repeated factor is discarded. -/
theorem selected_active_count
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S) (ha : ∀ t,E.a t=R*ᵥ T.b (e t))
    (j : Fin 64) (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16)
    (N : Matrix (Fin 4) (Fin 8) F2) (f : Fin 18 → Fin 8 → F2)
    (g : Fin 13 → Fin 8 → F2) (hg : ∀ t,g t=f (e t)) :
    (univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 ∧ N*ᵥ g t≠0).card=
      (activeLive N f (active T.swap12 (vec 8 (physical u)))).card := by
  classical
  have hv (t : Fin 13) : T.b (e t) ⬝ᵥ vec 8 (physical u)=
      vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val := by
    rw [same_index_eval T E (fun t => (e t).val) ha u t,hf]
  apply card_bij (fun t _ => (e t).val)
  · intro t ht
    have hh := (mem_filter.1 ht).2
    refine mem_filter.2 ⟨?_,?_⟩
    · apply mem_filter.2
      exact ⟨mem_univ _,(hv t).trans hh.1⟩
    · rw [← hg t]
      exact hh.2
  · intro t ht v hv heq
    exact e.injective (Subtype.ext heq)
  · intro t ht
    have hactive : T.b t ⬝ᵥ vec 8 (physical u)=1 :=
      (mem_filter.1 (mem_filter.1 ht).1).2
    have htS : t∈S := by rw [hS];exact active_mem_selected T u t hactive
    let v : S := ⟨t,htS⟩
    refine ⟨e.symm v,?_,?_⟩
    · refine mem_filter.2 ⟨mem_univ _,?_,?_⟩
      · rw [← hv,e.apply_symm_apply]
        exact hactive
      · rw [hg,e.apply_symm_apply]
        exact (mem_filter.1 ht).2
    · exact congrArg Subtype.val (e.apply_symm_apply v)

/-- Universal FLAG-six common lines and both activity floors, in the same
full opposite coordinates as the representative coefficient equations. -/
theorem six_opposite_line_domains
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S)
    (ha : ∀ t,E.a t=R*ᵥ T.b (e t)) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t))
    (hc : ∀ t,E.c t=Q*ᵥ T.c (e t))
    (hann : ∀ t,T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0)
    (j : Fin 64) (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16)
    (p : FlagRec) (hp : p∈flagRecords) (hx : p.x=physical u) (hw : codeWeight j u=6) :
    ∃ a b : Fin 4 → F2,a≠0 ∧ b≠0 ∧
      (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
        rows p*ᵥ(L*ᵥ E.b t)=0 ∨ rows p*ᵥ(L*ᵥ E.b t)=a) ∧
      (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
        rows p*ᵥ(L*ᵥ E.c t)=0 ∨ rows p*ᵥ(L*ᵥ E.c t)=b) ∧
      2≤(univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 ∧
        rows p*ᵥ(L*ᵥ E.b t)≠0).card ∧
      2≤(univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 ∧
        rows p*ᵥ(L*ᵥ E.c t)≠0).card := by
  classical
  have h12 : T.swap12.eval=tau := by rw [Decomp.eval_swap12,hT,tau_isSymm.swap12_eq]
  have hwt : T.swap12.wt1 (vec 8 p.x)=6 := by
    change T.wt2 (vec 8 p.x)=6
    rw [hx,same_index_weight T E S hS e ha j hf u,hw]
  obtain ⟨a,b,ha0,hb0,hA,hC,hac,hcc,hpar⟩ := six_line_witnesses (by omega) p hp T.swap12 h12 hwt
  have ho := opposite_coordinates_origin T E (fun t => (e t).val) hb hc hann
  have hactive (t : Fin 13) (ht : vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1) :
      (e t).val∈active T.swap12 (vec 8 p.x) := by
    apply mem_filter.2
    refine ⟨mem_univ _,?_⟩
    change T.b (e t) ⬝ᵥ vec 8 p.x=1
    rw [hx,same_index_eval T E (fun t => (e t).val) ha u t,hf]
    exact ht
  refine ⟨a,b,ha0,hb0,?_,?_,?_,?_⟩
  · intro t ht
    rw [(ho t).1]
    exact hA (e t) (hactive t ht)
  · intro t ht
    rw [(ho t).2]
    exact hC (e t) (hactive t ht)
  · rw [selected_active_count T E S hS e ha j hf u (rows p) T.a (fun t => L*ᵥ E.b t)
      (fun t => (ho t).1)]
    simpa only [hx,Decomp.swap12] using hac
  · rw [selected_active_count T E S hS e ha j hf u (rows p) T.c (fun t => L*ᵥ E.c t)
      (fun t => (ho t).2)]
    simpa only [hx,Decomp.swap12] using hcc
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.six_opposite_line_domains

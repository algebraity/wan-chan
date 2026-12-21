import sl3_F_2.flag_minimal_live13_middle_ten_codes18.ActualTen
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def codeWeight (j : Fin 64) (u : Fin 16) : ℕ :=
  (univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1).card

theorem code_weight (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (j : Fin 64)
    (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16) :
    E.wt1 (vec 4 u.val)=codeWeight j u := by
  classical
  unfold Decomp.wt1 codeWeight
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and,hf]

theorem same_index_weight (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S) (ha : ∀ t,E.a t=R*ᵥ T.b (e t)) (j : Fin 64)
    (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16) :
    T.wt2 (vec 8 (physical u))=codeWeight j u := by
  subst S
  exact (extracted_mask_weight T E e ha u).symm.trans (code_weight E j hf u)

theorem same_index_eval (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (f : Fin 13 → Fin 18)
    (ha : ∀ t,E.a t=R*ᵥ T.b (f t)) (u : Fin 16) (t : Fin 13) :
    T.b (f t) ⬝ᵥ vec 8 (physical u)=E.a t ⬝ᵥ vec 4 u.val := by
  rw [← physical_checked u]
  calc
    _ = (vec 4 u.val ᵥ* R) ⬝ᵥ T.b (f t) := dotProduct_comm _ _
    _ = vec 4 u.val ⬝ᵥ (R*ᵥ T.b (f t)) := (dotProduct_mulVec _ _ _).symm
    _ = (R*ᵥ T.b (f t)) ⬝ᵥ vec 4 u.val := dotProduct_comm _ _
    _ = _ := congrArg (fun v => v ⬝ᵥ vec 4 u.val) (ha t).symm

theorem opposite_coordinates_origin (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (f : Fin 13 → Fin 18)
    (hb : ∀ t,E.b t=Q*ᵥ T.a (f t)) (hc : ∀ t,E.c t=Q*ᵥ T.c (f t))
    (hann : ∀ t,T.a (f t) ⬝ᵥ vec 8 1=0 ∧ T.c (f t) ⬝ᵥ vec 8 1=0) :
    ∀ t,L*ᵥ E.b t=T.a (f t) ∧ L*ᵥ E.c t=T.c (f t) := by
  intro t
  rw [hb t,hc t]
  exact ⟨coordinates_recover _ (hann t).1,coordinates_recover _ (hann t).2⟩

/-- Actual tight slices impose both full radical annihilator domains on each
selected ordinary slot, with every full Ann(FLAG) lift retained. -/
theorem tight_opposite_domains
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S)
    (ha : ∀ t,E.a t=R*ᵥ T.b (e t)) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t))
    (hc : ∀ t,E.c t=Q*ᵥ T.c (e t))
    (hann : ∀ t,T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0)
    (j : Fin 64) (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16)
    (hw : codeWeight j u≤(tau.contract1 (vec 8 (physical u))).rank) :
    ∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
      ∀ z∈radical tau (vec 8 (physical u)),
      (L*ᵥ E.b t) ⬝ᵥ z=0 ∧ (L*ᵥ E.c t) ⬝ᵥ z=0 := by
  have h12 : T.swap12.eval=tau := by rw [Decomp.eval_swap12,hT,tau_isSymm.swap12_eq]
  have hwt : T.swap12.wt1 (vec 8 (physical u))≤
      (T.swap12.eval.contract1 (vec 8 (physical u))).rank := by
    rw [h12]
    change T.wt2 (vec 8 (physical u))≤(tau.contract1 (vec 8 (physical u))).rank
    rw [same_index_weight T E S hS e ha j hf u]
    exact hw
  intro t ht z hz
  have hactive : T.swap12.a (e t) ⬝ᵥ vec 8 (physical u)=1 := by
    change T.b (e t) ⬝ᵥ vec 8 (physical u)=1
    rw [same_index_eval T E (fun t => (e t).val) ha u t,hf]
    exact ht
  have hzero : T.swap12.eval.contract1 (vec 8 (physical u))*ᵥ z=0 := by
    rw [h12]
    exact mem_radical.1 hz
  have hv := T.swap12.tight_slice _ (h12 ▸ tau_isSymm.contract1_symm _) hwt (e t) hactive z hzero
  obtain ⟨hbo,hco⟩ := opposite_coordinates_origin T E (fun t => (e t).val) hb hc hann t
  rw [hbo,hco]
  exact hv

/-- Every actual near slice chooses one complete opposite radical domain.
The choice is global across all active selected terms of that slice. -/
theorem near_opposite_domains
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S)
    (ha : ∀ t,E.a t=R*ᵥ T.b (e t)) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t))
    (hc : ∀ t,E.c t=Q*ᵥ T.c (e t))
    (hann : ∀ t,T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0)
    (j : Fin 64) (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16)
    (hw : codeWeight j u≤(tau.contract1 (vec 8 (physical u))).rank+1) :
    (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
      ∀ z∈radical tau (vec 8 (physical u)),(L*ᵥ E.b t) ⬝ᵥ z=0) ∨
    (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
      ∀ z∈radical tau (vec 8 (physical u)),(L*ᵥ E.c t) ⬝ᵥ z=0) := by
  have h12 : T.swap12.eval=tau := by rw [Decomp.eval_swap12,hT,tau_isSymm.swap12_eq]
  have hwt : T.swap12.wt1 (vec 8 (physical u))≤
      (T.swap12.eval.contract1 (vec 8 (physical u))).rank+1 := by
    rw [h12]
    change T.wt2 (vec 8 (physical u))≤(tau.contract1 (vec 8 (physical u))).rank+1
    rw [same_index_weight T E S hS e ha j hf u]
    exact hw
  have ho := opposite_coordinates_origin T E (fun t => (e t).val) hb hc hann
  have hact (t : Fin 13) (ht : vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1) :
      T.swap12.a (e t) ⬝ᵥ vec 8 (physical u)=1 := by
    change T.b (e t) ⬝ᵥ vec 8 (physical u)=1
    rw [same_index_eval T E (fun t => (e t).val) ha u t,hf]
    exact ht
  have hzero (z) (hz : z∈radical tau (vec 8 (physical u))) :
      T.swap12.eval.contract1 (vec 8 (physical u))*ᵥ z=0 := by
    rw [h12]
    exact mem_radical.1 hz
  rcases T.swap12.near_tight_slice _ (h12 ▸ tau_isSymm.contract1_symm _) hwt with hB | hC
  · left
    intro t ht z hz
    rw [(ho t).1]
    exact hB (e t) (hact t ht) z (hzero z hz)
  · right
    intro t ht z hz
    rw [(ho t).2]
    exact hC (e t) (hact t ht) z (hzero z hz)
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.tight_opposite_domains
#print axioms Sl3Rank.Sl3.FlagTenCodes.near_opposite_domains

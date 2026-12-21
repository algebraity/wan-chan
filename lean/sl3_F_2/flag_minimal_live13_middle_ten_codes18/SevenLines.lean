import sl3_F_2.flag_minimal_live13_middle_ten_codes18.CompletionLines
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits MinimalLive FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

def sevenLineMasks : Fin 7 → ℕ := ![2,4,6,8,10,12,14]

theorem sevenLineMasks_complete (a : Fin 4 → F2) (ha : a≠0) (hzero : a 0=0) :
    ∃ i : Fin 7,a=vec 4 (sevenLineMasks i) := by
  obtain ⟨m,hm,heq⟩ := exists_vec 4 a
  have hfinite : ∀ m : Fin 16,vec 4 m.val≠0 → vec 4 m.val 0=0 →
      ∃ i : Fin 7,vec 4 m.val=vec 4 (sevenLineMasks i) := by decide +kernel
  rw [← heq]
  exact hfinite ⟨m,hm⟩ (heq ▸ ha) (heq ▸ hzero)

theorem neighbor_first_row_checked : ∀ p∈flagRecords,
    p.x∈([1,2,3,32,33] : List ℕ) → rows p 0=vec 8 1 := by decide +kernel

/-- The nonzero common line occurs at an active term; since all full Ann(x)
coordinates are retained, its first radical coordinate is zero. -/
theorem active_common_line_seven (p : FlagRec) (hrow : rows p 0=vec 8 1)
    (g : Fin 13 → Fin 7 → F2) (P : Fin 13 → Prop) [DecidablePred P]
    (a : Fin 4 → F2) (ha : a≠0)
    (hline : ∀ t,P t → rows p*ᵥ(L*ᵥ g t)=0 ∨ rows p*ᵥ(L*ᵥ g t)=a)
    (hcount : 2≤(univ.filter fun t => P t ∧ rows p*ᵥ(L*ᵥ g t)≠0).card) :
    ∃ i : Fin 7,a=vec 4 (sevenLineMasks i) := by
  classical
  obtain ⟨t,ht⟩ := card_pos.1 (show 0<(univ.filter fun t => P t ∧ rows p*ᵥ(L*ᵥ g t)≠0).card by omega)
  have hh := (mem_filter.1 ht).2
  have he : rows p*ᵥ(L*ᵥ g t)=a := (hline t hh.1).resolve_left hh.2
  apply sevenLineMasks_complete a ha
  rw [← he]
  change rows p 0 ⬝ᵥ(L*ᵥ g t)=0
  rw [hrow,dotProduct_comm]
  exact (coordinates_complete (g t)).1

/-- Both actual opposite lines belong to the complete literal seven choices
used in the finite common-line branches; zero projected columns stay allowed. -/
theorem six_opposite_seven_line_domains
    (T : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hT : T.eval=tau)
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (S : Finset (Fin 18)) (hS : S=selected T)
    (e : Fin 13 ≃ S)
    (ha : ∀ t,E.a t=R*ᵥ T.b (e t)) (hb : ∀ t,E.b t=Q*ᵥ T.a (e t))
    (hc : ∀ t,E.c t=Q*ᵥ T.c (e t))
    (hann : ∀ t,T.a (e t) ⬝ᵥ vec 8 1=0 ∧ T.c (e t) ⬝ᵥ vec 8 1=0)
    (j : Fin 64) (hf : ∀ t,E.a t=vec 4 (firstCodes j t).val) (u : Fin 16)
    (p : FlagRec) (hp : p∈flagRecords) (hx : p.x=physical u)
    (hneigh : p.x∈([1,2,3,32,33] : List ℕ)) (hw : codeWeight j u=6) :
    ∃ a b : Fin 7,
      (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
        rows p*ᵥ(L*ᵥ E.b t)=0 ∨ rows p*ᵥ(L*ᵥ E.b t)=vec 4 (sevenLineMasks a)) ∧
      (∀ t,vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 →
        rows p*ᵥ(L*ᵥ E.c t)=0 ∨ rows p*ᵥ(L*ᵥ E.c t)=vec 4 (sevenLineMasks b)) ∧
      2≤(univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 ∧
        rows p*ᵥ(L*ᵥ E.b t)≠0).card ∧
      2≤(univ.filter fun t : Fin 13 => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1 ∧
        rows p*ᵥ(L*ᵥ E.c t)≠0).card := by
  classical
  obtain ⟨a,b,ha0,hb0,hA,hB,hac,hbc⟩ := six_opposite_line_domains T hT E S hS e ha hb hc hann j hf u p hp hx hw
  have hrow := neighbor_first_row_checked p hp hneigh
  obtain ⟨ia,heqa⟩ := active_common_line_seven p hrow E.b
    (fun t => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1) a ha0 hA hac
  obtain ⟨ib,heqb⟩ := active_common_line_seven p hrow E.c
    (fun t => vec 4 (firstCodes j t).val ⬝ᵥ vec 4 u.val=1) b hb0 hB hbc
  exact ⟨ia,ib,heqa ▸ hA,heqb ▸ hB,hac,hbc⟩
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.six_opposite_seven_line_domains

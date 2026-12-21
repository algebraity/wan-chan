import sl3_F_2.code20_tight_domain_obstruction18.Exceptional

namespace Sl3Rank.CodeTightDomains.Code20
open Bits Matrix Finset
set_option maxHeartbeats 1800000
set_option maxRecDepth 100000

def selectedSecond (v2 v5 : ℕ) (t : Fin 18) : Fin 8 → F2 :=
  if t=2 then vec 8 v2 else if t=5 then vec 8 v5 else v t

theorem regular_forms_distinct : ∀ t : Fin 18,t≠2 → t≠5 → p≠0 ∧ v t≠0 ∧ p≠v t := by decide +kernel

theorem exceptional_forms_distinct : ∀ u∈planeReps,p≠0 ∧ vec 8 u≠0 ∧ p≠vec 8 u := by decide +kernel

attribute [local irreducible] q v p

theorem selected_forms_distinct (v2 v5 : ℕ) (h2 : v2∈planeReps) (h5 : v5∈planeReps) (t : Fin 18) :
    p≠0 ∧ selectedSecond v2 v5 t≠0 ∧ p≠selectedSecond v2 v5 t := by
  by_cases ht2 : t=2
  · simpa only [selectedSecond,if_pos ht2] using exceptional_forms_distinct v2 h2
  · by_cases ht5 : t=5
    · simpa only [selectedSecond,if_neg ht2,if_pos ht5] using exceptional_forms_distinct v5 h5
    · simpa only [selectedSecond,if_neg ht2,if_neg ht5] using regular_forms_distinct t ht2 ht5

theorem selected_second_checked : selectedSecond 172 172=v := by decide +kernel

theorem chosen_plane_domains {τ : Tensor3 (Fin 8) (Fin 8) (Fin 8)}
    (hS : τ.IsSymm) (hAlt : ∀ x z,τ.form x x z=0)
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (hD : D.eval=τ)
    (hA : D.a=q) (hLow : ∀ x∈lowInputs,6≤(τ.contract1 (vec 8 x)).rank) :
    ∃ v2∈planeReps,∃ v5∈planeReps,∀ t,
      (D.b t=0 ∨ D.b t=p ∨ D.b t=selectedSecond v2 v5 t ∨ D.b t=p+selectedSecond v2 v5 t) ∧
      (D.c t=0 ∨ D.c t=p ∨ D.c t=selectedSecond v2 v5 t ∨ D.c t=p+selectedSecond v2 v5 t) := by
  obtain ⟨v2,h2,hb2,hc2⟩ := exceptional_plane hS hAlt D hD hA hLow 0
  obtain ⟨v5,h5,hb5,hc5⟩ := exceptional_plane hS hAlt D hD hA hLow 1
  change (D.b 2=0 ∨ D.b 2=p ∨ D.b 2=vec 8 v2 ∨ D.b 2=p+vec 8 v2) at hb2
  change (D.c 2=0 ∨ D.c 2=p ∨ D.c 2=vec 8 v2 ∨ D.c 2=p+vec 8 v2) at hc2
  change (D.b 5=0 ∨ D.b 5=p ∨ D.b 5=vec 8 v5 ∨ D.b 5=p+vec 8 v5) at hb5
  change (D.c 5=0 ∨ D.c 5=p ∨ D.c 5=vec 8 v5 ∨ D.c 5=p+vec 8 v5) at hc5
  refine ⟨v2,h2,v5,h5,?_⟩
  intro t
  by_cases ht2 : t=2
  · subst t;simpa [selectedSecond] using And.intro hb2 hc2
  · by_cases ht5 : t=5
    · subst t
      simpa [selectedSecond] using And.intro hb5 hc5
    · obtain ⟨⟨b,hb,heb⟩,⟨c,hc,hec⟩,_⟩ := tight_domains hS hAlt D hD hA hLow t
      simpa only [selectedSecond,if_neg ht2,if_neg ht5] using
        And.intro (heb ▸ regular_domains_checked t ht2 ht5 b hb)
          (hec ▸ regular_domains_checked t ht2 ht5 c hc)

end Sl3Rank.CodeTightDomains.Code20
#print axioms Sl3Rank.CodeTightDomains.Code20.chosen_plane_domains

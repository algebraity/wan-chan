import sl3_F_2.triangle_free_min6_residual18.Nine

namespace Sl3Rank.TriangleFreeResidual
open Finset Matrix
set_option maxHeartbeats 3000000
set_option maxRecDepth 100000

theorem puncture_weight (u : Fin 18 → Bool) (j : Fin 18) (hj : u j=true) :
    bitWeight u=1+bitWeight (fun k : Fin 17 => u (j.succAbove k)) := by
  apply Int.ofNat_inj.mp
  simp only [Nat.cast_add,Nat.cast_one,weight_eq_sum]
  rw [Fin.sum_univ_succAbove _ j]
  simp only [hj,ite_true]

theorem puncture_distance (u v : Fin 18 → Bool) (j : Fin 18) (hj : u j=v j) :
    bitDistance u v=bitDistance (fun k : Fin 17 => u (j.succAbove k))
      (fun k : Fin 17 => v (j.succAbove k)) := by
  apply Int.ofNat_inj.mp
  simp only [distance_eq_sum]
  rw [Fin.sum_univ_succAbove _ j]
  simp only [hj,ne_eq,not_true_eq_false,ite_false,zero_add]

/-- A weight-six family with mutual distance at least eight has at most24 words. -/
theorem weight_six_distance_eight_card_le24 {α : Type*} [DecidableEq α]
    (S : Finset α) (u : α → Fin 18 → Bool)
    (hw : ∀ a∈S,bitWeight (u a)=6)
    (hd : ∀ a∈S,∀ b∈S,a≠b → 8≤bitDistance (u a) (u b)) : S.card≤24 := by
  classical
  have hcoord : ∀ j : Fin 18,(S.filter fun a => u a j=true).card≤8 := by
    intro j
    by_contra hn
    have hn9 : Fintype.card (Fin 9)≤(S.filter fun a => u a j=true).card := by
      simp only [Fintype.card_fin];omega
    obtain ⟨e,he⟩ := Function.Embedding.exists_of_card_le_finset hn9
    have heS (a : Fin 9) : e a∈S ∧ u (e a) j=true :=
      mem_filter.1 (he ⟨a,rfl⟩)
    apply nine_weight_five_impossible (fun a k => u (e a) (j.succAbove k))
    · intro a
      have hh := puncture_weight (u (e a)) j (heS a).2
      have h6 := hw (e a) (heS a).1
      omega
    · intro a b hab
      have hh := hd (e a) (heS a).1 (e b) (heS b).1 (fun h => hab (e.injective h))
      rw [puncture_distance (u (e a)) (u (e b)) j ((heS a).2.trans (heS b).2.symm)] at hh
      exact hh
  have he : (∑ j : Fin 18,(S.filter fun a => u a j=true).card)=6*S.card := by
    simp only [card_filter]
    rw [sum_comm]
    have hsum : (∑ a∈S,∑ j : Fin 18,if u a j=true then 1 else 0)=∑ a∈S,6 := by
      apply sum_congr rfl
      intro a ha
      rw [← card_filter]
      exact hw a ha
    rw [hsum]
    simp [Nat.mul_comm]
  have hb := sum_le_card_nsmul (univ : Finset (Fin 18))
    (fun j => (S.filter fun a => u a j=true).card) 8 (fun j _ => hcoord j)
  simp only [card_univ,Fintype.card_fin,smul_eq_mul] at hb
  rw [he] at hb
  omega

end Sl3Rank.TriangleFreeResidual
#print axioms Sl3Rank.TriangleFreeResidual.weight_six_distance_eight_card_le24

import sl3_F_2.flag_minimal_live13_middle_ten_codes18.StabilizerOrigin
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

noncomputable def stabilizerSelectedEquiv
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (s : Fin 16) :
    selected D ≃ selected (D.map (stabilizerG s) (stabilizerG s) (stabilizerG s)) :=
  Equiv.subtypeEquivRight (fun t => Iff.of_eq
    (congrArg (fun S : Finset (Fin 18) => t∈S) (stabilizer_selected_eq s D).symm))

theorem selected_card_eq_live (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) :
    (selected D).card=subspaceLive D.b (radical tau (vec 8 1)) := by
  classical
  unfold selected subspaceLive
  congr 1
  ext t
  simp only [mem_filter,mem_univ,true_and]
  exact not_congr (R_zero_iff _)

theorem stabilizer_live (s : Fin 16) (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18)
    (hl : subspaceLive D.b (radical tau (vec 8 1))=13) :
    subspaceLive (D.map (stabilizerG s) (stabilizerG s) (stabilizerG s)).b
      (radical tau (vec 8 1))=13 := by
  exact (selected_card_eq_live _).symm.trans
    ((congrArg Finset.card (stabilizer_selected_eq s D)).trans
      ((selected_card_eq_live D).trans hl))

theorem mapped_restriction_origin
    (D : Decomp (Fin 8) (Fin 8) (Fin 8) 18) (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13)
    (s : Fin 16) (p : Equiv.Perm (Fin 13)) (e : Fin 13 ≃ selected D)
    (he : ∀ t,E.a t=R*ᵥ D.b (e t) ∧ E.b t=Q*ᵥ D.a (e t) ∧ E.c t=Q*ᵥ D.c (e t) ∧
      D.a (e t) ⬝ᵥ vec 8 1=0 ∧ D.c (e t) ⬝ᵥ vec 8 1=0) :
    let T := D.map (stabilizerG s) (stabilizerG s) (stabilizerG s)
    let F := (E.map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B).reindex p
    ∃ e' : Fin 13 ≃ selected D,∀ t,
      F.a t=R*ᵥ T.b (e' t) ∧ F.b t=Q*ᵥ T.a (e' t) ∧ F.c t=Q*ᵥ T.c (e' t) ∧
      T.a (e' t) ⬝ᵥ vec 8 1=0 ∧ T.c (e' t) ⬝ᵥ vec 8 1=0 := by
  let e' := p.trans e
  refine ⟨e',?_⟩
  intro t
  have ht := he (p t)
  refine ⟨?_,?_,?_,?_,?_⟩
  · change (stabilizerMaps s).A*ᵥ E.a (p t)=R*ᵥ(stabilizerG s*ᵥ D.b (e (p t)))
    exact (congrArg (fun v => (stabilizerMaps s).A*ᵥ v) ht.1).trans
      (stabilizer_first_origin s _).symm
  · change (stabilizerMaps s).B*ᵥ E.b (p t)=Q*ᵥ(stabilizerG s*ᵥ D.a (e (p t)))
    exact (congrArg (fun v => (stabilizerMaps s).B*ᵥ v) ht.2.1).trans
      (stabilizer_other_origin s _ ht.2.2.2.1).symm
  · change (stabilizerMaps s).B*ᵥ E.c (p t)=Q*ᵥ(stabilizerG s*ᵥ D.c (e (p t)))
    exact (congrArg (fun v => (stabilizerMaps s).B*ᵥ v) ht.2.2.1).trans
      (stabilizer_other_origin s _ ht.2.2.2.2).symm
  · exact stabilizer_annihilate s _ ht.2.2.2.1
  · exact stabilizer_annihilate s _ ht.2.2.2.2

end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.mapped_restriction_origin

import sl3_F_2.flag_minimal_live13_middle_ten_codes18.FirstCodes
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Equality of the full binary histograms gives a whole-term permutation;
there is no separate sorting or distinctness premise. -/
theorem whole_term_permutation_of_histogram
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (i : Fin 64)
    (hh : multiplicity E=survivors.getD i (fun _ => 0)) :
    ∃ p : Equiv.Perm (Fin 13),∀ t,E.a (p t)=vec 4 (firstCodes i t).val := by
  classical
  let f : Fin 13 → Fin 4 → F2 := fun t => vec 4 (firstCodes i t).val
  have hc (q : Fin 16) : Fintype.card {t // f t=vec 4 q.val}=
      Fintype.card {t // E.a t=vec 4 q.val} := by
    rw [Fintype.card_subtype,Fintype.card_subtype]
    change (univ.filter fun t => vec 4 (firstCodes i t).val=vec 4 q.val).card=multiplicity E q
    simp only [vec4_eq_iff]
    rw [firstCodes_histogram_checked,hh]
  have hall (v : Fin 4 → F2) : Fintype.card {t // f t=v}=Fintype.card {t // E.a t=v} := by
    obtain ⟨q,hq,hv⟩ := exists_vec 4 v
    rw [← hv]
    exact hc ⟨q,hq⟩
  let fibres (v : Fin 4 → F2) : {t // f t=v} ≃ {t // E.a t=v} :=
    Fintype.equivOfCardEq (hall v)
  exact ⟨Equiv.ofFiberEquiv fibres,Equiv.ofFiberEquiv_map fibres⟩

/-- All three factors are permuted together, preserving every tensor cell. -/
theorem sorted_ordinary_restriction
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (i : Fin 64)
    (hh : multiplicity E=survivors.getD i (fun _ => 0)) :
    ∃ p : Equiv.Perm (Fin 13),(E.reindex p).eval=E.eval ∧
      ∀ t,(E.reindex p).a t=vec 4 (firstCodes i t).val := by
  obtain ⟨p,hp⟩ := whole_term_permutation_of_histogram E i hh
  exact ⟨p,E.eval_reindex p,hp⟩
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.whole_term_permutation_of_histogram
#print axioms Sl3Rank.Sl3.FlagTenCodes.sorted_ordinary_restriction

import Sl3Rank.Complement

namespace Sl3Rank.Sl3.SemP3H4Frame
open Matrix Finset
set_option maxHeartbeats 2400000
abbrev V := Fin 8 → F2

/-- The actual three-slot circuit makes the remaining four original
columns a full independent frame whenever all five span dimension four. -/
theorem first_four_independent (B : Fin 5 → V) (hc : B 4=B 2+B 3)
    (hr : Module.finrank F2 (Submodule.span F2 (Set.range B))=4) :
    LinearIndependent F2 (fun i : Fin 4 => B i.castSucc) := by
  let S := Submodule.span F2 (Set.range fun i : Fin 4 => B i.castSucc)
  have hfirst (i : Fin 4) : B i.castSucc∈S := Submodule.subset_span ⟨i,rfl⟩
  have hs : Submodule.span F2 (Set.range B)=S := by
    apply le_antisymm
    · apply Submodule.span_le.2
      rintro _ ⟨i,rfl⟩
      fin_cases i
      · simpa using hfirst 0
      · simpa using hfirst 1
      · simpa using hfirst 2
      · simpa using hfirst 3
      · change B 4∈S
        rw [hc]
        exact S.add_mem (by simpa using hfirst 2) (by simpa using hfirst 3)
    · apply Submodule.span_le.2
      rintro _ ⟨i,rfl⟩
      exact Submodule.subset_span ⟨i.castSucc,rfl⟩
  apply linearIndependent_iff_card_eq_finrank_span.2
  change Fintype.card (Fin 4)=Module.finrank F2 S
  rw [← hs,hr,Fintype.card_fin]

/-- Independent full original frame covectors have simultaneous physical
dual inputs. This proves existence rather than assuming a chosen lift. -/
theorem exists_physical_dual_inputs (B : Fin 5 → V)
    (hB : LinearIndependent F2 (fun i : Fin 4 => B i.castSucc)) :
    ∃ d : Fin 4 → V,∀ i j : Fin 4,B i.castSucc ⬝ᵥ d j=if i=j then 1 else 0 := by
  classical
  let M : Matrix (Fin 4) (Fin 8) F2 := fun i => B i.castSucc
  have hr : M.rank=4 := by simpa only [Fintype.card_fin] using hB.rank_matrix
  have hs : Function.Surjective M.mulVecLin := by
    apply LinearMap.range_eq_top.1
    apply Submodule.eq_top_of_finrank_eq
    change M.rank=Module.finrank F2 (Fin 4 → F2)
    rw [hr,Module.finrank_fintype_fun_eq_card,Fintype.card_fin]
  choose d hd using fun j : Fin 4 => hs (Pi.single j (1 : F2))
  refine ⟨d,?_⟩
  intro i j
  have hh := congrFun (hd j) i
  change B i.castSucc ⬝ᵥ d j=(Pi.single j (1 : F2) : Fin 4 → F2) i at hh
  simpa only [Pi.single_apply,eq_comm] using hh

end Sl3Rank.Sl3.SemP3H4Frame
#print axioms Sl3Rank.Sl3.SemP3H4Frame.first_four_independent
#print axioms Sl3Rank.Sl3.SemP3H4Frame.exists_physical_dual_inputs

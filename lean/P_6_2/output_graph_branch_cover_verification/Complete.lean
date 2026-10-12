import P_6_2.output_graph_branch_cover_verification.Tree
import P_6_2.output_graph_branch_cover_verification.PackedPrefix
import P_6_2.output_graph_six_symmetry_normalization.Complete

namespace TanukiP62.OutputGraphBranchCover
open DistinctOutputProfile OutputGraphSymmetry
noncomputable section

theorem necessary_embedding (w : Fin 256 → Nat) (F : Coeff →ₗ[F2] Packed)
    (hF : Necessary w F) : Embedding lower w F :=
  ⟨hF.quotient_injective,hF.color_bound⟩

/-- A root whose literal covers and carried cache meanings are certified
excludes the exact saved-color predicate delivered by the actual graph. -/
theorem no_necessary_embedding {N : Nat} (nodes : Fin N → Node) (w : Fin 256 → Nat)
    (Valid : Fin N → Prop) (hc : ConditionalLocalCover nodes lower w Valid)
    (root : Fin N) (hv : Valid root) (hr : (nodes root).depth.val=0) :
    ¬ ∃ F : Coeff →ₗ[F2] Packed,Necessary w F := by
  rintro ⟨F,hF⟩
  obtain ⟨g,hg,hn⟩ := necessary_can_be_normalized w F hF unit
  exact valid_root_fails nodes lower w Valid hc root hv hr
    ⟨(action g).comp F,necessary_embedding _ _ hg,hn⟩

/-- No accepted raw/native flag is a premise here: every local finite check
must first be proved to supply the typed conditional cover. -/
theorem no_actual_rank_graph {N : Nat} (nodes : Fin N → Node)
    (G : Matrix (Fin 13) (Fin 8) F2) (Valid : Fin N → Prop)
    (hc : ConditionalLocalCover nodes lower
      (fun q => PrefixRefinedCode.naturalWeight (G.mulVecLin (decodeWord q))) Valid)
    (root : Fin N) (hv : Valid root) (hr : (nodes root).depth.val=0) :
    ¬ ∃ (P : Coeff →ₗ[F2] VecOut) (A : Coeff ≃ₗ[F2] Coeff),
      (∀ q,PrefixRefinedCode.projection (P q)=A q) ∧
      (∀ q,(AlternatingMiddleOutput.contraction (P q)).rank≤PrefixRefinedCode.naturalWeight (G.mulVecLin q)) := by
  rintro ⟨P,A,hpi,hbound⟩
  exact no_necessary_embedding nodes _ Valid hc root hv hr
    ⟨pack.comp P,actual_graph_necessary P A G hpi hbound⟩

#print axioms necessary_embedding
#print axioms no_necessary_embedding
#print axioms no_actual_rank_graph
end
end TanukiP62.OutputGraphBranchCover

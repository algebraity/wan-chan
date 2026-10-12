import P_6_2.prefix_refined_output_code_bridge.Code
import P_6_2.hankel_output_parity_check_factorization.Actual

namespace TanukiP62.PrefixRefinedCode
open ThreeEvaluation Binary DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 400000

/-- Every normalized formula supplies the uncompressed code, a rank-five
check with 13 nonzero columns, and its actual eleven-coordinate graph. -/
theorem normalized_code_model (u v : InputBits) (w : OutputBits) (pairs : PairBits)
    (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) :
    ∃ H : Matrix (Fin 5) (Fin 13) F2,∃ P : Coeff →ₗ[F2] VecOut,
      H.rank=5 ∧ H.mulVecLin.ker=(actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin.range ∧
      H*actualMatrix (AlternatingMiddleOutput.actualOutputs w)=0 ∧
      (∀ s : Fin 13,(fun d => H d s)≠0) ∧
      (∀ q,projection (P q)=q) ∧
      (∀ q,(AlternatingMiddleOutput.contraction (P q)).rank≤
        naturalWeight ((actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin q)) ∧
      (∀ q : Coeff,q≠0 → 2≤naturalWeight ((actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin q)) := by
  have hprofile := OutputProfile.normalized_formula_projects u v w pairs terms states ev hc hp
  obtain ⟨H,hH,hker,hzero,hcols⟩ := actual_syndrome _ _ hprofile
  refine ⟨H,graph (AlternatingMiddleOutput.actualOutputs w),hH,hker,hzero,hcols,?_,?_,?_⟩
  · intro q;exact projection_graph _ q
  · intro q
    exact actual_rank_upper _ _ _ (circuit_sound u v w pairs terms states hc)
      (AlternatingMiddleOutput.packet_evaluations u v w ev hp) q
  · intro q hq
    exact natural_minimum _ _ hprofile q hq

/-- Rank is not concluded here: coverage and failed-embedding finite
certificates are separate obligations. -/
theorem ordinary_bound_implies_code_model (ho : OutputProfile.OrdinaryBound) :
    ∃ w : OutputBits,∃ H : Matrix (Fin 5) (Fin 13) F2,∃ P : Coeff →ₗ[F2] VecOut,
      H.rank=5 ∧ H.mulVecLin.ker=(actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin.range ∧
      H*actualMatrix (AlternatingMiddleOutput.actualOutputs w)=0 ∧
      (∀ s : Fin 13,(fun d => H d s)≠0) ∧
      (∀ q,projection (P q)=q) ∧
      (∀ q,(AlternatingMiddleOutput.contraction (P q)).rank≤
        naturalWeight ((actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin q)) ∧
      (∀ q : Coeff,q≠0 → 2≤naturalWeight ((actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin q)) := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ := ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp ho
  exact ⟨w,normalized_code_model u v w p t st ev hc hp⟩

#print axioms normalized_code_model
#print axioms ordinary_bound_implies_code_model
end
end TanukiP62.PrefixRefinedCode

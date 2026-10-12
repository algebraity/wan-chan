import P_6_2.thirteen_syndrome_normalization.Model
import P_6_2.prefix_refined_output_code_bridge.Complete
import P_6_2.output_graph_six_symmetry_normalization.Complete

namespace TanukiP62.OutputCodeObstruction
open BooleanField DistinctOutputProfile ThirteenSyndrome OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0

/-- The actual ordinary formula supplies BOTH the full labelled thirteen-slot
model and its rank-refined saved-color graph. The full lower table is retained. -/
theorem ordinary_bound_implies_full_model (ho : OutputProfile.OrdinaryBound) :
    ∃ m : Model,∃ F : Coeff →ₗ[F2] Packed,
      Necessary (fun q => PrefixRefinedCode.naturalWeight (m.phi (decodeWord q))) F := by
  obtain ⟨u,v,w,p,t,st,ev,hc,hp⟩ := ThreeEvaluation.ordinary_polynomial_bound_iff_joint.mp ho
  have hprofile := OutputProfile.normalized_formula_projects u v w p t st ev hc hp
  obtain ⟨m,hm⟩ := profile_model _ _ hprofile
  obtain ⟨H,P,_,_,_,_,hpi,hupper,_⟩ := PrefixRefinedCode.normalized_code_model u v w p t st ev hc hp
  have hmatrix : OutputProfileCode.matrix (OutputProfile.project w)=
      PrefixRefinedCode.actualMatrix (AlternatingMiddleOutput.actualOutputs w) := rfl
  have hphi : m.phi=(PrefixRefinedCode.actualMatrix (AlternatingMiddleOutput.actualOutputs w)).mulVecLin :=
    hm.trans (congrArg Matrix.mulVecLin hmatrix)
  refine ⟨m,pack.comp P,?_⟩
  rw [hphi]
  apply actual_graph_necessary P (LinearEquiv.refl F2 Coeff) _
  · exact hpi
  · exact hupper

#print axioms ordinary_bound_implies_full_model
end
end TanukiP62.OutputCodeObstruction

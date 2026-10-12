import P_6_2.prefix_refined_output_code_bridge.Graph

namespace TanukiP62.PrefixRefinedCode
open DistinctOutputProfile
noncomputable section
set_option maxHeartbeats 400000

theorem natural_profile_weight (x : OutputProfile.Rows) (q : Coeff) :
    naturalWeight ((OutputProfileCode.matrix x).mulVecLin q)=OutputProfileCode.fullWeight x q := by
  apply congrArg Finset.card
  ext s
  simp only [naturalWeight,OutputProfileCode.fullWeight,Finset.mem_filter,Finset.mem_univ,true_and]
  rw [OutputProfileCode.full_evaluation]
  exact ProfileTensorObstruction.field_nonzero_iff _

theorem natural_minimum (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) (q : Coeff) (hq : q≠0) :
    2≤naturalWeight ((OutputProfileCode.matrix x).mulVecLin q) := by
  rw [natural_profile_weight,← OutputProfileCode.compression_weight]
  exact OutputProfileCode.weighted_minimum x st hp q hq

theorem natural_singleton_weight (s : Fin 13) : naturalWeight (Pi.single s (1 : F2))=1 := by
  have he : (Finset.univ.filter fun t : Fin 13 => (Pi.single s (1 : F2) : Fin 13 → F2) t≠0)={s} := by
    ext t
    by_cases ht : t=s <;> simp [ht,Pi.single_eq_of_ne]
  rw [naturalWeight,he,Finset.card_singleton]

/-- A full rank-five parity check of the original 13 slots has no zero
column. Zero or duplicate rows of the output generator remain allowed. -/
theorem actual_syndrome (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) :
    ∃ H : Matrix (Fin 5) (Fin 13) F2,
      H.rank=5 ∧ H.mulVecLin.ker=(OutputProfileCode.matrix x).mulVecLin.range ∧
      H*OutputProfileCode.matrix x=0 ∧ ∀ s : Fin 13,(fun d => H d s)≠0 := by
  obtain ⟨B,H,hD,hH,hker,hzero⟩ := HankelOutputParity.output_syndrome_factorization
    (0 : Matrix (Fin 25) (Fin 13) F2) (OutputProfileCode.matrix x)
    (OutputProfileCode.profile_rank x st hp) (by simp)
  refine ⟨H,hH,hker,hzero,?_⟩
  intro s hz
  have hsingle : H.mulVecLin (Pi.single s 1)=0 := by
    funext d
    simpa only [Matrix.mulVecLin_apply,Matrix.mulVec_single_one,Matrix.col_apply] using congrFun hz d
  have hm : Pi.single s (1 : F2)∈(OutputProfileCode.matrix x).mulVecLin.range := by
    rw [← hker,LinearMap.mem_ker]
    exact hsingle
  obtain ⟨q,hq⟩ := hm
  have hn : q≠0 := by
    intro hq0
    subst q
    have hv := congrFun hq s
    simp at hv
  have hw := natural_minimum x st hp q hn
  rw [hq,natural_singleton_weight] at hw
  omega

/-- A common permutation of all 13 coordinates preserves natural weight. -/
def permute (e : Equiv.Perm (Fin 13)) : (Fin 13 → F2) ≃ₗ[F2] (Fin 13 → F2) where
  toFun := fun y s => y (e s)
  invFun := fun y s => y (e.symm s)
  left_inv := by intro y;funext s;simp
  right_inv := by intro y;funext s;simp
  map_add' := by intros;rfl
  map_smul' := by intros;rfl

theorem natural_weight_permutation (e : Equiv.Perm (Fin 13)) (y : Fin 13 → F2) :
    naturalWeight (permute e y)=naturalWeight y := by
  have he : (Finset.univ.filter fun s => permute e y s≠0)=
      (Finset.univ.filter fun s => y s≠0).map e.symm.toEmbedding := by
    ext s
    rw [Finset.mem_map_equiv]
    simp only [Finset.mem_filter,Finset.mem_univ,true_and]
    rfl
  change (Finset.univ.filter fun s => permute e y s≠0).card=(Finset.univ.filter fun s => y s≠0).card
  rw [he,Finset.card_map]

theorem label_isomorphism (f g : Coeff →ₗ[F2] (Fin 13 → F2))
    (hf : Function.Injective f) (hg : Function.Injective g) (hr : g.range=f.range) :
    ∃ A : Coeff ≃ₗ[F2] Coeff,∀ q,f (A q)=g q := by
  let ef := LinearEquiv.ofInjective f hf
  let eg := LinearEquiv.ofInjective g hg
  let transport := LinearEquiv.ofEq g.range f.range hr
  let A := eg.trans (transport.trans ef.symm)
  refine ⟨A,?_⟩
  intro q
  change f (ef.symm (transport (eg q)))=g q
  rw [LinearEquiv.ofInjective_symm_apply]
  rfl

/-- Transport to an authenticated representative needs exact kernel
coverage and an actual common coordinate permutation. -/
theorem representative_graph (u v : ThreeEvaluation.Rows) (w : ThreeEvaluation.Outputs)
    (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16,ThreeEvaluation.evaluation a (w s)=if s=ThreeEvaluation.slot a then 1 else 0)
    (hf : Function.Injective (actualMatrix w).mulVecLin)
    (e : Equiv.Perm (Fin 13)) (G : Matrix (Fin 13) (Fin 8) F2)
    (hg : Function.Injective G.mulVecLin)
    (hr : G.mulVecLin.range=((permute e).toLinearMap.comp (actualMatrix w).mulVecLin).range) :
    ∃ A : Coeff ≃ₗ[F2] Coeff, ∃ F : Coeff →ₗ[F2] VecOut,
      (∀ q,projection (F q)=A q) ∧
      (∀ q,(AlternatingMiddleOutput.contraction (F q)).rank≤naturalWeight (G.mulVecLin q)) := by
  let f := (permute e).toLinearMap.comp (actualMatrix w).mulVecLin
  have hi : Function.Injective f := (permute e).injective.comp hf
  obtain ⟨A,hA⟩ := label_isomorphism f G.mulVecLin hi hg hr
  refine ⟨A,(graph w).comp A.toLinearMap,?_,?_⟩
  · intro q
    exact projection_graph w (A q)
  · intro q
    have hh := actual_rank_upper u v w he hs (A q)
    have hw : naturalWeight (G.mulVecLin q)=naturalWeight ((actualMatrix w).mulVecLin (A q)) := by
      rw [← hA q]
      change naturalWeight (permute e ((actualMatrix w).mulVecLin (A q)))=naturalWeight ((actualMatrix w).mulVecLin (A q))
      exact natural_weight_permutation e _
    rw [hw]
    exact hh

#print axioms natural_minimum
#print axioms actual_syndrome
#print axioms natural_weight_permutation
#print axioms representative_graph
end
end TanukiP62.PrefixRefinedCode

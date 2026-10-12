import P_6_2.output_profile_witness_tensor_obstruction.Support

namespace TanukiP62.ProfileTensorObstruction
open ThreeEvaluation OutputQuotientSupport Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

/-- Any exact shaped formula with these three actual support counts is
impossible. The conclusion is independent of the order of its tail triples. -/
theorem no_formula_with_counts (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : ∀ a : Fin 3, ∀ s : Fin 16, evaluation a (w s)=if s=slot a then 1 else 0)
    (hw : ∀ i : Fin 3, (activeTail (label i) w).card=expectedWeight i) : False := by
  have hn : ∀ i : Fin 3, correction (label i) w 0=1 := by
    intro i
    apply (field_nonzero_iff _).mp
    intro hz
    have hb := conditional_tail_support i u v w he hs hz
    rw [hw i] at hb
    have hg := minor_size_gap i
    omega
  have hline := prefix_evaluations_line w
  rw [hn 2,hn 0,hn 1,AlternatingMiddleOutput.double_zero] at hline
  exact one_ne_zero hline

/-- The exact necessary output profile has no realization by an exact
sixteen-slot formula with the existing three-evaluation shape. -/
theorem no_shaped_realization (u v : InputBits) (w : OutputBits) (p : PairBits)
    (terms : TermBits) (oldStates : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w p terms oldStates) (hp : ThreeEvaluation.Packet u v w ev)
    (hx : OutputProfile.project w=OutputProfileWitness.witnessRows) : False := by
  let uf : Fin 16 → VecIn := fun s i => value (u s i)
  let vf : Fin 16 → VecIn := fun s j => value (v s j)
  let wf : Fin 16 → VecOut := fun s k => value (w s k)
  have he := circuit_sound u v w p terms oldStates hc
  have hs := AlternatingMiddleOutput.packet_evaluations u v w ev hp
  have hn : ∀ i : Fin 3, correction (label i) wf 0=1 := by
    intro i
    apply (field_nonzero_iff _).mp
    intro hz
    have hb := conditional_tail_support i uf vf wf he hs hz
    rw [witness_active_weights w hx i] at hb
    have hg := minor_size_gap i
    omega
  have hline := prefix_evaluations_line wf
  rw [hn 2,hn 0,hn 1,AlternatingMiddleOutput.double_zero] at hline
  exact one_ne_zero hline

theorem no_shaped_field_formula (u v : Rows) (w : Outputs) (he : coefficientExact u v w)
    (hs : Shape u v w)
    (hx : ∀ s : Fin 13, ∀ j : Fin 8,
      w (InputContraction.tail s) (OutputProfile.coordinate j)=value (OutputProfileWitness.witnessRows s j)) : False := by
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension u v w he
  obtain ⟨ev,hp⟩ := middle_packet_extension u v w hs
  apply no_shaped_realization _ _ _ pairs terms states ev hc hp
  funext s j
  apply value_injective
  change value (encode (w (InputContraction.tail s) (OutputProfile.coordinate j)))=
    value (OutputProfileWitness.witnessRows s j)
  rw [value_encode]
  exact hx s j

#print axioms no_formula_with_counts
#print axioms no_shaped_realization
#print axioms no_shaped_field_formula
end
end TanukiP62.ProfileTensorObstruction

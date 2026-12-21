import T_7_2.joint_constant_slice_normal_form.Joint
import T_7_2.residual_constant_slice_isotopies.Global

open scoped BigOperators
namespace TanukiT72.JointConstantSliceNormalForm
open ResidualConstantSliceExtraction
noncomputable section
set_option maxHeartbeats 0

theorem mask_one_low : ∀ i : Fin 6, Masks.mask 1 i.castSucc=constant i := by decide +kernel

/-- In this final formula, its actual fourteen remaining triples represent the
    selected deformation, rather than a separately chosen coefficient array. -/
theorem final_fourteen_core (a b c : Fin 17 → Fin 128)
    (he : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hs : StrongNormalized a b c) :
    DeformedExact (Masks.mask (c 2))
      (fun s : Fin 14 => Residual.projected (Masks.mask (a s.succ.succ.succ)))
      (fun s => Residual.projected (Masks.mask (b s.succ.succ.succ)))
      (fun s k => Masks.mask (c s.succ.succ.succ) k.succ) := by
  have hr := Residual.normalized_residual a b c he hs.1
  intro i j k
  have h := hr i j k.succ
  rw [Fin.sum_univ_succ] at h
  have ha : Masks.mask (a (0 : Fin 15).succ.succ) i.castSucc=constant i := by
    change Masks.mask (a 2) i.castSucc=constant i
    rw [hs.2.1]
    exact mask_one_low i
  have hb : Masks.mask (b (0 : Fin 15).succ.succ) j.castSucc=constant j := by
    change Masks.mask (b 2) j.castSucc=constant j
    rw [hs.2.2.1]
    exact mask_one_low j
  simp only [Residual.projected,ha,hb] at h
  exact move_binary h

/-- All existing necessary predicates can be attached to one stronger normal
    formula whose selected output is one of the ten actual representatives. -/
theorem ordinary_iff_joint_ten_representatives : OrdinaryBound 17 ↔
    ∃ (t : Fin 10) (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux)
      (inverseAux : InversePairingSupport.Aux), StrongNormalized a b c ∧
      Masks.mask (c 2)=parameter (ResidualConstantSliceIsotopies.representatives t) ∧
      ExistingPredicates a b c comparators pairs terms states out coupling inverseAux := by
  constructor
  · intro h
    obtain ⟨t,ht⟩ := ResidualConstantSliceIsotopies.ordinary_seventeen_iff_ten_fourteen.mp h
    obtain ⟨a,b,c,he,hs,hc⟩ := build_normal_form _ (parameter_constant _) ht
    obtain ⟨comparators,pairs,terms,states,out,coupling,inverseAux,hp⟩ :=
      same_strong_formula_extension a b c he hs
    exact ⟨t,a,b,c,comparators,pairs,terms,states,out,coupling,inverseAux,hs,hc,hp⟩
  · rintro ⟨t,a,b,c,comparators,pairs,terms,states,out,coupling,inverseAux,hs,hc,hp⟩
    exact ⟨17,le_rfl,_,_,_,BooleanCircuit.circuit_sound _ _ _ _ _ _ hp.2.2.1⟩

#print axioms final_fourteen_core
#print axioms ordinary_iff_joint_ten_representatives
#print axioms sort_fourteen_preserving
#print axioms fourteen_clean_formula
#print axioms build_normal_form
#print axioms ordinary_iff_joint_normal_form
#print axioms same_strong_formula_extension
#print axioms ordinary_iff_joint_existing_predicates
#print axioms joint_formula_genuine
end
end TanukiT72.JointConstantSliceNormalForm

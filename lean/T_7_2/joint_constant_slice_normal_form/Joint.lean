import T_7_2.joint_constant_slice_normal_form.Core
import T_7_2.rank_tight_inverse_pairing_support.Packet

namespace TanukiT72.JointConstantSliceNormalForm
open ResidualConstantSliceExtraction
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def ExistingPredicates (a b c : Fin 17 → Fin 128)
    (comparators : Fin 14 → Comparator.Aux) (pairs : BooleanCircuit.Pairs)
    (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux)
    (inverseAux : InversePairingSupport.Aux) : Prop :=
  BilateralSocle.ShapeClauses a b c ∧
  (∀ i : Fin 14, Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
    (BilateralSocle.lowWord (a i.succ.succ.succ)) (comparators i)) ∧
  BooleanCircuit.Circuit (fun s i => (a s).val.testBit i.val)
    (fun s j => (b s).val.testBit j.val) (fun s k => (c s).val.testBit k.val)
    pairs terms states ∧ ResidualProjection.TripletClauses c ∧
  ResidualSupportPacket.MonomialClauses a b c ∧ ResidualHyperplanes.InputClauses a b ∧
  ResidualSupportPacket.SmallOutputClauses (fun j : Fin 4 => j) c out ∧
  ResidualTailCaps.TailInputClauses a b ∧ ResidualOutputUnion.UnionClauses out ∧
  ResidualLowInputCaps.LowInputClauses a b ∧ ResidualInputUnion.InputUnionClauses a b ∧
  AlternatingOutputCoupling.CouplingPacket a b c coupling ∧
  OddOutputRankTen.UnionClauses coupling ∧
  InversePairingSupport.InversePacket pairs c coupling inverseAux

/-- Extend this exact final formula with actual circuit, parity and trigger values.
    No normalization or re-labeling takes place after the primaries are supplied. -/
theorem same_strong_formula_extension (a b c : Fin 17 → Fin 128)
    (he : TanukiT72.coefficientExact (fun s => Masks.mask (a s))
      (fun s => Masks.mask (b s)) (fun s => Masks.mask (c s)))
    (hs : StrongNormalized a b c) :
    ∃ (comparators : Fin 14 → Comparator.Aux) (pairs : BooleanCircuit.Pairs)
      (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux)
      (inverseAux : InversePairingSupport.Aux),
      ExistingPredicates a b c comparators pairs terms states out coupling inverseAux := by
  have hn := hs.1
  have hz : ∀ i : Fin 14, ∃ z : Comparator.Aux,
      Comparator.constraints (BilateralSocle.lowWord (a i.castSucc.succ.succ))
        (BilateralSocle.lowWord (a i.succ.succ.succ)) z := by
    intro i
    apply (Comparator.comparator_exact _ _).mpr
    simp only [BilateralSocle.lowWord,Fin.val_mk]
    rw [Nat.mod_eq_of_lt (hn.first_range i.castSucc).2,
      Nat.mod_eq_of_lt (hn.first_range i.succ).2]
    exact hn.sorted i.castSucc i.succ (by simp)
  choose comparators hcomp using hz
  have hb : TanukiT72.coefficientExact
      (fun s i => BooleanField.value ((a s).val.testBit i.val))
      (fun s j => BooleanField.value ((b s).val.testBit j.val))
      (fun s k => BooleanField.value ((c s).val.testBit k.val)) := he
  obtain ⟨pairs,terms,states,hc⟩ := BooleanCircuit.circuit_extension _ _ _ hb
  obtain ⟨out,hout⟩ := ResidualSupportPacket.small_output_extension (fun j : Fin 4 => j) a b c he hn
  obtain ⟨coupling,hcoupling⟩ := AlternatingOutputCoupling.normalized_packet_extension a b c he hn
  obtain ⟨inverseAux,hinverse⟩ := InversePairingSupport.normalized_packet_extension
    a b c pairs terms states hc he hn coupling hcoupling.1
  exact ⟨comparators,pairs,terms,states,out,coupling,inverseAux,
    BilateralSocle.shape_of_normalized _ _ _ hn,hcomp,hc,
    ResidualProjection.normalized_triplet_clauses _ _ _ he hn,
    ResidualSupportPacket.monomial_clauses_of_normalized a b c he hn,
    ResidualHyperplanes.input_clauses_of_normalized a b c he hn,hout,
    ResidualTailCaps.tail_clauses_of_normalized a b c he hn,
    ResidualOutputUnion.union_clauses_of_normalized a b c he hn out hout,
    ResidualLowInputCaps.low_clauses_of_normalized a b c he hn,
    ResidualInputUnion.input_union_clauses_of_normalized a b c he hn,hcoupling,
    OddOutputRankTen.normalized_union_of_gates a b c he hn coupling hcoupling.1,hinverse⟩

theorem ordinary_iff_joint_existing_predicates : OrdinaryBound 17 ↔
    ∃ (a b c : Fin 17 → Fin 128) (comparators : Fin 14 → Comparator.Aux)
      (pairs : BooleanCircuit.Pairs) (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
      (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux)
      (inverseAux : InversePairingSupport.Aux), StrongNormalized a b c ∧
      ExistingPredicates a b c comparators pairs terms states out coupling inverseAux := by
  constructor
  · intro h
    obtain ⟨a,b,c,he,hs⟩ := ordinary_iff_joint_normal_form.mp h
    obtain ⟨comparators,pairs,terms,states,out,coupling,inverseAux,hp⟩ :=
      same_strong_formula_extension a b c he hs
    exact ⟨a,b,c,comparators,pairs,terms,states,out,coupling,inverseAux,hs,hp⟩
  · rintro ⟨a,b,c,comparators,pairs,terms,states,out,coupling,inverseAux,hs,hp⟩
    exact ⟨17,le_rfl,_,_,_,BooleanCircuit.circuit_sound _ _ _ _ _ _ hp.2.2.1⟩

theorem joint_formula_genuine (a b c : Fin 17 → Fin 128)
    (comparators : Fin 14 → Comparator.Aux) (pairs : BooleanCircuit.Pairs)
    (terms : BooleanCircuit.Terms) (states : BooleanCircuit.States)
    (out : Fin 4 → Fin 15 → Bool) (coupling : AlternatingOutputCoupling.Aux)
    (inverseAux : InversePairingSupport.Aux)
    (h : ExistingPredicates a b c comparators pairs terms states out coupling inverseAux) :
    ∀ x y : Vec, reconstructed (fun s => Masks.mask (a s)) (fun s => Masks.mask (b s))
      (fun s => Masks.mask (c s)) x y=coordinates (fromCoordinates x*fromCoordinates y) :=
  InversePairingSupport.original_circuit_genuine a b c pairs terms states h.2.2.1

#print axioms same_strong_formula_extension
#print axioms ordinary_iff_joint_existing_predicates
#print axioms joint_formula_genuine
end
end TanukiT72.JointConstantSliceNormalForm

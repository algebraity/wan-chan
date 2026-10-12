import P_6_2.tail_sorting.Shape
import P_6_2.tail_sorting.Comparator
import P_6_2.three_evaluation_product_normalization.Complete

namespace TanukiP62.TailSorting
open Binary BooleanField ThreeEvaluation
noncomputable section
set_option maxHeartbeats 0

abbrev ComparisonStates := Fin 12 → Comparator.Aux

def Packet (u : InputBits) (lex : ComparisonStates) : Prop :=
  ∀ q : Fin 12, Comparator.constraints (u (tail q.castSucc)) (u (tail q.succ)) (lex q)

theorem digit_value : ∀ b : Bool,
    (LinearForms.scalarEquiv.symm (value b)).val = if b then 1 else 0 := by
  decide +kernel

theorem unsigned_key (x : Comparator.Word) :
    Comparator.unsigned x = key (fun i => value (x i)) := by
  simp only [Comparator.unsigned,key,digit_value]

theorem sorting_packet_extension (u : Rows)
    (ho : ∀ i j : Fin 13, i.val < j.val → key (u (tail i)) ≤ key (u (tail j))) :
    ∃ lex, Packet (fun s i => encode (u s i)) lex := by
  let ue : InputBits := fun s i => encode (u s i)
  have hex : ∀ q : Fin 12, ∃ z, Comparator.constraints
      (ue (tail q.castSucc)) (ue (tail q.succ)) z := by
    intro q
    apply (Comparator.comparator_exact _ _).mpr
    rw [unsigned_key,unsigned_key]
    simpa only [ue,value_encode] using ho q.castSucc q.succ (by simp)
  exact ⟨fun q => Classical.choose (hex q),fun q => Classical.choose_spec (hex q)⟩

theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ (ue ve : InputBits) (we : OutputBits) (pairs : PairBits) (terms : TermBits)
      (states : SumStates) (ev : MiddleStates) (lex : ComparisonStates),
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧ Packet ue lex := by
  obtain ⟨un,vn,wn,hen,hs,ho⟩ := shape_sorted_exists u v w he
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension un vn wn hen
  obtain ⟨ev,hp⟩ := middle_packet_extension un vn wn hs
  obtain ⟨lex,hl⟩ := sorting_packet_extension un ho
  exact ⟨_,_,_,pairs,terms,states,ev,lex,hc,hp,hl⟩

theorem joint_exists_iff :
    (∃ ue ve we pairs terms states ev lex,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev ∧ Packet ue lex) ↔
    (∃ ue ve we pairs terms states ev,
      Circuit ue ve we pairs terms states ∧ ThreeEvaluation.Packet ue ve we ev) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,lex,hc,hp,hl⟩
    exact ⟨ue,ve,we,pairs,terms,states,ev,hc,hp⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,hc,hp⟩
    exact joint_model_extension _ _ _ (circuit_sound _ _ _ _ _ _ hc)

#print axioms digit_value
#print axioms unsigned_key
#print axioms sorting_packet_extension
#print axioms joint_model_extension
#print axioms joint_exists_iff
end
end TanukiP62.TailSorting

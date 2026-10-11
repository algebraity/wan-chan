import P_6_3.tail_sorting.Comparison
import P_6_3.four_evaluation_product_normalization.Complete

namespace TanukiP63.Lex
open Ternary
open FourEvaluation
noncomputable section
set_option maxHeartbeats 0

abbrev ComparisonStates := Fin 9 → States

def Packet (u : InputTrits) (states : ComparisonStates) : Prop :=
  ∀ r : Fin 9,Comparison (u (tail r.castSucc)) (u (tail r.succ)) (states r)

theorem packet_sound (u : InputTrits) (states : ComparisonStates)
    (hd : ∀ s i,Domain (u s i)) (hp : Packet u states) :
    ∀ r : Fin 9,key (fun i => read (u (tail r.castSucc) i))≤
      key (fun i => read (u (tail r.succ) i)) := by
  intro r
  rw [← value_key,← value_key]
  exact comparison_sound _ _ _ (hd _) (hd _) (hp r)

theorem sorted_packet_extension (u : Rows)
    (ho : ∀ i j : Fin 10,i.val<j.val → key (u (tail i))≤key (u (tail j))) :
    ∃ states,Packet (fun s i => encode (u s i)) states := by
  have hex : ∀ r : Fin 9,∃ states,Comparison
      (fun i => encode (u (tail r.castSucc) i)) (fun i => encode (u (tail r.succ) i)) states := by
    intro r
    apply comparison_extension _ _ (fun i => encode_domain _) (fun i => encode_domain _)
    rw [value_key,value_key]
    simpa only [read_encode] using ho r.castSucc r.succ (by simp only [Fin.val_castSucc,Fin.val_succ];omega)
  exact ⟨fun r => Classical.choose (hex r),fun r => Classical.choose_spec (hex r)⟩

/-- Sorting moves whole tail triples; all three preceding packets are rebuilt
from the same exact sorted field formula, with independent fresh auxiliaries. -/
theorem joint_model_extension (u v : Rows) (w : Outputs) (he : coefficientExact u v w) :
    ∃ (ue ve : InputTrits) (we : OutputTrits) (pairs : PairTrits) (terms : TermTrits)
      (states : SumStates) (ev od : FourEvaluation.MiddleStates) (lex : ComparisonStates),
      Circuit ue ve we pairs terms states ∧ ProjectiveNormalization.Packet ue ve ∧
        FourEvaluation.Packet ue ve we ev od ∧ Packet ue lex := by
  obtain ⟨un,vn,wn,hen,hs,ho⟩ := shape_sorted_exists u v w he
  let ue : InputTrits := fun s i => encode (un s i)
  let ve : InputTrits := fun s i => encode (vn s i)
  let we : OutputTrits := fun s k => encode (wn s k)
  obtain ⟨pairs,terms,states,hc⟩ := field_formula_extension un vn wn hen
  obtain ⟨ev,od,hshape⟩ := middle_packet_extension un vn wn hs
  obtain ⟨lex,hlex⟩ := sorted_packet_extension un ho
  refine ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,?_,hshape,hlex⟩
  apply (ProjectiveNormalization.packet_exact _ _
    (fun s i => encode_domain _) (fun s i => encode_domain _)).mpr
  simpa only [ue,ve,read_encode] using And.intro
    (fun s => (hs.2.1 s).1) (fun s => (hs.2.1 s).2.1)

theorem joint_circuit_exists_iff :
    (∃ ue ve we pairs terms states ev od lex, Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧ Packet ue lex) ↔
    (∃ ue ve we pairs terms states,Circuit ue ve we pairs terms states) := by
  constructor
  · rintro ⟨ue,ve,we,pairs,terms,states,ev,od,lex,hc,hn,hshape,hlex⟩
    exact ⟨ue,ve,we,pairs,terms,states,hc⟩
  · rintro ⟨ue,ve,we,pairs,terms,states,hc⟩
    exact joint_model_extension _ _ _ (circuit_sound _ _ _ _ _ _ hc)

theorem ordinary_polynomial_bound_iff_joint :
    (∃ r : Nat,r≤14 ∧ ∃ u v : Fin r → VecIn,∃ w : Fin r → VecOut,
      ∀ a b,outputPolynomial (reconstructed u v w a b)=inputPolynomial a*inputPolynomial b) ↔
    (∃ ue ve we pairs terms states ev od lex,Circuit ue ve we pairs terms states ∧
      ProjectiveNormalization.Packet ue ve ∧ FourEvaluation.Packet ue ve we ev od ∧ Packet ue lex) :=
  Ternary.ordinary_polynomial_bound_iff_circuit.trans joint_circuit_exists_iff.symm

#print axioms packet_sound
#print axioms sorted_packet_extension
#print axioms joint_model_extension
#print axioms joint_circuit_exists_iff
#print axioms ordinary_polynomial_bound_iff_joint
end
end TanukiP63.Lex

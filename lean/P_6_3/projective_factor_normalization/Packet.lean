import P_6_3.encoding_semantics.Circuit
import P_6_3.projective_factor_normalization.Core

namespace TanukiP63.ProjectiveNormalization
open Ternary
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

/-- Evaluation of the emitted clause [-word[i][2], -word[j][0] for j>i].
The existential is precisely the disjunction of the higher-coordinate literals. -/
def Clause (word : Fin 6 → Trit) (i : Fin 6) : Prop :=
  word i 2=false ∨ ∃ j : Fin 6, i.val<j.val ∧ word j 0=false

def RowCNF (word : Fin 6 → Trit) : Prop := ∀ i, Clause word i

theorem zero_literal_exact (x : Trit) (hd : Domain x) (d : Fin 3) :
    x d=false ↔ read x≠(d.val : F3) := by
  have he := indicator_value_exact x hd d
  constructor
  · intro h hn
    have ht := he.mpr hn
    rw [h] at ht
    contradiction
  · intro h
    cases hv : x d
    · rfl
    · exact False.elim (h (he.mp hv))

theorem row_cnf_exact (word : Fin 6 → Trit) (hd : ∀ i, Domain (word i)) :
    RowCNF word ↔ normalized (fun i => read (word i)) := by
  simp only [RowCNF,Clause,normalized]
  constructor
  · intro hc i hi
    rcases hc i with hz | ⟨j,hj,hz⟩
    · exact False.elim ((zero_literal_exact _ (hd i) 2).mp hz hi)
    · exact ⟨j,hj,(zero_literal_exact _ (hd j) 0).mp hz⟩
  · intro hn i
    by_cases hi : read (word i)=2
    · obtain ⟨j,hj,hz⟩ := hn i hi
      exact Or.inr ⟨j,hj,(zero_literal_exact _ (hd j) 0).mpr hz⟩
    · exact Or.inl ((zero_literal_exact _ (hd i) 2).mpr hi)

def Packet (u v : InputTrits) : Prop :=
  (∀ s, RowCNF (u s)) ∧ (∀ s, RowCNF (v s))

theorem packet_exact (u v : InputTrits)
    (hu : ∀ s i, Domain (u s i)) (hv : ∀ s i, Domain (v s i)) :
    Packet u v ↔ (∀ s, normalized (fun i => read (u s i))) ∧
      (∀ s, normalized (fun i => read (v s i))) := by
  simp only [Packet]
  constructor
  · intro h
    exact ⟨fun s => (row_cnf_exact _ (hu s)).mp (h.1 s),
      fun s => (row_cnf_exact _ (hv s)).mp (h.2 s)⟩
  · intro h
    exact ⟨fun s => (row_cnf_exact _ (hu s)).mpr (h.1 s),
      fun s => (row_cnf_exact _ (hv s)).mpr (h.2 s)⟩

/-- Every unrestricted rank14 field formula has a fresh complete baseline
circuit model satisfying exactly the168 input-normalization clauses. -/
theorem normalized_model_extension (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (he : coefficientExact u v w) :
    ∃ (u' v' : InputTrits) (w' : OutputTrits) (pairs : PairTrits) (terms : TermTrits) (states : SumStates),
      Circuit u' v' w' pairs terms states ∧ Packet u' v' := by
  obtain ⟨un,vn,wn,hc,hu,hv⟩ := normalize_exists u v w he
  let u' : InputTrits := fun s i => encode (un s i)
  let v' : InputTrits := fun s i => encode (vn s i)
  let w' : OutputTrits := fun s k => encode (wn s k)
  obtain ⟨pairs,terms,states,hmodel⟩ := field_formula_extension un vn wn hc
  refine ⟨u',v',w',pairs,terms,states,hmodel,?_⟩
  apply (packet_exact _ _ (fun s i => encode_domain _) (fun s i => encode_domain _)).mpr
  simpa only [u',v',read_encode] using And.intro hu hv

/-- Adding this packet preserves satisfiability of the exact baseline circuit. -/
theorem normalized_circuit_exists_iff :
    (∃ u v w pairs terms states, Circuit u v w pairs terms states ∧ Packet u v) ↔
      (∃ u v w pairs terms states, Circuit u v w pairs terms states) := by
  constructor
  · rintro ⟨u,v,w,pairs,terms,states,hc,hp⟩
    exact ⟨u,v,w,pairs,terms,states,hc⟩
  · rintro ⟨u,v,w,pairs,terms,states,hc⟩
    exact normalized_model_extension _ _ _ (circuit_sound _ _ _ _ _ _ hc)

#print axioms zero_literal_exact
#print axioms row_cnf_exact
#print axioms packet_exact
#print axioms normalized_model_extension
#print axioms normalized_circuit_exists_iff
end
end TanukiP63.ProjectiveNormalization

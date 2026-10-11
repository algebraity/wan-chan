import P_6_3.compact_support_averaging_lower_bound.Averaging
import P_6_3.monomial_input_tail_support.Packet

namespace TanukiP63.EndpointTailSupport
open Support Ternary
noncomputable section
set_option maxHeartbeats 0

def endpoints : Fin 2 → VecIn := fun a => Pi.single (if a=0 then 0 else 5) 1

def endpointColumns (k : Fin 11) : Fin 2 × Fin 6 :=
  if hk : k.val < 6 then (0,⟨k.val,hk⟩) else (1,⟨k.val-5,by omega⟩)

theorem endpoint_minor : (productMatrix endpoints).submatrix id endpointColumns = 1 := by
  ext k l
  fin_cases k <;> fin_cases l <;> decide

theorem endpoint_support {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) : 11 ≤ count u endpoints := by
  apply inverse_minor_support u v w he endpoints id endpointColumns 1
  rw [endpoint_minor,Matrix.one_mul]

theorem endpoint_active {r : Nat} (u : Fin r → VecIn) (s : Fin r) :
    Active u endpoints s ↔ u s 0 ≠ 0 ∨ u s 5 ≠ 0 := by
  constructor
  · rintro ⟨a,ha⟩
    fin_cases a
    · left
      simpa [endpoints,eval_single] using ha
    · right
      simpa [endpoints,eval_single] using ha
  · rintro (h | h)
    · exact ⟨0,by simpa [endpoints,eval_single] using h⟩
    · exact ⟨1,by simpa [endpoints,eval_single] using h⟩

theorem four_endpoint_nonzero (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (he : coefficientExact u v w) (positions : Finset (Fin 14))
    (hfour : positions.card=4) : ∃ s∈positions,u s 0≠0 ∨ u s 5≠0 := by
  classical
  have hlo := endpoint_support u v w he
  by_contra hn
  have hi : ∀ s∈positions,¬Active u endpoints s := by
    intro s hs ha
    exact hn ⟨s,hs,(endpoint_active u s).mp ha⟩
  have hh := support_plus_inactive_le u endpoints positions hi
  rw [hfour] at hh
  omega

def Clause (u : InputTrits) (positions : Finset (Fin 14)) : Prop :=
  ∃ s∈positions,u s 0 0=false ∨ u s 5 0=false

theorem clause_exact (u : InputTrits) (hd : ∀ s i,Domain (u s i))
    (positions : Finset (Fin 14)) :
    Clause u positions ↔ ∃ s∈positions,read (u s 0)≠0 ∨ read (u s 5)≠0 := by
  simp only [Clause]
  constructor
  · rintro ⟨s,hs,h0 | h5⟩
    · exact ⟨s,hs,Or.inl ((ProjectiveNormalization.zero_literal_exact _ (hd s 0) 0).mp h0)⟩
    · exact ⟨s,hs,Or.inr ((ProjectiveNormalization.zero_literal_exact _ (hd s 5) 0).mp h5)⟩
  · rintro ⟨s,hs,h0 | h5⟩
    · exact ⟨s,hs,Or.inl ((ProjectiveNormalization.zero_literal_exact _ (hd s 0) 0).mpr h0)⟩
    · exact ⟨s,hs,Or.inr ((ProjectiveNormalization.zero_literal_exact _ (hd s 5) 0).mpr h5)⟩

def Packet (u v : InputTrits) (subsets : Finset (Finset (Fin 14))) : Prop :=
  ∀ positions,positions∈subsets → Clause u positions ∧ Clause v positions

theorem circuit_satisfies_packet (u v : InputTrits) (w : OutputTrits)
    (pairs : PairTrits) (terms : TermTrits) (states : SumStates)
    (hc : Circuit u v w pairs terms states) (subsets : Finset (Finset (Fin 14)))
    (hsets : ∀ positions,positions∈subsets → positions.card=4) :
    Packet u v subsets := by
  intro positions hp
  have he := circuit_sound u v w pairs terms states hc
  have hfirst := four_endpoint_nonzero _ _ _ he positions (hsets positions hp)
  have hsecond := four_endpoint_nonzero _ _ _ (PointCardinality.swap_exact _ _ _ he) positions (hsets positions hp)
  exact ⟨(clause_exact u hc.primary.1 positions).mpr hfirst,
    (clause_exact v hc.primary.2.1 positions).mpr hsecond⟩

#print axioms endpoint_minor
#print axioms endpoint_support
#print axioms endpoint_active
#print axioms four_endpoint_nonzero
#print axioms clause_exact
#print axioms circuit_satisfies_packet
end
end TanukiP63.EndpointTailSupport

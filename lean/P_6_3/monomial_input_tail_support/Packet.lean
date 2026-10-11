import P_6_3.compact_support_averaging_lower_bound.Averaging
import P_6_3.projective_factor_normalization.Packet

namespace TanukiP63.PointCardinality
open Support Ternary
noncomputable section
set_option maxHeartbeats 0

theorem swap_exact {r : Nat} (u v : Fin r → VecIn) (w : Fin r → VecOut)
    (he : coefficientExact u v w) : coefficientExact v u w := by
  intro i j k
  calc
    _ = ∑ s : Fin r,u s j*v s i*w s k := by
      apply Finset.sum_congr rfl
      intro s _
      ring
    _ = tensor j i k := he j i k
    _ = tensor i j k := by simp only [tensor,Nat.add_comm]

/-- Any nine distinct positions contain a nonzero coefficient of every input
coordinate. This is necessary for every exact ordinary length14 formula. -/
theorem nine_nonzero (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (he : coefficientExact u v w) (i : Fin 6) (positions : Finset (Fin 14))
    (hnine : positions.card=9) : ∃ s∈positions,u s i≠0 := by
  classical
  have ha : (Pi.single i 1 : VecIn)≠0 := by
    intro hz
    have hh := congrFun hz i
    simp only [Pi.single_eq_same,Pi.zero_apply] at hh
    exact one_ne_zero hh
  let e : Fin 1 → VecIn := fun _ => Pi.single i 1
  have hlo : 6≤count u e := point_support u v w he _ ha
  by_contra hn
  push Not at hn
  have hInactive : ∀ s∈positions,¬Active u e s := by
    intro s hs ⟨a,ha⟩
    apply ha
    simpa only [e,eval_single] using hn s hs
  have hh := support_plus_inactive_le u e positions hInactive
  rw [hnine] at hh
  omega

theorem nine_both_nonzero (u v : Fin 14 → VecIn) (w : Fin 14 → VecOut)
    (he : coefficientExact u v w) (i : Fin 6) (positions : Finset (Fin 14))
    (hnine : positions.card=9) :
    (∃ s∈positions,u s i≠0) ∧ (∃ s∈positions,v s i≠0) :=
  ⟨nine_nonzero u v w he i positions hnine,nine_nonzero v u w (swap_exact u v w he) i positions hnine⟩

/-- Evaluation of one emitted nine-literal disjunction of negative zero atoms. -/
def Clause (u : InputTrits) (i : Fin 6) (positions : Finset (Fin 14)) : Prop :=
  ∃ s∈positions,u s i 0=false

theorem clause_exact (u : InputTrits) (hd : ∀ s i,Domain (u s i))
    (i : Fin 6) (positions : Finset (Fin 14)) :
    Clause u i positions ↔ ∃ s∈positions,read (u s i)≠0 := by
  simp only [Clause]
  constructor
  · rintro ⟨s,hs,hz⟩
    exact ⟨s,hs,(ProjectiveNormalization.zero_literal_exact _ (hd s i) 0).mp hz⟩
  · rintro ⟨s,hs,hz⟩
    exact ⟨s,hs,(ProjectiveNormalization.zero_literal_exact _ (hd s i) 0).mpr hz⟩

/-- An abstract emitted subfamily may select any nine-distinct-position sets.
The proof therefore includes the selected-shape-specialized1140clauses. -/
def Packet (u v : InputTrits) (subsets : Fin 6 → Finset (Finset (Fin 14))) : Prop :=
  ∀ i positions,positions∈subsets i → Clause u i positions ∧ Clause v i positions

theorem circuit_satisfies_packet (u v : InputTrits) (w : OutputTrits)
    (pairs : PairTrits) (terms : TermTrits) (states : SumStates)
    (hc : Circuit u v w pairs terms states)
    (subsets : Fin 6 → Finset (Finset (Fin 14)))
    (hsets : ∀ i positions,positions∈subsets i → positions.card=9) :
    Packet u v subsets := by
  intro i positions hp
  have he := circuit_sound u v w pairs terms states hc
  have hn := nine_both_nonzero _ _ _ he i positions (hsets i positions hp)
  exact ⟨(clause_exact u hc.primary.1 i positions).mpr hn.1,
    (clause_exact v hc.primary.2.1 i positions).mpr hn.2⟩

#print axioms swap_exact
#print axioms nine_nonzero
#print axioms nine_both_nonzero
#print axioms clause_exact
#print axioms circuit_satisfies_packet
end
end TanukiP63.PointCardinality

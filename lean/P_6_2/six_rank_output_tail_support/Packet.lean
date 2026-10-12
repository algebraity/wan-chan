import P_6_2.six_rank_output_tail_support.Support

namespace TanukiP62.AlternatingMiddleOutput
open ThreeEvaluation Binary BooleanField
noncomputable section
set_option maxHeartbeats 0

abbrev Flags := Fin 13 → Bool

def actualOutputs (w : OutputBits) : Fin 16 → VecOut := fun s k => value (w s k)

structure Packet (w : OutputBits) (firstFlags finalFlags : Flags) : Prop where
  first_gates : ∀ s : Fin 13, XorCNF (w (InputContraction.tail s) 3)
    (w (InputContraction.tail s) 5) (firstFlags s) = true
  second_gates : ∀ s : Fin 13, XorCNF (firstFlags s)
    (w (InputContraction.tail s) 7) (finalFlags s) = true
  cardinal_clauses : ∀ positions : Finset (Fin 13), positions.card = 8 →
    ∃ s ∈ positions, finalFlags s = true

theorem flags_exact (w : OutputBits) (firstFlags finalFlags : Flags)
    (hf : ∀ s : Fin 13, XorCNF (w (InputContraction.tail s) 3)
      (w (InputContraction.tail s) 5) (firstFlags s) = true)
    (hz : ∀ s : Fin 13, XorCNF (firstFlags s)
      (w (InputContraction.tail s) 7) (finalFlags s) = true) :
    ∀ s : Fin 13, value (finalFlags s) = h (actualOutputs w (InputContraction.tail s)) := by
  intro s
  rw [(xor_cnf_exact _ _ _).mp (hz s),xor_is_addition,
    (xor_cnf_exact _ _ _).mp (hf s),xor_is_addition]
  rfl

theorem cardinal_necessity (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev)
    (finalFlags : Flags)
    (hz : ∀ s : Fin 13, value (finalFlags s) = h (actualOutputs w (InputContraction.tail s))) :
    ∀ positions : Finset (Fin 13), positions.card = 8 → ∃ s ∈ positions, finalFlags s = true := by
  intro positions hpos
  by_contra hn
  push Not at hn
  have hr := tail_support _ _ _ (circuit_sound _ _ _ _ _ _ hc) (packet_evaluations _ _ _ _ hp)
  change 6 ≤ (activeTail (actualOutputs w)).card at hr
  have hd : Disjoint (activeTail (actualOutputs w)) positions := by
    apply Finset.disjoint_left.mpr
    intro s hs hmem
    have hactive : h (actualOutputs w (InputContraction.tail s)) ≠ 0 := by
      simpa [activeTail] using hs
    apply hactive
    rw [← hz]
    cases hb : finalFlags s with
    | false => simp [hb,value]
    | true => exact False.elim (hn s hmem hb)
  have hb := Finset.card_le_card (Finset.subset_univ ((activeTail (actualOutputs w)) ∪ positions))
  rw [Finset.card_union_of_disjoint hd,Finset.card_univ,Fintype.card_fin,hpos] at hb
  omega

def firstFlags (w : OutputBits) : Flags := fun s =>
  Bool.xor (w (InputContraction.tail s) 3) (w (InputContraction.tail s) 5)

def finalFlags (w : OutputBits) : Flags := fun s =>
  Bool.xor (firstFlags w s) (w (InputContraction.tail s) 7)

/-- Exactly two new parity states per tail are added to the unchanged old
primary and auxiliary assignment. -/
theorem same_assignment_extension (u v : InputBits) (w : OutputBits)
    (pairs : PairBits) (terms : TermBits) (states : SumStates) (ev : MiddleStates)
    (hc : Circuit u v w pairs terms states) (hp : ThreeEvaluation.Packet u v w ev) :
    Packet w (firstFlags w) (finalFlags w) := by
  have hf : ∀ s : Fin 13, XorCNF (w (InputContraction.tail s) 3)
      (w (InputContraction.tail s) 5) (firstFlags w s) = true := by
    intro s
    exact (xor_cnf_exact _ _ _).mpr rfl
  have hz : ∀ s : Fin 13, XorCNF (firstFlags w s)
      (w (InputContraction.tail s) 7) (finalFlags w s) = true := by
    intro s
    exact (xor_cnf_exact _ _ _).mpr rfl
  exact ⟨hf,hz,cardinal_necessity u v w pairs terms states ev hc hp _ (flags_exact w _ _ hf hz)⟩

#print axioms flags_exact
#print axioms cardinal_necessity
#print axioms same_assignment_extension
end
end TanukiP62.AlternatingMiddleOutput

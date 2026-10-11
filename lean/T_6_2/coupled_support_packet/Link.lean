import T_6_2.coupled_support_packet.Clauses
import T_6_2.coupled_support_packet.TailCardinality

namespace TanukiT62.CoupledPacket
open TanukiC62.LocalB CoupledClauses
noncomputable section

/-- All exact membership flags force every five-position positive tail clause. -/
theorem packet_sound (alpha beta : Fin 13 → Fin 64) (w : Fin 13 → Vec)
    (h : coefficientExact (fun s => mask (alpha s).val) (fun s => mask (beta s).val) w)
    (ha : alpha 0 = 32) (flags : Fin 12 → Bool)
    (hf : ∀ i, flagClauses (lowWord (alpha i.succ)) (lowWord (beta i.succ)) (flags i)) :
    SubsetCardinality.allSubsetClauses flags 5 := by
  apply CoupledTailCardinality.five_subset_clauses alpha beta w h ha flags
  intro i
  have hi := (flagClauses_exact _ _ _).mp (hf i)
  rw [hi]
  change decide ((alpha i.succ).val%16 ≠ 0 ∧ (beta i.succ).val%16 ≠ 0) = true ↔ _
  exact decide_eq_true_iff

/-- The12 fresh flags have a satisfying extension for every normalized formula. -/
theorem packet_extension (alpha beta : Fin 13 → Fin 64) (w : Fin 13 → Vec)
    (h : coefficientExact (fun s => mask (alpha s).val) (fun s => mask (beta s).val) w)
    (ha : alpha 0 = 32) :
    ∃ flags : Fin 12 → Bool,
      (∀ i, flagClauses (lowWord (alpha i.succ)) (lowWord (beta i.succ)) (flags i)) ∧
      SubsetCardinality.allSubsetClauses flags 5 := by
  let flags : Fin 12 → Bool := fun i =>
    decide ((alpha i.succ).val%16 ≠ 0 ∧ (beta i.succ).val%16 ≠ 0)
  have hf : ∀ i, flagClauses (lowWord (alpha i.succ)) (lowWord (beta i.succ)) (flags i) := by
    intro i
    exact canonical_flag _ _
  exact ⟨flags,hf,packet_sound alpha beta w h ha flags hf⟩

#print axioms packet_sound
#print axioms packet_extension
end
end TanukiT62.CoupledPacket

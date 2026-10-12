import P_6_2.output_profile_code_bridge.Multiplicity

open scoped BigOperators
namespace TanukiP62.OutputProfileCode
noncomputable section
set_option maxHeartbeats 0

/-- An arbitrary satisfying actual profile supplies a full-rank compressed
code, the exact natural weight identity, and a full-rank exact syndrome kernel. -/
theorem profile_code_model (x : OutputProfile.Rows) (st : OutputProfile.States)
    (hp : OutputProfile.Packet x st) :
    (compressed x).rank=8 ∧
    (8 ≤ Fintype.card (RowType x) ∧ Fintype.card (RowType x) ≤ 13) ∧
    (∀ r : RowType x, 0<multiplicity x r.val) ∧
    (∑ r : RowType x, multiplicity x r.val)≤13 ∧
    (∀ c : Coeff, weighted x c=fullWeight x c) ∧
    ∃ H : Matrix (Fin (Fintype.card (RowType x)-8)) (RowType x) F2,
      H.rank=Fintype.card (RowType x)-8 ∧ H.mulVecLin.ker=code x ∧ H*compressed x=0 ∧
      ∀ r : RowType x, multiplicity x r.val=1 → H.col r≠0 := by
  exact ⟨compressed_rank x st hp,compressed_card_bounds x st hp,multiplicity_positive x,
    total_multiplicity_le x,compression_weight x,exists_syndrome_matrix x st hp⟩

#print axioms profile_code_model
end
end TanukiP62.OutputProfileCode

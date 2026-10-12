import P_6_2.output_graph_raw_syndrome_cover_verification.StreamAssembly

namespace TanukiP62.RawSyndromeCover
set_option maxHeartbeats 0

/-- The underlying natural-indexed record is unchanged under a length equality. -/
theorem accepted_frame_length_transfer (f : RawChoiceFrame) (tc : Nat) (target : Nat → Nat)
    {N M : Nat} (getNat : Nat → RawChoiceRecord) (hNM : N=M)
    (h : AcceptedFrame f tc target N (fun i => getNat i.val)) :
    AcceptedFrame f tc target M (fun i => getNat i.val) := by
  cases hNM
  exact h

#print axioms accepted_frame_length_transfer
end TanukiP62.RawSyndromeCover

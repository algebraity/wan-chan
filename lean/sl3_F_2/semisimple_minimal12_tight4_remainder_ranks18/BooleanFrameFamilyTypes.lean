import sl3_F_2.semisimple_minimal12_tight4_remainder_ranks18.BooleanFrameControlPilot
import Lean.Elab.Tactic.Omega

namespace Sl3Rank.BooleanFrameControls

def FrameBlockGood (block : ℕ) : Prop := ∀ i : Fin 256,
  ∃ kernel partner w, WitnessCheck (256*block+i.val) kernel partner w

theorem bounded_frame_code_block (code : Fin 65536) :
    ∃ block i : Fin 256, 256*block.val+i.val=code.val := by
  have h := code.isLt
  refine ⟨⟨code.val/256, by omega⟩, ⟨code.val%256, by omega⟩, ?_⟩
  omega

end Sl3Rank.BooleanFrameControls
#print axioms Sl3Rank.BooleanFrameControls.bounded_frame_code_block

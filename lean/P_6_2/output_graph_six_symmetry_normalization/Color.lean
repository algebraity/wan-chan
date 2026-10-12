import P_6_2.output_graph_six_symmetry_normalization.Maps

namespace TanukiP62.OutputGraphSymmetry
noncomputable section
set_option maxHeartbeats 0
set_option maxRecDepth 100000

def sourceLower (v : Word) : Nat :=
  if h : v.val<8 then 0 else (CompletePrefixConditional.record ⟨v.val-8,by omega⟩).lower

def WordValid (v : Word) : Prop :=
  lowerWord v=sourceLower v ∧ ∀ g : Fin 6,lowerWord (wordAction g v)=lowerWord v
instance (v : Word) : Decidable (WordValid v) := by unfold WordValid;infer_instance

end
end TanukiP62.OutputGraphSymmetry

import P_6_2.output_graph_six_symmetry_normalization.Color

namespace TanukiP62.OutputGraphSymmetry
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_736 : ∀ i : Fin 32,WordValid (⟨i.val+736,by omega⟩ : Word) := by
  decide +kernel

#print axioms finite_736
end TanukiP62.OutputGraphSymmetry

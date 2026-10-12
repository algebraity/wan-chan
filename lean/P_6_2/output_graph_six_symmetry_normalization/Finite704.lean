import P_6_2.output_graph_six_symmetry_normalization.Color

namespace TanukiP62.OutputGraphSymmetry
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_704 : ∀ i : Fin 32,WordValid (⟨i.val+704,by omega⟩ : Word) := by
  decide +kernel

#print axioms finite_704
end TanukiP62.OutputGraphSymmetry

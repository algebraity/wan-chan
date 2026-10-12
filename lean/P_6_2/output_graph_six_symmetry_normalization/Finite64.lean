import P_6_2.output_graph_six_symmetry_normalization.Color

namespace TanukiP62.OutputGraphSymmetry
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_64 : ∀ i : Fin 32,WordValid (⟨i.val+64,by omega⟩ : Word) := by
  decide +kernel

#print axioms finite_64
end TanukiP62.OutputGraphSymmetry

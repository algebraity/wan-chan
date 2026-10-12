import P_6_2.output_graph_six_symmetry_normalization.Color

namespace TanukiP62.OutputGraphSymmetry
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem finite_1728 : ∀ i : Fin 32,WordValid (⟨i.val+1728,by omega⟩ : Word) := by
  decide +kernel

#print axioms finite_1728
end TanukiP62.OutputGraphSymmetry

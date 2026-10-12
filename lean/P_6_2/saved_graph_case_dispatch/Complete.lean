import P_6_2.saved_graph_case_dispatch.Base
import P_6_2.final_code_cover_composition.ConcreteFiniteFields

namespace TanukiP62.SavedGraphCaseDispatch
set_option maxHeartbeats 0
set_option maxRecDepth 100000

theorem saved_graphs_excluded_of_groups
    (groups : ∀ g : Nat, g < 38 →
      SavedGraphsExcludedOn (64*g) (min (64*(g+1)) 2431)) :
    FinalCodeCover.SavedGraphsExcluded := by
  intro j hj
  exact groups (j/64) (by omega) j (by omega) (by omega)

#print axioms saved_graphs_excluded_of_groups
end TanukiP62.SavedGraphCaseDispatch

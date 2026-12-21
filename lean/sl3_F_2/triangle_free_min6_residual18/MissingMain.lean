import sl3_F_2.triangle_free_min6_residual18.MissingChecks
import sl3_F_2.triangle_free_min6_residual18.MissingCoverage

namespace Sl3Rank.TriangleFreeResidual.MissingTransport
open Finset
 theorem missing_transport (M : Finset (Fin 16)) (hc : M.card=4) :
    ∃ r∈records,Ready r ∧ r.missing.toFinset=M.image Fin.val := by
  obtain ⟨r,hr,he⟩ := missing_covered M hc
  exact ⟨r,hr,records_ready r hr,he⟩
end Sl3Rank.TriangleFreeResidual.MissingTransport
#print axioms Sl3Rank.TriangleFreeResidual.MissingTransport.missing_transport

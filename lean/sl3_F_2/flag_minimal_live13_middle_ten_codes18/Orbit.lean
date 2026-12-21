import sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitTarget
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

/-- Reverse the recorded representative-to-case transport. All three factor
families undergo the same whole-term permutation. -/
theorem ten_representative_restriction
    (E : Decomp (Fin 4) (Fin 7) (Fin 7) 13) (i : Fin 64)
    (hE : E.eval=tau.map R Q Q) (hfirst : ∀ t,E.a t=vec 4 (firstCodes i t).val) :
    ∃ F : Decomp (Fin 4) (Fin 7) (Fin 7) 13,
      F.eval=tau.map R Q Q ∧ (∀ t,F.a t=vec 4 (firstCodes (orbitRep i) t).val) ∧
      F=(E.map (stabilizerMaps (orbitAut i)).A
        (stabilizerMaps (orbitAut i)).B (stabilizerMaps (orbitAut i)).B).reindex (orbitOrder i) := by
  refine ⟨_,?_,?_,rfl⟩
  · rw [Decomp.eval_reindex,Decomp.eval_map,hE,stabilizer_target]
  · intro t
    change (stabilizerMaps (orbitAut i)).A*ᵥ E.a (orbitOrder i t)=_
    rw [hfirst]
    exact orbit_first_checked i t
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.ten_representative_restriction

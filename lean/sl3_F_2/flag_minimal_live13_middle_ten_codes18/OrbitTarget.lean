import sl3_F_2.flag_minimal_live13_middle_ten_codes18.OrbitData
namespace Sl3Rank.Sl3.FlagTenCodes
open Matrix Finset Bits
set_option maxHeartbeats 16000000
set_option maxRecDepth 100000

def smallTarget : Tensor3 (Fin 4) (Fin 7) (Fin 7) :=
  fun k i j => bitF target196 (49*k.val+7*i.val+j.val)

theorem smallTarget_eq : smallTarget=tau.map R Q Q := by
  funext k i j
  exact target196_checked k i j

theorem stabilizer_target_checked : ∀ s : Fin 16,
    smallTarget.map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B=smallTarget := by
  decide +kernel

theorem stabilizer_target (s : Fin 16) :
    (tau.map R Q Q).map (stabilizerMaps s).A (stabilizerMaps s).B (stabilizerMaps s).B=tau.map R Q Q := by
  rw [← smallTarget_eq]
  exact stabilizer_target_checked s
end Sl3Rank.Sl3.FlagTenCodes
#print axioms Sl3Rank.Sl3.FlagTenCodes.stabilizer_target

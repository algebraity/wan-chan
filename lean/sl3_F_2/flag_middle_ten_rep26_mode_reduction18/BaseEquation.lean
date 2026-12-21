import sl3_F_2.flag_middle_ten_rep26_mode_reduction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep26
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem base_equations : ∀ t : Fin 13,(domainEquations (baseIndex t)).all
 (fun z => decide (z∈(rawBase t).map (fun w => w/2)))=true := by decide +kernel
end Sl3Rank.BinaryMinor.Rep26

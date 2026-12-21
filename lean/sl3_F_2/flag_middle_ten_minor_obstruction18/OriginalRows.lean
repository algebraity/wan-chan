import sl3_F_2.flag_middle_ten_minor_obstruction18.DomainData
namespace Sl3Rank.BinaryMinor.Rep3Chain
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes
set_option maxHeartbeats 64000000
set_option maxRecDepth 100000
theorem original_rows_good3 : GeneratorRowsGood generators3
    (fun t => vec 4 (firstCodes 3 t).val) literalTarget196 originalRows3 originalRhs3 := by decide +kernel
end Sl3Rank.BinaryMinor.Rep3Chain
#print axioms Sl3Rank.BinaryMinor.Rep3Chain.original_rows_good3

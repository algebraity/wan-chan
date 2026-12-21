import sl3_F_2.alternating_three_projection_rank4_F2.Records00
import sl3_F_2.alternating_three_projection_rank4_F2.Records01
import sl3_F_2.alternating_three_projection_rank4_F2.Records02
import sl3_F_2.alternating_three_projection_rank4_F2.Records03
import sl3_F_2.alternating_three_projection_rank4_F2.Records04
import sl3_F_2.alternating_three_projection_rank4_F2.Records05
import sl3_F_2.alternating_three_projection_rank4_F2.Records06
namespace Sl3Rank.AltThree.ProjectionTwo
set_option maxRecDepth 100000
def records : List Rec := [record00,record01,record02,record03,record04,record05,record06,record07,record08,record09,record10,record11,record12,record13,record14,record15,record16,record17,record18,record19,record20,record21,record22,record23,record24,record25,record26,record27,record28,record29,record30,record31,record32,record33,record34,record35,record36,record37,record38,record39,record40,record41]
theorem records_ready : records.all Rec.ready=true := by
  simp only [records,List.all_cons,List.all_nil,record00_ready,record01_ready,record02_ready,record03_ready,record04_ready,record05_ready,record06_ready,record07_ready,record08_ready,record09_ready,record10_ready,record11_ready,record12_ready,record13_ready,record14_ready,record15_ready,record16_ready,record17_ready,record18_ready,record19_ready,record20_ready,record21_ready,record22_ready,record23_ready,record24_ready,record25_ready,record26_ready,record27_ready,record28_ready,record29_ready,record30_ready,record31_ready,record32_ready,record33_ready,record34_ready,record35_ready,record36_ready,record37_ready,record38_ready,record39_ready,record40_ready,record41_ready,Bool.and_true]
theorem records_cover : ∀ a b : Fin 8,0<a.val → 0<b.val → a.val≠b.val → records.any (fun p => decide (p.a=a.val ∧ p.b=b.val))=true := by decide +kernel
end Sl3Rank.AltThree.ProjectionTwo

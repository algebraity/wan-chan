import sl3_F_2.flag_minimal_live13_high_count18.Record00
import sl3_F_2.flag_minimal_live13_high_count18.Record01
import sl3_F_2.flag_minimal_live13_high_count18.Record02
import sl3_F_2.flag_minimal_live13_high_count18.Record03
import sl3_F_2.flag_minimal_live13_high_count18.Record04
import sl3_F_2.flag_minimal_live13_high_count18.Record05
import sl3_F_2.flag_minimal_live13_high_count18.Record06
import sl3_F_2.flag_minimal_live13_high_count18.Record07
import sl3_F_2.flag_minimal_live13_high_count18.Record08
import sl3_F_2.flag_minimal_live13_high_count18.Record09
import sl3_F_2.flag_minimal_live13_high_count18.Record10
import sl3_F_2.flag_minimal_live13_high_count18.Record11
import sl3_F_2.flag_minimal_live13_high_count18.Record12
import sl3_F_2.flag_minimal_live13_high_count18.Record13
import sl3_F_2.flag_minimal_live13_high_count18.Record14
import sl3_F_2.flag_minimal_live13_high_count18.Record15
import sl3_F_2.flag_minimal_live13_high_count18.Record16
import sl3_F_2.flag_minimal_live13_high_count18.Record17
import sl3_F_2.flag_minimal_live13_high_count18.Record18
import sl3_F_2.flag_minimal_live13_high_count18.Record19
import sl3_F_2.flag_minimal_live13_high_count18.Record20
namespace Sl3Rank.Sl3.FlagHighCount
open Bits PC
set_option maxHeartbeats 1000000
set_option maxRecDepth 100000
def records : List Rec := [record00,record01,record02,record03,record04,record05,record06,record07,record08,record09,record10,record11,record12,record13,record14,record15,record16,record17,record18,record19,record20]
theorem records_ready : records.all Rec.ready=true := by
  simp only [records,List.all_cons,List.all_nil,record00_ready,record01_ready,record02_ready,record03_ready,record04_ready,record05_ready,record06_ready,record07_ready,record08_ready,record09_ready,record10_ready,record11_ready,record12_ready,record13_ready,record14_ready,record15_ready,record16_ready,record17_ready,record18_ready,record19_ready,record20_ready,Bool.and_true,Bool.true_and]
theorem flags_covered : flagsL.all (fun x => records.any (fun p => decide (p.x=x)))=true := by rfl

theorem record_for_flag (x : ℕ) (hx : x∈flagsL) : ∃ p∈records,p.x=x ∧ p.ready=true := by
  have hh := List.all_eq_true.1 flags_covered x hx
  obtain ⟨p,hp,heq⟩ := List.any_eq_true.1 hh
  exact ⟨p,hp,of_decide_eq_true heq,List.all_eq_true.1 records_ready p hp⟩
end Sl3Rank.Sl3.FlagHighCount

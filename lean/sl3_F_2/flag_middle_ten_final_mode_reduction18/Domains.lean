import sl3_F_2.flag_middle_ten_final_mode_reduction18.DomainBasics
import sl3_F_2.flag_middle_ten_final_mode_reduction18.Constraints
namespace Sl3Rank.BinaryMinor.FinalModes
open Matrix Finset Bits Sl3 Sl3.FlagTenCodes Sl3.MinimalLive Sl3.FlagSlack
set_option maxHeartbeats 4000000
set_option maxRecDepth 100000

theorem choiceVector_eta (ch : Fin 3 → Fin 7) :
 choiceVector (ch 0) (ch 1) (ch 2)=ch := by
 funext f
 fin_cases f <;> rfl

/-- A single near orientation and independent global line choices give every
required full-domain membership on the original ordinary factors. -/
theorem actual_domain_memberships (c : Fin 2) (C : CompletionAt (caseIds c)) :
 ∃ m : Fin 64,∃ a b : Fin 3 → Fin 7,
 (∀ side : Bool,∀ t : Fin 13,(if side then C.E.b t else C.E.c t)∈
   spanL 7 (baseBasis c m side t)) ∧
 (∀ i : Fin 28,(modeRecords i).caseIndex=c → (modeRecords i).near=m →
   let ch := if (modeRecords i).side then a else b
   ∀ t : Fin 13,(if (modeRecords i).side then C.E.b t else C.E.c t)∈
     spanL 7 (modeBasis i (ch 0) (ch 1) (ch 2) t)) := by
 obtain ⟨m,hm⟩ := actual_raw_base c C
 obtain ⟨a,b,hl⟩ := actual_line_choices c C
 refine ⟨m,a,b,?_,?_⟩
 · intro side t
   exact base_member c m side t _ (hm side t)
 · intro i hcase hnear
   dsimp only
   let side := (modeRecords i).side
   let ch := if side then a else b
   intro t
   apply mode_member i (ch 0) (ch 1) (ch 2) t
   intro z hz
   unfold rawMode at hz
   rcases List.mem_append.1 hz with hz | hz
   · rw [hcase,hnear] at hz
     exact hm side t z hz
   · obtain ⟨f,hf,hz⟩ := List.mem_flatMap.1 hz
     by_cases hact : incidenceFlags (flagInputs f)
         (firstCodes (caseIds (modeRecords i).caseIndex) t)=true
     · rw [if_pos hact] at hz
       change z∈lineKernels f (choiceVector (ch 0) (ch 1) (ch 2) f) at hz
       rw [choiceVector_eta] at hz
       obtain ⟨hlt,q,heq,hzero⟩ := line_geometry f (ch f) z hz
       rw [heq]
       apply common_line_kernel_vanish (rows (flags f)) _
         (vec 4 (sevenLineMasks (ch f))) (vec 4 q.val) hzero
       rw [hcase] at hact
       simpa only [ch,side,ite_apply] using hl f side t hact
     · simp only [if_neg hact,List.not_mem_nil] at hz
end Sl3Rank.BinaryMinor.FinalModes
#print axioms Sl3Rank.BinaryMinor.FinalModes.actual_domain_memberships
